.class final Lcom/android/settings/OneROMExtras$Particle;
.super Ljava/lang/Object;
.source "OneROMExtras.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/OneROMExtras;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Particle"
.end annotation


# instance fields
.field color:I

.field life:F

.field size:F

.field vx:F

.field vy:F

.field x:F

.field y:F


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 210
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/settings/OneROMExtras-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/android/settings/OneROMExtras$Particle;-><init>()V

    return-void
.end method
