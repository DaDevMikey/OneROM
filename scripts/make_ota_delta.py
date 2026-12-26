#!/usr/bin/env python3
"""Build a TWRP-flashable file-level delta OTA zip between two OneROM builds.

Supports:
  1. Snapshot mode: save a lightweight JSON manifest (path, sha256, mode, size)
     from a work_dir or full ROM zip.
  2. Delta mode: compare OLD (zip or manifest JSON) vs NEW (work_dir or zip),
     pack only changed/added files + delete list + META-INF update-binary,
     and sign with OneROM's release key if signapk is available.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
import shutil
import struct
import subprocess
import sys
import tempfile
import zipfile
from pathlib import Path

PARTITIONS = ("system", "product", "vendor", "odm", "prism", "optics")
SKIP_PREFIXES = ("system/priv-app/OneROMUpdater/", "system/system/priv-app/OneROMUpdater/")


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def sdat2img(transfer_list: Path, new_dat: Path, out_img: Path) -> None:
    lines = transfer_list.read_text(encoding="utf-8").splitlines()
    if len(lines) < 4:
        raise RuntimeError(f"Invalid transfer list: {transfer_list}")
    version = int(lines[0])
    start_idx = 4 if version >= 2 else 2
    max_file_size = 0
    commands = []
    for line in lines[start_idx:]:
        parts = line.split()
        if not parts:
            continue
        cmd = parts[0]
        if cmd in ("new", "erase", "zero"):
            nums = [int(x) for x in parts[1].split(",")]
            ranges = [(nums[i], nums[i + 1]) for i in range(1, len(nums), 2)]
            commands.append((cmd, ranges))
            for _, end in ranges:
                if end * 4096 > max_file_size:
                    max_file_size = end * 4096
    with out_img.open("wb") as out, new_dat.open("rb") as dat:
        if max_file_size:
            out.truncate(max_file_size)
        for cmd, ranges in commands:
            if cmd == "new":
                for begin, end in ranges:
                    out.seek(begin * 4096)
                    blocks = end - begin
                    data = dat.read(blocks * 4096)
                    out.write(data)


def extract_zip_partition_tree(zip_path: Path, tmp_dir: Path, parts: tuple[str, ...] = PARTITIONS) -> Path:
    tree = tmp_dir / "extracted"
    tree.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(zip_path, "r") as z:
        names = set(z.namelist())
        for part in parts:
            tl_name = f"{part}.transfer.list"
            br_name = f"{part}.new.dat.br"
            dat_name = f"{part}.new.dat"
            if tl_name not in names:
                continue
            p_tmp = tmp_dir / f"raw_{part}"
            p_tmp.mkdir(parents=True, exist_ok=True)
            tl_path = p_tmp / tl_name
            tl_path.write_bytes(z.read(tl_name))
            dat_path = p_tmp / dat_name
            if br_name in names:
                br_path = p_tmp / br_name
                with z.open(br_name) as src, br_path.open("wb") as dst:
                    shutil.copyfileobj(src, dst, length=4 * 1024 * 1024)
                subprocess.run(["brotli", "-d", "-o", str(dat_path), str(br_path)], check=True)
                br_path.unlink(missing_ok=True)
            elif dat_name in names:
                with z.open(dat_name) as src, dat_path.open("wb") as dst:
                    shutil.copyfileobj(src, dst, length=4 * 1024 * 1024)
            else:
                continue
            img_path = p_tmp / f"{part}.img"
            sdat2img(tl_path, dat_path, img_path)
            dat_path.unlink(missing_ok=True)
            dest = tree / part
            dest.mkdir(parents=True, exist_ok=True)
            res = subprocess.run(["7z", "x", "-y", "-snld20", f"-o{dest}", str(img_path)], stdout=subprocess.DEVNULL)
            if res.returncode not in (0, 2) or not any(dest.iterdir()):
                raise RuntimeError(f"7z failed extracting {img_path} (rc={res.returncode})")
            img_path.unlink(missing_ok=True)
    return tree


def scan_tree(root: Path, parts: tuple[str, ...] = PARTITIONS) -> dict[str, dict]:
    files: dict[str, dict] = {}
    for part in parts:
        pdir = root / part
        if not pdir.is_dir():
            continue
        for cur, _dirs, fnames in os.walk(pdir):
            cur_p = Path(cur)
            for fn in fnames:
                fp = cur_p / fn
                rel = fp.relative_to(root).as_posix()
                if fp.is_symlink() or not fp.is_file():
                    continue
                if any(rel.startswith(sp) for sp in SKIP_PREFIXES):
                    continue
                st = fp.stat()
                files[rel] = {
                    "sha256": sha256_file(fp),
                    "size": st.st_size,
                    "mode": f"{st.st_mode & 0o777:04o}",
                }
    return files


def build_update_binary(
    from_ver: str,
    to_ver: str,
    device: str,
    deleted: list[str],
    changed_count: int,
    exec_files: list[str] | None = None,
) -> str:
    del_lines = "\n".join(f'rm -f "/mnt_{p}"' for p in deleted)
    exec_lines = "\n".join(f'chmod 0755 "/mnt_{p}" 2>/dev/null || true' for p in (exec_files or []))
    return f"""#!/sbin/sh
