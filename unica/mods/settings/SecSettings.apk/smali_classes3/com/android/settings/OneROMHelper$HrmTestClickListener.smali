.class Lcom/android/settings/OneROMHelper$HrmTestClickListener;
.super Ljava/lang/Object;
.source "OneROMHelper.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;
.implements Landroid/hardware/SensorEventListener;
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field private mDialog:Landroid/app/AlertDialog;

.field private mSensorManager:Landroid/hardware/SensorManager;

.field private mEma:F

.field private mPrevAbove:Z

.field private mLastBeatMs:J

.field private mBpm:I

.field private mDirectBpm:I

.field private mSensorName:Ljava/lang/String;

.field private mDeviceId:Ljava/lang/String;

.field private mHasLiveEvent:Z

.field private mLastUiMs:J


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    iput-object p1, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static readNode(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    :try_start_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/FileReader;

    invoke-direct {v1, p0}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_b} :catch_err

    :try_start_1
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_f} :catch_close

    :try_start_2
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_12} :catch_ok

    :catch_ok
    if-eqz v1, :cond_ret_na

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_ret_na
    const-string v0, "N/A"

    return-object v0

    :catch_close
    move-exception v1

    :try_start_3
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_1b} :catch_err

    :catch_err
    const-string v0, "Unavailable"

    return-object v0
.end method

.method private buildStatusText(Ljava/lang/String;F)Ljava/lang/String;
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Sensor: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mSensorName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " (ID "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mDeviceId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mDirectBpm:I

    if-lez v1, :cond_check_ppg

    const-string v2, "Heart rate: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " BPM\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :cond_raw

    :cond_check_ppg
    iget v1, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mBpm:I

    if-lez v1, :cond_measuring

    const-string v2, "Estimated heart rate: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " BPM\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :cond_raw

    :cond_measuring
    const-string v2, "Heart rate: measuring...\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_raw
    const-string v1, "Status: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    cmpl-float v1, p2, v1

    if-lez v1, :cond_footer

    const-string v1, "\nRaw signal: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    float-to-int v1, p2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_footer
    const-string v1, "\n\nPlace your finger gently over the rear sensor next to the camera flash."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .registers 3

    return-void
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 4

    iget-object v0, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mSensorManager:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_done

    :try_start_0
    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_7} :catch_0

    :catch_0
    :cond_done
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mDialog:Landroid/app/AlertDialog;

    return-void
.end method

