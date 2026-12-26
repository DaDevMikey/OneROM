.class Lcom/android/settings/OneROMHelper$PifUpdateClickListener;
.super Ljava/lang/Object;
.source "OneROMHelper.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$pifPref:Landroidx/preference/Preference;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroidx/preference/Preference;)V
    .registers 3

    iput-object p1, p0, Lcom/android/settings/OneROMHelper$PifUpdateClickListener;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/android/settings/OneROMHelper$PifUpdateClickListener;->val$pifPref:Landroidx/preference/Preference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 4

    iget-object v0, p0, Lcom/android/settings/OneROMHelper$PifUpdateClickListener;->val$context:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/settings/OneROMHelper$PifUpdateClickListener;->val$pifPref:Landroidx/preference/Preference;

    invoke-static {v0, v1}, Lio/mesalabs/unica/settings/pif/PIFUtils;->updatePIF(Landroid/content/Context;Landroidx/preference/Preference;)V

    const/4 v0, 0x1

    return v0
.end method
