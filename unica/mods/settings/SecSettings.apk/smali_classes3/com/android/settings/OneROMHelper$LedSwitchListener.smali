.class Lcom/android/settings/OneROMHelper$LedSwitchListener;
.super Ljava/lang/Object;
.source "OneROMHelper.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


# instance fields
.field final synthetic val$prop:Ljava/lang/String;

.field final synthetic val$category:Landroidx/preference/PreferenceCategory;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/android/settings/OneROMHelper$LedSwitchListener;->val$prop:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/settings/OneROMHelper$LedSwitchListener;->val$category:Landroidx/preference/PreferenceCategory;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Landroidx/preference/PreferenceCategory;)V
    .registers 3

    iput-object p1, p0, Lcom/android/settings/OneROMHelper$LedSwitchListener;->val$prop:Ljava/lang/String;

    iput-object p2, p0, Lcom/android/settings/OneROMHelper$LedSwitchListener;->val$category:Landroidx/preference/PreferenceCategory;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static updateChildrenVisibility(Landroidx/preference/PreferenceCategory;Z)V
    .registers 7

    if-nez p0, :cond_ok

    return-void

    :cond_ok
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "onerom_led_mode"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "onerom_led_brightness"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "onerom_led_speed"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "onerom_led_r_en"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "onerom_led_g_en"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "onerom_led_b_en"

    aput-object v2, v0, v1

    const/4 v1, 0x0

    array-length v2, v0

    :goto_loop
    if-ge v1, v2, :cond_done

    aget-object v3, v0, v1

    invoke-virtual {p0, v3}, Landroidx/preference/PreferenceGroup;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v3

    if-eqz v3, :cond_next

    invoke-virtual {v3, p1}, Landroidx/preference/Preference;->setVisible(Z)V

    :cond_next
    add-int/lit8 v1, v1, 0x1

    goto :goto_loop

    :cond_done
    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .registers 6

    const/4 v1, 0x0

    instance-of v0, p2, Ljava/lang/Boolean;

    if-eqz v0, :cond_str

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_zero

    const-string v0, "1"

    goto :cond_set

    :cond_zero
    const-string v0, "0"

    goto :cond_set

    :cond_str
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    :cond_set
    iget-object v2, p0, Lcom/android/settings/OneROMHelper$LedSwitchListener;->val$prop:Ljava/lang/String;

    invoke-static {v2, v0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/settings/OneROMHelper$LedSwitchListener;->val$category:Landroidx/preference/PreferenceCategory;

    if-eqz v2, :cond_ret

    invoke-static {v2, v1}, Lcom/android/settings/OneROMHelper$LedSwitchListener;->updateChildrenVisibility(Landroidx/preference/PreferenceCategory;Z)V

    :cond_ret
    const/4 v0, 0x1

    return v0
.end method
