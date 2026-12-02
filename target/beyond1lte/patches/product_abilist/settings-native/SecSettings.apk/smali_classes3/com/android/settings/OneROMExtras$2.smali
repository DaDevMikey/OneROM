.class Lcom/android/settings/OneROMExtras$2;
.super Ljava/lang/Object;
.source "OneROMExtras.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/settings/OneROMExtras;->showCreditsDialog(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 126
    iput-object p1, p0, Lcom/android/settings/OneROMExtras$2;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 129
    iget-object p1, p0, Lcom/android/settings/OneROMExtras$2;->val$ctx:Landroid/content/Context;

    const-string p2, "https://github.com/DaDevMikey/OneROM"

    invoke-static {p1, p2}, Lcom/android/settings/OneROMExtras;->-$$Nest$smopenUrl(Landroid/content/Context;Ljava/lang/String;)V

    .line 130
    return-void
.end method
