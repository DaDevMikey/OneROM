#!/usr/bin/env python3
"""Patch SemMdnieManagerService in services.jar so Settings toggles drive DDI mDNIe.

Bridges:
- Settings.System.blue_light_filter / blue_light_filter_opacity -> setNightMode(enabled, level)
- Settings.System.screen_mode_setting -> setScreenMode(mode)
"""
import os
import shutil
import subprocess
import sys
import tempfile
import zipfile
from pathlib import Path


def patch_service_init(smali_path: Path) -> bool:
    src = smali_path.read_text(encoding="utf-8")
    if 'const-string/jumbo v6, "blue_light_filter"\n' in src and "onerom_mdnie_blf_reg" in src:
        return False
    marker = (
        '    const-string/jumbo v6, "blue_light_filter_night_dim"\n\n'
        '    invoke-static {v6}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;\n\n'
        '    move-result-object v6\n\n'
        '    invoke-virtual {v3, v6, v2, v4, v5}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V'
    )
    if marker not in src:
        raise RuntimeError("Could not find blue_light_filter_night_dim observer registration")
    addition = marker + """

    # onerom_mdnie_blf_reg
    const-string/jumbo v6, "blue_light_filter"

    invoke-static {v6}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    invoke-virtual {v3, v6, v2, v4, v5}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    const-string/jumbo v6, "blue_light_filter_opacity"

    invoke-static {v6}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    invoke-virtual {v3, v6, v2, v4, v5}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V"""
    smali_path.write_text(src.replace(marker, addition, 1), encoding="utf-8")
    return True


def patch_settings_observer(smali_path: Path) -> bool:
    src = smali_path.read_text(encoding="utf-8")
    if "onerom_mdnie_bridge" in src:
        return False
    marker = None
    for cand in (
        ".method public final onChange(ZLandroid/net/Uri;)V\n    .registers 19\n",
        ".method public final onChange(ZLandroid/net/Uri;)V\n    .locals 16\n",
    ):
        if cand in src:
            marker = cand
            break
    if marker is None:
        raise RuntimeError("Could not find SettingsObserver.onChange signature")
    bridge = marker + """
    # onerom_mdnie_bridge
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    if-eqz v1, :cond_onerom_mdnie_skip

    invoke-virtual {v1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_onerom_mdnie_skip

    const-string/jumbo v3, "blue_light_filter"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_onerom_blf

    const-string/jumbo v4, "blue_light_filter_opacity"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_onerom_check_sm

    :cond_onerom_blf
    iget-object v4, v0, Lcom/samsung/android/hardware/display/SemMdnieManagerService$SettingsObserver;->resolver:Landroid/content/ContentResolver;

    const/4 v5, 0x0

    const/4 v6, -0x2

    invoke-static {v4, v3, v5, v6}, Landroid/provider/Settings$System;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v3

    const-string/jumbo v7, "blue_light_filter_opacity"

    const/4 v8, 0x5

    invoke-static {v4, v7, v8, v6}, Landroid/provider/Settings$System;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v4

    if-gez v4, :cond_onerom_lvl_min

    move v4, v5

    :cond_onerom_lvl_min
    const/16 v6, 0xa

    if-le v4, v6, :cond_onerom_lvl_max

    move v4, v6

    :cond_onerom_lvl_max
    if-eqz v3, :cond_onerom_blf_off

    const/4 v5, 0x1

    :cond_onerom_blf_off
    iget-object v3, v0, Lcom/samsung/android/hardware/display/SemMdnieManagerService$SettingsObserver;->this$0:Lcom/samsung/android/hardware/display/SemMdnieManagerService;

    invoke-virtual {v3, v5, v4}, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->setNightMode(ZI)Z

    return-void

    :cond_onerom_check_sm
    const-string/jumbo v3, "screen_mode_setting"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_onerom_mdnie_skip

    iget-object v2, v0, Lcom/samsung/android/hardware/display/SemMdnieManagerService$SettingsObserver;->resolver:Landroid/content/ContentResolver;

    const/4 v4, 0x4

    const/4 v5, -0x2

    invoke-static {v2, v3, v4, v5}, Landroid/provider/Settings$System;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v2

    iget-object v3, v0, Lcom/samsung/android/hardware/display/SemMdnieManagerService$SettingsObserver;->this$0:Lcom/samsung/android/hardware/display/SemMdnieManagerService;

    invoke-virtual {v3, v2}, Lcom/samsung/android/hardware/display/SemMdnieManagerService;->setScreenMode(I)Z

    :cond_onerom_mdnie_skip
"""
    smali_path.write_text(src.replace(marker, bridge, 1), encoding="utf-8")
    return True


def main() -> int:
    if len(sys.argv) != 2:
        print(f"Usage: {sys.argv[0]} <services.jar>", file=sys.stderr)
        return 2
    jar_path = Path(sys.argv[1]).resolve()
    if not jar_path.is_file():
        print(f"[-] services.jar not found: {jar_path}", file=sys.stderr)
        return 1

    repo_root = Path(__file__).resolve().parents[4]
    baksmali = repo_root / "out" / "tools" / "bin" / "baksmali"
    smali = repo_root / "out" / "tools" / "bin" / "smali"
    if not baksmali.is_file() or not smali.is_file():
        baksmali = Path(shutil.which("baksmali") or "baksmali")
        smali = Path(shutil.which("smali") or "smali")

    with tempfile.TemporaryDirectory(prefix="mdnie_patch_") as td:
        tmp = Path(td)
        dex_path = tmp / "classes.dex"
        smali_dir = tmp / "smali"
        with zipfile.ZipFile(jar_path, "r") as z:
            dex_path.write_bytes(z.read("classes.dex"))

        subprocess.run([str(baksmali), "d", str(dex_path), "-o", str(smali_dir)], check=True)

        svc_smali = smali_dir / "com/samsung/android/hardware/display/SemMdnieManagerService.smali"
        obs_smali = smali_dir / "com/samsung/android/hardware/display/SemMdnieManagerService$SettingsObserver.smali"
        if not svc_smali.is_file() or not obs_smali.is_file():
            raise RuntimeError("SemMdnieManagerService smali files not found in classes.dex")

        c1 = patch_service_init(svc_smali)
        c2 = patch_settings_observer(obs_smali)
        if not (c1 or c2):
            print("[*] SemMdnieManagerService already patched")
            return 0

        new_dex = tmp / "classes_new.dex"
        res = subprocess.run([str(smali), "a", str(smali_dir), "-o", str(new_dex)])
        if res.returncode != 0 or not new_dex.is_file():
            raise RuntimeError("smali assembly failed for services.jar classes.dex")

        out_jar = tmp / "services_new.jar"
        with zipfile.ZipFile(jar_path, "r") as zin, zipfile.ZipFile(out_jar, "w") as zout:
            for item in zin.infolist():
                if item.filename == "classes.dex":
                    info = zipfile.ZipInfo("classes.dex", date_time=item.date_time)
                    info.compress_type = zipfile.ZIP_STORED
                    info.external_attr = item.external_attr
                    zout.writestr(info, new_dex.read_bytes())
                else:
                    zout.writestr(item, zin.read(item.filename))
        shutil.move(str(out_jar), str(jar_path))
        print(f"[+] Patched SemMdnieManagerService in {jar_path} (init={c1}, observer={c2})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