OUTFD="$2"
ZIPFILE="$3"

ui_print() {{
    echo "ui_print $1" >> /proc/self/fd/$OUTFD
    echo "ui_print" >> /proc/self/fd/$OUTFD
}}
set_progress() {{
    echo "set_progress $1" >> /proc/self/fd/$OUTFD
}}

ui_print "OneROM Delta OTA: {from_ver} -> {to_ver} ({device})"
set_progress 0.05

mkdir -p /mnt_system /mnt_product /mnt_vendor /mnt_odm
mount -o rw /dev/block/by-name/system /mnt_system 2>/dev/null || mount -o rw /system 2>/dev/null || true
mount -o rw /dev/block/by-name/product /mnt_product 2>/dev/null || mount -o rw /product 2>/dev/null || true
mount -o rw /dev/block/by-name/vendor /mnt_vendor 2>/dev/null || mount -o rw /vendor 2>/dev/null || true
mount -o rw /dev/block/by-name/odm /mnt_odm 2>/dev/null || mount -o rw /odm 2>/dev/null || true

CUR_VER=""
for prop in /mnt_system/system/build.prop /mnt_system/build.prop /system/system/build.prop; do
    if [ -f "$prop" ]; then
        CUR_VER="$(grep '^ro.onerom.version=' "$prop" | head -n 1 | cut -d= -f2-)"
        [ -n "$CUR_VER" ] && break
    fi
done

if [ -n "$CUR_VER" ] && [ "$CUR_VER" != "{from_ver}" ]; then
    ui_print "ERROR: Expected base version {from_ver}, found $CUR_VER"
    exit 1
fi

ui_print "Extracting {changed_count} updated file(s)..."
set_progress 0.25
WORK_TMP="/tmp/onerom_delta_$$"
rm -rf "$WORK_TMP"
mkdir -p "$WORK_TMP"
unzip -o "$ZIPFILE" "payload/*" -d "$WORK_TMP" >/dev/null || {{
    ui_print "ERROR: Failed to extract delta payload"
    rm -rf "$WORK_TMP"
    exit 1
}}

set_progress 0.55
for part in system product vendor odm; do
    if [ -d "$WORK_TMP/payload/$part" ]; then
        ui_print "Patching $part..."
        find "$WORK_TMP/payload/$part" -type d -exec chmod 0755 {{}} + 2>/dev/null || true
        find "$WORK_TMP/payload/$part" -type f -exec chmod 0644 {{}} + 2>/dev/null || true
        cp -rf "$WORK_TMP/payload/$part/." "/mnt_$part/" || {{
            ui_print "ERROR: Failed to apply $part delta"
            rm -rf "$WORK_TMP"
            exit 1
        }}
        (cd "$WORK_TMP/payload/$part" && find . -type f) | while read -r rel; do
            target="/mnt_$part/$rel"
            chown root:root "$target" 2>/dev/null || true
            chmod 0644 "$target" 2>/dev/null || true
        done
    fi
done

set_progress 0.80
ui_print "Cleaning removed files..."
{del_lines}
{exec_lines}

