MODEL=$(echo -n "$TARGET_FIRMWARE" | cut -d "/" -f 1)
REGION=$(echo -n "$TARGET_FIRMWARE" | cut -d "/" -f 2)

LOG_STEP_IN "- Configuring product features for One UI 9.5"

# Ultrasonic fingerprint features
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_BIOAUTH_CONFIG_FINGERPRINT_FEATURES" "ultrasonic_display_phone"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_LCD_CONFIG_LOCAL_HBM" "0"

# Resolution
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_COMMON_CONFIG_DYN_RESOLUTION_CONTROL" "WQHD,FHD,HD"

# Privacy Display (S26 Ultra hardware feature unsupported on S10)
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_LCD_CONFIG_PRIVACY_DISPLAY" --delete

# Refresh rate & HFR (lock strictly to 60Hz for S10 display - removes Motion Smoothness toggle)
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_LCD_CONFIG_HFR_MODE" "0"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_LCD_CONFIG_HFR_REFRESH_RATE" "60"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_LCD_CONFIG_HFR_DEFAULT_REFRESH_RATE" "60"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_LCD_CONFIG_HFR_SUPPORTED_REFRESH_RATE" "60"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_LCD_CONFIG_HFR_SUPPORTED_REFRESH_RATE_NS" "60"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_LCD_CONFIG_SUB_HFR_MODE" "0"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_LCD_CONFIG_AOD_REFRESH_RATE" "1"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_FRAMEWORK_CONFIG_AOD_ITEM" "activeclock=6,aodversion=7"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_LCD_CONFIG_REDDISH_COMPENSATION" "0"

# Auto brightness type (S10 uses type 3)
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_LCD_CONFIG_AUTO_BRIGHTNESS_TYPE" "3"

# Wi-Fi Hotspot (S10 single-band 2.4/5GHz, no 6GHz or DualAP)
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_WIFI_CONFIG_SUPPORT_HOTSPOT_6G" "FALSE"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_WIFI_CONFIG_SUPPORT_HOTSPOT_DUALAP" "FALSE"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_WIFI_CONFIG_SUPPORT_HOTSPOT_WIFI6" "FALSE"

# Patch semwifi-service.jar so DualAP (2.4+5GHz -> band 3 fallback) and 6GHz are disabled
if [[ -f "$WORK_DIR/system/system/framework/semwifi-service.jar" ]]; then
    LOG_STEP_IN "- Patching semwifi-service.jar for single-band Hotspot"
    SW_TMP="$(mktemp -d)"
    unzip -q -o "$WORK_DIR/system/system/framework/semwifi-service.jar" "classes*.dex" -d "$SW_TMP"
    for DEX_FILE in "$SW_TMP"/classes*.dex; do
        [[ -f "$DEX_FILE" ]] || continue
        DEX_NAME="$(basename "$DEX_FILE")"
        SMALI_DIR="$SW_TMP/smali_${DEX_NAME}"
        baksmali d "$DEX_FILE" -o "$SMALI_DIR" || continue
        MODIFIED=$(python3 - "$SMALI_DIR" <<'SW_EOF'
import glob, os, re, sys
root = sys.argv[1]
changed = 0
for path in glob.glob(os.path.join(root, "**", "SemSoftApConfiguration.smali"), recursive=True):
    with open(path, "r", encoding="utf-8") as f:
        s = f.read()
    orig = s
    s = re.sub(
        r"(\.method public isWifiApEnabledWithDualBand\(\)Z).*?(\.end method)",
        r"\1\n    .locals 1\n\n    const/4 v0, 0x0\n\n    return v0\n\2",
        s,
        flags=re.DOTALL,
    )
    target = "invoke-virtual {v11, v0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setChannels(Landroid/util/SparseIntArray;)Landroid/net/wifi/SoftApConfiguration$Builder;"
    repl = (
        "invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I\n"
        "    move-result v9\n"
        "    const/4 v10, 0x1\n"
        "    if-le v9, v10, :cond_sc_keep\n"
        "    const/4 v9, 0x0\n"
        "    invoke-virtual {v0, v9}, Landroid/util/SparseIntArray;->keyAt(I)I\n"
        "    move-result v10\n"
        "    invoke-virtual {v0, v9}, Landroid/util/SparseIntArray;->valueAt(I)I\n"
        "    move-result v9\n"
        "    new-instance v0, Landroid/util/SparseIntArray;\n"
        "    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V\n"
        "    invoke-virtual {v0, v10, v9}, Landroid/util/SparseIntArray;->put(II)V\n"
        "    :cond_sc_keep\n"
        "    invoke-virtual {v11, v0}, Landroid/net/wifi/SoftApConfiguration$Builder;->setChannels(Landroid/util/SparseIntArray;)Landroid/net/wifi/SoftApConfiguration$Builder;"
    )
    if target in s:
        s = s.replace(target, repl, 1)
    if s != orig:
        with open(path, "w", encoding="utf-8") as f:
            f.write(s)
        changed += 1
for path in glob.glob(os.path.join(root, "**", "SemFrameworkFacade.smali"), recursive=True):
    with open(path, "r", encoding="utf-8") as f:
        s = f.read()
    orig = s
    s = re.sub(r"(\.method public isSupportMobileAp6G\(\)Z\s+\.(?:locals|registers) \d+\s+)const/4 [pv]\d+, 0x1", r"\1const/4 v0, 0x0", s)
    s = re.sub(r"(\.method public isSupported6Ghz\(\)Z\s+\.(?:locals|registers) \d+\s+)const/4 [pv]\d+, 0x1", r"\1const/4 v0, 0x0", s)
    if s != orig:
        with open(path, "w", encoding="utf-8") as f:
            f.write(s)
        changed += 1
print(changed)
SW_EOF
)
        if [[ "${MODIFIED:-0}" -gt 0 ]]; then
            smali a "$SMALI_DIR" -o "$DEX_FILE" || ABORT "Failed to assemble $DEX_NAME in semwifi-service.jar"
            (cd "$SW_TMP" && zip -q -0 "$WORK_DIR/system/system/framework/semwifi-service.jar" "$DEX_NAME") || ABORT "Failed to update $DEX_NAME in semwifi-service.jar"
        fi
    done
    rm -rf "$SW_TMP"
    LOG_STEP_OUT
fi

# Audio features
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_AUDIO_SUPPORT_ACH_RINGTONE" "TRUE"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_AUDIO_SUPPORT_VIRTUAL_VIBRATION" "FALSE"

# Display and Keys
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_LCD_SUPPORT_WIDE_COLOR_GAMUT" "TRUE"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_LCD_SUPPORT_OUTDOOR_MODE" "1"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_SETTINGS_SUPPORT_FUNCTION_KEY_MENU" "TRUE"

# Camera & Security
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_CAMERA_SUPPORT_SHUTTER_SOUND_MENU" "TRUE"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_MMFW_SUPPORT_PHOTOHDR" "TRUE"

# Cutout configuration
if [[ "$TARGET_CODENAME" == "beyond1lte" ]]; then
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_LOCKSCREEN_CONFIG_PUNCHHOLE_VI" \
        "face,pos:0.8991:0.0304,size:0.113:0.0597,type:b1"
elif [[ "$TARGET_CODENAME" == "beyond2lte" ]]; then
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_LOCKSCREEN_CONFIG_PUNCHHOLE_VI" \
        "face,pos:0.862:0.0286,size:0.2084:0.0571,type:b2"
fi

LOG_STEP_OUT
