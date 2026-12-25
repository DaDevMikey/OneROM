#!/system/bin/sh

sleep 0.5

rm -rf /data/dalvik-cache/*
rm -rf /data/app/*/*/oat/*/* 
rm -rf /data/system/package_cache/*
rm -rf /data/data/*/app_ads_cache    
rm -rf /data/data/*/*cache
rm -rf /data/data/*/*cache*
rm -rf /data/data/*/cache*
rm -rf /data/data/*/code_cache
rm -rf /data/data/*/code_cache*
rm -rf /data/data/*/*code_cache
rm -rf /data/data/*/*code_cache*
rm -rf /sdcard/Android/data/*/cache*/*
rm -rf /sdcard/Android/data/*/*cache/*
rm -rf /sdcard/Android/data/*/*cache*/*

rm -rf /data/tombstones/*
rm -rf /data/system/dropbox/*
rm -rf /data/log/*

rm -rf /data/media/0/Android/data/com.monsterrom.updater/files/Download/OneROMUpdater/OneROM_*.zip*
rm -rf /sdcard/Android/data/com.monsterrom.updater/files/Download/OneROMUpdater/OneROM_*.zip*

rm -rf /cache/*

rm -rf /tmp/scripts
