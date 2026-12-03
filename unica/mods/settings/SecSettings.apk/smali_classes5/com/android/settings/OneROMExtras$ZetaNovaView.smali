.class final Lcom/android/settings/OneROMExtras$ZetaNovaView;
.super Landroid/view/View;
.source "OneROMExtras.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/OneROMExtras;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ZetaNovaView"
.end annotation


# instance fields
.field private mBank:F

.field private mBest:I

.field private final mBolts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/settings/OneROMExtras$Bolt;",
            ">;"
        }
    .end annotation
.end field

.field private mDensity:F

.field private final mEnemies:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/settings/OneROMExtras$Enemy;",
            ">;"
        }
    .end annotation
.end field

.field private mExitBtn:Landroid/graphics/RectF;

.field private mGameOver:Z

.field private mHasShield:Z

.field private mHeight:I

.field private mLastFireMs:J

.field private mLastFrameMs:J

.field private mLastSpawnMs:J

.field private mNewBest:Z

.field private final mOnExit:Ljava/lang/Runnable;

.field private final mPaint:Landroid/graphics/Paint;

.field private final mParticles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/settings/OneROMExtras$Particle;",
            ">;"
        }
    .end annotation
.end field

.field private final mPrefs:Landroid/content/SharedPreferences;

.field private final mRng:Ljava/util/Random;

.field private mScore:I

.field private final mShipPath:Landroid/graphics/Path;

.field private mShipX:F

.field private mShipY:F

.field private final mStars:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/settings/OneROMExtras$Star;",
            ">;"
        }
    .end annotation
.end field

.field private mStarted:Z

.field private mTargetX:F

.field private final mText:Landroid/graphics/Paint;

.field private mWave:I

.field private mWidth:I


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    .registers 6

    .line 244
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 216
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    .line 217
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    .line 218
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipPath:Landroid/graphics/Path;

    .line 219
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mRng:Ljava/util/Random;

    .line 223
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mStars:Ljava/util/List;

    .line 224
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mBolts:Ljava/util/List;

    .line 225
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mEnemies:Ljava/util/List;

    .line 226
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mParticles:Ljava/util/List;

    .line 231
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mHasShield:Z

    .line 232
    iput-boolean v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mGameOver:Z

    .line 233
    iput-boolean v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mStarted:Z

    .line 234
    iput-boolean v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mNewBest:Z

    .line 235
    iput v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mScore:I

    .line 236
    iput v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mBest:I

    .line 237
    iput v1, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mWave:I

    .line 238
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mLastFrameMs:J

    .line 239
    iput-wide v1, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mLastFireMs:J

    .line 240
    iput-wide v1, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mLastSpawnMs:J

    .line 241
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mExitBtn:Landroid/graphics/RectF;

    .line 245
    iput-object p2, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mOnExit:Ljava/lang/Runnable;

    .line 246
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    iput p2, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    .line 247
    const-string p2, "onerom_zeta_egg"

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPrefs:Landroid/content/SharedPreferences;

    .line 248
    iget-object p1, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPrefs:Landroid/content/SharedPreferences;

    const-string p2, "best_score"

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mBest:I

    .line 249
    return-void
.end method