.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 7

    const-string v0, "/sys/class/sensors/hrm_sensor/name"

    invoke-static {v0}, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->readNode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mSensorName:Ljava/lang/String;

    const-string v0, "/sys/class/sensors/hrm_sensor/device_id"

    invoke-static {v0}, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->readNode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mDeviceId:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mBpm:I

    iput v0, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mDirectBpm:I

    iput-boolean v0, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mPrevAbove:Z

    iput-boolean v0, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mHasLiveEvent:Z

    const/4 v1, 0x0

    iput v1, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mEma:F

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mLastBeatMs:J

    iput-wide v2, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mLastUiMs:J

    new-instance v2, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->val$context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "Live heart rate"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "Activating sensor..."

    invoke-direct {p0, v3, v1}, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->buildStatusText(Ljava/lang/String;F)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "Stop"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2, p0}, Landroid/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v2

    iput-object v2, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mDialog:Landroid/app/AlertDialog;

    :try_start_reg
    iget-object v2, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->val$context:Landroid/content/Context;

    const-string v3, "sensor"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/SensorManager;

    iput-object v2, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mSensorManager:Landroid/hardware/SensorManager;

    if-eqz v2, :cond_no_mgr

    const/16 v3, 0x15

    invoke-virtual {v2, v3}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v3

    if-eqz v3, :cond_try_bio

    const/4 v4, 0x1

    invoke-virtual {v2, p0, v3, v4}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    move-result v0

    :cond_try_bio
    const v3, 0x10019

    invoke-virtual {v2, v3}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v3

    if-eqz v3, :cond_check_reg

    const/4 v4, 0x1

    invoke-virtual {v2, p0, v3, v4}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    move-result v3

    if-eqz v3, :cond_check_reg

    const/4 v0, 0x1

    :cond_check_reg
    if-nez v0, :cond_ret_ok

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/hardware/SensorManager;->getSensorList(I)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_iter
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_after_reg

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/Sensor;

    invoke-virtual {v4}, Landroid/hardware/Sensor;->getType()I

    move-result p1

    const v1, 0x10019

    if-ne p1, v1, :cond_goto_iter

    const/4 p1, 0x1

    invoke-virtual {v2, p0, v4, p1}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    move-result v0

    goto :cond_after_reg

    :cond_goto_iter
    goto :goto_iter

    :cond_after_reg
    if-nez v0, :cond_ret_ok

    iget-object v2, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mDialog:Landroid/app/AlertDialog;

    if-eqz v2, :cond_ret_ok

    const-string v3, "Sensor listener unavailable (check BODY_SENSORS)"

    const/4 v4, 0x0

    invoke-direct {p0, v3, v4}, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->buildStatusText(Ljava/lang/String;F)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    :cond_no_mgr
    :try_end_reg
    .catch Ljava/lang/Throwable; {:try_start_reg .. :try_end_reg} :catch_reg

    goto :cond_ret_ok

    :catch_reg
    move-exception v2

    iget-object v3, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mDialog:Landroid/app/AlertDialog;

    if-eqz v3, :cond_ret_ok

    const-string v4, "Unable to open sensor stream"

    const/4 p1, 0x0

    invoke-direct {p0, v4, p1}, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->buildStatusText(Ljava/lang/String;F)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    :cond_ret_ok
    const/4 v0, 0x1

    return v0
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .registers 12

    iget-object v0, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_ret

    if-eqz p1, :cond_ret

    iget-object v1, p1, Landroid/hardware/SensorEvent;->values:[F

    if-eqz v1, :cond_ret

    array-length v2, v1

    if-lez v2, :cond_ret

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mHasLiveEvent:Z

    const/4 v3, 0x0

    aget v4, v1, v3

    iget-object v5, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v5}, Landroid/hardware/Sensor;->getType()I

    move-result v5

    const/16 v6, 0x15

    if-ne v5, v6, :cond_raw_ppg

    const/4 v5, 0x0

    cmpl-float v5, v4, v5

    if-lez v5, :cond_update_ui

    float-to-int v5, v4

    iput v5, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mDirectBpm:I

    goto :cond_update_ui

    :cond_raw_ppg
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    iget v5, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mEma:F

    const/4 v8, 0x0

    cmpl-float v8, v5, v8

    if-nez v8, :cond_ema_update

    iput v4, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mEma:F

    goto :cond_update_ui

    :cond_ema_update
    const v8, 0x3f666666    # 0.9f

    mul-float/2addr v5, v8

    const v8, 0x3dcccccd    # 0.1f

    mul-float/2addr v8, v4

    add-float/2addr v5, v8

    iput v5, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mEma:F

    const v8, 0x437a0000    # 250.0f

    add-float/2addr v8, v5

    cmpl-float v8, v4, v8

    if-lez v8, :cond_below

    const/4 v8, 0x1

    goto :cond_edge

    :cond_below
    const/4 v8, 0x0

    :cond_edge
    if-eqz v8, :cond_store_edge

    iget-boolean v9, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mPrevAbove:Z

    if-nez v9, :cond_store_edge

    const v9, 0x47435000    # 50000.0f

    cmpl-float v9, v4, v9

    if-lez v9, :cond_store_edge

    iget-wide v2, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mLastBeatMs:J

    sub-long v2, v6, v2

    const-wide/16 v0, 0x15e

    cmp-long v0, v2, v0

    if-ltz v0, :cond_save_beat

    const-wide/16 v0, 0x5dc

    cmp-long v0, v2, v0

    if-gtz v0, :cond_save_beat

    const-wide/32 v0, 0xea60

    div-long/2addr v0, v2

    long-to-int v0, v0

    iget v1, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mBpm:I

    if-nez v1, :cond_smooth_bpm

    iput v0, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mBpm:I

    goto :cond_save_beat

    :cond_smooth_bpm
    mul-int/lit8 v1, v1, 0x3

    add-int/2addr v1, v0

    div-int/lit8 v1, v1, 0x4

    iput v1, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mBpm:I

    :cond_save_beat
    iput-wide v6, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mLastBeatMs:J

    :cond_store_edge
    iput-boolean v8, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mPrevAbove:Z

    :cond_update_ui
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    iget-wide v8, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mLastUiMs:J

    sub-long v8, v6, v8

    const-wide/16 v0, 0x96

    cmp-long v0, v8, v0

    if-ltz v0, :cond_ret

    iput-wide v6, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mLastUiMs:J

    iget-object v0, p0, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->mDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_ret

    const-string v1, "Active (reading sensor)"

    invoke-direct {p0, v1, v4}, Lcom/android/settings/OneROMHelper$HrmTestClickListener;->buildStatusText(Ljava/lang/String;F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    :cond_ret
    return-void
.end method
