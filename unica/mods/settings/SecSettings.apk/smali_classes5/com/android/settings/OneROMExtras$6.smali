.class Lcom/android/settings/OneROMExtras$6;
.super Ljava/lang/Object;
.source "OneROMExtras.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/settings/OneROMExtras;->showSystemUiRestartDialog(Landroid/content/Context;)V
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

    .line 669
    iput-object p1, p0, Lcom/android/settings/OneROMExtras$6;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 673
    const/4 p1, 0x0

    :try_start_1
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p2

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "cmd"

    aput-object v1, v0, p1

    const-string v1, "activity"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "crash"

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "com.android.systemui"

    const/4 v2, 0x3

    aput-object v1, v0, v2

    invoke-virtual {p2, v0}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;
    :try_end_1e
    .catchall {:try_start_1 .. :try_end_1e} :catchall_1f

    .line 676
    goto :goto_2b

    .line 674
    :catchall_1f
    move-exception p2

    .line 675
    iget-object p2, p0, Lcom/android/settings/OneROMExtras$6;->val$ctx:Landroid/content/Context;

    const-string v0, "Failed to restart System UI"

    invoke-static {p2, v0, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 677
    :goto_2b
    return-void
.end method