.method private initScene(II)V
    .registers 9

    .line 252
    iput p1, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mWidth:I

    .line 253
    iput p2, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mHeight:I

    .line 254
    int-to-float p1, p1

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr v0, p1

    iput v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipX:F

    .line 255
    iget v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipX:F

    iput v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mTargetX:F

    .line 256
    int-to-float p2, p2

    const v0, 0x3f4ccccd    # 0.8f

    mul-float/2addr v0, p2

    iput v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipY:F

    .line 257
    iget-object v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mStars:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 258
    const/4 v0, 0x0

    :goto_1b
    const/16 v1, 0x55

    if-ge v0, v1, :cond_62

    .line 259
    new-instance v1, Lcom/android/settings/OneROMExtras$Star;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/android/settings/OneROMExtras$Star;-><init>(Lcom/android/settings/OneROMExtras-IA;)V

    .line 260
    iget-object v2, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mRng:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    mul-float/2addr v2, p1

    iput v2, v1, Lcom/android/settings/OneROMExtras$Star;->x:F

    .line 261
    iget-object v2, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mRng:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    mul-float/2addr v2, p2

    iput v2, v1, Lcom/android/settings/OneROMExtras$Star;->y:F

    .line 262
    rem-int/lit8 v2, v0, 0x3

    .line 263
    int-to-float v3, v2

    const v4, 0x3fb33333    # 1.4f

    mul-float/2addr v4, v3

    const v5, 0x3f99999a    # 1.2f

    add-float/2addr v4, v5

    iget v5, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v4, v5

    iput v4, v1, Lcom/android/settings/OneROMExtras$Star;->speed:F

    .line 264
    const v4, 0x3f333333    # 0.7f

    mul-float/2addr v3, v4

    const v4, 0x3f666666    # 0.9f

    add-float/2addr v3, v4

    iget v4, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v3, v4

    iput v3, v1, Lcom/android/settings/OneROMExtras$Star;->size:F

    .line 265
    mul-int/lit8 v2, v2, 0x41

    add-int/lit8 v2, v2, 0x50

    iput v2, v1, Lcom/android/settings/OneROMExtras$Star;->alpha:I

    .line 266
    iget-object v2, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mStars:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 258
    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    .line 268
    :cond_62
    const/high16 p1, 0x42300000    # 44.0f

    iget p2, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr p2, p1

    .line 269
    const/high16 p1, 0x42940000    # 74.0f

    iget v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v0, p1

    .line 270
    const/high16 p1, 0x42080000    # 34.0f

    iget v1, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v1, p1

    .line 271
    iget-object p1, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mExitBtn:Landroid/graphics/RectF;

    iget v2, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    const/high16 v3, 0x41900000    # 18.0f

    mul-float/2addr v2, v3

    iget v4, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v4, v3

    add-float/2addr v4, v0

    add-float/2addr v1, p2

    invoke-virtual {p1, v2, p2, v4, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 272
    return-void
.end method

.method private resetGame()V
    .registers 3

    .line 275
    iget-object v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mBolts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 276
    iget-object v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mEnemies:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 277
    iget-object v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mParticles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 278
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mScore:I

    .line 279
    const/4 v1, 0x1

    iput v1, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mWave:I

    .line 280
    iput-boolean v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mHasShield:Z

    .line 281
    iput-boolean v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mGameOver:Z

    .line 282
    iput-boolean v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mNewBest:Z

    .line 283
    iput-boolean v1, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mStarted:Z

    .line 284
    iget v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mWidth:I

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipX:F

    .line 285
    iget v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipX:F

    iput v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mTargetX:F

    .line 286
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mBank:F

    .line 287
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mLastFrameMs:J

    .line 288
    iget-wide v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mLastFrameMs:J

    iput-wide v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mLastFireMs:J

    .line 289
    iget-wide v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mLastFrameMs:J

    iput-wide v0, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mLastSpawnMs:J

    .line 290
    return-void
.end method

.method private spawnBurst(FFII)V
    .registers 13

    .line 328
    const/4 v0, 0x0

    :goto_1
    if-ge v0, p4, :cond_58

    .line 329
    iget-object v1, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mRng:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextDouble()D

    move-result-wide v1

    const-wide v3, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v1, v3

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    mul-double/2addr v1, v3

    .line 330
    iget-object v3, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mRng:Ljava/util/Random;

    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v3

    const/high16 v4, 0x40b00000    # 5.5f

    mul-float/2addr v3, v4

    const/high16 v4, 0x40000000    # 2.0f

    add-float/2addr v3, v4

    iget v5, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v3, v5

    .line 331
    new-instance v5, Lcom/android/settings/OneROMExtras$Particle;

    const/4 v6, 0x0

    invoke-direct {v5, v6}, Lcom/android/settings/OneROMExtras$Particle;-><init>(Lcom/android/settings/OneROMExtras-IA;)V

    .line 332
    iput p1, v5, Lcom/android/settings/OneROMExtras$Particle;->x:F

    .line 333
    iput p2, v5, Lcom/android/settings/OneROMExtras$Particle;->y:F

    .line 334
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v6, v3

    iput v6, v5, Lcom/android/settings/OneROMExtras$Particle;->vx:F

    .line 335
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float/2addr v1, v3

    iput v1, v5, Lcom/android/settings/OneROMExtras$Particle;->vy:F

    .line 336
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v5, Lcom/android/settings/OneROMExtras$Particle;->life:F

    .line 337
    iget-object v1, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mRng:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    const/high16 v2, 0x40400000    # 3.0f

    mul-float/2addr v1, v2

    add-float/2addr v1, v4

    iget v2, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v1, v2

    iput v1, v5, Lcom/android/settings/OneROMExtras$Particle;->size:F

    .line 338
    iput p3, v5, Lcom/android/settings/OneROMExtras$Particle;->color:I

    .line 339
    iget-object v1, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mParticles:Ljava/util/List;

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 328
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 341
    :cond_58
    return-void
.end method

.method private update(F)V
    .registers 18

    .line 344
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mStars:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x42700000    # 60.0f

    if-eqz v2, :cond_51

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/settings/OneROMExtras$Star;

    .line 345
    iget v5, v2, Lcom/android/settings/OneROMExtras$Star;->y:F

    iget v6, v2, Lcom/android/settings/OneROMExtras$Star;->speed:F

    iget-boolean v7, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mStarted:Z

    if-eqz v7, :cond_2d

    iget-boolean v7, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mGameOver:Z

    if-nez v7, :cond_2d

    iget v7, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mWave:I

    int-to-float v7, v7

    const v8, 0x3dcccccd    # 0.1f

    mul-float/2addr v7, v8

    add-float/2addr v7, v3

    goto :goto_30

    :cond_2d
    const v7, 0x3ee66666    # 0.45f

    :goto_30
    mul-float/2addr v6, v7

    mul-float v6, v6, p1

    mul-float/2addr v6, v4

    add-float/2addr v5, v6

    iput v5, v2, Lcom/android/settings/OneROMExtras$Star;->y:F

    .line 346
    iget v3, v2, Lcom/android/settings/OneROMExtras$Star;->y:F

    iget v4, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mHeight:I

    int-to-float v4, v4

    cmpl-float v3, v3, v4

    if-lez v3, :cond_50

    .line 347
    const/high16 v3, -0x3f800000    # -4.0f

    iput v3, v2, Lcom/android/settings/OneROMExtras$Star;->y:F

    .line 348
    iget-object v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mRng:Ljava/util/Random;

    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v3

    iget v4, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mWidth:I

    int-to-float v4, v4

    mul-float/2addr v3, v4

    iput v3, v2, Lcom/android/settings/OneROMExtras$Star;->x:F

    .line 350
    :cond_50
    goto :goto_8

    .line 352
    :cond_51
    iget-object v1, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mParticles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 353
    :goto_57
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9a

    .line 354
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/settings/OneROMExtras$Particle;

    .line 355
    iget v5, v2, Lcom/android/settings/OneROMExtras$Particle;->x:F

    iget v6, v2, Lcom/android/settings/OneROMExtras$Particle;->vx:F

    mul-float v6, v6, p1

    mul-float/2addr v6, v4

    add-float/2addr v5, v6

    iput v5, v2, Lcom/android/settings/OneROMExtras$Particle;->x:F

    .line 356
    iget v5, v2, Lcom/android/settings/OneROMExtras$Particle;->y:F

    iget v6, v2, Lcom/android/settings/OneROMExtras$Particle;->vy:F

    mul-float v6, v6, p1

    mul-float/2addr v6, v4

    add-float/2addr v5, v6

    iput v5, v2, Lcom/android/settings/OneROMExtras$Particle;->y:F

    .line 357
    iget v5, v2, Lcom/android/settings/OneROMExtras$Particle;->vx:F

    const v6, 0x3f75c28f    # 0.96f

    mul-float/2addr v5, v6

    iput v5, v2, Lcom/android/settings/OneROMExtras$Particle;->vx:F

    .line 358
    iget v5, v2, Lcom/android/settings/OneROMExtras$Particle;->vy:F

    mul-float/2addr v5, v6

    iput v5, v2, Lcom/android/settings/OneROMExtras$Particle;->vy:F

    .line 359
    iget v5, v2, Lcom/android/settings/OneROMExtras$Particle;->life:F

    const v6, 0x3d03126f    # 0.032f

    mul-float v6, v6, p1

    mul-float/2addr v6, v4

    sub-float/2addr v5, v6

    iput v5, v2, Lcom/android/settings/OneROMExtras$Particle;->life:F

    .line 360
    iget v2, v2, Lcom/android/settings/OneROMExtras$Particle;->life:F

    const/4 v5, 0x0

    cmpg-float v2, v2, v5

    if-gtz v2, :cond_99

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 361
    :cond_99
    goto :goto_57

    .line 363
    :cond_9a
    iget-boolean v1, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mStarted:Z

    if-eqz v1, :cond_311

    iget-boolean v1, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mGameOver:Z

    if-eqz v1, :cond_a4

    goto/16 :goto_311

    .line 365
    :cond_a4
    iget v1, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mTargetX:F

    iget v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipX:F

    sub-float/2addr v1, v2

    .line 366
    iget v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipX:F

    const/high16 v5, 0x41700000    # 15.0f

    mul-float v6, p1, v5

    invoke-static {v3, v6}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float/2addr v3, v1

    add-float/2addr v2, v3

    iput v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipX:F

    .line 367
    const/high16 v2, 0x43200000    # 160.0f

    iget v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v3, v2

    div-float/2addr v1, v3

    const v2, 0x3eb33333    # 0.35f

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v2, -0x414ccccd    # -0.35f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mBank:F

    .line 369
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 370
    iget-wide v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mLastFireMs:J

    sub-long v6, v1, v6

    const-wide/16 v8, 0xa5

    cmp-long v3, v6, v8

    const/high16 v6, 0x41900000    # 18.0f

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-ltz v3, :cond_10c

    .line 371
    iput-wide v1, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mLastFireMs:J

    .line 372
    const/high16 v3, 0x41300000    # 11.0f

    iget v9, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v9, v3

    .line 373
    const/4 v3, -0x1

    :goto_e7
    if-gt v3, v8, :cond_10c

    .line 374
    new-instance v10, Lcom/android/settings/OneROMExtras$Bolt;

    invoke-direct {v10, v7}, Lcom/android/settings/OneROMExtras$Bolt;-><init>(Lcom/android/settings/OneROMExtras-IA;)V

    .line 375
    iget v11, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipX:F

    int-to-float v12, v3

    mul-float/2addr v12, v9

    add-float/2addr v11, v12

    iput v11, v10, Lcom/android/settings/OneROMExtras$Bolt;->x:F

    .line 376
    iget v11, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipY:F

    iget v12, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v12, v6

    sub-float/2addr v11, v12

    iput v11, v10, Lcom/android/settings/OneROMExtras$Bolt;->y:F

    .line 377
    const/high16 v11, -0x3eb00000    # -13.0f

    iget v12, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v12, v11

    iput v12, v10, Lcom/android/settings/OneROMExtras$Bolt;->vy:F

    .line 378
    iget-object v11, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mBolts:Ljava/util/List;

    invoke-interface {v11, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 373
    add-int/lit8 v3, v3, 0x2

    goto :goto_e7

    .line 382
    :cond_10c
    iget v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mWave:I

    int-to-long v9, v3

    const-wide/16 v11, 0x23

    mul-long/2addr v9, v11

    const-wide/16 v11, 0x26c

    sub-long/2addr v11, v9

    const-wide/16 v9, 0xf0

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    .line 383
    iget-wide v11, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mLastSpawnMs:J

    sub-long v11, v1, v11

    cmp-long v3, v11, v9

    const/high16 v9, 0x41800000    # 16.0f

    const/16 v10, 0xa

    const/4 v11, 0x3

    const/high16 v12, 0x40000000    # 2.0f

    const/4 v13, 0x0

    if-ltz v3, :cond_1c1

    .line 384
    iput-wide v1, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mLastSpawnMs:J

    .line 385
    new-instance v1, Lcom/android/settings/OneROMExtras$Enemy;

    invoke-direct {v1, v7}, Lcom/android/settings/OneROMExtras$Enemy;-><init>(Lcom/android/settings/OneROMExtras-IA;)V

    .line 386
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mRng:Ljava/util/Random;

    invoke-virtual {v2, v10}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    if-nez v2, :cond_13c

    move v2, v8

    goto :goto_13d

    :cond_13c
    move v2, v13

    .line 387
    :goto_13d
    iput v2, v1, Lcom/android/settings/OneROMExtras$Enemy;->kind:I

    .line 388
    if-eqz v2, :cond_142

    goto :goto_14b

    :cond_142
    iget-object v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mRng:Ljava/util/Random;

    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v3

    mul-float/2addr v3, v9

    add-float v5, v3, v6

    :goto_14b
    iget v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v5, v3

    iput v5, v1, Lcom/android/settings/OneROMExtras$Enemy;->radius:F

    .line 389
    iget v3, v1, Lcom/android/settings/OneROMExtras$Enemy;->radius:F

    iget-object v5, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mRng:Ljava/util/Random;

    invoke-virtual {v5}, Ljava/util/Random;->nextFloat()F

    move-result v5

    iget v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mWidth:I

    int-to-float v6, v6

    iget v7, v1, Lcom/android/settings/OneROMExtras$Enemy;->radius:F

    mul-float/2addr v7, v12

    sub-float/2addr v6, v7

    mul-float/2addr v5, v6

    add-float/2addr v3, v5

    iput v3, v1, Lcom/android/settings/OneROMExtras$Enemy;->x:F

    .line 390
    iget v3, v1, Lcom/android/settings/OneROMExtras$Enemy;->radius:F

    neg-float v3, v3

    mul-float/2addr v3, v12

    iput v3, v1, Lcom/android/settings/OneROMExtras$Enemy;->y:F

    .line 391
    if-eqz v2, :cond_16e

    const/high16 v3, 0x40600000    # 3.5f

    goto :goto_17c

    :cond_16e
    iget-object v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mRng:Ljava/util/Random;

    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v3

    const v5, 0x4019999a    # 2.4f

    mul-float/2addr v3, v5

    const v5, 0x404ccccd    # 3.2f

    add-float/2addr v3, v5

    :goto_17c
    iget v5, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mWave:I

    int-to-float v5, v5

    const v6, 0x3ed70a3d    # 0.42f

    mul-float/2addr v5, v6

    add-float/2addr v3, v5

    iget v5, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v3, v5

    iput v3, v1, Lcom/android/settings/OneROMExtras$Enemy;->vy:F

    .line 392
    iget-object v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mRng:Ljava/util/Random;

    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v3

    const/high16 v5, 0x43b40000    # 360.0f

    mul-float/2addr v3, v5

    iput v3, v1, Lcom/android/settings/OneROMExtras$Enemy;->rot:F

    .line 393
    iget-object v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mRng:Ljava/util/Random;

    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v3

    const/high16 v5, 0x3f000000    # 0.5f

    sub-float/2addr v3, v5

    const/high16 v5, 0x40900000    # 4.5f

    mul-float/2addr v3, v5

    iput v3, v1, Lcom/android/settings/OneROMExtras$Enemy;->vrot:F

    .line 394
    if-eqz v2, :cond_1a6

    move v2, v8

    goto :goto_1b6

    :cond_1a6
    iget v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mWave:I

    if-lt v2, v11, :cond_1b4

    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mRng:Ljava/util/Random;

    invoke-virtual {v2, v11}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    if-nez v2, :cond_1b4

    move v2, v8

    goto :goto_1b5

    :cond_1b4
    move v2, v13

    :goto_1b5
    add-int/2addr v2, v8

    :goto_1b6
    iput v2, v1, Lcom/android/settings/OneROMExtras$Enemy;->maxHp:I

    .line 395
    iget v2, v1, Lcom/android/settings/OneROMExtras$Enemy;->maxHp:I

    iput v2, v1, Lcom/android/settings/OneROMExtras$Enemy;->hp:I

    .line 396
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mEnemies:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 399
    :cond_1c1
    iget-object v1, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mBolts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 400
    :goto_1c7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1ec

    .line 401
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/settings/OneROMExtras$Bolt;

    .line 402
    iget v3, v2, Lcom/android/settings/OneROMExtras$Bolt;->y:F

    iget v5, v2, Lcom/android/settings/OneROMExtras$Bolt;->vy:F

    mul-float v5, v5, p1

    mul-float/2addr v5, v4

    add-float/2addr v3, v5

    iput v3, v2, Lcom/android/settings/OneROMExtras$Bolt;->y:F

    .line 403
    iget v2, v2, Lcom/android/settings/OneROMExtras$Bolt;->y:F

    const/high16 v3, -0x3e600000    # -20.0f

    iget v5, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v5, v3

    cmpg-float v2, v2, v5

    if-gez v2, :cond_1eb

    .line 404
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 406
    :cond_1eb
    goto :goto_1c7

    .line 408
    :cond_1ec
    iget v1, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v1, v9

    .line 409
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mEnemies:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 410
    :goto_1f5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_310

    .line 411
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/settings/OneROMExtras$Enemy;

    .line 412
    iget v5, v3, Lcom/android/settings/OneROMExtras$Enemy;->y:F

    iget v6, v3, Lcom/android/settings/OneROMExtras$Enemy;->vy:F

    mul-float v6, v6, p1

    mul-float/2addr v6, v4

    add-float/2addr v5, v6

    iput v5, v3, Lcom/android/settings/OneROMExtras$Enemy;->y:F

    .line 413
    iget v5, v3, Lcom/android/settings/OneROMExtras$Enemy;->rot:F

    iget v6, v3, Lcom/android/settings/OneROMExtras$Enemy;->vrot:F

    mul-float v6, v6, p1

    mul-float/2addr v6, v4

    add-float/2addr v5, v6

    iput v5, v3, Lcom/android/settings/OneROMExtras$Enemy;->rot:F

    .line 415
    iget v5, v3, Lcom/android/settings/OneROMExtras$Enemy;->y:F

    iget v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mHeight:I

    int-to-float v6, v6

    iget v7, v3, Lcom/android/settings/OneROMExtras$Enemy;->radius:F

    mul-float/2addr v7, v12

    add-float/2addr v6, v7

    cmpl-float v5, v5, v6

    if-lez v5, :cond_226

    .line 416
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    .line 417
    goto :goto_1f5

    .line 420
    :cond_226
    iget v5, v3, Lcom/android/settings/OneROMExtras$Enemy;->kind:I

    const v6, -0xa167

    if-nez v5, :cond_28e

    .line 421
    iget-object v5, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mBolts:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    .line 422
    nop

    .line 423
    :goto_234
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_289

    .line 424
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/settings/OneROMExtras$Bolt;

    .line 425
    iget v9, v7, Lcom/android/settings/OneROMExtras$Bolt;->x:F

    iget v14, v3, Lcom/android/settings/OneROMExtras$Enemy;->x:F

    sub-float/2addr v9, v14

    .line 426
    iget v14, v7, Lcom/android/settings/OneROMExtras$Bolt;->y:F

    iget v15, v3, Lcom/android/settings/OneROMExtras$Enemy;->y:F

    sub-float/2addr v14, v15

    .line 427
    mul-float/2addr v9, v9

    mul-float/2addr v14, v14

    add-float/2addr v9, v14

    iget v14, v3, Lcom/android/settings/OneROMExtras$Enemy;->radius:F

    iget v15, v3, Lcom/android/settings/OneROMExtras$Enemy;->radius:F

    mul-float/2addr v14, v15

    cmpg-float v9, v9, v14

    if-gtz v9, :cond_288

    .line 428
    invoke-interface {v5}, Ljava/util/Iterator;->remove()V

    .line 429
    iget v9, v3, Lcom/android/settings/OneROMExtras$Enemy;->hp:I

    sub-int/2addr v9, v8

    iput v9, v3, Lcom/android/settings/OneROMExtras$Enemy;->hp:I

    .line 430
    iget v9, v7, Lcom/android/settings/OneROMExtras$Bolt;->x:F

    iget v7, v7, Lcom/android/settings/OneROMExtras$Bolt;->y:F

    const v14, -0xff1a01

    const/4 v15, 0x5

    invoke-direct {v0, v9, v7, v14, v15}, Lcom/android/settings/OneROMExtras$ZetaNovaView;->spawnBurst(FFII)V

    .line 431
    iget v7, v3, Lcom/android/settings/OneROMExtras$Enemy;->hp:I

    if-gtz v7, :cond_288

    .line 432
    iget v5, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mScore:I

    add-int/2addr v5, v10

    iput v5, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mScore:I

    .line 433
    iget v5, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mScore:I

    div-int/lit16 v5, v5, 0x96

    add-int/2addr v5, v8

    iput v5, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mWave:I

    .line 434
    iget v5, v3, Lcom/android/settings/OneROMExtras$Enemy;->x:F

    iget v7, v3, Lcom/android/settings/OneROMExtras$Enemy;->y:F

    const/16 v9, 0x10

    invoke-direct {v0, v5, v7, v6, v9}, Lcom/android/settings/OneROMExtras$ZetaNovaView;->spawnBurst(FFII)V

    .line 435
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    .line 436
    nop

    .line 437
    move v5, v8

    goto :goto_28a

    .line 440
    :cond_288
    goto :goto_234

    .line 423
    :cond_289
    move v5, v13

    .line 441
    :goto_28a
    if-eqz v5, :cond_28e

    goto/16 :goto_1f5

    .line 444
    :cond_28e
    iget v5, v3, Lcom/android/settings/OneROMExtras$Enemy;->x:F

    iget v7, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipX:F

    sub-float/2addr v5, v7

    .line 445
    iget v7, v3, Lcom/android/settings/OneROMExtras$Enemy;->y:F

    iget v9, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipY:F

    sub-float/2addr v7, v9

    .line 446
    iget v9, v3, Lcom/android/settings/OneROMExtras$Enemy;->radius:F

    add-float/2addr v9, v1

    .line 447
    mul-float/2addr v5, v5

    mul-float/2addr v7, v7

    add-float/2addr v5, v7

    mul-float/2addr v9, v9

    cmpg-float v5, v5, v9

    if-gtz v5, :cond_30e

    .line 448
    iget v5, v3, Lcom/android/settings/OneROMExtras$Enemy;->kind:I

    const v7, -0xc71083

    if-ne v5, v8, :cond_2c9

    .line 449
    iput-boolean v8, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mHasShield:Z

    .line 450
    iget v5, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mScore:I

    add-int/lit8 v5, v5, 0x19

    iput v5, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mScore:I

    .line 451
    iget v5, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mScore:I

    div-int/lit16 v5, v5, 0x96

    add-int/2addr v5, v8

    iput v5, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mWave:I

    .line 452
    invoke-virtual {v0, v11}, Lcom/android/settings/OneROMExtras$ZetaNovaView;->performHapticFeedback(I)Z

    .line 453
    iget v5, v3, Lcom/android/settings/OneROMExtras$Enemy;->x:F

    iget v3, v3, Lcom/android/settings/OneROMExtras$Enemy;->y:F

    const/16 v6, 0x12

    invoke-direct {v0, v5, v3, v7, v6}, Lcom/android/settings/OneROMExtras$ZetaNovaView;->spawnBurst(FFII)V

    .line 454
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_30e

    .line 455
    :cond_2c9
    iget-boolean v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mHasShield:Z

    if-eqz v3, :cond_2df

    .line 456
    iput-boolean v13, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mHasShield:Z

    .line 457
    invoke-virtual {v0, v8}, Lcom/android/settings/OneROMExtras$ZetaNovaView;->performHapticFeedback(I)Z

    .line 458
    iget v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipX:F

    iget v5, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipY:F

    const/16 v6, 0x18

    invoke-direct {v0, v3, v5, v7, v6}, Lcom/android/settings/OneROMExtras$ZetaNovaView;->spawnBurst(FFII)V

    .line 459
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_30e

    .line 461
    :cond_2df
    iput-boolean v8, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mGameOver:Z

    .line 462
    invoke-virtual {v0, v13}, Lcom/android/settings/OneROMExtras$ZetaNovaView;->performHapticFeedback(I)Z

    .line 463
    iget v1, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipX:F

    iget v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipY:F

    const/16 v4, 0x24

    invoke-direct {v0, v1, v3, v6, v4}, Lcom/android/settings/OneROMExtras$ZetaNovaView;->spawnBurst(FFII)V

    .line 464
    iget v1, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mScore:I

    iget v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mBest:I

    if-le v1, v3, :cond_30a

    .line 465
    iget v1, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mScore:I

    iput v1, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mBest:I

    .line 466
    iput-boolean v8, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mNewBest:Z

    .line 467
    iget-object v1, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPrefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v3, "best_score"

    iget v0, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mBest:I

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 469
    :cond_30a
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    .line 470
    goto :goto_310

    .line 473
    :cond_30e
    :goto_30e
    goto/16 :goto_1f5

    .line 474
    :cond_310
    :goto_310
    return-void

    .line 363
    :cond_311
    :goto_311
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 32

    .line 478
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mWidth:I

    if-lez v2, :cond_543

    iget v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mHeight:I

    if-gtz v2, :cond_e

    goto/16 :goto_543

    .line 480
    :cond_e
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    .line 481
    iget-wide v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mLastFrameMs:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_1e

    const v2, 0x3c83126f    # 0.016f

    goto :goto_2d

    :cond_1e
    iget-wide v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mLastFrameMs:J

    sub-long v2, v9, v2

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    const v3, 0x3d4ccccd    # 0.05f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 482
    :goto_2d
    iput-wide v9, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mLastFrameMs:J

    .line 483
    invoke-direct {v0, v2}, Lcom/android/settings/OneROMExtras$ZetaNovaView;->update(F)V

    .line 485
    const v2, -0xfaf8ef

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 487
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 488
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    new-instance v11, Landroid/graphics/RadialGradient;

    iget v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mWidth:I

    int-to-float v3, v3

    const/high16 v18, 0x3f000000    # 0.5f

    mul-float v12, v3, v18

    iget v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mHeight:I

    int-to-float v3, v3

    const v4, 0x3e6147ae    # 0.22f

    mul-float v13, v3, v4

    iget v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mWidth:I

    int-to-float v3, v3

    const/high16 v19, 0x3f400000    # 0.75f

    mul-float v14, v3, v19

    const v16, 0x50711

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v15, 0x2a5b4dff

    invoke-direct/range {v11 .. v17}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 491
    iget v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mWidth:I

    int-to-float v4, v2

    iget v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mHeight:I

    int-to-float v5, v2

    iget-object v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 492
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    const/4 v11, 0x0

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 494
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mStars:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_80
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v12, -0x1

    if-eqz v3, :cond_a5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/settings/OneROMExtras$Star;

    .line 495
    iget-object v4, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 496
    iget-object v4, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    iget v5, v3, Lcom/android/settings/OneROMExtras$Star;->alpha:I

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 497
    iget v4, v3, Lcom/android/settings/OneROMExtras$Star;->x:F

    iget v5, v3, Lcom/android/settings/OneROMExtras$Star;->y:F

    iget v3, v3, Lcom/android/settings/OneROMExtras$Star;->size:F

    iget-object v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v3, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 498
    goto :goto_80

    .line 500
    :cond_a5
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    const/16 v13, 0xff

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 501
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mBolts:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_b2
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/high16 v7, 0x40c00000    # 6.0f

    const/high16 v8, 0x41200000    # 10.0f

    const v15, -0xff1a01

    const/high16 v16, 0x40000000    # 2.0f

    if-eqz v2, :cond_fc

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/settings/OneROMExtras$Bolt;

    .line 502
    iget-object v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v15}, Landroid/graphics/Paint;->setColor(I)V

    .line 503
    iget v3, v2, Lcom/android/settings/OneROMExtras$Bolt;->x:F

    iget v4, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    const v5, 0x400ccccd    # 2.2f

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    iget v4, v2, Lcom/android/settings/OneROMExtras$Bolt;->y:F

    iget v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v6, v8

    sub-float/2addr v4, v6

    iget v6, v2, Lcom/android/settings/OneROMExtras$Bolt;->x:F

    iget v8, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v8, v5

    add-float/2addr v6, v8

    iget v2, v2, Lcom/android/settings/OneROMExtras$Bolt;->y:F

    iget v5, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v5, v7

    add-float/2addr v5, v2

    iget v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float v2, v2, v16

    iget v7, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float v7, v7, v16

    iget-object v8, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    move/from16 v29, v6

    move v6, v2

    move v2, v3

    move v3, v4

    move/from16 v4, v29

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 507
    goto :goto_b2

    .line 509
    :cond_fc
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mEnemies:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_102
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const v3, -0xc71083

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_1d1

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/settings/OneROMExtras$Enemy;

    .line 510
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 511
    iget v6, v2, Lcom/android/settings/OneROMExtras$Enemy;->x:F

    move/from16 v17, v7

    iget v7, v2, Lcom/android/settings/OneROMExtras$Enemy;->y:F

    invoke-virtual {v1, v6, v7}, Landroid/graphics/Canvas;->translate(FF)V

    .line 512
    iget v6, v2, Lcom/android/settings/OneROMExtras$Enemy;->rot:F

    invoke-virtual {v1, v6}, Landroid/graphics/Canvas;->rotate(F)V

    .line 513
    iget v6, v2, Lcom/android/settings/OneROMExtras$Enemy;->kind:I

    if-ne v6, v4, :cond_180

    .line 514
    iget-object v4, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 515
    iget-object v4, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 516
    iget-object v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    const/16 v4, 0xd2

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 517
    new-instance v3, Landroid/graphics/RectF;

    iget v4, v2, Lcom/android/settings/OneROMExtras$Enemy;->radius:F

    neg-float v4, v4

    mul-float v4, v4, v19

    iget v5, v2, Lcom/android/settings/OneROMExtras$Enemy;->radius:F

    neg-float v5, v5

    mul-float v5, v5, v19

    iget v6, v2, Lcom/android/settings/OneROMExtras$Enemy;->radius:F

    mul-float v6, v6, v19

    iget v2, v2, Lcom/android/settings/OneROMExtras$Enemy;->radius:F

    mul-float v2, v2, v19

    invoke-direct {v3, v4, v5, v6, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 518
    iget v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    const/high16 v4, 0x40800000    # 4.0f

    mul-float/2addr v2, v4

    iget v5, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v5, v4

    iget-object v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v2, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 519
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 520
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    iget v5, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float v5, v5, v16

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 521
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 522
    iget v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v2, v4

    iget v5, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v5, v4

    iget-object v4, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v2, v5, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 523
    goto :goto_1ca

    .line 524
    :cond_180
    iget v3, v2, Lcom/android/settings/OneROMExtras$Enemy;->radius:F

    .line 525
    iget-object v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 526
    iget-object v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    iget v2, v2, Lcom/android/settings/OneROMExtras$Enemy;->hp:I

    if-le v2, v4, :cond_192

    const/16 v2, -0x48b3

    goto :goto_195

    :cond_192
    const v2, -0xc28f

    :goto_195
    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 527
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    const/16 v4, 0x2d

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 528
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v5, v3, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 529
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 530
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    const v4, 0x4019999a    # 2.4f

    iget v5, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v5, v4

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 531
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    const/16 v4, 0xeb

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 532
    neg-float v2, v3

    const v4, 0x3f3851ec    # 0.72f

    mul-float/2addr v2, v4

    mul-float/2addr v4, v3

    iget-object v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    move v3, v2

    move v5, v4

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 534
    :goto_1ca
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 535
    move/from16 v7, v17

    goto/16 :goto_102

    .line 537
    :cond_1d1
    move/from16 v17, v7

    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 538
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mParticles:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1e0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_216

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/settings/OneROMExtras$Particle;

    .line 539
    iget-object v7, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    iget v14, v6, Lcom/android/settings/OneROMExtras$Particle;->color:I

    invoke-virtual {v7, v14}, Landroid/graphics/Paint;->setColor(I)V

    .line 540
    iget-object v7, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    iget v14, v6, Lcom/android/settings/OneROMExtras$Particle;->life:F

    invoke-static {v5, v14}, Ljava/lang/Math;->max(FF)F

    move-result v14

    const/high16 v19, 0x437f0000    # 255.0f

    mul-float v14, v14, v19

    float-to-int v14, v14

    invoke-virtual {v7, v14}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 541
    iget v7, v6, Lcom/android/settings/OneROMExtras$Particle;->x:F

    iget v14, v6, Lcom/android/settings/OneROMExtras$Particle;->y:F

    move/from16 v19, v8

    iget v8, v6, Lcom/android/settings/OneROMExtras$Particle;->size:F

    iget v6, v6, Lcom/android/settings/OneROMExtras$Particle;->life:F

    mul-float/2addr v8, v6

    iget-object v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v14, v8, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 542
    move/from16 v8, v19

    goto :goto_1e0

    .line 543
    :cond_216
    move/from16 v19, v8

    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 545
    iget-boolean v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mGameOver:Z

    const/high16 v7, 0x40a00000    # 5.0f

    const/high16 v8, 0x41700000    # 15.0f

    const/high16 v14, 0x41600000    # 14.0f

    if-nez v2, :cond_325

    .line 546
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 547
    iget v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipX:F

    const/high16 v20, 0x41900000    # 18.0f

    iget v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipY:F

    invoke-virtual {v1, v2, v6}, Landroid/graphics/Canvas;->translate(FF)V

    .line 548
    iget v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mBank:F

    const/high16 v6, 0x41f00000    # 30.0f

    mul-float/2addr v2, v6

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->rotate(F)V

    .line 550
    iget-boolean v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mHasShield:Z

    if-eqz v2, :cond_267

    .line 551
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 552
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    const/high16 v21, 0x40200000    # 2.5f

    iget v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float v6, v6, v21

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 553
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 554
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    const/16 v3, 0xb9

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 555
    const/high16 v2, 0x41e00000    # 28.0f

    iget v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v3, v2

    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v5, v3, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 558
    :cond_267
    long-to-double v2, v9

    const-wide v9, 0x3fa47ae147ae147bL    # 0.04

    mul-double/2addr v2, v9

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, v7

    add-float v2, v2, v19

    iget v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v2, v3

    .line 559
    iget-object v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 560
    iget-object v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v15}, Landroid/graphics/Paint;->setColor(I)V

    .line 561
    iget-object v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    const/16 v6, 0xc8

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 562
    iget v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v3, v14

    const v6, 0x3eb33333    # 0.35f

    mul-float/2addr v2, v6

    add-float/2addr v3, v2

    const/high16 v2, 0x40b00000    # 5.5f

    iget v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v6, v2

    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v3, v6, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 564
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipPath:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 565
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipPath:Landroid/graphics/Path;

    iget v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    const/high16 v6, -0x3e500000    # -22.0f

    mul-float/2addr v3, v6

    invoke-virtual {v2, v5, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 566
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipPath:Landroid/graphics/Path;

    iget v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float v3, v3, v20

    iget v9, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v9, v14

    invoke-virtual {v2, v3, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 567
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipPath:Landroid/graphics/Path;

    iget v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float v3, v3, v17

    const/high16 v9, 0x41000000    # 8.0f

    iget v10, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v10, v9

    invoke-virtual {v2, v3, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 568
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipPath:Landroid/graphics/Path;

    iget v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v3, v8

    invoke-virtual {v2, v5, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 569
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipPath:Landroid/graphics/Path;

    const/high16 v3, -0x3f400000    # -6.0f

    iget v5, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v5, v3

    const/high16 v3, 0x41000000    # 8.0f

    iget v9, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v9, v3

    invoke-virtual {v2, v5, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 570
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipPath:Landroid/graphics/Path;

    const/high16 v3, -0x3e700000    # -18.0f

    iget v5, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v5, v3

    iget v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v3, v14

    invoke-virtual {v2, v5, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 571
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipPath:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 573
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    new-instance v21, Landroid/graphics/LinearGradient;

    iget v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float v23, v3, v6

    iget v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float v25, v3, v8

    const v27, -0xff2d01

    sget-object v28, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v22, 0x0

    const/16 v24, 0x0

    const v26, -0x737d01

    invoke-direct/range {v21 .. v28}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v3, v21

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 576
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 577
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mShipPath:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 578
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 579
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_327

    .line 545
    :cond_325
    const/high16 v20, 0x41900000    # 18.0f

    .line 583
    :goto_327
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 584
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    const v3, 0x33ffffff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 585
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mExitBtn:Landroid/graphics/RectF;

    iget v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    const/high16 v5, 0x41800000    # 16.0f

    mul-float/2addr v3, v5

    iget v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v6, v5

    iget-object v9, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v6, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 587
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 588
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 589
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 590
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    const/high16 v3, 0x41500000    # 13.0f

    iget v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v6, v3

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 591
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mExitBtn:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mExitBtn:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    const/high16 v6, 0x40900000    # 4.5f

    iget v9, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v9, v6

    add-float/2addr v3, v9

    iget-object v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    const-string v9, "EXIT"

    invoke-virtual {v1, v9, v2, v3, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 593
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mExitBtn:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    iget v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v3, v7

    add-float/2addr v2, v3

    .line 594
    iget-object v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 595
    iget-object v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    iget v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v6, v8

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 596
    iget-object v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    const v6, -0x1f1901

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 597
    iget v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mScore:I

    iget v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mWave:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "SCORE "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "   WAVE "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mExitBtn:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->right:F

    iget v7, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v7, v5

    add-float/2addr v6, v7

    iget-object v7, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v6, v2, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 599
    iget-object v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    const/high16 v6, 0x41400000    # 12.0f

    iget v7, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v7, v6

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 600
    iget-object v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    const v6, -0x655a32

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 601
    iget v3, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mBest:I

    iget-boolean v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mHasShield:Z

    if-eqz v6, :cond_3e3

    const-string v6, "   [SHIELD]"

    goto :goto_3e5

    :cond_3e3
    const-string v6, ""

    :goto_3e5
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "BEST "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mExitBtn:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->right:F

    iget v7, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v7, v5

    add-float/2addr v6, v7

    iget v7, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float v7, v7, v20

    add-float/2addr v2, v7

    iget-object v7, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v6, v2, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 604
    iget-boolean v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mStarted:Z

    if-eqz v2, :cond_416

    iget-boolean v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mGameOver:Z

    if-eqz v2, :cond_53f

    .line 605
    :cond_416
    iget v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mWidth:I

    int-to-float v2, v2

    const v3, 0x3f47ae14    # 0.78f

    mul-float/2addr v2, v3

    .line 606
    const/high16 v3, 0x433e0000    # 190.0f

    iget v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v6, v3

    .line 607
    new-instance v3, Landroid/graphics/RectF;

    iget v7, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mWidth:I

    int-to-float v7, v7

    sub-float/2addr v7, v2

    mul-float v7, v7, v18

    iget v8, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mHeight:I

    int-to-float v8, v8

    sub-float/2addr v8, v6

    const v9, 0x3ef5c28f    # 0.48f

    mul-float/2addr v8, v9

    iget v9, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mWidth:I

    int-to-float v9, v9

    add-float/2addr v9, v2

    mul-float v9, v9, v18

    iget v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mHeight:I

    int-to-float v2, v2

    add-float/2addr v2, v6

    const v6, 0x3ef5c28f    # 0.48f

    mul-float/2addr v2, v6

    invoke-direct {v3, v7, v8, v9, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 610
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    const v6, -0x19efead8

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 611
    iget v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    const/high16 v6, 0x41b00000    # 22.0f

    mul-float/2addr v2, v6

    iget v7, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v7, v6

    iget-object v8, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v2, v7, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 612
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 613
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    iget v7, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float v7, v7, v16

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 614
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    const v7, -0x939c01

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 615
    iget v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v2, v6

    iget v7, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v7, v6

    iget-object v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v2, v7, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 617
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 618
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 619
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    const/high16 v6, 0x41c00000    # 24.0f

    iget v7, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v7, v6

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 620
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 621
    iget-boolean v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mGameOver:Z

    if-eqz v2, :cond_49d

    const-string v2, "GAME OVER"

    goto :goto_49f

    :cond_49d
    const-string v2, "ZETA NOVA"

    :goto_49f
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    iget v7, v3, Landroid/graphics/RectF;->top:F

    const/high16 v8, 0x42500000    # 52.0f

    iget v9, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v9, v8

    add-float/2addr v7, v9

    iget-object v8, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v6, v7, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 623
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 624
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    iget v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v6, v14

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 625
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    const v6, -0x4b3f18

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 626
    iget-boolean v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mGameOver:Z

    if-eqz v2, :cond_500

    .line 627
    iget v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mScore:I

    iget-boolean v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mNewBest:Z

    if-eqz v6, :cond_4d3

    const-string v6, "  (NEW BEST!)"

    goto :goto_4e8

    :cond_4d3
    iget v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mBest:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "  |  Best: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_4e8
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Score: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_502

    .line 628
    :cond_500
    const-string v2, "OneROM Zeta 9.5.0.2  |  Drag to steer"

    .line 629
    :goto_502
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    iget v7, v3, Landroid/graphics/RectF;->top:F

    const/high16 v8, 0x42b40000    # 90.0f

    iget v9, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v9, v8

    add-float/2addr v7, v9

    iget-object v8, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v6, v7, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 631
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 632
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    iget v4, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v4, v5

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 633
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    invoke-virtual {v2, v15}, Landroid/graphics/Paint;->setColor(I)V

    .line 634
    iget-boolean v2, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mGameOver:Z

    if-eqz v2, :cond_52c

    const-string v2, "TAP TO RETRY"

    goto :goto_52e

    :cond_52c
    const-string v2, "TAP TO LAUNCH"

    :goto_52e
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    const/high16 v5, 0x42180000    # 38.0f

    iget v6, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v6, v5

    sub-float/2addr v3, v6

    iget-object v5, v0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mText:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 637
    :cond_53f
    invoke-virtual {v0}, Lcom/android/settings/OneROMExtras$ZetaNovaView;->postInvalidateOnAnimation()V

    .line 638
    return-void

    .line 478
    :cond_543
    :goto_543
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 294
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 295
    if-lez p1, :cond_a

    if-lez p2, :cond_a

    .line 296
    invoke-direct {p0, p1, p2}, Lcom/android/settings/OneROMExtras$ZetaNovaView;->initScene(II)V

    .line 298
    :cond_a
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 7

    .line 302
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 303
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    .line 304
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    .line 306
    const/4 v3, 0x1

    if-nez v0, :cond_33

    .line 307
    iget-object v4, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mExitBtn:Landroid/graphics/RectF;

    invoke-virtual {v4, v1, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_24

    .line 308
    invoke-virtual {p0, v3}, Lcom/android/settings/OneROMExtras$ZetaNovaView;->performHapticFeedback(I)Z

    .line 309
    iget-object p1, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mOnExit:Ljava/lang/Runnable;

    if-eqz p1, :cond_23

    iget-object p1, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mOnExit:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 310
    :cond_23
    return v3

    .line 312
    :cond_24
    iget-boolean v2, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mStarted:Z

    if-eqz v2, :cond_2c

    iget-boolean v2, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mGameOver:Z

    if-eqz v2, :cond_33

    .line 313
    :cond_2c
    invoke-virtual {p0, v3}, Lcom/android/settings/OneROMExtras$ZetaNovaView;->performHapticFeedback(I)Z

    .line 314
    invoke-direct {p0}, Lcom/android/settings/OneROMExtras$ZetaNovaView;->resetGame()V

    .line 315
    return v3

    .line 318
    :cond_33
    if-eqz v0, :cond_3e

    const/4 v2, 0x2

    if-ne v0, v2, :cond_39

    goto :goto_3e

    .line 324
    :cond_39
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 319
    :cond_3e
    :goto_3e
    iget-boolean p1, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mStarted:Z

    if-eqz p1, :cond_5c

    iget-boolean p1, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mGameOver:Z

    if-nez p1, :cond_5c

    .line 320
    iget p1, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    const/high16 v0, 0x41c00000    # 24.0f

    mul-float/2addr p1, v0

    iget v2, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mWidth:I

    int-to-float v2, v2

    iget v4, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mDensity:F

    mul-float/2addr v4, v0

    sub-float/2addr v2, v4

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/android/settings/OneROMExtras$ZetaNovaView;->mTargetX:F

    .line 322
    :cond_5c
    return v3
.end method
