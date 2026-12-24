#!/sbin/sh
# OneROM Zeta 9.5 - Safe TWRP recovery splash patcher
# Replaces /twres/splash.xml and /twres/images/splashlogo.png with the OneROM
# "Entering recovery..." splash screen while preserving kernel, dtbo, and TWRP.
# Non-fatal: exits 0 cleanly if recovery is not TWRP or already patched.

WORK=/tmp/onerom_splash_patch
ASSETS=/tmp/twrp_splash

[ -x "$ASSETS/magiskboot" ] || exit 0
[ -f "$ASSETS/splash.xml" ] || exit 0
[ -f "$ASSETS/splashlogo.png" ] || exit 0

REC_DEV=""
for p in /dev/block/by-name/recovery /dev/block/bootdevice/by-name/recovery /dev/block/platform/*/by-name/recovery; do
    if [ -e "$p" ]; then
        REC_DEV="$p"
        break
    fi
done
[ -n "$REC_DEV" ] || exit 0

rm -rf "$WORK"
mkdir -p "$WORK"
cd "$WORK" || exit 0

if ! dd if="$REC_DEV" of="$WORK/recovery.img" bs=4M 2>/dev/null || [ ! -s "$WORK/recovery.img" ]; then
    rm -rf "$WORK"
    exit 0
fi

PART_SIZE=$(blockdev --getsize64 "$REC_DEV" 2>/dev/null || echo 0)

if ! "$ASSETS/magiskboot" unpack -h "$WORK/recovery.img" >/dev/null 2>&1 || [ ! -f "$WORK/ramdisk.cpio" ]; then
    rm -rf "$WORK"
    exit 0
fi

if ! "$ASSETS/magiskboot" cpio "$WORK/ramdisk.cpio" "exists twres/splash.xml" >/dev/null 2>&1; then
    rm -rf "$WORK"
    exit 0
fi

"$ASSETS/magiskboot" cpio "$WORK/ramdisk.cpio" \
    "add 0644 twres/splash.xml $ASSETS/splash.xml" \
    "add 0644 twres/images/splashlogo.png $ASSETS/splashlogo.png" >/dev/null 2>&1 || {
    rm -rf "$WORK"
    exit 0
}

if ! "$ASSETS/magiskboot" repack "$WORK/recovery.img" "$WORK/recovery_patched.img" >/dev/null 2>&1 || [ ! -s "$WORK/recovery_patched.img" ]; then
    rm -rf "$WORK"
    exit 0
fi

NEW_SIZE=$(wc -c < "$WORK/recovery_patched.img" 2>/dev/null || echo 0)
if [ "$PART_SIZE" -gt 0 ] && [ "$NEW_SIZE" -gt "$PART_SIZE" ]; then
    rm -rf "$WORK"
    exit 0
fi

dd if="$WORK/recovery_patched.img" of="$REC_DEV" bs=4M conv=fsync 2>/dev/null || true
sync
rm -rf "$WORK"
exit 0
