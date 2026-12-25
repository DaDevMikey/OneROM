.class Lcom/android/settings/OneROMHelper$UpdaterClickListener;
.super Ljava/lang/Object;
.source "OneROMHelper.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    iput-object p1, p0, Lcom/android/settings/OneROMHelper$UpdaterClickListener;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 5

    iget-object v0, p0, Lcom/android/settings/OneROMHelper$UpdaterClickListener;->val$context:Landroid/content/Context;

    :try_start_launch
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.onerom.updater.SOFTWARE_UPDATE_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v2, 0x10000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_launch
    .catch Ljava/lang/Exception; {:try_start_launch .. :try_end_launch} :catch_launch

    goto :goto_done

    :catch_launch
    move-exception v1

    const-string v1, "OneROM Updates is not installed"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    :goto_done
    const/4 v0, 0x1

    return v0
.end method
