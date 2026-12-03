.class Lcom/android/settings/OneROMExtras$7;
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

    .line 694
    iput-object p1, p0, Lcom/android/settings/OneROMExtras$7;->val$appCtx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    .line 697
    iget-object v0, p0, Lcom/android/settings/OneROMExtras$7;->val$appCtx:Landroid/content/Context;

    const-string v1, "camera"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CameraManager;

    .line 698
    iget-object v1, p0, Lcom/android/settings/OneROMExtras$7;->val$appCtx:Landroid/content/Context;

    const-string v2, "sensor"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/SensorManager;

    .line 699
    if-eqz v1, :cond_1d

    const/16 v2, 0x15

    invoke-virtual {v1, v2}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v2

    goto :goto_1e

    :cond_1d
    const/4 v2, 0x0

    .line 700
    :goto_1e
    new-instance v3, Lcom/android/settings/OneROMExtras$7$1;

    invoke-direct {v3, p0}, Lcom/android/settings/OneROMExtras$7$1;-><init>(Lcom/android/settings/OneROMExtras$7;)V

    .line 704
    nop

    .line 706
    const/4 v4, 0x0

    const-string v5, "0"

    if-eqz v0, :cond_35

    .line 707
    :try_start_29
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    if-lez v7, :cond_35

    aget-object v5, v6, v4
    :try_end_32
    .catchall {:try_start_29 .. :try_end_32} :catchall_34

    .line 708
    nop

    .line 709
    goto :goto_35

    .line 712
    :catchall_34
    move-exception v6

    :cond_35
    :goto_35
    nop

    .line 714
    nop

    .line 715
    const/4 v6, 0x7

    new-array v6, v6, [I

    fill-array-data v6, :array_a2

    move v7, v4

    .line 717
    :goto_3e
    :try_start_3e
    invoke-static {}, Lcom/android/settings/OneROMExtras;->-$$Nest$sfgetsDiscoRunning()Z

    move-result v8

    if-eqz v8, :cond_75

    .line 718
    rem-int/lit8 v8, v7, 0x2

    const/4 v9, 0x1

    if-nez v8, :cond_4b

    move v8, v9

    goto :goto_4c

    :cond_4b
    move v8, v4

    .line 719
    :goto_4c
    rem-int/lit8 v10, v7, 0x3
    :try_end_4e
    .catch Ljava/lang/InterruptedException; {:try_start_3e .. :try_end_4e} :catch_94
    .catchall {:try_start_3e .. :try_end_4e} :catchall_84

    if-eqz v10, :cond_51

    goto :goto_52

    :cond_51
    move v9, v4

    .line 721
    :goto_52
    if-eqz v0, :cond_59

    :try_start_54
    invoke-virtual {v0, v5, v8}, Landroid/hardware/camera2/CameraManager;->setTorchMode(Ljava/lang/String;Z)V
    :try_end_57
    .catchall {:try_start_54 .. :try_end_57} :catchall_58

    goto :goto_59

    .line 722
    :catchall_58
    move-exception v8

    :cond_59
    :goto_59
    nop

    .line 724
    if-eqz v1, :cond_69

    if-eqz v2, :cond_69

    .line 725
    if-eqz v9, :cond_64

    :try_start_60
    invoke-virtual {v1, v3, v2, v4}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    goto :goto_69

    .line 726
    :cond_64
    invoke-virtual {v1, v3}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V
    :try_end_67
    .catchall {:try_start_60 .. :try_end_67} :catchall_68

    goto :goto_69

    .line 728
    :catchall_68
    move-exception v8

    :cond_69
    :goto_69
    nop

    .line 729
    :try_start_6a
    rem-int/lit8 v8, v7, 0x7

    aget v8, v6, v8

    int-to-long v8, v8

    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V
    :try_end_72
    .catch Ljava/lang/InterruptedException; {:try_start_6a .. :try_end_72} :catch_94
    .catchall {:try_start_6a .. :try_end_72} :catchall_84

    .line 730
    add-int/lit8 v7, v7, 0x1

    .line 731
    goto :goto_3e

    .line 734
    :cond_75
    if-eqz v0, :cond_7c

    :try_start_77
    invoke-virtual {v0, v5, v4}, Landroid/hardware/camera2/CameraManager;->setTorchMode(Ljava/lang/String;Z)V
    :try_end_7a
    .catchall {:try_start_77 .. :try_end_7a} :catchall_7b

    goto :goto_7c

    :catchall_7b
    move-exception v0

    .line 735
    :cond_7c
    :goto_7c
    if-eqz v1, :cond_a1

    :try_start_7e
    invoke-virtual {v1, v3}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V
    :try_end_81
    .catchall {:try_start_7e .. :try_end_81} :catchall_82

    goto :goto_a1

    :catchall_82
    move-exception v0

    .line 736
    goto :goto_a1

    .line 734
    :catchall_84
    move-exception v2

    if-eqz v0, :cond_8c

    :try_start_87
    invoke-virtual {v0, v5, v4}, Landroid/hardware/camera2/CameraManager;->setTorchMode(Ljava/lang/String;Z)V
    :try_end_8a
    .catchall {:try_start_87 .. :try_end_8a} :catchall_8b

    goto :goto_8c

    :catchall_8b
    move-exception v0

    .line 735
    :cond_8c
    :goto_8c
    if-eqz v1, :cond_93

    :try_start_8e
    invoke-virtual {v1, v3}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V
    :try_end_91
    .catchall {:try_start_8e .. :try_end_91} :catchall_92

    goto :goto_93

    :catchall_92
    move-exception v0

    .line 736
    :cond_93
    :goto_93
    throw v2

    .line 732
    :catch_94
    move-exception v2

    .line 734
    if-eqz v0, :cond_9c

    :try_start_97
    invoke-virtual {v0, v5, v4}, Landroid/hardware/camera2/CameraManager;->setTorchMode(Ljava/lang/String;Z)V
    :try_end_9a
    .catchall {:try_start_97 .. :try_end_9a} :catchall_9b

    goto :goto_9c

    :catchall_9b
    move-exception v0

    .line 735
    :cond_9c
    :goto_9c
    if-eqz v1, :cond_a1

    :try_start_9e
    invoke-virtual {v1, v3}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V
    :try_end_a1
    .catchall {:try_start_9e .. :try_end_a1} :catchall_82

    .line 737
    :cond_a1
    :goto_a1
    return-void

    :array_a2
    .array-data 4
        0x5a
        0x5a
        0xb4
        0x5a
        0x5a
        0x5a
        0xdc
    .end array-data
.end method
