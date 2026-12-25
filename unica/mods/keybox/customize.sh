DECODE_APK "system" "system/framework/framework.jar"
KEYBOX_BASE="$APKTOOL_DIR/system/framework/framework.jar"
# Leave headroom in the donor's classes3.dex / classes4.dex for added cross-dex hook references.
if [ -f "$KEYBOX_BASE/smali_classes3/android/os/BaseBundle.smali" ] && [ ! -e "$KEYBOX_BASE/smali_classes8/android/os/BaseBundle.smali" ]; then
    EVAL "mkdir -p \"$KEYBOX_BASE/smali_classes8/android/os\""
    EVAL "mv \"$KEYBOX_BASE/smali_classes3/android/os/BaseBundle.smali\" \"$KEYBOX_BASE/smali_classes8/android/os/BaseBundle.smali\""
fi
for rel in \
    "android/system/keystore2/IKeystoreSecurityLevel\$Stub\$Proxy.smali" \
    "android/system/keystore2/IKeystoreService\$Stub\$Proxy.smali" \
    "android/security/keystore2/AndroidKeyStoreSpi.smali"; do
    if [ -f "$KEYBOX_BASE/smali_classes4/$rel" ] && [ ! -e "$KEYBOX_BASE/smali_classes8/$rel" ]; then
        EVAL "mkdir -p \"$(dirname "$KEYBOX_BASE/smali_classes8/$rel")\""
        EVAL "mv \"$KEYBOX_BASE/smali_classes4/$rel\" \"$KEYBOX_BASE/smali_classes8/$rel\""
    fi
done
if [ ! -f "$KEYBOX_BASE/smali_classes6/io/mesalabs/unica/KeyboxImitationHooks.smali" ]; then
    APPLY_PATCH "system" "system/framework/framework.jar" \
        "$MODPATH/helpers/framework.jar/0001-Introduce-KeyboxImitationHooks.patch"
fi
python3 "$MODPATH/apply_keybox_hooks.py" "$KEYBOX_BASE" || ABORT "Failed to apply Keybox hooks"
APPLY_PATCH "system" "system/framework/framework.jar" \
    "$MODPATH/framework.jar/0003-Keep-Fabric-Escrow-attestation-in-real-keystore.patch"
unset KEYBOX_BASE
