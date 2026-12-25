#!/system/bin/sh
UID=$(cmd package list packages -U com.monsterrom.updater 2>/dev/null | sed -n "s/.*uid:\([0-9]*\).*/\1/p" | head -n1)
if [ -n "$UID" ]; then
    cmd appops set com.monsterrom.updater WRITE_SETTINGS allow
    if [ -x /data/adb/ksu/bin/ksud ]; then
        printf '{"key":"com.monsterrom.updater","uid":%s,"stored":true,"allow_su":true,"root":{"use_default":true,"uid":0,"gid":0,"groups":[],"capabilities":[],"selinux_domain":"u:r:ksu:s0","namespace":"inherited","flags":["NO_NEW_PRIVS"]}}\n' "$UID" | /data/adb/ksu/bin/ksud profile set -
    fi
fi
