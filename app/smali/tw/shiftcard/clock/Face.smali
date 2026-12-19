.class Ltw/shiftcard/clock/Face;
.super Ljava/lang/Object;
.source "Face.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static color([III[F)D
    .locals 31

    .line 4
    move/from16 v0, p1

    .line 5
    const/4 v3, 0x0

    move v4, v3

    move v7, v4

    const-wide/16 v5, 0x0

    :goto_0
    const/4 v8, 0x3

    if-lt v4, v8, :cond_0

    .line 15
    int-to-double v0, v7

    div-double/2addr v5, v0

    return-wide v5

    .line 5
    :cond_0
    const/4 v9, 0x1

    move v10, v9

    :goto_1
    const/16 v11, 0x78

    if-lt v10, v11, :cond_1

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 6
    :cond_1
    int-to-double v11, v10

    const-wide/high16 v13, 0x405e000000000000L    # 120.0

    div-double/2addr v11, v13

    int-to-double v13, v4

    const-wide/high16 v15, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v13, v15

    .line 7
    aget v15, p3, v3

    float-to-double v1, v15

    const-wide/high16 v17, 0x3ff0000000000000L    # 1.0

    sub-double v19, v17, v11

    mul-double v1, v1, v19

    const/4 v15, 0x6

    aget v15, p3, v15

    move/from16 v21, v4

    float-to-double v3, v15

    mul-double/2addr v3, v11

    add-double/2addr v1, v3

    aget v3, p3, v9

    float-to-double v3, v3

    mul-double v3, v3, v19

    const/4 v15, 0x7

    aget v15, p3, v15

    move/from16 v22, v10

    float-to-double v9, v15

    mul-double/2addr v9, v11

    add-double/2addr v3, v9

    .line 8
    const/4 v9, 0x2

    aget v9, p3, v9

    float-to-double v9, v9

    mul-double v9, v9, v19

    const/4 v15, 0x4

    aget v15, p3, v15

    move-wide/from16 v23, v13

    float-to-double v13, v15

    mul-double/2addr v13, v11

    add-double/2addr v9, v13

    sub-double/2addr v9, v1

    aget v13, p3, v8

    float-to-double v13, v13

    mul-double v13, v13, v19

    const/4 v15, 0x5

    aget v15, p3, v15

    move-wide/from16 v25, v9

    float-to-double v8, v15

    mul-double/2addr v8, v11

    add-double/2addr v13, v8

    sub-double/2addr v13, v3

    .line 9
    nop

    .line 10
    const/4 v8, -0x1

    const-wide/16 v9, 0x0

    :goto_2
    const/4 v11, 0x1

    if-le v8, v11, :cond_2

    .line 14
    const-wide/high16 v1, -0x3fb2000000000000L    # -60.0

    invoke-static {v1, v2, v9, v10}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    const-wide/high16 v3, 0x404e000000000000L    # 60.0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    add-double/2addr v5, v1

    add-int/lit8 v7, v7, 0x1

    .line 5
    add-int/lit8 v10, v22, 0x1

    move v9, v11

    move/from16 v4, v21

    const/4 v3, 0x0

    const/4 v8, 0x3

    goto :goto_1

    .line 11
    :cond_2
    const-wide v27, 0x3f9cac083126e979L    # 0.028

    int-to-double v11, v8

    mul-double v11, v11, v27

    add-double v11, v23, v11

    mul-double v27, v25, v11

    move-wide/from16 v29, v5

    add-double v5, v1, v27

    double-to-int v5, v5

    mul-double/2addr v11, v13

    add-double/2addr v11, v3

    double-to-int v6, v11

    .line 12
    if-ltz v5, :cond_5

    if-ltz v6, :cond_5

    if-ge v5, v0, :cond_5

    move/from16 v11, p2

    if-lt v6, v11, :cond_3

    goto :goto_4

    .line 13
    :cond_3
    mul-int/2addr v6, v0

    add-int/2addr v6, v5

    aget v5, p0, v6

    and-int/lit16 v6, v5, 0xff

    ushr-int/lit8 v5, v5, 0x10

    and-int/lit16 v5, v5, 0xff

    sub-int/2addr v6, v5

    int-to-double v5, v6

    if-nez v8, :cond_4

    move-wide/from16 v27, v17

    goto :goto_3

    :cond_4
    const-wide/high16 v27, -0x4020000000000000L    # -0.5

    :goto_3
    mul-double v5, v5, v27

    add-double/2addr v9, v5

    goto :goto_4

    .line 12
    :cond_5
    move/from16 v11, p2

    .line 10
    :goto_4
    add-int/lit8 v8, v8, 0x1

    move-wide/from16 v5, v29

    goto :goto_2
.end method