rm -rf "$WORK_TMP"
rm -rf /data/dalvik-cache/arm64/*SecSettings* /data/dalvik-cache/arm64/*SystemUI* 2>/dev/null || true
sync

echo "status=success" > /cache/onerom_status.flag
echo "version={to_ver}" >> /cache/onerom_status.flag
echo "delta_from={from_ver}" >> /cache/onerom_status.flag

for m in /mnt_odm /mnt_vendor /mnt_product /mnt_system; do
    umount "$m" 2>/dev/null || true
done

set_progress 1.0
ui_print "OneROM Delta OTA complete: {to_ver}"
exit 0
"""


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--old-zip", type=Path, help="Old full ROM zip")
    ap.add_argument("--old-manifest", type=Path, help="Old snapshot manifest JSON")
    ap.add_argument("--new-zip", type=Path, help="New full ROM zip")
    ap.add_argument("--new-dir", type=Path, help="New work_dir")
    ap.add_argument("--from-version", required=True)
    ap.add_argument("--to-version", required=True)
    ap.add_argument("--device", required=True)
    ap.add_argument("--out-zip", type=Path, required=True)
    ap.add_argument("--save-old-manifest", type=Path)
    ap.add_argument("--save-new-manifest", type=Path)
    ap.add_argument("--parts", default="system,product,vendor,odm")
    args = ap.parse_args()

    parts = tuple(p.strip() for p in args.parts.split(",") if p.strip())
    with tempfile.TemporaryDirectory(prefix="onerom_delta_") as td:
        tmp = Path(td)
        if args.old_manifest and args.old_manifest.is_file():
            old_files = json.loads(args.old_manifest.read_text(encoding="utf-8"))["files"]
        elif args.old_zip:
            print(f"[*] Extracting old zip: {args.old_zip.name}")
            old_root = extract_zip_partition_tree(args.old_zip, tmp / "old", parts)
            old_files = scan_tree(old_root, parts)
            if args.save_old_manifest:
                args.save_old_manifest.parent.mkdir(parents=True, exist_ok=True)
                args.save_old_manifest.write_text(
                    json.dumps({"version": args.from_version, "device": args.device, "files": old_files}, indent=0),
                    encoding="utf-8",
                )
        else:
            sys.exit("Need --old-zip or --old-manifest")

        if args.new_dir and args.new_dir.is_dir():
            new_root = args.new_dir
        elif args.new_zip:
            print(f"[*] Extracting new zip: {args.new_zip.name}")
            new_root = extract_zip_partition_tree(args.new_zip, tmp / "new", parts)
        else:
            sys.exit("Need --new-dir or --new-zip")

        print(f"[*] Scanning new tree ({len(old_files)} old files)...")
        new_files = scan_tree(new_root, parts)
        if args.save_new_manifest:
            args.save_new_manifest.parent.mkdir(parents=True, exist_ok=True)
            args.save_new_manifest.write_text(
                json.dumps({"version": args.to_version, "device": args.device, "files": new_files}, indent=0),
                encoding="utf-8",
            )

        changed = sorted(p for p, meta in new_files.items() if p not in old_files or old_files[p]["sha256"] != meta["sha256"])
        deleted = sorted(p for p in old_files if p not in new_files and not any(p.startswith(sp) for sp in SKIP_PREFIXES))
        changed_bytes = sum(new_files[p]["size"] for p in changed)
        print(f"[+] Diff result: {len(changed)} changed/added ({changed_bytes / (1024*1024):.1f} MB raw), {len(deleted)} deleted")

        unsigned_zip = tmp / "unsigned.zip"
        with zipfile.ZipFile(unsigned_zip, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=6) as z:
            exec_files = [rel for rel in changed if (int(new_files[rel]["mode"], 8) & 0o111) != 0]
            ub = build_update_binary(args.from_version, args.to_version, args.device, deleted, len(changed), exec_files)
            info = zipfile.ZipInfo("META-INF/com/google/android/update-binary")
            info.external_attr = 0o755 << 16
            z.writestr(info, ub.encode("utf-8"))
            z.writestr("META-INF/com/google/android/updater-script", "# dummy\n")
            z.writestr("delta_meta.json", json.dumps({
                "device": args.device,
                "from_version": args.from_version,
                "to_version": args.to_version,
                "changed_count": len(changed),
                "deleted_count": len(deleted),
                "deleted": deleted,
            }, indent=2))
            for rel in changed:
                z.write(new_root / rel, f"payload/{rel}")

        args.out_zip.parent.mkdir(parents=True, exist_ok=True)
        repo_root = Path(__file__).resolve().parents[1]
        signapk = repo_root / "out" / "tools" / "bin" / "signapk"
        cert = repo_root / "security" / "extremerom_platform.x509.pem"
        key = repo_root / "security" / "extremerom_platform.pk8"
        if signapk.is_file() and cert.is_file() and key.is_file():
            subprocess.run([str(signapk), "-w", str(cert), str(key), str(unsigned_zip), str(args.out_zip)], check=True)
        else:
            shutil.move(str(unsigned_zip), str(args.out_zip))

        print(f"[+] Wrote delta zip: {args.out_zip} ({args.out_zip.stat().st_size / (1024*1024):.2f} MB)")
        print(f"[+] SHA-256: {sha256_file(args.out_zip)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
