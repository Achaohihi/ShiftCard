.class Ltw/shiftcard/clock/Grid;
.super Landroid/view/View;
.source "Grid.java"


# instance fields
.field count:I

.field density:F

.field drag:I

.field focus:Landroid/graphics/RectF;

.field mesh:Ltw/shiftcard/clock/Mesh;

.field p:[F

.field pen:Landroid/graphics/Paint;

.field photo:Landroid/graphics/Bitmap;

.field rows:I

.field screen:Landroid/graphics/Matrix;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/graphics/Bitmap;I)V
    .locals 1

    .line 17
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 6
    const/4 p1, 0x0

    iput p1, p0, Ltw/shiftcard/clock/Grid;->count:I

    const/4 p1, -0x1

    iput p1, p0, Ltw/shiftcard/clock/Grid;->drag:I

    const/16 p1, 0x8

    new-array p1, p1, [F

    iput-object p1, p0, Ltw/shiftcard/clock/Grid;->p:[F

    .line 16
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Ltw/shiftcard/clock/Grid;->screen:Landroid/graphics/Matrix;

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Ltw/shiftcard/clock/Grid;->pen:Landroid/graphics/Paint;

    .line 17
    iput-object p2, p0, Ltw/shiftcard/clock/Grid;->photo:Landroid/graphics/Bitmap;

    iput p3, p0, Ltw/shiftcard/clock/Grid;->rows:I

    invoke-virtual {p0}, Ltw/shiftcard/clock/Grid;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Ltw/shiftcard/clock/Grid;->density:F

    const p1, -0xefd8de

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Grid;->setBackgroundColor(I)V

    return-void
.end method


# virtual methods
.method mesh()Ltw/shiftcard/clock/Mesh;
    .locals 12

    .line 28
    iget-object v0, p0, Ltw/shiftcard/clock/Grid;->mesh:Ltw/shiftcard/clock/Mesh;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ltw/shiftcard/clock/Grid;->mesh:Ltw/shiftcard/clock/Mesh;

    return-object v0

    .line 29
    :cond_0
    iget v0, p0, Ltw/shiftcard/clock/Grid;->rows:I

    add-int/lit8 v0, v0, 0x2

    const/16 v1, 0x40

    mul-int/2addr v0, v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v9, 0x280

    invoke-static {v9, v0, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 30
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    const/16 v3, 0x200

    int-to-float v3, v3

    iget v4, p0, Ltw/shiftcard/clock/Grid;->rows:I

    mul-int/2addr v4, v1

    int-to-float v4, v4

    const/4 v5, 0x1

    invoke-virtual {p0, v3, v4, v5}, Ltw/shiftcard/clock/Grid;->project(FFZ)Landroid/graphics/Matrix;

    move-result-object v3

    int-to-float v4, v1

    invoke-virtual {v3, v4, v4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 31
    iget-object v4, p0, Ltw/shiftcard/clock/Grid;->photo:Landroid/graphics/Bitmap;

    new-instance v5, Landroid/graphics/Paint;

    const/4 v6, 0x3

    invoke-direct {v5, v6}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    mul-int/2addr v2, v3

    new-array v11, v2, [I

    iget v3, p0, Ltw/shiftcard/clock/Grid;->rows:I

    add-int/lit8 v3, v3, 0x2

    mul-int/lit8 v10, v3, 0x40

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v3, v0

    move-object v4, v11

    move v6, v9

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 32
    const/4 v1, 0x0

    :goto_0
    if-lt v1, v2, :cond_1

    .line 33
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    new-instance v0, Ltw/shiftcard/clock/Mesh;

    iget v1, p0, Ltw/shiftcard/clock/Grid;->rows:I

    invoke-direct {v0, v11, v1}, Ltw/shiftcard/clock/Mesh;-><init>([II)V

    iput-object v0, p0, Ltw/shiftcard/clock/Grid;->mesh:Ltw/shiftcard/clock/Mesh;

    iget-object v0, p0, Ltw/shiftcard/clock/Grid;->mesh:Ltw/shiftcard/clock/Mesh;

    return-object v0

    .line 32
    :cond_1
    aget v3, v11, v1

    invoke-static {v3}, Landroid/graphics/Color;->green(I)I

    move-result v3

    aput v3, v11, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method nameStrip()Landroid/graphics/Bitmap;
    .locals 6

    .line 46
    const/16 v0, 0x9e

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v2, 0x17b

    invoke-static {v2, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 47
    iget v2, p0, Ltw/shiftcard/clock/Grid;->rows:I

    mul-int/lit8 v2, v2, 0x30

    int-to-float v2, v2

    const/4 v3, 0x1

    const/high16 v4, 0x43c00000    # 384.0f

    invoke-virtual {p0, v4, v2, v3}, Ltw/shiftcard/clock/Grid;->project(FFZ)Landroid/graphics/Matrix;

    move-result-object v2

    const/high16 v3, -0x3ca90000    # -215.0f

    const/high16 v4, 0x44010000    # 516.0f

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    iget-object v3, p0, Ltw/shiftcard/clock/Grid;->photo:Landroid/graphics/Bitmap;

    new-instance v4, Landroid/graphics/Paint;

    const/4 v5, 0x3

    invoke-direct {v4, v5}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v1, v3, v2, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 21

    .line 49
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-virtual/range {p0 .. p0}, Ltw/shiftcard/clock/Grid;->getWidth()I

    move-result v8

    invoke-virtual/range {p0 .. p0}, Ltw/shiftcard/clock/Grid;->getHeight()I

    move-result v1

    iget v9, v0, Ltw/shiftcard/clock/Grid;->density:F

    .line 50
    iget-object v2, v0, Ltw/shiftcard/clock/Grid;->screen:Landroid/graphics/Matrix;

    iget-object v3, v0, Ltw/shiftcard/clock/Grid;->focus:Landroid/graphics/RectF;

    const/4 v10, 0x0

    if-eqz v3, :cond_0

    iget-object v3, v0, Ltw/shiftcard/clock/Grid;->focus:Landroid/graphics/RectF;

    goto :goto_0

    :cond_0
    new-instance v3, Landroid/graphics/RectF;

    iget-object v4, v0, Ltw/shiftcard/clock/Grid;->photo:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    iget-object v5, v0, Ltw/shiftcard/clock/Grid;->photo:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    invoke-direct {v3, v10, v10, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    :goto_0
    new-instance v4, Landroid/graphics/RectF;

    const/high16 v5, 0x41000000    # 8.0f

    mul-float v11, v9, v5

    int-to-float v12, v8

    sub-float v5, v12, v11

    int-to-float v1, v1

    sub-float/2addr v1, v11

    invoke-direct {v4, v11, v11, v5, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v1, Landroid/graphics/Matrix$ScaleToFit;->CENTER:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {v2, v3, v4, v1}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    .line 51
    iget-object v1, v0, Ltw/shiftcard/clock/Grid;->pen:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Ltw/shiftcard/clock/Grid;->pen:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Ltw/shiftcard/clock/Grid;->photo:Landroid/graphics/Bitmap;

    iget-object v2, v0, Ltw/shiftcard/clock/Grid;->screen:Landroid/graphics/Matrix;

    iget-object v3, v0, Ltw/shiftcard/clock/Grid;->pen:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 52
    iget-object v1, v0, Ltw/shiftcard/clock/Grid;->p:[F

    invoke-virtual {v1}, [F->clone()Ljava/lang/Object;

    move-result-object v1

    move-object v13, v1

    check-cast v13, [F

    iget-object v1, v0, Ltw/shiftcard/clock/Grid;->screen:Landroid/graphics/Matrix;

    invoke-virtual {v1, v13}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 53
    iget-object v1, v0, Ltw/shiftcard/clock/Grid;->pen:Landroid/graphics/Paint;

    const v2, 0x3fa66666    # 1.3f

    mul-float/2addr v2, v9

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v0, Ltw/shiftcard/clock/Grid;->pen:Landroid/graphics/Paint;

    const v2, -0xa20027

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 54
    invoke-virtual/range {p0 .. p0}, Ltw/shiftcard/clock/Grid;->valid()Z

    move-result v1

    const/high16 v14, 0x40800000    # 4.0f

    const/4 v15, 0x0

    const/16 v16, 0x2

    const/16 v17, 0x1

    if-eqz v1, :cond_5

    .line 55
    iget v1, v0, Ltw/shiftcard/clock/Grid;->rows:I

    int-to-float v1, v1

    invoke-virtual {v0, v14, v1, v15}, Ltw/shiftcard/clock/Grid;->project(FFZ)Landroid/graphics/Matrix;

    move-result-object v6

    iget-object v1, v0, Ltw/shiftcard/clock/Grid;->screen:Landroid/graphics/Matrix;

    invoke-virtual {v6, v1}, Landroid/graphics/Matrix;->postConcat(Landroid/graphics/Matrix;)Z

    .line 56
    move v5, v15

    :goto_1
    iget v1, v0, Ltw/shiftcard/clock/Grid;->rows:I

    add-int/lit8 v1, v1, 0x5

    if-le v5, v1, :cond_1

    .line 60
    goto/16 :goto_6

    .line 57
    :cond_1
    iget v1, v0, Ltw/shiftcard/clock/Grid;->rows:I

    const/4 v2, 0x4

    const/4 v3, 0x3

    if-gt v5, v1, :cond_2

    new-array v1, v2, [F

    aput v10, v1, v15

    int-to-float v2, v5

    aput v2, v1, v17

    aput v14, v1, v16

    aput v2, v1, v3

    goto :goto_2

    :cond_2
    new-array v1, v2, [F

    iget v2, v0, Ltw/shiftcard/clock/Grid;->rows:I

    sub-int v2, v5, v2

    add-int/lit8 v2, v2, -0x1

    int-to-float v2, v2

    aput v2, v1, v15

    aput v10, v1, v17

    iget v2, v0, Ltw/shiftcard/clock/Grid;->rows:I

    sub-int v2, v5, v2

    add-int/lit8 v2, v2, -0x1

    int-to-float v2, v2

    aput v2, v1, v16

    iget v2, v0, Ltw/shiftcard/clock/Grid;->rows:I

    int-to-float v2, v2

    aput v2, v1, v3

    .line 58
    :goto_2
    invoke-virtual {v6, v1}, Landroid/graphics/Matrix;->mapPoints([F)V

    iget-object v2, v0, Ltw/shiftcard/clock/Grid;->pen:Landroid/graphics/Paint;

    if-eqz v5, :cond_4

    iget v4, v0, Ltw/shiftcard/clock/Grid;->rows:I

    if-eq v5, v4, :cond_4

    iget v4, v0, Ltw/shiftcard/clock/Grid;->rows:I

    add-int/lit8 v4, v4, 0x1

    if-eq v5, v4, :cond_4

    iget v4, v0, Ltw/shiftcard/clock/Grid;->rows:I

    add-int/lit8 v4, v4, 0x5

    if-ne v5, v4, :cond_3

    goto :goto_3

    :cond_3
    const v4, -0x66ff6079

    goto :goto_4

    :cond_4
    :goto_3
    const v4, -0xff1a4d

    :goto_4
    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 59
    aget v2, v1, v15

    aget v4, v1, v17

    aget v18, v1, v16

    aget v19, v1, v3

    iget-object v3, v0, Ltw/shiftcard/clock/Grid;->pen:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move-object/from16 v20, v3

    move v3, v4

    move/from16 v4, v18

    move/from16 v18, v5

    move/from16 v5, v19

    move-object/from16 v19, v6

    move-object/from16 v6, v20

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 56
    add-int/lit8 v5, v18, 0x1

    move-object/from16 v6, v19

    goto :goto_1

    .line 60
    :cond_5
    move/from16 v10, v17

    :goto_5
    iget v1, v0, Ltw/shiftcard/clock/Grid;->count:I

    if-lt v10, v1, :cond_9

    .line 61
    :goto_6
    iget v1, v0, Ltw/shiftcard/clock/Grid;->count:I

    if-lt v15, v1, :cond_8

    .line 64
    iget v1, v0, Ltw/shiftcard/clock/Grid;->drag:I

    if-ltz v1, :cond_7

    .line 65
    iget v1, v0, Ltw/shiftcard/clock/Grid;->drag:I

    mul-int/lit8 v1, v1, 0x2

    aget v1, v13, v1

    iget v2, v0, Ltw/shiftcard/clock/Grid;->drag:I

    mul-int/lit8 v2, v2, 0x2

    add-int/lit8 v2, v2, 0x1

    aget v2, v13, v2

    const/high16 v3, 0x42800000    # 64.0f

    mul-float v10, v9, v3

    div-int/lit8 v8, v8, 0x2

    int-to-float v3, v8

    cmpl-float v3, v1, v3

    if-lez v3, :cond_6

    add-float v3, v10, v11

    move v12, v3

    goto :goto_7

    :cond_6
    sub-float/2addr v12, v10

    sub-float/2addr v12, v11

    :goto_7
    add-float/2addr v11, v10

    .line 66
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v3, v12, v11, v10, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    invoke-virtual {v7, v3}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    const/high16 v3, -0x1000000

    invoke-virtual {v7, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 67
    invoke-virtual {v7, v12, v11}, Landroid/graphics/Canvas;->translate(FF)V

    const v3, 0x40666666    # 3.6f

    invoke-virtual {v7, v3, v3}, Landroid/graphics/Canvas;->scale(FF)V

    neg-float v1, v1

    neg-float v2, v2

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v1, v0, Ltw/shiftcard/clock/Grid;->photo:Landroid/graphics/Bitmap;

    iget-object v2, v0, Ltw/shiftcard/clock/Grid;->screen:Landroid/graphics/Matrix;

    iget-object v3, v0, Ltw/shiftcard/clock/Grid;->pen:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 68
    iget-object v1, v0, Ltw/shiftcard/clock/Grid;->pen:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Ltw/shiftcard/clock/Grid;->pen:Landroid/graphics/Paint;

    const/16 v2, -0x44c7

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Ltw/shiftcard/clock/Grid;->pen:Landroid/graphics/Paint;

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, v9

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v0, Ltw/shiftcard/clock/Grid;->pen:Landroid/graphics/Paint;

    invoke-virtual {v7, v12, v11, v10, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 69
    iget-object v1, v0, Ltw/shiftcard/clock/Grid;->pen:Landroid/graphics/Paint;

    const v2, -0xb9ce

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Ltw/shiftcard/clock/Grid;->pen:Landroid/graphics/Paint;

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sub-float v2, v12, v10

    add-float v4, v12, v10

    iget-object v6, v0, Ltw/shiftcard/clock/Grid;->pen:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v11

    move v5, v11

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sub-float v3, v11, v10

    add-float v5, v11, v10

    iget-object v6, v0, Ltw/shiftcard/clock/Grid;->pen:Landroid/graphics/Paint;

    move v2, v12

    move v4, v12

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 70
    :cond_7
    return-void

    .line 62
    :cond_8
    mul-int/lit8 v1, v15, 0x2

    aget v2, v13, v1

    add-int/lit8 v1, v1, 0x1

    aget v1, v13, v1

    iget-object v3, v0, Ltw/shiftcard/clock/Grid;->pen:Landroid/graphics/Paint;

    const/16 v4, -0x39a4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v3, v9

    iget-object v4, v0, Ltw/shiftcard/clock/Grid;->pen:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v1, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 63
    iget-object v3, v0, Ltw/shiftcard/clock/Grid;->pen:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v3, v0, Ltw/shiftcard/clock/Grid;->pen:Landroid/graphics/Paint;

    const/high16 v4, 0x41500000    # 13.0f

    mul-float/2addr v4, v9

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v3, v0, Ltw/shiftcard/clock/Grid;->pen:Landroid/graphics/Paint;

    const v4, -0xefd8de

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v15, v15, 0x1

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    mul-float v4, v9, v14

    add-float/2addr v1, v4

    iget-object v4, v0, Ltw/shiftcard/clock/Grid;->pen:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v2, v1, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_6

    .line 60
    :cond_9
    mul-int/lit8 v1, v10, 0x2

    add-int/lit8 v2, v1, -0x2

    aget v2, v13, v2

    add-int/lit8 v3, v1, -0x1

    aget v3, v13, v3

    aget v4, v13, v1

    add-int/lit8 v1, v1, 0x1

    aget v5, v13, v1

    iget-object v6, v0, Ltw/shiftcard/clock/Grid;->pen:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_5
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 14

    .line 72
    const/4 v0, 0x0

    iput-object v0, p0, Ltw/shiftcard/clock/Grid;->mesh:Ltw/shiftcard/clock/Mesh;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v2, 0x2

    new-array v3, v2, [F

    const/4 v4, 0x0

    aput v1, v3, v4

    const/4 v1, 0x1

    aput p1, v3, v1

    .line 73
    if-nez v0, :cond_3

    iget p1, p0, Ltw/shiftcard/clock/Grid;->count:I

    const/4 v5, 0x4

    if-ge p1, v5, :cond_0

    iget p1, p0, Ltw/shiftcard/clock/Grid;->count:I

    add-int/lit8 v5, p1, 0x1

    iput v5, p0, Ltw/shiftcard/clock/Grid;->count:I

    iput p1, p0, Ltw/shiftcard/clock/Grid;->drag:I

    goto :goto_1

    .line 74
    :cond_0
    iget-object p1, p0, Ltw/shiftcard/clock/Grid;->p:[F

    invoke-virtual {p1}, [F->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    iget-object v6, p0, Ltw/shiftcard/clock/Grid;->screen:Landroid/graphics/Matrix;

    invoke-virtual {v6, p1}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 75
    const-wide v6, 0x7fefffffffffffffL    # Double.MAX_VALUE

    move v8, v4

    :goto_0
    if-lt v8, v5, :cond_1

    goto :goto_1

    :cond_1
    mul-int/lit8 v9, v8, 0x2

    aget v10, p1, v9

    aget v11, v3, v4

    sub-float/2addr v10, v11

    float-to-double v10, v10

    add-int/2addr v9, v1

    aget v9, p1, v9

    aget v12, v3, v1

    sub-float/2addr v9, v12

    float-to-double v12, v9

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v9

    cmpg-double v11, v9, v6

    if-gez v11, :cond_2

    iput v8, p0, Ltw/shiftcard/clock/Grid;->drag:I

    move-wide v6, v9

    :cond_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 76
    :cond_3
    :goto_1
    iget p1, p0, Ltw/shiftcard/clock/Grid;->drag:I

    if-ltz p1, :cond_4

    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iget-object v5, p0, Ltw/shiftcard/clock/Grid;->screen:Landroid/graphics/Matrix;

    invoke-virtual {v5, p1}, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z

    invoke-virtual {p1, v3}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 77
    iget-object p1, p0, Ltw/shiftcard/clock/Grid;->p:[F

    iget v5, p0, Ltw/shiftcard/clock/Grid;->drag:I

    mul-int/2addr v5, v2

    iget-object v6, p0, Ltw/shiftcard/clock/Grid;->photo:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    aget v4, v3, v4

    invoke-static {v6, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const/4 v6, 0x0

    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    aput v4, p1, v5

    iget-object p1, p0, Ltw/shiftcard/clock/Grid;->p:[F

    iget v4, p0, Ltw/shiftcard/clock/Grid;->drag:I

    mul-int/2addr v4, v2

    add-int/2addr v4, v1

    iget-object v2, p0, Ltw/shiftcard/clock/Grid;->photo:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    aget v3, v3, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v6, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    aput v2, p1, v4

    .line 78
    :cond_4
    if-eq v0, v1, :cond_5

    const/4 p1, 0x3

    if-ne v0, p1, :cond_6

    :cond_5
    const/4 p1, -0x1

    iput p1, p0, Ltw/shiftcard/clock/Grid;->drag:I

    :cond_6
    invoke-virtual {p0}, Ltw/shiftcard/clock/Grid;->invalidate()V

    return v1
.end method

.method project(FFZ)Landroid/graphics/Matrix;
    .locals 7

    .line 19
    const/16 v0, 0x8

    new-array v0, v0, [F

    const/4 v1, 0x0

    const/4 v2, 0x0

    aput v2, v0, v1

    const/4 v1, 0x1

    aput v2, v0, v1

    const/4 v1, 0x2

    aput p1, v0, v1

    const/4 v1, 0x3

    aput v2, v0, v1

    const/4 v1, 0x4

    aput p1, v0, v1

    const/4 p1, 0x5

    aput p2, v0, p1

    const/4 p1, 0x6

    aput v2, v0, p1

    const/4 p1, 0x7

    aput p2, v0, p1

    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    .line 20
    if-eqz p3, :cond_0

    iget-object p2, p0, Ltw/shiftcard/clock/Grid;->p:[F

    move-object v2, p2

    goto :goto_0

    :cond_0
    move-object v2, v0

    :goto_0
    if-eqz p3, :cond_1

    goto :goto_1

    :cond_1
    iget-object v0, p0, Ltw/shiftcard/clock/Grid;->p:[F

    :goto_1
    move-object v4, v0

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/4 v3, 0x0

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Matrix;->setPolyToPoly([FI[FII)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 21
    return-object p1

    .line 20
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method valid()Z
    .locals 9

    .line 23
    iget v0, p0, Ltw/shiftcard/clock/Grid;->count:I

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    .line 24
    :cond_0
    move v0, v2

    :goto_0
    const/16 v1, 0x8

    if-lt v0, v1, :cond_1

    .line 25
    const/4 v0, 0x1

    return v0

    .line 24
    :cond_1
    add-int/lit8 v3, v0, 0x2

    rem-int/lit8 v4, v3, 0x8

    add-int/lit8 v5, v4, 0x2

    rem-int/2addr v5, v1

    .line 25
    iget-object v1, p0, Ltw/shiftcard/clock/Grid;->p:[F

    aget v1, v1, v4

    iget-object v6, p0, Ltw/shiftcard/clock/Grid;->p:[F

    aget v6, v6, v0

    sub-float/2addr v1, v6

    iget-object v6, p0, Ltw/shiftcard/clock/Grid;->p:[F

    add-int/lit8 v7, v5, 0x1

    aget v6, v6, v7

    iget-object v7, p0, Ltw/shiftcard/clock/Grid;->p:[F

    add-int/lit8 v8, v4, 0x1

    aget v7, v7, v8

    sub-float/2addr v6, v7

    mul-float/2addr v1, v6

    iget-object v6, p0, Ltw/shiftcard/clock/Grid;->p:[F

    aget v6, v6, v8

    iget-object v7, p0, Ltw/shiftcard/clock/Grid;->p:[F

    add-int/lit8 v0, v0, 0x1

    aget v0, v7, v0

    sub-float/2addr v6, v0

    iget-object v0, p0, Ltw/shiftcard/clock/Grid;->p:[F

    aget v0, v0, v5

    iget-object v5, p0, Ltw/shiftcard/clock/Grid;->p:[F

    aget v4, v5, v4

    sub-float/2addr v0, v4

    mul-float/2addr v6, v0

    sub-float/2addr v1, v6

    const v0, 0x453b8000    # 3000.0f

    cmpg-float v0, v1, v0

    if-gez v0, :cond_2

    return v2

    .line 24
    :cond_2
    move v0, v3

    goto :goto_0
.end method

.method warp(I)Landroid/graphics/Bitmap;
    .locals 25

    .line 35
    move-object/from16 v0, p0

    mul-int/lit8 v1, p1, 0x8

    iget v2, v0, Ltw/shiftcard/clock/Grid;->rows:I

    mul-int v2, v2, p1

    .line 36
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 37
    new-instance v3, Landroid/graphics/Paint;

    const/4 v4, 0x3

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    iget v5, v0, Ltw/shiftcard/clock/Grid;->rows:I

    mul-int/lit8 v5, v5, 0x40

    int-to-float v5, v5

    const/high16 v6, 0x44000000    # 512.0f

    const/4 v7, 0x0

    invoke-virtual {v0, v6, v5, v7}, Ltw/shiftcard/clock/Grid;->project(FFZ)Landroid/graphics/Matrix;

    move-result-object v5

    .line 38
    move v6, v7

    :goto_0
    iget v8, v0, Ltw/shiftcard/clock/Grid;->rows:I

    if-lt v6, v8, :cond_0

    .line 44
    return-object v1

    .line 38
    :cond_0
    move v14, v7

    :goto_1
    const/4 v15, 0x4

    if-lt v14, v15, :cond_1

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 39
    :cond_1
    invoke-virtual/range {p0 .. p0}, Ltw/shiftcard/clock/Grid;->mesh()Ltw/shiftcard/clock/Mesh;

    move-result-object v8

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    move v9, v6

    move v10, v14

    invoke-virtual/range {v8 .. v13}, Ltw/shiftcard/clock/Mesh;->cell(IIFFF)[F

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 40
    mul-int v9, v14, p1

    const/4 v10, 0x2

    mul-int/2addr v9, v10

    mul-int v11, v6, p1

    mul-int/lit8 v12, p1, 0x2

    add-int/2addr v12, v9

    add-int v13, v11, p1

    .line 41
    int-to-float v15, v9

    int-to-float v4, v11

    int-to-float v10, v12

    int-to-float v7, v13

    move-object/from16 v24, v1

    const/16 v1, 0x8

    new-array v1, v1, [F

    const/16 v23, 0x0

    aput v15, v1, v23

    const/16 v18, 0x1

    aput v4, v1, v18

    const/16 v17, 0x2

    aput v10, v1, v17

    const/16 v22, 0x3

    aput v4, v1, v22

    const/4 v4, 0x4

    aput v10, v1, v4

    const/4 v4, 0x5

    aput v7, v1, v4

    const/4 v4, 0x6

    aput v15, v1, v4

    const/4 v4, 0x7

    aput v7, v1, v4

    new-instance v4, Landroid/graphics/Matrix;

    invoke-direct {v4}, Landroid/graphics/Matrix;-><init>()V

    .line 42
    const/16 v20, 0x0

    const/16 v21, 0x4

    const/16 v18, 0x0

    move-object/from16 v16, v4

    move-object/from16 v17, v8

    move-object/from16 v19, v1

    invoke-virtual/range {v16 .. v21}, Landroid/graphics/Matrix;->setPolyToPoly([FI[FII)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 43
    invoke-virtual {v2}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v2, v9, v11, v12, v13}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    iget-object v1, v0, Ltw/shiftcard/clock/Grid;->photo:Landroid/graphics/Bitmap;

    invoke-virtual {v2, v1, v4, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V
    invoke-static {v1, v4, v9, v11}, Ltw/shiftcard/clock/Edge;->save(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;II)V

    invoke-virtual {v2}, Landroid/graphics/Canvas;->restore()V

    .line 38
    add-int/lit8 v14, v14, 0x1

    move/from16 v4, v22

    move/from16 v7, v23

    move-object/from16 v1, v24

    goto :goto_1

    .line 42
    :cond_2
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v1
.end method

.method zoom()V
    .locals 6

    .line 9
    iget-object v0, p0, Ltw/shiftcard/clock/Grid;->focus:Landroid/graphics/RectF;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-object v0, p0, Ltw/shiftcard/clock/Grid;->focus:Landroid/graphics/RectF;

    invoke-virtual {p0}, Ltw/shiftcard/clock/Grid;->invalidate()V

    return-void

    .line 10
    :cond_0
    invoke-virtual {p0}, Ltw/shiftcard/clock/Grid;->valid()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 11
    :cond_1
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Ltw/shiftcard/clock/Grid;->p:[F

    const/4 v2, 0x0

    aget v1, v1, v2

    iget-object v3, p0, Ltw/shiftcard/clock/Grid;->p:[F

    const/4 v4, 0x1

    aget v3, v3, v4

    iget-object v5, p0, Ltw/shiftcard/clock/Grid;->p:[F

    aget v2, v5, v2

    iget-object v5, p0, Ltw/shiftcard/clock/Grid;->p:[F

    aget v5, v5, v4

    invoke-direct {v0, v1, v3, v2, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Ltw/shiftcard/clock/Grid;->focus:Landroid/graphics/RectF;

    .line 12
    move v0, v4

    :goto_0
    const/4 v1, 0x4

    if-lt v0, v1, :cond_2

    .line 13
    iget-object v0, p0, Ltw/shiftcard/clock/Grid;->focus:Landroid/graphics/RectF;

    iget-object v1, p0, Ltw/shiftcard/clock/Grid;->focus:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    neg-float v1, v1

    const v2, 0x3df5c28f    # 0.12f

    mul-float/2addr v1, v2

    iget-object v2, p0, Ltw/shiftcard/clock/Grid;->focus:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    neg-float v2, v2

    const v3, 0x3d8f5c29    # 0.07f

    mul-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->inset(FF)V

    .line 14
    invoke-virtual {p0}, Ltw/shiftcard/clock/Grid;->invalidate()V

    .line 15
    return-void

    .line 12
    :cond_2
    iget-object v1, p0, Ltw/shiftcard/clock/Grid;->focus:Landroid/graphics/RectF;

    iget-object v2, p0, Ltw/shiftcard/clock/Grid;->p:[F

    mul-int/lit8 v3, v0, 0x2

    aget v2, v2, v3

    iget-object v5, p0, Ltw/shiftcard/clock/Grid;->p:[F

    add-int/2addr v3, v4

    aget v3, v5, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->union(FF)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
