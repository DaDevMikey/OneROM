#!/system/bin/sh
# Wait briefly for PackageManager on first boot after a clean flash
i=0
UID=""
while [ "$i" -lt 30 ]; do
    UID=$(cmd package list packages -U com.monsterrom.updater 2>/dev/null | sed -n "s/.*uid:\([0-9]*\).*/\1/p" | head -n1)
    [ -n "$UID" ] && break
    sleep 1
    i=$((i + 1))
done
if [ -n "$UID" ]; then
    cmd appops set com.monsterrom.updater WRITE_SETTINGS allow
    cmd appops set com.monsterrom.updater REQUEST_INSTALL_PACKAGES allow
    KSUD=""
    if [ -x /data/adb/ksu/bin/ksud ]; then
        KSUD="/data/adb/ksu/bin/ksud"
    elif [ -x /system/etc/onerom-ksud ]; then
        KSUD="/system/etc/onerom-ksud"
    fi
    if [ -n "$KSUD" ]; then
        mkdir -p /data/adb/ksu/bin
        printf '{"key":"com.monsterrom.updater","uid":%s,"stored":true,"allow_su":true,"root":{"use_default":true,"uid":0,"gid":0,"groups":[],"capabilities":[],"selinux_domain":"u:r:ksu:s0","namespace":"inherited","flags":["NO_NEW_PRIVS"]}}\n' "$UID" | "$KSUD" profile set -
    fi
fi
