.class public final Lcom/android/settings/OneROMExtras;
.super Ljava/lang/Object;
.source "OneROMExtras.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/settings/OneROMExtras$ZetaNovaView;,
        Lcom/android/settings/OneROMExtras$Particle;,
        Lcom/android/settings/OneROMExtras$Enemy;,
        Lcom/android/settings/OneROMExtras$Bolt;,
        Lcom/android/settings/OneROMExtras$Star;
    }
.end annotation


# static fields
.field private static final MONTHS:[Ljava/lang/String;

.field private static sActiveToast:Landroid/widget/Toast;

.field private static sBuildDateTaps:I

.field private static volatile sDiscoRunning:Z

.field private static sDiscoThread:Ljava/lang/Thread;

.field private static sLastTapMs:J


# direct methods
.method static bridge synthetic -$$Nest$sfgetsDiscoRunning()Z
    .registers 1

    sget-boolean v0, Lcom/android/settings/OneROMExtras;->sDiscoRunning:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$smopenUrl(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/android/settings/OneROMExtras;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 37
    const/4 v0, 0x0

    sput v0, Lcom/android/settings/OneROMExtras;->sBuildDateTaps:I

    .line 38
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/android/settings/OneROMExtras;->sLastTapMs:J

    .line 39
    const/4 v1, 0x0

    sput-object v1, Lcom/android/settings/OneROMExtras;->sActiveToast:Landroid/widget/Toast;

    .line 40
    sput-boolean v0, Lcom/android/settings/OneROMExtras;->sDiscoRunning:Z

    .line 41
    sput-object v1, Lcom/android/settings/OneROMExtras;->sDiscoThread:Ljava/lang/Thread;

    .line 43
    const/16 v1, 0xc

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "January"

    aput-object v2, v1, v0

    const/4 v0, 0x1

    const-string v2, "February"

    aput-object v2, v1, v0

    const/4 v0, 0x2

    const-string v2, "March"

    aput-object v2, v1, v0

    const/4 v0, 0x3

    const-string v2, "April"

    aput-object v2, v1, v0

    const/4 v0, 0x4

    const-string v2, "May"

    aput-object v2, v1, v0

    const/4 v0, 0x5

    const-string v2, "June"

    aput-object v2, v1, v0

    const/4 v0, 0x6

    const-string v2, "July"

    aput-object v2, v1, v0

    const/4 v0, 0x7

    const-string v2, "August"

    aput-object v2, v1, v0

    const/16 v0, 0x8

    const-string v2, "September"

    aput-object v2, v1, v0

    const/16 v0, 0x9

    const-string v2, "October"

    aput-object v2, v1, v0

    const/16 v0, 0xa

    const-string v2, "November"

    aput-object v2, v1, v0

    const/16 v0, 0xb

    const-string v2, "December"

    aput-object v2, v1, v0

    sput-object v1, Lcom/android/settings/OneROMExtras;->MONTHS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getBuildDate()Ljava/lang/String;
    .registers 6

    .line 51
    const-string v0, "ro.onerom.build_date"

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/android/settings/OneROMExtras;->getProp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 52
    if-eqz v0, :cond_10

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    .line 53
    :cond_10
    const-string v0, "2026-12-02"

    .line 55
    :cond_12
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 56
    array-length v2, v1

    const/4 v3, 0x3

    if-ne v2, v3, :cond_64

    .line 58
    const/4 v2, 0x0

    :try_start_21
    aget-object v2, v1, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 59
    const/4 v3, 0x1

    aget-object v4, v1, v3

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 60
    const/4 v5, 0x2

    aget-object v1, v1, v5

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 61
    if-lt v4, v3, :cond_62

    const/16 v5, 0xc

    if-gt v4, v5, :cond_62

    .line 62
    sget-object v5, Lcom/android/settings/OneROMExtras;->MONTHS:[Ljava/lang/String;

    sub-int/2addr v4, v3

    aget-object v3, v5, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_61
    .catch Ljava/lang/NumberFormatException; {:try_start_21 .. :try_end_61} :catch_63

    return-object v0

    .line 65
    :cond_62
    goto :goto_64

    .line 64
    :catch_63
    move-exception v1

    .line 67
    :cond_64
    :goto_64
    return-object v0
.end method

.method private static getProp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 72
    :try_start_0
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 73
    const-string v1, "get"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 74
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 75
    if-eqz p0, :cond_28

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_28
    .catchall {:try_start_0 .. :try_end_28} :catchall_29

    :cond_28
    return-object p1

    .line 76
    :catchall_29
    move-exception p0

    .line 77
    return-object p1
.end method

.method public static onBuildDateClick(Landroid/content/Context;)V
    .registers 7

    .line 155
    if-nez p0, :cond_3

    return-void

    .line 156
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 157
    sget-wide v2, Lcom/android/settings/OneROMExtras;->sLastTapMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xdac

    cmp-long v2, v2, v4

    const/4 v3, 0x0

    if-lez v2, :cond_14

    .line 158
    sput v3, Lcom/android/settings/OneROMExtras;->sBuildDateTaps:I

    .line 160
    :cond_14
    sput-wide v0, Lcom/android/settings/OneROMExtras;->sLastTapMs:J

    .line 161
    sget v0, Lcom/android/settings/OneROMExtras;->sBuildDateTaps:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/android/settings/OneROMExtras;->sBuildDateTaps:I

    .line 162
    sget v0, Lcom/android/settings/OneROMExtras;->sBuildDateTaps:I

    const/16 v1, 0xa

    if-lt v0, v1, :cond_34

    .line 163
    sput v3, Lcom/android/settings/OneROMExtras;->sBuildDateTaps:I

    .line 164
    sget-object v0, Lcom/android/settings/OneROMExtras;->sActiveToast:Landroid/widget/Toast;

    if-eqz v0, :cond_30

    .line 165
    sget-object v0, Lcom/android/settings/OneROMExtras;->sActiveToast:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    .line 166
    const/4 v0, 0x0

    sput-object v0, Lcom/android/settings/OneROMExtras;->sActiveToast:Landroid/widget/Toast;

    .line 168
    :cond_30
    invoke-static {p0}, Lcom/android/settings/OneROMExtras;->showEasterEgg(Landroid/content/Context;)V

    goto :goto_69

    .line 169
    :cond_34
    sget v0, Lcom/android/settings/OneROMExtras;->sBuildDateTaps:I

    const/4 v2, 0x4

    if-lt v0, v2, :cond_69

    .line 170
    sget-object v0, Lcom/android/settings/OneROMExtras;->sActiveToast:Landroid/widget/Toast;

    if-eqz v0, :cond_42

    .line 171
    sget-object v0, Lcom/android/settings/OneROMExtras;->sActiveToast:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    .line 173
    :cond_42
    sget v0, Lcom/android/settings/OneROMExtras;->sBuildDateTaps:I

    sub-int/2addr v1, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OneROM Easter Egg in "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " taps"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    sput-object p0, Lcom/android/settings/OneROMExtras;->sActiveToast:Landroid/widget/Toast;

    .line 178
    sget-object p0, Lcom/android/settings/OneROMExtras;->sActiveToast:Landroid/widget/Toast;

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 180
    :cond_69
    :goto_69
    return-void
.end method

.method private static openUrl(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    .line 146
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 147
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 148
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_13
    .catchall {:try_start_0 .. :try_end_13} :catchall_14

    .line 151
    goto :goto_1d

    .line 149
    :catchall_14
    move-exception v0

    .line 150
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 152
    :goto_1d
    return-void
.end method

.method public static scrollToTop(Ljava/lang/Object;)V
    .registers 5

    .line 82
    if-nez p0, :cond_3

    return-void

    .line 84
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getListView"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 85
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 86
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_24

    .line 87
    check-cast p0, Landroid/view/View;

    .line 88
    new-instance v0, Lcom/android/settings/OneROMExtras$1;

    invoke-direct {v0, p0}, Lcom/android/settings/OneROMExtras$1;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_25

    .line 101
    :cond_24
    goto :goto_26

    .line 100
    :catchall_25
    move-exception p0

    .line 102
    :goto_26
    return-void
.end method

.method public static setDiscoMode(Landroid/content/Context;Z)V
    .registers 3

    .line 684
    sput-boolean p1, Lcom/android/settings/OneROMExtras;->sDiscoRunning:Z

    .line 685
    if-nez p1, :cond_11

    .line 686
    sget-object p0, Lcom/android/settings/OneROMExtras;->sDiscoThread:Ljava/lang/Thread;

    if-eqz p0, :cond_10

    .line 687
    sget-object p0, Lcom/android/settings/OneROMExtras;->sDiscoThread:Ljava/lang/Thread;

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    .line 688
    const/4 p0, 0x0

    sput-object p0, Lcom/android/settings/OneROMExtras;->sDiscoThread:Ljava/lang/Thread;

    .line 690
    :cond_10
    return-void

    .line 692
    :cond_11
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 693
    sget-object p1, Lcom/android/settings/OneROMExtras;->sDiscoThread:Ljava/lang/Thread;

    if-eqz p1, :cond_22

    sget-object p1, Lcom/android/settings/OneROMExtras;->sDiscoThread:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->isAlive()Z

    move-result p1

    if-eqz p1, :cond_22

    return-void

    .line 694
    :cond_22
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/android/settings/OneROMExtras$7;

    invoke-direct {v0, p0}, Lcom/android/settings/OneROMExtras$7;-><init>(Landroid/content/Context;)V

    const-string p0, "OneROM-Disco"

    invoke-direct {p1, v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    sput-object p1, Lcom/android/settings/OneROMExtras;->sDiscoThread:Ljava/lang/Thread;

    .line 739
    sget-object p0, Lcom/android/settings/OneROMExtras;->sDiscoThread:Ljava/lang/Thread;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 740
    sget-object p0, Lcom/android/settings/OneROMExtras;->sDiscoThread:Ljava/lang/Thread;

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    .line 741
    return-void
.end method

.method public static showCreditsDialog(Landroid/content/Context;)V
    .registers 4

    .line 105
    if-nez p0, :cond_3

    return-void

    .line 106
    :cond_3
    nop

    .line 125
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 126
    const-string v1, "OneROM Zeta 9.5.0.2 - Credits"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 127
    const-string v1, "Lead Developer: Mikey (@DaDevMikey)\n\nCredits & Upstream:\n- ExtremeROM / ExtremeXT\n  https://github.com/ExtremeXT/ExtremeROM\n- UN1CA / Salvo Giangreco\n  https://github.com/salvogiangri/UN1CA\n- Creeeeger (Exynos 9820 Extreme Kernel)\n  https://github.com/Creeeeger/9820_kernel\n- ArtisanROM (9820 kernel & vendor bringup)\n- Rodrigo Brown (@rodrigonbrown-rgb) (S10+ & cutouts)\n- KernelSU Next Team (Android 17 root)\n- AaronB (aaronthetechie1) (KSU, tilt, face unlock)\n- Joshua Malava (Note10 One UI 9.5 app)\n- OneROM Contributors\n\nLinks:\n- OneROM: https://github.com/DaDevMikey/OneROM\n- Donate: https://paypal.me/DaManMikey"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/android/settings/OneROMExtras$3;

    invoke-direct {v1, p0}, Lcom/android/settings/OneROMExtras$3;-><init>(Landroid/content/Context;)V

    .line 128
    const-string v2, "Donate (PayPal)"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/android/settings/OneROMExtras$2;

    invoke-direct {v1, p0}, Lcom/android/settings/OneROMExtras$2;-><init>(Landroid/content/Context;)V

    .line 134
    const-string p0, "Source"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 140
    const-string v0, "Close"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 141
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 142
    return-void
.end method

.method private static showEasterEgg(Landroid/content/Context;)V
    .registers 4

    .line 183
    new-instance v0, Landroid/app/Dialog;

    const v1, 0x103000a

    invoke-direct {v0, p0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 184
    new-instance v1, Lcom/android/settings/OneROMExtras$ZetaNovaView;

    new-instance v2, Lcom/android/settings/OneROMExtras$4;

    invoke-direct {v2, v0}, Lcom/android/settings/OneROMExtras$4;-><init>(Landroid/app/Dialog;)V

    invoke-direct {v1, p0, v2}, Lcom/android/settings/OneROMExtras$ZetaNovaView;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    .line 190
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 191
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 192
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 193
    return-void
.end method

.method public static showRebootDialog(Landroid/content/Context;)V
    .registers 4

    .line 641
    if-nez p0, :cond_3

    return-void

    .line 643
    :cond_3
    :try_start_3
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Restart required"

    .line 644
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "A device restart is required to apply the Vulkan rendering change."

    .line 645
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Restart now"

    new-instance v2, Lcom/android/settings/OneROMExtras$5;

    invoke-direct {v2, p0}, Lcom/android/settings/OneROMExtras$5;-><init>(Landroid/content/Context;)V

    .line 646
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "Later"

    .line 657
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 658
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_2a

    goto :goto_2b

    .line 659
    :catchall_2a
    move-exception p0

    :goto_2b
    nop

    .line 660
    return-void
.end method

.method public static showSystemUiRestartDialog(Landroid/content/Context;)V
    .registers 4

    .line 663
    if-nez p0, :cond_3

    return-void

    .line 665
    :cond_3
    :try_start_3
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Restart System UI"

    .line 666
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Restart System UI now to apply the status bar Headline pill change?"

    .line 667
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Restart now"

    new-instance v2, Lcom/android/settings/OneROMExtras$6;

    invoke-direct {v2, p0}, Lcom/android/settings/OneROMExtras$6;-><init>(Landroid/content/Context;)V

    .line 668
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "Later"

    .line 678
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 679
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_2a

    goto :goto_2b

    .line 680
    :catchall_2a
    move-exception p0

    :goto_2b
    nop

    .line 681
    return-void
.end method
