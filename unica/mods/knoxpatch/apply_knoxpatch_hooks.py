#!/usr/bin/env python3
"""Apply KnoxPatchHooks to framework.jar independent of annotations/dex index."""
from pathlib import Path
import re
import sys

mod_dir = Path(sys.argv[1])
fw_dir = Path(sys.argv[2])

# 1. Extract KnoxPatchHooks.smali verbatim from the patch file into smali_classes6
dst = fw_dir / "smali_classes6/io/mesalabs/unica/KnoxPatchHooks.smali"
if not dst.exists():
    patch_text = (mod_dir / "framework.jar/0001-Introduce-KnoxPatchHooks.patch").read_text(encoding="utf-8")
    marker = "diff --git a/smali_classes6/io/mesalabs/unica/KnoxPatchHooks.smali"
    idx = patch_text.index(marker)
    block = patch_text[idx:]
    lines = []
    in_hunk = False
    for line in block.splitlines():
        if line.startswith("@@ "):
            in_hunk = True
            continue
        if not in_hunk:
            continue
        if line.startswith("+"):
            lines.append(line[1:])
        elif line.startswith(" "):
            lines.append(line[1:])
    dst.parent.mkdir(parents=True, exist_ok=True)
    dst.write_text("\n".join(lines) + "\n", encoding="utf-8")
print(f"  + Installed {dst.relative_to(fw_dir)}")

# 2. Hook SystemProperties.get(String) and get(String, String)
matches = sorted(fw_dir.glob("smali*/android/os/SystemProperties.smali"))
if not matches:
    raise FileNotFoundError("SystemProperties.smali not found")
sp = matches[0]
text = sp.read_text(encoding="utf-8")
if "KnoxPatchHooks;->onSystemPropertiesGet" not in text:
    hook = (
        "    invoke-static {p0}, Lio/mesalabs/unica/KnoxPatchHooks;->onSystemPropertiesGet(Ljava/lang/String;)Ljava/lang/String;\n\n"
        "    move-result-object v0\n\n"
        "    if-eqz v0, :unica_knox_sp\n\n"
        "    return-object v0\n\n"
        "    :unica_knox_sp\n"
    )
    for sig in (
        r"get\(Ljava/lang/String;\)Ljava/lang/String;",
        r"get\(Ljava/lang/String;Ljava/lang/String;\)Ljava/lang/String;",
    ):
        pat = re.compile(
            r"(\.method public static (?:whitelist |blacklist |greylist )?" + sig + r"\n\s*\.locals )(\d+)((?:\n\s*\.annotation\b.*?\n\s*\.end annotation)*)\s*\n",
            re.S,
        )
        def repl(m):
            n = max(1, int(m.group(2)))
            return f"{m.group(1)}{n}{m.group(3)}\n\n{hook}\n"
        text, count = pat.subn(repl, text, count=1)
        if count != 1:
            raise RuntimeError(f"SystemProperties.{sig} not found")
    # Also ensure labels are unique per method
    sp.write_text(text, encoding="utf-8")
print(f"  + Hooked {sp.relative_to(fw_dir)}")
