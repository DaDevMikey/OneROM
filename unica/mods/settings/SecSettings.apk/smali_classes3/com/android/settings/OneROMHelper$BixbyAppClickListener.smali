.class Lcom/android/settings/OneROMHelper$BixbyAppClickListener;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mKey:Ljava/lang/String;

.field private final mLabels:[Ljava/lang/String;

.field private final mPackages:[Ljava/lang/String;

.field private final mPref:Landroidx/preference/Preference;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroidx/preference/Preference;[Ljava/lang/String;[Ljava/lang/String;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/settings/OneROMHelper$BixbyAppClickListener;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/android/settings/OneROMHelper$BixbyAppClickListener;->mKey:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/settings/OneROMHelper$BixbyAppClickListener;->mPref:Landroidx/preference/Preference;

    iput-object p4, p0, Lcom/android/settings/OneROMHelper$BixbyAppClickListener;->mLabels:[Ljava/lang/String;

    iput-object p5, p0, Lcom/android/settings/OneROMHelper$BixbyAppClickListener;->mPackages:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    if-ltz p2, :cond_done

    iget-object p1, p0, Lcom/android/settings/OneROMHelper$BixbyAppClickListener;->mPackages:[Ljava/lang/String;

    array-length v0, p1

    if-lt p2, v0, :cond_ok

    return-void

    :cond_ok
    aget-object p1, p1, p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "app:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/android/settings/OneROMHelper$BixbyAppClickListener;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/android/settings/OneROMHelper$BixbyAppClickListener;->mKey:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$System;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Custom app ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/settings/OneROMHelper$BixbyAppClickListener;->mLabels:[Ljava/lang/String;

    aget-object v1, v1, p2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/android/settings/OneROMHelper$BixbyAppClickListener;->mPref:Landroidx/preference/Preference;

    invoke-virtual {v1, v0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/android/settings/OneROMHelper$BixbyAppClickListener;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/settings/OneROMHelper$BixbyAppClickListener;->mKey:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/android/settings/OneROMHelper;->applyBixbyCustomization(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_done
    return-void
.end method
