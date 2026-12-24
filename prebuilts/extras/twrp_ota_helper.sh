#!/sbin/sh
# OneROM Zeta 9.5 - TWRP OTA progress & status helper
# IMPORTANT: Do NOT invoke `/sbin/twrp set ...` from inside updater-script/update-binary.
# TWRP's ORS command server blocks until the active OpenRecoveryScript finishes, which
# causes a deadlock. Use Edify's native `set_progress(...)` and `ui_print(...)` instead.
#
# Usage from updater-script:
#   . /tmp/twrp_ota_helper.sh
#   ota_update_ui <total_progress_0_100> "<English status text>"
#   ota_write_success_flag "<version>"

ota_update_ui() {
    local total_pct="$1"
    local status_msg="$2"
    # Log status cleanly without blocking TWRP's ORS server
    echo "[OneROM OTA] ${total_pct}% - ${status_msg}" >&2
}

ota_write_success_flag() {
    local version="$1"
    local flag_path="/cache/onerom_status.flag"

    # Ensure /cache is mounted before writing the completion flag
    if ! grep -q ' /cache ' /proc/mounts 2>/dev/null; then
        mount /cache >/dev/null 2>&1 || mount -t ext4 /dev/block/by-name/cache /cache >/dev/null 2>&1 || true
    fi

    # Clean up the temporary OTA-only TWRP theme so future manual recovery boots use stock UI
    rm -f /sdcard/TWRP/theme/ui.zip /data/media/0/TWRP/theme/ui.zip 2>/dev/null || true

    if mkdir -p /cache 2>/dev/null; then
        {
            echo "status=success"
            echo "version=${version}"
            echo "timestamp=$(date +%s 2>/dev/null || echo 0)"
        } > "$flag_path"
        chmod 0644 "$flag_path" 2>/dev/null || true
        sync
    fi

    # Pause briefly so "Rebooting..." stays visible on the OTA screen before reboot
    sleep 3
}
