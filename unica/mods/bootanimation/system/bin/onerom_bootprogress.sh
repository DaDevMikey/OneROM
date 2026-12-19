#!/system/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
LOG=/data/local/tmp/onerom_boot_stage.log

# Bind-mount the selected 1080p bootanimation overlay BEFORE BootAnimation loads
if ! grep -q "bootsamsungloop.webp" /proc/mounts 2>/dev/null; then
    if [ "$(getprop persist.sys.onerom.boot_log_box)" = "1" ]; then
        /system/bin/mount -o bind /system/media/bootsamsungloop_logbox.webp /system/media/bootsamsungloop.webp 2>/dev/null || true
    elif [ "$(getprop persist.sys.onerom.boot_progress)" = "1" ]; then
        /system/bin/mount -o bind /system/media/bootsamsungloop_progress.webp /system/media/bootsamsungloop.webp 2>/dev/null || true
    fi
fi

# Record real live boot milestones
rm -f "$LOG" 2>/dev/null || true
echo "[boot] Starting kernel & HAL services..." >> "$LOG" 2>/dev/null || true
while [ "$(getprop sys.boot_completed)" != "1" ]; do
    if [ -n "$(pidof system_server)" ] && ! grep -q "system server" "$LOG" 2>/dev/null; then
        echo "[boot] Starting system server..." >> "$LOG" 2>/dev/null || true
    fi
    if [ "$(getprop dev.bootcomplete)" = "1" ] && ! grep -q "lockscreen" "$LOG" 2>/dev/null; then
        echo "[boot] Initializing lockscreen..." >> "$LOG" 2>/dev/null || true
    fi
    sleep 1
done
echo "[boot] Boot completed." >> "$LOG" 2>/dev/null || true
chmod 0644 "$LOG" 2>/dev/null || true
