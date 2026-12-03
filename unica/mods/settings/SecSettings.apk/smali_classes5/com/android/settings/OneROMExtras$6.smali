.class Lcom/android/settings/OneROMExtras$6;
.super Ljava/lang/Object;
.source "OneROMExtras.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/settings/OneROMExtras;->onHeadlinePillToggled(Landroid/content/Context;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$val:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 671
    iput-object p1, p0, Lcom/android/settings/OneROMExtras$6;->val$val:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 10

    .line 675
    const/4 p1, 0x2

    const/4 p2, 0x1

    const/4 v0, 0x0

    const/4 v1, 0x3

    :try_start_4
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/String;

    const-string v4, "su"

    aput-object v4, v3, v0

    const-string v4, "-c"

    aput-object v4, v3, p2

    iget-object v4, p0, Lcom/android/settings/OneROMExtras$6;->val$val:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "setprop persist.debug.sysui.headline "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " && kill $(pidof com.android.systemui)"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, p1

    invoke-virtual {v2, v3}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;
    :try_end_32
    .catchall {:try_start_4 .. :try_end_32} :catchall_33

    .line 680
    goto :goto_51

    .line 676
    :catchall_33
    move-exception v2

    .line 678
    :try_start_34
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    const/4 v3, 0x4

    new-array v3, v3, [Ljava/lang/String;

    const-string v4, "cmd"

    aput-object v4, v3, v0

    const-string v0, "activity"

    aput-object v0, v3, p2

    const-string p2, "crash"

    aput-object p2, v3, p1

    const-string p1, "com.android.systemui"

    aput-object p1, v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;
    :try_end_4e
    .catchall {:try_start_34 .. :try_end_4e} :catchall_4f

    goto :goto_50

    .line 679
    :catchall_4f
    move-exception p1

    :goto_50
    nop

    .line 681
    :goto_51
    return-void
.end method
