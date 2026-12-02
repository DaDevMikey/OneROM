#!/usr/bin/env python3
import hashlib
import sys
from pathlib import Path


ORIGINAL_SHA256 = "96ef860b022c4971548cd025411865dc41cf313df3da645ede92a20e82f83541"
PATCHED_SHA256 = "81573cac5ffd46432a3b17d7358c2bca7c25f01572eee1dfd0528068c2ab2cf0"
PATCHES = (
    (0x1A5EE0, bytes.fromhex("1fb500f1"), bytes.fromhex("1fb900f1")),
    (0x1A5FFC, bytes.fromhex("08050091"), bytes.fromhex("08090091")),
    (0x1A6008, bytes.fromhex("080500d1"), bytes.fromhex("080900d1")),
)


def patch(path):
    data = bytearray(path.read_bytes())
    digest = hashlib.sha256(data).hexdigest()
    if digest == PATCHED_SHA256:
        return
    if digest != ORIGINAL_SHA256:
        raise ValueError(f"Unexpected libgui.so SHA-256: {digest}")

    # The HIDL 1.0 adapter must skip the second boolean added to the flattened
    # QueueBufferInput before reading the fence and surface damage.
    for offset, old, new in PATCHES:
        if data[offset:offset + len(old)] != old:
            raise ValueError(f"Unexpected instruction at {offset:#x}")
        data[offset:offset + len(old)] = new

    if hashlib.sha256(data).hexdigest() != PATCHED_SHA256:
        raise ValueError("Unexpected patched libgui.so SHA-256")
    path.write_bytes(data)


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit(f"Usage: {sys.argv[0]} <libgui.so>")
    patch(Path(sys.argv[1]))
