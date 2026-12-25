.class public Lio/mesalabs/unica/settings/hardware/BackLedPreferenceController;
.super Lcom/android/settings/core/BasePreferenceController;
.source "BackLedPreferenceController.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


# static fields
.field private static final SYSFS_ENABLE:Ljava/lang/String; = "/sys/power/hrm_rainbow/enable"


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/BasePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private static keyToProp(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "onerom_led_enable"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :check_mode

    const-string v0, "persist.sys.onerom.led.enable"

    return-object v0

    :check_mode
    const-string v0, "onerom_led_mode"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :check_brightness

    const-string v0, "persist.sys.onerom.led.mode"

    return-object v0

    :check_brightness
    const-string v0, "onerom_led_brightness"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :check_speed

    const-string v0, "persist.sys.onerom.led.brightness"

    return-object v0

    :check_speed
    const-string v0, "onerom_led_speed"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :check_sat

    const-string v0, "persist.sys.onerom.led.period_ms"

    return-object v0

    :check_sat
    const-string v0, "onerom_led_saturation"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :ret_null

    const-string v0, "persist.sys.onerom.led.saturation"

    return-object v0

    :ret_null
    const/4 v0, 0x0

    return-object v0
.end method

.method private static defaultForKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "onerom_led_mode"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :check_b

    const-string v0, "0"

    return-object v0

    :check_b
    const-string v0, "onerom_led_brightness"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :check_s

    const-string v0, "96"

    return-object v0

    :check_s
    const-string v0, "onerom_led_speed"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :check_sat

    const-string v0, "10"

    return-object v0

    :check_sat
    const-string v0, "onerom_led_saturation"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :def_zero

    const-string v0, "255"

    return-object v0

    :def_zero
    const-string v0, "0"

    return-object v0
.end method


# virtual methods
.method public getAvailabilityStatus()I
    .locals 2

    new-instance v0, Ljava/io/File;

    const-string v1, "/sys/power/hrm_rainbow/enable"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :unsupported

    const/4 v0, 0x0

    return v0

    :unsupported
    const/4 v0, 0x3

    return v0
.end method

.method public updateState(Landroidx/preference/Preference;)V
    .locals 4

    invoke-super {p0, p1}, Lcom/android/settings/core/BasePreferenceController;->updateState(Landroidx/preference/Preference;)V

    iget-object v0, p0, Lcom/android/settings/core/BasePreferenceController;->mPreferenceKey:Ljava/lang/String;

    invoke-static {v0}, Lio/mesalabs/unica/settings/hardware/BackLedPreferenceController;->keyToProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :has_prop

    return-void

    :has_prop
    invoke-static {v0}, Lio/mesalabs/unica/settings/hardware/BackLedPreferenceController;->defaultForKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    instance-of v0, p1, Landroidx/preference/TwoStatePreference;

    if-eqz v0, :check_list

    check-cast p1, Landroidx/preference/TwoStatePreference;

    const-string v0, "1"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {p1, v0}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    return-void

    :check_list
    instance-of v0, p1, Landroidx/preference/ListPreference;

    if-eqz v0, :done

    check-cast p1, Landroidx/preference/ListPreference;

    invoke-virtual {p1, v3}, Landroidx/preference/ListPreference;->setValue(Ljava/lang/String;)V

    :done
    return-void
.end method

.method public onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 2

    iget-object v0, p0, Lcom/android/settings/core/BasePreferenceController;->mPreferenceKey:Ljava/lang/String;

    invoke-static {v0}, Lio/mesalabs/unica/settings/hardware/BackLedPreferenceController;->keyToProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :has_prop

    const/4 v0, 0x0

    return v0

    :has_prop
    instance-of v1, p2, Ljava/lang/Boolean;

    if-eqz v1, :as_string

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :val_zero

    const-string v1, "1"

    goto :set_prop

    :val_zero
    const-string v1, "0"

    goto :set_prop

    :as_string
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :set_prop
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0
.end method
