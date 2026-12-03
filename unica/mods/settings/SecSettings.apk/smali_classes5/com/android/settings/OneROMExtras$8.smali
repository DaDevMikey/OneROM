.class Lcom/android/settings/OneROMExtras$8;
.super Ljava/lang/Object;
.source "OneROMExtras.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/settings/OneROMExtras;->setDiscoMode(Landroid/content/Context;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$appCtx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 769
    iput-object p1, p0, Lcom/android/settings/OneROMExtras$8;->val$appCtx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 14

    .line 772
    const-string v0, "blue"

    const-string v1, "green"

    const-string v2, "red"

    .line 773
    const/4 v3, 0x7

    new-array v3, v3, [I

    fill-array-data v3, :array_8c

    const/4 v4, 0x0

    move v5, v4

    .line 775
    :goto_e
    :try_start_e
    invoke-static {}, Lcom/android/settings/OneROMExtras;->-$$Nest$sfgetsDiscoRunning()Z

    move-result v6

    if-eqz v6, :cond_75

    .line 776
    rem-int/lit8 v6, v5, 0x6

    .line 777
    iget-object v7, p0, Lcom/android/settings/OneROMExtras$8;->val$appCtx:Landroid/content/Context;

    const/4 v8, 0x3

    const/4 v9, 0x1

    if-eqz v6, :cond_21

    if-ne v6, v8, :cond_1f

    goto :goto_21

    :cond_1f
    move v10, v4

    goto :goto_22

    :cond_21
    :goto_21
    move v10, v9

    :goto_22
    invoke-static {v7, v10}, Lcom/android/settings/OneROMExtras;->setTorchEnabled(Landroid/content/Context;Z)V

    .line 778
    iget-object v7, p0, Lcom/android/settings/OneROMExtras$8;->val$appCtx:Landroid/content/Context;

    const/4 v10, 0x4

    if-eqz v6, :cond_31

    if-eq v6, v9, :cond_31

    if-ne v6, v10, :cond_2f

    goto :goto_31

    :cond_2f
    move v11, v4

    goto :goto_32

    :cond_31
    :goto_31
    move v11, v9

    :goto_32
    invoke-static {v7, v2, v11}, Lcom/android/settings/OneROMExtras;->setRearLedEnabled(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 779
    iget-object v7, p0, Lcom/android/settings/OneROMExtras$8;->val$appCtx:Landroid/content/Context;

    const/4 v11, 0x2

    if-eq v6, v9, :cond_42

    if-eq v6, v11, :cond_42

    const/4 v12, 0x5

    if-ne v6, v12, :cond_40

    goto :goto_42

    :cond_40
    move v12, v4

    goto :goto_43

    :cond_42
    :goto_42
    move v12, v9

    :goto_43
    invoke-static {v7, v1, v12}, Lcom/android/settings/OneROMExtras;->setRearLedEnabled(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 780
    iget-object v7, p0, Lcom/android/settings/OneROMExtras$8;->val$appCtx:Landroid/content/Context;

    if-eq v6, v11, :cond_50

    if-eq v6, v8, :cond_50

    if-ne v6, v10, :cond_4f

    goto :goto_50

    :cond_4f
    move v9, v4

    :cond_50
    :goto_50
    invoke-static {v7, v0, v9}, Lcom/android/settings/OneROMExtras;->setRearLedEnabled(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 781
    rem-int/lit8 v6, v5, 0x7

    aget v6, v3, v6

    int-to-long v6, v6

    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5b
    .catch Ljava/lang/InterruptedException; {:try_start_e .. :try_end_5b} :catch_74
    .catchall {:try_start_e .. :try_end_5b} :catchall_5e

    .line 782
    add-int/lit8 v5, v5, 0x1

    .line 783
    goto :goto_e

    .line 786
    :catchall_5e
    move-exception v3

    iget-object v5, p0, Lcom/android/settings/OneROMExtras$8;->val$appCtx:Landroid/content/Context;

    invoke-static {v5, v4}, Lcom/android/settings/OneROMExtras;->setTorchEnabled(Landroid/content/Context;Z)V

    .line 787
    iget-object v5, p0, Lcom/android/settings/OneROMExtras$8;->val$appCtx:Landroid/content/Context;

    invoke-static {v5, v2, v4}, Lcom/android/settings/OneROMExtras;->setRearLedEnabled(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 788
    iget-object v2, p0, Lcom/android/settings/OneROMExtras$8;->val$appCtx:Landroid/content/Context;

    invoke-static {v2, v1, v4}, Lcom/android/settings/OneROMExtras;->setRearLedEnabled(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 789
    iget-object v1, p0, Lcom/android/settings/OneROMExtras$8;->val$appCtx:Landroid/content/Context;

    invoke-static {v1, v0, v4}, Lcom/android/settings/OneROMExtras;->setRearLedEnabled(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 790
    throw v3

    .line 784
    :catch_74
    move-exception v3

    .line 786
    :cond_75
    iget-object v3, p0, Lcom/android/settings/OneROMExtras$8;->val$appCtx:Landroid/content/Context;

    invoke-static {v3, v4}, Lcom/android/settings/OneROMExtras;->setTorchEnabled(Landroid/content/Context;Z)V

    .line 787
    iget-object v3, p0, Lcom/android/settings/OneROMExtras$8;->val$appCtx:Landroid/content/Context;

    invoke-static {v3, v2, v4}, Lcom/android/settings/OneROMExtras;->setRearLedEnabled(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 788
    iget-object v2, p0, Lcom/android/settings/OneROMExtras$8;->val$appCtx:Landroid/content/Context;

    invoke-static {v2, v1, v4}, Lcom/android/settings/OneROMExtras;->setRearLedEnabled(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 789
    iget-object v1, p0, Lcom/android/settings/OneROMExtras$8;->val$appCtx:Landroid/content/Context;

    invoke-static {v1, v0, v4}, Lcom/android/settings/OneROMExtras;->setRearLedEnabled(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 790
    nop

    .line 791
    return-void

    nop

    :array_8c
    .array-data 4
        0x5f
        0x5f
        0xa0
        0x5f
        0x5f
        0x5f
        0xc8
    .end array-data
.end method
