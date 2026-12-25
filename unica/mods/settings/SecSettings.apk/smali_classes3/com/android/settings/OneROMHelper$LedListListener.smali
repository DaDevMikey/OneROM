.class Lcom/android/settings/OneROMHelper$LedListListener;
.super Ljava/lang/Object;
.source "OneROMHelper.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$title:Ljava/lang/String;

.field final synthetic val$entries:[Ljava/lang/String;

.field final synthetic val$values:[Ljava/lang/String;

.field final synthetic val$prop:Ljava/lang/String;

.field final synthetic val$defaultValue:Ljava/lang/String;

.field private mPref:Landroidx/preference/Preference;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    iput-object p1, p0, Lcom/android/settings/OneROMHelper$LedListListener;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/android/settings/OneROMHelper$LedListListener;->val$title:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/settings/OneROMHelper$LedListListener;->val$entries:[Ljava/lang/String;

    iput-object p4, p0, Lcom/android/settings/OneROMHelper$LedListListener;->val$values:[Ljava/lang/String;

    iput-object p5, p0, Lcom/android/settings/OneROMHelper$LedListListener;->val$prop:Ljava/lang/String;

    iput-object p6, p0, Lcom/android/settings/OneROMHelper$LedListListener;->val$defaultValue:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    if-ltz p2, :cond_dismiss

    iget-object v0, p0, Lcom/android/settings/OneROMHelper$LedListListener;->val$values:[Ljava/lang/String;

    array-length v1, v0

    if-ge p2, v1, :cond_dismiss

    aget-object v0, v0, p2

    iget-object v1, p0, Lcom/android/settings/OneROMHelper$LedListListener;->val$prop:Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/settings/OneROMHelper$LedListListener;->mPref:Landroidx/preference/Preference;

    if-eqz v0, :cond_dismiss

    iget-object v1, p0, Lcom/android/settings/OneROMHelper$LedListListener;->val$entries:[Ljava/lang/String;

    aget-object v1, v1, p2

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    :cond_dismiss
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 7

    iput-object p1, p0, Lcom/android/settings/OneROMHelper$LedListListener;->mPref:Landroidx/preference/Preference;

    iget-object v0, p0, Lcom/android/settings/OneROMHelper$LedListListener;->val$prop:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/settings/OneROMHelper$LedListListener;->val$defaultValue:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/android/settings/OneROMHelper$LedListListener;->val$values:[Ljava/lang/String;

    const/4 v3, 0x0

    array-length v4, v2

    :goto_find
    if-ge v3, v4, :cond_show

    aget-object p1, v2, v3

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_next

    move v1, v3

    goto :cond_show

    :cond_next
    add-int/lit8 v3, v3, 0x1

    goto :goto_find

    :cond_show
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/android/settings/OneROMHelper$LedListListener;->val$context:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lcom/android/settings/OneROMHelper$LedListListener;->val$title:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v2, p0, Lcom/android/settings/OneROMHelper$LedListListener;->val$entries:[Ljava/lang/String;

    invoke-virtual {v0, v2, v1, p0}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    const/4 v0, 0x1

    return v0
.end method
