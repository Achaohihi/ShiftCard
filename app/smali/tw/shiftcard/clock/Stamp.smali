.class Ltw/shiftcard/clock/Stamp;
.super Ljava/lang/Object;
.source "Stamp.java"


# static fields
.field static final H:I = 0x30

.field static final S:I = 0x1200

.field static final V:I = 0x5

.field static final W:I = 0x60


# direct methods
.method constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static decide([[FLjava/lang/String;)Ljava/lang/String;
    .locals 28

    .line 32
    nop

    .line 33
    const-string v0, ""

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    const/4 v3, 0x5

    move-object v6, v0

    move v7, v3

    const/4 v5, 0x0

    :goto_0
    const/4 v8, 0x4

    if-lt v5, v8, :cond_8

    .line 44
    const-string v3, "----"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "?"

    if-eqz v3, :cond_2

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v3

    if-eq v3, v8, :cond_0

    const-wide v5, 0x3fe70a3d70a3d70aL    # 0.72

    cmpg-double v1, v1, v5

    if-gez v1, :cond_1

    :cond_0
    move-object v0, v4

    :cond_1
    return-object v0

    .line 45
    :cond_2
    invoke-static {v6}, Ltw/shiftcard/clock/Read;->minutes(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_3

    return-object v4

    .line 46
    :cond_3
    move-object/from16 v9, p1

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x3

    if-lt v7, v0, :cond_4

    const-wide v10, 0x3fdeb851eb851eb8L    # 0.48

    cmpl-double v0, v1, v10

    if-ltz v0, :cond_4

    return-object v6

    .line 47
    :cond_4
    if-lt v7, v8, :cond_7

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ne v0, v8, :cond_5

    const-wide v7, 0x3feb333333333333L    # 0.85

    goto :goto_1

    :cond_5
    const-wide v7, 0x3fe6666666666666L    # 0.7

    :goto_1
    cmpg-double v0, v1, v7

    if-gez v0, :cond_6

    goto :goto_2

    .line 48
    :cond_6
    return-object v6

    .line 47
    :cond_7
    :goto_2
    return-object v4

    .line 34
    :cond_8
    move-object/from16 v9, p1

    const/16 v8, 0xb

    new-array v10, v8, [D

    new-array v11, v8, [I

    .line 35
    const/4 v12, 0x0

    :goto_3
    const/4 v13, 0x1

    if-lt v12, v3, :cond_b

    .line 42
    const/4 v12, 0x0

    :goto_4
    if-lt v13, v8, :cond_9

    .line 43
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v8, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "0123456789-"

    invoke-virtual {v6, v12}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    aget-wide v13, v10, v12

    invoke-static {v1, v2, v13, v14}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    aget v8, v11, v12

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 33
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 42
    :cond_9
    aget-wide v14, v10, v13

    aget-wide v16, v10, v12

    cmpl-double v14, v14, v16

    if-lez v14, :cond_a

    move v12, v13

    :cond_a
    add-int/lit8 v13, v13, 0x1

    goto :goto_4

    .line 36
    :cond_b
    aget-object v14, p0, v12

    mul-int/lit8 v15, v5, 0xb

    .line 37
    move v3, v13

    const/16 v17, 0x0

    :goto_5
    if-lt v3, v8, :cond_e

    .line 38
    aget v3, v11, v17

    add-int/2addr v3, v13

    aput v3, v11, v17

    .line 39
    const-wide/16 v18, 0x0

    const/4 v3, 0x0

    :goto_6
    const-wide/high16 v20, 0x3ff4000000000000L    # 1.25

    if-lt v3, v8, :cond_d

    .line 40
    const/4 v3, 0x0

    :goto_7
    if-lt v3, v8, :cond_c

    .line 35
    add-int/lit8 v12, v12, 0x1

    const/4 v3, 0x5

    goto :goto_3

    .line 40
    :cond_c
    aget-wide v22, v10, v3

    add-int v13, v15, v3

    aget v13, v14, v13

    add-int v24, v15, v17

    aget v24, v14, v24

    sub-float v13, v13, v24

    move/from16 v25, v5

    float-to-double v4, v13

    div-double v4, v4, v20

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    div-double v4, v4, v18

    const-wide/high16 v26, 0x4014000000000000L    # 5.0

    div-double v4, v4, v26

    add-double v22, v22, v4

    aput-wide v22, v10, v3

    add-int/lit8 v3, v3, 0x1

    move/from16 v5, v25

    goto :goto_7

    .line 39
    :cond_d
    move/from16 v25, v5

    add-int v4, v15, v3

    aget v4, v14, v4

    add-int v5, v15, v17

    aget v5, v14, v5

    sub-float/2addr v4, v5

    float-to-double v4, v4

    div-double v4, v4, v20

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    add-double v18, v18, v4

    add-int/lit8 v3, v3, 0x1

    move/from16 v5, v25

    goto :goto_6

    .line 37
    :cond_e
    move/from16 v25, v5

    add-int v4, v15, v3

    aget v4, v14, v4

    add-int v5, v15, v17

    aget v5, v14, v5

    cmpl-float v4, v4, v5

    if-lez v4, :cond_f

    move/from16 v17, v3

    :cond_f
    add-int/lit8 v3, v3, 0x1

    move/from16 v5, v25

    goto :goto_5
.end method

.method static prepare([I[F)V
    .locals 19

    .line 7
    const/16 v0, 0x1200

    new-array v0, v0, [F

    .line 8
    const-wide/16 v1, 0x0

    move-wide v4, v1

    const/4 v6, 0x0

    :goto_0
    const/16 v7, 0x2c

    const/4 v8, 0x4

    const/16 v9, 0x30

    const/16 v11, 0x60

    const/4 v12, 0x3

    if-lt v6, v9, :cond_b

    .line 19
    const-wide v13, 0x40aae00000000000L    # 3440.0

    div-double v15, v1, v13

    div-double/2addr v4, v13

    mul-double v1, v15, v15

    sub-double/2addr v4, v1

    const-wide/high16 v1, 0x4030000000000000L    # 16.0

    invoke-static {v1, v2, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v13

    .line 20
    const/4 v1, 0x0

    :goto_1
    const/4 v2, 0x2

    if-lt v1, v9, :cond_7

    .line 24
    const/4 v4, 0x0

    :goto_2
    if-lt v4, v9, :cond_0

    .line 30
    return-void

    .line 24
    :cond_0
    const/4 v0, 0x0

    :goto_3
    if-lt v0, v11, :cond_1

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 25
    :cond_1
    mul-int/lit8 v1, v4, 0x60

    add-int/2addr v1, v0

    .line 26
    add-int/lit16 v5, v1, 0x1200

    const/16 v6, 0xf

    if-ge v0, v6, :cond_2

    const/4 v6, 0x0

    goto :goto_4

    :cond_2
    aget v6, p1, v1

    :goto_4
    aput v6, p1, v5

    .line 27
    add-int/lit16 v5, v1, 0x2400

    if-ge v0, v2, :cond_3

    const/4 v6, 0x0

    goto :goto_5

    :cond_3
    add-int/lit8 v6, v1, -0x2

    aget v6, p1, v6

    :goto_5
    aput v6, p1, v5

    .line 28
    add-int/lit16 v5, v1, 0x3600

    const/16 v6, 0x5e

    if-lt v0, v6, :cond_4

    const/4 v6, 0x0

    goto :goto_6

    :cond_4
    add-int/lit8 v6, v1, 0x2

    aget v6, p1, v6

    :goto_6
    aput v6, p1, v5

    .line 29
    add-int/lit16 v5, v1, 0x4800

    if-lt v4, v8, :cond_6

    if-ge v4, v7, :cond_6

    const/4 v6, 0x5

    if-lt v0, v6, :cond_6

    const/16 v6, 0x5b

    if-le v0, v6, :cond_5

    goto :goto_7

    :cond_5
    aget v1, p1, v1

    goto :goto_8

    :cond_6
    :goto_7
    const/4 v1, 0x0

    :goto_8
    aput v1, p1, v5

    .line 24
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 20
    :cond_7
    const/4 v4, 0x0

    :goto_9
    if-lt v4, v11, :cond_8

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 21
    :cond_8
    mul-int/lit8 v5, v1, 0x60

    add-int/2addr v5, v4

    .line 22
    aget v6, v0, v5

    float-to-double v7, v6

    sub-double v6, v15, v7

    div-double/2addr v6, v13

    const-wide/high16 v9, 0x4008000000000000L    # 3.0

    invoke-static {v9, v10, v6, v7}, Ljava/lang/Math;->min(DD)D

    move-result-wide v6

    const-wide/high16 v9, -0x4000000000000000L    # -2.0

    invoke-static {v9, v10, v6, v7}, Ljava/lang/Math;->max(DD)D

    move-result-wide v6

    double-to-float v6, v6

    .line 23
    if-lt v1, v2, :cond_9

    const/16 v7, 0x2e

    if-ge v1, v7, :cond_9

    if-lt v4, v12, :cond_9

    const/16 v7, 0x5d

    if-lt v4, v7, :cond_a

    :cond_9
    const/4 v6, 0x0

    :cond_a
    aput v6, p1, v5

    .line 20
    add-int/lit8 v4, v4, 0x1

    const/16 v7, 0x2c

    const/4 v8, 0x4

    const/16 v9, 0x30

    goto :goto_9

    .line 8
    :cond_b
    const/4 v7, 0x0

    :goto_a
    if-lt v7, v11, :cond_c

    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    .line 9
    :cond_c
    mul-int/lit8 v8, v7, 0x8

    mul-int/lit8 v9, v6, 0x8

    .line 10
    div-int/lit8 v10, v9, 0x3

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_b
    add-int/lit8 v15, v9, 0xa

    div-int/2addr v15, v12

    if-lt v10, v15, :cond_f

    .line 15
    int-to-float v8, v13

    const/high16 v9, 0x42800000    # 64.0f

    div-float/2addr v8, v9

    sub-int/2addr v14, v13

    int-to-float v10, v14

    div-float/2addr v10, v9

    .line 16
    const v9, 0x3f6e147b    # 0.93f

    mul-float/2addr v9, v10

    const/high16 v13, 0x42300000    # 44.0f

    sub-float/2addr v10, v13

    const/high16 v13, 0x425c0000    # 55.0f

    div-float/2addr v10, v13

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {v13, v10}, Ljava/lang/Math;->min(FF)F

    move-result v10

    const/4 v15, 0x0

    invoke-static {v15, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    .line 17
    mul-int/lit8 v9, v6, 0x60

    add-int/2addr v9, v7

    aput v8, v0, v9

    .line 18
    const/4 v9, 0x4

    if-lt v6, v9, :cond_d

    const/16 v10, 0x2c

    if-ge v6, v10, :cond_e

    const/4 v13, 0x6

    if-lt v7, v13, :cond_e

    const/16 v13, 0x5c

    if-ge v7, v13, :cond_e

    float-to-double v13, v8

    add-double/2addr v1, v13

    mul-float/2addr v8, v8

    float-to-double v13, v8

    add-double/2addr v4, v13

    goto :goto_c

    :cond_d
    const/16 v10, 0x2c

    .line 8
    :cond_e
    :goto_c
    add-int/lit8 v7, v7, 0x1

    goto :goto_a

    .line 11
    :cond_f
    const/4 v15, 0x0

    const/16 v16, 0x2c

    const/16 v17, 0x4

    add-int/lit8 v3, v9, 0x8

    mul-int/lit8 v11, v10, 0x3

    add-int/lit8 v15, v11, 0x3

    invoke-static {v3, v15}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v9, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    sub-int/2addr v3, v11

    .line 12
    div-int/lit8 v11, v8, 0x3

    :goto_d
    add-int/lit8 v15, v8, 0xa

    div-int/2addr v15, v12

    if-lt v11, v15, :cond_10

    .line 10
    add-int/lit8 v10, v10, 0x1

    const/16 v11, 0x60

    goto :goto_b

    .line 13
    :cond_10
    add-int/lit8 v15, v8, 0x8

    mul-int/lit8 v12, v11, 0x3

    move-object/from16 v18, v0

    add-int/lit8 v0, v12, 0x3

    invoke-static {v15, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v8, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    sub-int/2addr v0, v12

    mul-int/2addr v0, v3

    .line 14
    mul-int/lit16 v12, v10, 0x100

    add-int/2addr v12, v11

    aget v12, p0, v12

    shr-int/lit8 v15, v12, 0x10

    and-int/lit16 v15, v15, 0xff

    mul-int/2addr v15, v0

    add-int/2addr v14, v15

    shr-int/lit8 v12, v12, 0x8

    and-int/lit16 v12, v12, 0xff

    mul-int/2addr v0, v12

    add-int/2addr v13, v0

    .line 12
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v0, v18

    const/4 v12, 0x3

    goto :goto_d
.end method
