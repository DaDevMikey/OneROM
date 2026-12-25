.class Lcom/android/settings/OneROMHelper$HardwareClickListener;
.super Ljava/lang/Object;
.source "OneROMHelper.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    iput-object p1, p0, Lcom/android/settings/OneROMHelper$HardwareClickListener;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 4

    iget-object p1, p0, Lcom/android/settings/OneROMHelper$HardwareClickListener;->val$context:Landroid/content/Context;

    const-string v0, "io.mesalabs.unica.settings.hardware.HardwareSettingsFragment"

    const-string v1, "Hardware"

    invoke-static {p1, v0, v1}, Lcom/android/settings/OneROMHelper;->openSubSettings(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method
