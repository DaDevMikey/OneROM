# shellcheck disable=SC2034
SKIPUNZIP=1

# Install OneROMUpdater (no launcher icon; launched from FotaAgent / OneROM Settings)
ADD_TO_WORK_DIR "$MODPATH" "system" "." 0 0 755 "u:object_r:system_file:s0"
SET_METADATA "system" "system/priv-app/OneROMUpdater/OneROMUpdater.apk" 0 0 644 "u:object_r:system_file:s0"
SET_METADATA "system" "system/etc/permissions/privapp-permissions-com.monsterrom.updater.xml" 0 0 644 "u:object_r:system_file:s0"
SET_METADATA "system" "system/etc/sysconfig/preinstalled-packages-com.monsterrom.updater.xml" 0 0 644 "u:object_r:system_file:s0"

# Allowlist com.monsterrom.updater in Samsung's One UI 9.5 allowed-system-preload-apps.xml
# Without this, PackageManager rejects /system/priv-app/OneROMUpdater/OneROMUpdater.apk at boot.
ALLOW_PRELOAD_XML="$WORK_DIR/system/system/etc/sysconfig/allowed-system-preload-apps.xml"
if [ -f "$ALLOW_PRELOAD_XML" ] && ! grep -q 'package="com.monsterrom.updater"' "$ALLOW_PRELOAD_XML"; then
    sed -i 's|</config>|    <allowed-system-preload package="com.monsterrom.updater"/>\n</config>|' "$ALLOW_PRELOAD_XML"
fi

# Set ro.unica.* properties used by OneROMUpdater for device/version/timestamp checks
SET_PROP "system" "ro.unica.device" "$TARGET_CODENAME"
SET_PROP "system" "ro.unica.version" "$ROM_VERSION"
SET_PROP "system" "ro.unica.timestamp" "$ROM_BUILD_TIMESTAMP"
SET_PROP "system" "ro.unica.codename" "${ROM_CODENAME:-Zeta}"

# Note: intentionally keep stock FotaAgent / One UI 9.5 Software update screen visible;
# patch_fota.py hooks its button dialog to launch com.onerom.updater.SOFTWARE_UPDATE_SETTINGS.
