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

.field private static sLastTapMs:J


# direct methods
.method static bridge synthetic -$$Nest$smopenUrl(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/android/settings/OneROMExtras;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 32
    const/4 v0, 0x0

    sput v0, Lcom/android/settings/OneROMExtras;->sBuildDateTaps:I

    .line 33
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/android/settings/OneROMExtras;->sLastTapMs:J

    .line 34
    const/4 v1, 0x0

    sput-object v1, Lcom/android/settings/OneROMExtras;->sActiveToast:Landroid/widget/Toast;

    .line 36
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

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getBuildDate()Ljava/lang/String;
    .registers 6

    .line 44
    const-string v0, "ro.onerom.build_date"

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/android/settings/OneROMExtras;->getProp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 45
    if-eqz v0, :cond_try_dot

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    :cond_try_dot
    const-string v0, "ro.onerom.build.date"

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/android/settings/OneROMExtras;->getProp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_try_sys

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    :cond_try_sys
    const-string v0, "ro.build.date"

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/android/settings/OneROMExtras;->getProp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    .line 46
    :cond_10
    const-string v0, "Unknown"

    .line 48
    :cond_12
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 49
    array-length v2, v1

    const/4 v3, 0x3

    if-ne v2, v3, :cond_64

    .line 51
    const/4 v2, 0x0

    :try_start_21
    aget-object v2, v1, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 52
    const/4 v3, 0x1

    aget-object v4, v1, v3

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 53
    const/4 v5, 0x2

    aget-object v1, v1, v5

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 54
    if-lt v4, v3, :cond_62

    const/16 v5, 0xc

    if-gt v4, v5, :cond_62

    .line 55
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

    .line 58
    :cond_62
    goto :goto_64

    .line 57
    :catch_63
    move-exception v1

    .line 60
    :cond_64
    :goto_64
    return-object v0
.end method

.method private static getProp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 65
    :try_start_0
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 66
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

    .line 67
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 68
    if-eqz p0, :cond_28

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_28
    .catchall {:try_start_0 .. :try_end_28} :catchall_29

    :cond_28
    return-object p1

    .line 69
    :catchall_29
    move-exception p0

    .line 70
    return-object p1
.end method

.method public static onBuildDateClick(Landroid/content/Context;)V
    .registers 7

    .line 148
    if-nez p0, :cond_3

    return-void

    .line 149
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 150
    sget-wide v2, Lcom/android/settings/OneROMExtras;->sLastTapMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xdac

    cmp-long v2, v2, v4

    const/4 v3, 0x0

    if-lez v2, :cond_14

    .line 151
    sput v3, Lcom/android/settings/OneROMExtras;->sBuildDateTaps:I

    .line 153
    :cond_14
    sput-wide v0, Lcom/android/settings/OneROMExtras;->sLastTapMs:J

    .line 154
    sget v0, Lcom/android/settings/OneROMExtras;->sBuildDateTaps:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/android/settings/OneROMExtras;->sBuildDateTaps:I

    .line 155
    sget v0, Lcom/android/settings/OneROMExtras;->sBuildDateTaps:I

    const/16 v1, 0xa

    if-lt v0, v1, :cond_34

    .line 156
    sput v3, Lcom/android/settings/OneROMExtras;->sBuildDateTaps:I

    .line 157
    sget-object v0, Lcom/android/settings/OneROMExtras;->sActiveToast:Landroid/widget/Toast;

    if-eqz v0, :cond_30

    .line 158
    sget-object v0, Lcom/android/settings/OneROMExtras;->sActiveToast:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    .line 159
    const/4 v0, 0x0

    sput-object v0, Lcom/android/settings/OneROMExtras;->sActiveToast:Landroid/widget/Toast;

    .line 161
    :cond_30
    invoke-static {p0}, Lcom/android/settings/OneROMExtras;->showEasterEgg(Landroid/content/Context;)V

    goto :goto_69

    .line 162
    :cond_34
    sget v0, Lcom/android/settings/OneROMExtras;->sBuildDateTaps:I

    const/4 v2, 0x4

    if-lt v0, v2, :cond_69

    .line 163
    sget-object v0, Lcom/android/settings/OneROMExtras;->sActiveToast:Landroid/widget/Toast;

    if-eqz v0, :cond_42

    .line 164
    sget-object v0, Lcom/android/settings/OneROMExtras;->sActiveToast:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    .line 166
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

    .line 171
    sget-object p0, Lcom/android/settings/OneROMExtras;->sActiveToast:Landroid/widget/Toast;

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 173
    :cond_69
    :goto_69
    return-void
.end method

.method public static onHeadlinePillToggled(Landroid/content/Context;Z)V
    .registers 10

    .line 656
    if-eqz p1, :cond_5

    const-string p1, "true"

    goto :goto_7

    :cond_5
    const-string p1, "false"

    .line 658
    :goto_7
    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    :try_start_b
    const-string v4, "android.os.SystemProperties"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 659
    const-string v5, "set"

    new-array v6, v3, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    aput-object v7, v6, v2

    const-class v7, Ljava/lang/String;

    aput-object v7, v6, v1

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 660
    const-string v5, "persist.sys.onerom.headline"

    filled-new-array {v5, p1}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2a
    .catchall {:try_start_b .. :try_end_2a} :catchall_2b

    goto :goto_2c

    .line 661
    :catchall_2b
    move-exception v4

    :goto_2c
    nop

    .line 663
    :try_start_2d
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v4

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/String;

    const-string v6, "su"

    aput-object v6, v5, v2

    const-string v2, "-c"

    aput-object v2, v5, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setprop persist.debug.sysui.headline "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v5, v3

    invoke-virtual {v4, v5}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;
    :try_end_54
    .catchall {:try_start_2d .. :try_end_54} :catchall_55

    goto :goto_56

    .line 664
    :catchall_55
    move-exception v1

    :goto_56
    nop

    .line 666
    if-nez p0, :cond_5a

    return-void

    .line 668
    :cond_5a
    :try_start_5a
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p0, "Restart System UI"

    .line 669
    invoke-virtual {v1, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v1, "Restart System UI now to apply the status bar Headline pill change?"

    .line 670
    invoke-virtual {p0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v1, "Restart now"

    new-instance v2, Lcom/android/settings/OneROMExtras$6;

    invoke-direct {v2, p1}, Lcom/android/settings/OneROMExtras$6;-><init>(Ljava/lang/String;)V

    .line 671
    invoke-virtual {p0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Later"

    .line 683
    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 684
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_7f
    .catchall {:try_start_5a .. :try_end_7f} :catchall_80

    goto :goto_81

    .line 685
    :catchall_80
    move-exception p0

    :goto_81
    nop

    .line 686
    return-void
.end method

.method private static openUrl(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    .line 139
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 140
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 141
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_13
    .catchall {:try_start_0 .. :try_end_13} :catchall_14

    .line 144
    goto :goto_1d

    .line 142
    :catchall_14
    move-exception v0

    .line 143
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 145
    :goto_1d
    return-void
.end method

.method public static scrollToTop(Ljava/lang/Object;)V
    .registers 5

    .line 75
    if-nez p0, :cond_3

    return-void

    .line 77
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getListView"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 78
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 79
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_24

    .line 80
    check-cast p0, Landroid/view/View;

    .line 81
    new-instance v0, Lcom/android/settings/OneROMExtras$1;

    invoke-direct {v0, p0}, Lcom/android/settings/OneROMExtras$1;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_25

    .line 94
    :cond_24
    goto :goto_26

    .line 93
    :catchall_25
    move-exception p0

    .line 95
    :goto_26
    return-void
.end method

.method public static showCreditsDialog(Landroid/content/Context;)V
    .registers 4

    .line 98
    if-nez p0, :cond_3

    return-void

    .line 99
    :cond_3
    nop

    .line 118
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 119
    const-string v1, "OneROM Zeta 9.5.0.4-r4 - Credits"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 120
    const-string v1, "Lead Developer: Mikey (@DaDevMikey)\n\nCredits & Upstream:\n- ExtremeROM / ExtremeXT\n  https://github.com/ExtremeXT/ExtremeROM\n- UN1CA / Salvo Giangreco\n  https://github.com/salvogiangri/UN1CA\n- Creeeeger (Exynos 9820 Extreme Kernel)\n  https://github.com/Creeeeger/9820_kernel\n- ArtisanROM (9820 kernel & vendor bringup)\n- Rodrigo Brown (@rodrigonbrown-rgb) (S10+ & cutouts)\n- KernelSU Next Team (Android 17 root)\n- AaronB (aaronthetechie1) (KSU, tilt, face unlock)\n- Joshua Malava (Note10 One UI 9.5 app)\n- OneROM Contributors\n\nLinks:\n- OneROM: https://github.com/DaDevMikey/OneROM\n- Donate: https://paypal.me/DaManMikey"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/android/settings/OneROMExtras$3;

    invoke-direct {v1, p0}, Lcom/android/settings/OneROMExtras$3;-><init>(Landroid/content/Context;)V

    .line 121
    const-string v2, "Donate (PayPal)"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/android/settings/OneROMExtras$2;

    invoke-direct {v1, p0}, Lcom/android/settings/OneROMExtras$2;-><init>(Landroid/content/Context;)V

    .line 127
    const-string p0, "Source"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 133
    const-string v0, "Close"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 134
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 135
    return-void
.end method

.method private static showEasterEgg(Landroid/content/Context;)V
    .registers 4

    .line 176
    new-instance v0, Landroid/app/Dialog;

    const v1, 0x103000a

    invoke-direct {v0, p0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 177
    new-instance v1, Lcom/android/settings/OneROMExtras$ZetaNovaView;

    new-instance v2, Lcom/android/settings/OneROMExtras$4;

    invoke-direct {v2, v0}, Lcom/android/settings/OneROMExtras$4;-><init>(Landroid/app/Dialog;)V

    invoke-direct {v1, p0, v2}, Lcom/android/settings/OneROMExtras$ZetaNovaView;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    .line 183
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 184
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 185
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 186
    return-void
.end method

.method public static showRebootDialog(Landroid/content/Context;)V
    .registers 4

    .line 634
    if-nez p0, :cond_3

    return-void

    .line 636
    :cond_3
    :try_start_3
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Restart required"

    .line 637
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "A device restart is required to apply the Vulkan rendering change."

    .line 638
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Restart now"

    new-instance v2, Lcom/android/settings/OneROMExtras$5;

    invoke-direct {v2, p0}, Lcom/android/settings/OneROMExtras$5;-><init>(Landroid/content/Context;)V

    .line 639
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "Later"

    .line 650
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 651
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_2a

    goto :goto_2b

    .line 652
    :catchall_2a
    move-exception p0

    :goto_2b
    nop

    .line 653
    return-void
.end method
