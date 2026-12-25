#!/usr/bin/env python3
"""Bypass ICD verification in AttestationUtils regardless of dex index."""
from pathlib import Path
import sys

svc_dir = Path(sys.argv[1])
matches = sorted(svc_dir.glob("smali*/com/samsung/android/security/keystore/AttestationUtils.smali"))
if not matches:
    raise FileNotFoundError("AttestationUtils.smali not found")
p = matches[0]
text = p.read_text(encoding="utf-8")
old = "    iget-boolean v0, p1, Lcom/samsung/android/security/keystore/AttestParameterSpec;->mVerifiableIntegrity:Z"
new = "    const/4 v0, 0x1"
if old in text:
    text = text.replace(old, new, 1)
    p.write_text(text, encoding="utf-8")
    print(f"  + Patched ICD verification in {p.relative_to(svc_dir)}")
else:
    print(f"  = Already patched or skipped: {p.relative_to(svc_dir)}")
