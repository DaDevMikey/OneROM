#!/usr/bin/env python3
"""Connect PlayIntegrityHooks to AndroidKeyStoreSpi and allow Android 17 Build field spoofing."""
from pathlib import Path
import re
import sys

fw_dir = Path(sys.argv[1])

# 1. Connect PlayIntegrityHooks in AndroidKeyStoreSpi.engineGetCertificateChain
matches = sorted(fw_dir.glob("smali*/android/security/keystore2/AndroidKeyStoreSpi.smali"))
if not matches:
    raise FileNotFoundError("AndroidKeyStoreSpi.smali not found")
p = matches[0]
text = p.read_text(encoding="utf-8")
marker = "PlayIntegrityHooks;->onEngineGetCertificateChain()V"
if marker not in text:
    pat = re.compile(
        r"(\.method public (?:whitelist test-api )?engineGetCertificateChain\(Ljava/lang/String;\)\[Ljava/security/cert/Certificate;\n\s*\.locals \d+\n)"
    )
    new_text, n = pat.subn(
        r"\1\n    invoke-static {}, Lio/mesalabs/unica/PlayIntegrityHooks;->onEngineGetCertificateChain()V\n",
        text,
        count=1,
    )
    if n != 1:
        raise RuntimeError("engineGetCertificateChain not found")
    p.write_text(new_text, encoding="utf-8")
print(f"  + Connected PlayIntegrityHooks in {p.relative_to(fw_dir)}")

# 2. Android 17 ART blocks Field.set() on public static final Build/Build$VERSION fields.
#    Remove `final` only from the fields PlayIntegrityHooks updates in gms.unstable.
build_fields = ("BRAND", "DEVICE", "FINGERPRINT", "ID", "MANUFACTURER", "MODEL", "PRODUCT")
ver_fields = ("RELEASE", "INCREMENTAL", "SECURITY_PATCH", "DEVICE_INITIAL_SDK_INT")

for rel, fields in (
    ("android/os/Build.smali", build_fields),
    ("android/os/Build$VERSION.smali", ver_fields),
):
    bm = sorted(fw_dir.glob(f"smali*/{rel}"))
    if not bm:
        continue
    bp = bm[0]
    bt = bp.read_text(encoding="utf-8")
    changed = 0
    for f in fields:
        bt, n = re.subn(
            rf"^(\.field public static )final ({re.escape(f)}:(?:Ljava/lang/String;|I))",
            r"\1\2",
            bt,
            flags=re.M,
        )
        changed += n
    if changed:
        bp.write_text(bt, encoding="utf-8")
    print(f"  + Unfinalized {changed} spoofed fields in {bp.relative_to(fw_dir)}")
