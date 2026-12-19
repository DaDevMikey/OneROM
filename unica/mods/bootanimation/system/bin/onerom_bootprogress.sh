#!/system/bin/sh
LOG=/data/local/tmp/onerom_boot_stage.log
rm -f "$LOG"
echo "[boot] Starting kernel & HAL services..." >> "$LOG"
while [ "$(getprop sys.boot_completed)" != "1" ]; do
    if [ -n "$(pidof system_server)" ] && ! grep -q "system server" "$LOG" 2>/dev/null; then
        echo "[boot] Starting system server..." >> "$LOG"
    fi
    if [ "$(getprop dev.bootcomplete)" = "1" ] && ! grep -q "lockscreen" "$LOG" 2>/dev/null; then
        echo "[boot] Initializing lockscreen..." >> "$LOG"
    fi
    sleep 1
done
echo "[boot] Boot completed." >> "$LOG"
chmod 0644 "$LOG" 2>/dev/null || true
