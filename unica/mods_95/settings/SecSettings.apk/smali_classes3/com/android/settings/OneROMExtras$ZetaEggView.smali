.class final Lcom/android/settings/OneROMExtras$ZetaEggView;
.super Landroid/view/View;
.source "OneROMExtras.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/OneROMExtras;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ZetaEggView"
.end annotation


# instance fields
.field private mBurstCount:I

.field private mColorIdx:I

.field private final mPaint:Landroid/graphics/Paint;

.field private final mPalette:[I

.field private final mSparks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/settings/OneROMExtras$Spark;",
            ">;"
        }
    .end annotation
.end field

.field private mStartMs:J

.field private final mTextPaint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 6

    .line 193
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 182
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mPaint:Landroid/graphics/Paint;

    .line 183
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mTextPaint:Landroid/graphics/Paint;

    .line 184
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mSparks:Ljava/util/List;

    .line 185
    const p1, -0xc71083

    const/16 v0, -0x48b3

    const v1, -0x939c01

    const v2, -0xff2d01

    const v3, -0xa167

    filled-new-array {v1, v2, v3, p1, v0}, [I

    move-result-object p1

    iput-object p1, p0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mPalette:[I

    .line 188
    const/4 p1, 0x0

    iput p1, p0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mColorIdx:I

    .line 189
    iput p1, p0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mBurstCount:I

    .line 190
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mStartMs:J

    .line 194
    iget-object p1, p0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mTextPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 195
    return-void
.end method

.method private spawnBurst(FFI)V
    .registers 12

    .line 209
    iget-object v0, p0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mPalette:[I

    iget v1, p0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mColorIdx:I

    aget v0, v0, v1

    .line 210
    const/4 v1, 0x0

    :goto_7
    if-ge v1, p3, :cond_4d

    .line 211
    const-wide v2, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v4, v1

    mul-double/2addr v4, v2

    int-to-double v2, p3

    div-double/2addr v4, v2

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/high16 v6, 0x3fd0000000000000L    # 0.25

    mul-double/2addr v2, v6

    add-double/2addr v4, v2

    .line 212
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/high16 v6, 0x401e000000000000L    # 7.5

    mul-double/2addr v2, v6

    double-to-float v2, v2

    const/high16 v3, 0x40400000    # 3.0f

    add-float/2addr v2, v3

    .line 213
    new-instance v3, Lcom/android/settings/OneROMExtras$Spark;

    const/4 v6, 0x0

    invoke-direct {v3, v6}, Lcom/android/settings/OneROMExtras$Spark;-><init>(Lcom/android/settings/OneROMExtras-IA;)V

    .line 214
    iput p1, v3, Lcom/android/settings/OneROMExtras$Spark;->x:F

    .line 215
    iput p2, v3, Lcom/android/settings/OneROMExtras$Spark;->y:F

    .line 216
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v6, v2

    iput v6, v3, Lcom/android/settings/OneROMExtras$Spark;->vx:F

    .line 217
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, v2

    iput v4, v3, Lcom/android/settings/OneROMExtras$Spark;->vy:F

    .line 218
    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v3, Lcom/android/settings/OneROMExtras$Spark;->life:F

    .line 219
    iput v0, v3, Lcom/android/settings/OneROMExtras$Spark;->color:I

    .line 220
    iget-object v2, p0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mSparks:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 210
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 222
    :cond_4d
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 21

    .line 226
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0}, Lcom/android/settings/OneROMExtras$ZetaEggView;->getWidth()I

    move-result v7

    .line 227
    invoke-virtual {v0}, Lcom/android/settings/OneROMExtras$ZetaEggView;->getHeight()I

    move-result v8

    .line 228
    if-lez v7, :cond_201

    if-gtz v8, :cond_12

    goto/16 :goto_201

    .line 230
    :cond_12
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mStartMs:J

    sub-long/2addr v2, v4

    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float v9, v2, v3

    .line 231
    int-to-float v2, v7

    const/high16 v10, 0x3f000000    # 0.5f

    mul-float v11, v2, v10

    .line 232
    int-to-float v12, v8

    mul-float v13, v12, v10

    .line 233
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mPalette:[I

    iget v3, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mColorIdx:I

    aget v14, v2, v3

    .line 235
    const v2, -0xf2f0e6

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 237
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 238
    const/4 v2, 0x0

    :goto_3a
    const/4 v3, 0x4

    if-ge v2, v3, :cond_95

    .line 239
    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-float v3, v3

    int-to-float v4, v2

    const v5, 0x3da3d70a    # 0.08f

    mul-float/2addr v5, v4

    const v6, 0x3e4ccccd    # 0.2f

    add-float/2addr v5, v6

    mul-float/2addr v3, v5

    const/high16 v5, 0x40200000    # 2.5f

    mul-float/2addr v5, v9

    add-float/2addr v5, v4

    float-to-double v4, v5

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    const/high16 v5, 0x40c00000    # 6.0f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    .line 240
    iget-object v4, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mPaint:Landroid/graphics/Paint;

    const/high16 v5, 0x40600000    # 3.5f

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 241
    iget-object v4, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v14}, Landroid/graphics/Paint;->setColor(I)V

    .line 242
    iget-object v4, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mPaint:Landroid/graphics/Paint;

    mul-int/lit8 v5, v2, 0x23

    add-int/lit8 v5, v5, 0x46

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 243
    move v4, v2

    new-instance v2, Landroid/graphics/RectF;

    sub-float v5, v11, v3

    sub-float v6, v13, v3

    move/from16 v16, v10

    add-float v10, v11, v3

    add-float/2addr v3, v13

    invoke-direct {v2, v5, v6, v10, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 244
    mul-int/lit8 v3, v4, 0x19

    add-int/lit8 v3, v3, 0x28

    int-to-float v3, v3

    mul-float/2addr v3, v9

    const/high16 v5, 0x43b40000    # 360.0f

    rem-float/2addr v3, v5

    const/4 v5, 0x0

    iget-object v6, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mPaint:Landroid/graphics/Paint;

    move v10, v4

    const/high16 v4, 0x43820000    # 260.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 238
    add-int/lit8 v2, v10, 0x1

    move/from16 v10, v16

    goto :goto_3a

    .line 247
    :cond_95
    move/from16 v16, v10

    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 248
    const/4 v2, 0x0

    :goto_9f
    const/16 v3, 0x8

    if-ge v2, v3, :cond_f2

    .line 249
    float-to-double v3, v9

    const-wide v5, 0x3ff6666666666666L    # 1.4

    mul-double/2addr v3, v5

    const-wide v17, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v5, v2

    mul-double v5, v5, v17

    const-wide/high16 v17, 0x4020000000000000L    # 8.0

    div-double v5, v5, v17

    add-double/2addr v3, v5

    .line 250
    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3eb851ec    # 0.36f

    mul-float/2addr v5, v6

    .line 251
    move v6, v2

    move-wide/from16 v17, v3

    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, v5

    add-float/2addr v2, v11

    .line 252
    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float/2addr v3, v5

    add-float/2addr v3, v13

    .line 253
    iget-object v4, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mPaint:Landroid/graphics/Paint;

    iget-object v5, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mPalette:[I

    iget v10, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mColorIdx:I

    add-int/2addr v10, v6

    iget-object v15, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mPalette:[I

    array-length v15, v15

    rem-int/2addr v10, v15

    aget v5, v5, v10

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 254
    iget-object v4, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mPaint:Landroid/graphics/Paint;

    const/16 v5, 0xc8

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 255
    const/high16 v4, 0x40e00000    # 7.0f

    iget-object v5, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 248
    add-int/lit8 v2, v6, 0x1

    goto :goto_9f

    .line 258
    :cond_f2
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mSparks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    :goto_fa
    if-ltz v2, :cond_15a

    .line 259
    iget-object v4, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mSparks:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/settings/OneROMExtras$Spark;

    .line 260
    iget v5, v4, Lcom/android/settings/OneROMExtras$Spark;->x:F

    iget v6, v4, Lcom/android/settings/OneROMExtras$Spark;->vx:F

    add-float/2addr v5, v6

    iput v5, v4, Lcom/android/settings/OneROMExtras$Spark;->x:F

    .line 261
    iget v5, v4, Lcom/android/settings/OneROMExtras$Spark;->y:F

    iget v6, v4, Lcom/android/settings/OneROMExtras$Spark;->vy:F

    add-float/2addr v5, v6

    iput v5, v4, Lcom/android/settings/OneROMExtras$Spark;->y:F

    .line 262
    iget v5, v4, Lcom/android/settings/OneROMExtras$Spark;->vx:F

    const v6, 0x3f75c28f    # 0.96f

    mul-float/2addr v5, v6

    iput v5, v4, Lcom/android/settings/OneROMExtras$Spark;->vx:F

    .line 263
    iget v5, v4, Lcom/android/settings/OneROMExtras$Spark;->vy:F

    mul-float/2addr v5, v6

    iput v5, v4, Lcom/android/settings/OneROMExtras$Spark;->vy:F

    .line 264
    iget v5, v4, Lcom/android/settings/OneROMExtras$Spark;->life:F

    const v6, 0x3cf5c28f    # 0.03f

    sub-float/2addr v5, v6

    iput v5, v4, Lcom/android/settings/OneROMExtras$Spark;->life:F

    .line 265
    iget v5, v4, Lcom/android/settings/OneROMExtras$Spark;->life:F

    const/4 v6, 0x0

    cmpg-float v5, v5, v6

    if-gtz v5, :cond_134

    .line 266
    iget-object v4, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mSparks:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_157

    .line 268
    :cond_134
    iget-object v5, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mPaint:Landroid/graphics/Paint;

    iget v6, v4, Lcom/android/settings/OneROMExtras$Spark;->color:I

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 269
    iget-object v5, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mPaint:Landroid/graphics/Paint;

    const/high16 v6, 0x437f0000    # 255.0f

    iget v10, v4, Lcom/android/settings/OneROMExtras$Spark;->life:F

    mul-float/2addr v10, v6

    float-to-int v6, v10

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 270
    iget v5, v4, Lcom/android/settings/OneROMExtras$Spark;->x:F

    iget v6, v4, Lcom/android/settings/OneROMExtras$Spark;->y:F

    const/high16 v10, 0x40a00000    # 5.0f

    iget v4, v4, Lcom/android/settings/OneROMExtras$Spark;->life:F

    mul-float/2addr v4, v10

    const/high16 v10, 0x40000000    # 2.0f

    add-float/2addr v4, v10

    iget-object v10, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v6, v4, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 258
    :goto_157
    add-int/lit8 v2, v2, -0x1

    goto :goto_fa

    .line 274
    :cond_15a
    const/high16 v2, 0x40800000    # 4.0f

    mul-float/2addr v9, v2

    float-to-double v4, v9

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v2, v4

    const v4, 0x3d23d70a    # 0.04f

    mul-float/2addr v2, v4

    const/high16 v4, 0x3f800000    # 1.0f

    add-float/2addr v2, v4

    .line 275
    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v4

    int-to-float v4, v4

    const v5, 0x3e23d70a    # 0.16f

    mul-float/2addr v4, v5

    mul-float/2addr v4, v2

    .line 276
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v14}, Landroid/graphics/Paint;->setColor(I)V

    .line 277
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mPaint:Landroid/graphics/Paint;

    const/16 v5, 0xeb

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 278
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v13, v4, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 280
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mTextPaint:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 281
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 282
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mTextPaint:Landroid/graphics/Paint;

    mul-float v10, v4, v16

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 283
    const v2, 0x3e2e147b    # 0.17f

    mul-float/2addr v2, v4

    add-float/2addr v13, v2

    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mTextPaint:Landroid/graphics/Paint;

    const-string v3, "ONE"

    invoke-virtual {v1, v3, v11, v13, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 285
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mTextPaint:Landroid/graphics/Paint;

    const v3, 0x3e8f5c29    # 0.28f

    mul-float/2addr v3, v4

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 286
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mTextPaint:Landroid/graphics/Paint;

    const v3, -0x1f1901

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 287
    const v2, 0x3f333333    # 0.7f

    mul-float/2addr v2, v4

    sub-float v2, v12, v2

    iget-object v3, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mTextPaint:Landroid/graphics/Paint;

    const-string v5, "ZETA 9.5.0.2  |  EXYNOS 9820"

    invoke-virtual {v1, v5, v11, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 289
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mTextPaint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 290
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mTextPaint:Landroid/graphics/Paint;

    const v3, 0x3e6147ae    # 0.22f

    mul-float/2addr v3, v4

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 291
    iget-object v2, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mTextPaint:Landroid/graphics/Paint;

    const v3, -0x655a32

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 292
    iget v2, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mBurstCount:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Tap anywhere to burst ("

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v3, 0x3e99999a    # 0.3f

    mul-float/2addr v4, v3

    sub-float/2addr v12, v4

    iget-object v3, v0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v11, v12, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 294
    invoke-virtual {v0}, Lcom/android/settings/OneROMExtras$ZetaEggView;->postInvalidateOnAnimation()V

    .line 295
    return-void

    .line 228
    :cond_201
    :goto_201
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 199
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_23

    .line 200
    iget v0, p0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mColorIdx:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iget-object v2, p0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mPalette:[I

    array-length v2, v2

    rem-int/2addr v0, v2

    iput v0, p0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mColorIdx:I

    .line 201
    iget v0, p0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mBurstCount:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/settings/OneROMExtras$ZetaEggView;->mBurstCount:I

    .line 202
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/16 v2, 0x16

    invoke-direct {p0, v0, p1, v2}, Lcom/android/settings/OneROMExtras$ZetaEggView;->spawnBurst(FFI)V

    .line 203
    return v1

    .line 205
    :cond_23
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
