.class public Ltw/shiftcard/clock/Read;
.super Ljava/lang/Object;
.source "Read.java"


# instance fields
.field w:[[F


# direct methods
.method constructor <init>(Ljava/io/InputStream;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    const/16 v0, 0x8

    new-array v1, v0, [[F

    iput-object v1, p0, Ltw/shiftcard/clock/Read;->w:[[F

    .line 7
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/DataInputStream;

    new-instance v3, Ljava/io/BufferedInputStream;

    invoke-direct {v3, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 8
    :try_start_1
    new-array p1, v0, [I

    fill-array-data p1, :array_0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    if-lt v4, v0, :cond_0

    .line 9
    :try_start_2
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    .line 8
    :cond_0
    :try_start_3
    aget v6, p1, v4

    .line 9
    iget-object v7, p0, Ltw/shiftcard/clock/Read;->w:[[F

    add-int/lit8 v8, v5, 0x1

    new-array v9, v6, [F

    aput-object v9, v7, v5

    move v5, v3

    :goto_1
    if-lt v5, v6, :cond_1

    .line 8
    add-int/lit8 v4, v4, 0x1

    move v5, v8

    goto :goto_0

    .line 9
    :cond_1
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readFloat()F

    move-result v7

    aput v7, v9, v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :catchall_0
    move-exception p1

    move-object v1, p1

    :try_start_4
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V

    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception p1

    if-eqz v1, :cond_3

    if-eq v1, p1, :cond_2

    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    move-object p1, v1

    :cond_3
    throw p1

    :array_0
    .array-data 4
        0x6c
        0xc
        0xa20
        0x18
        0x21c0
        0x28
        0x7bc0
        0x2c
    .end array-data
.end method

.method static day([Ljava/lang/String;)I
    .locals 4

    .line 57
    invoke-static {p0}, Ltw/shiftcard/clock/Read;->overlap([Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    aget-object v0, p0, v1

    const/4 v2, 0x1

    aget-object v2, p0, v2

    invoke-static {v0, v2}, Ltw/shiftcard/clock/Read;->shift(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v2, 0x2

    aget-object v2, p0, v2

    const/4 v3, 0x3

    aget-object p0, p0, v3

    invoke-static {v2, p0}, Ltw/shiftcard/clock/Read;->shift(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method static minutes(Ljava/lang/String;)I
    .locals 3

    .line 54
    const-string v0, "[0-9]{4}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    const/16 v0, 0x960

    if-ge p0, v0, :cond_2

    rem-int/lit8 v0, p0, 0x64

    const/16 v2, 0x3c

    if-lt v0, v2, :cond_1

    goto :goto_0

    :cond_1
    div-int/lit8 p0, p0, 0x64

    mul-int/2addr p0, v2

    add-int v1, p0, v0

    :cond_2
    :goto_0
    return v1
.end method

.method static overlap([Ljava/lang/String;)Z
    .locals 3

    .line 56
    const/4 v0, 0x1

    aget-object v1, p0, v0

    invoke-static {v1}, Ltw/shiftcard/clock/Read;->minutes(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_0

    const/4 v1, 0x2

    aget-object v2, p0, v1

    invoke-static {v2}, Ltw/shiftcard/clock/Read;->minutes(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_0

    aget-object v2, p0, v0

    invoke-static {v2}, Ltw/shiftcard/clock/Read;->minutes(Ljava/lang/String;)I

    move-result v2

    aget-object p0, p0, v1

    invoke-static {p0}, Ltw/shiftcard/clock/Read;->minutes(Ljava/lang/String;)I

    move-result p0

    if-le v2, p0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static shift(Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    .line 55
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-static {p0}, Ltw/shiftcard/clock/Read;->minutes(Ljava/lang/String;)I

    move-result p0

    invoke-static {p1}, Ltw/shiftcard/clock/Read;->minutes(Ljava/lang/String;)I

    move-result p1

    if-ltz p0, :cond_2

    if-le p1, p0, :cond_2

    sub-int/2addr p1, p0

    const/16 p0, 0x1e

    if-ge p1, p0, :cond_1

    goto :goto_0

    :cond_1
    sub-int/2addr p1, p0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p1, -0x1

    :goto_1
    return p1
.end method


# virtual methods
.method check([F)Ljava/lang/String;
    .locals 16

    .line 27
    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, [F->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    invoke-virtual {v0, v1}, Ltw/shiftcard/clock/Read;->predict([F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v1, ""

    return-object v1

    .line 28
    :cond_0
    nop

    .line 29
    const/4 v2, -0x1

    const/4 v3, 0x1

    filled-new-array {v2, v3}, [I

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    move v7, v3

    move v6, v4

    move v8, v6

    :goto_0
    const/4 v9, 0x2

    if-lt v6, v9, :cond_3

    .line 36
    if-lt v7, v9, :cond_1

    return-object v1

    .line 37
    :cond_1
    const-string v2, "?"

    if-ne v8, v9, :cond_2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    return-object v5

    .line 38
    :cond_2
    return-object v2

    .line 29
    :cond_3
    aget v9, v2, v6

    .line 30
    invoke-virtual/range {p1 .. p1}, [F->clone()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [F

    .line 31
    move v11, v4

    :goto_1
    const/16 v12, 0x18

    if-lt v11, v12, :cond_7

    .line 32
    invoke-virtual {v0, v10}, Ltw/shiftcard/clock/Read;->predict([F)Ljava/lang/String;

    move-result-object v9

    .line 33
    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 34
    :cond_4
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    const/4 v11, 0x4

    if-ne v10, v11, :cond_6

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_5
    move v8, v3

    move-object v5, v9

    .line 29
    :cond_6
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 31
    :cond_7
    move v12, v3

    :goto_3
    const/16 v13, 0x2f

    if-lt v12, v13, :cond_8

    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    :cond_8
    mul-int/lit8 v13, v11, 0x30

    add-int/2addr v13, v12

    aget v14, p1, v13

    add-int v15, v13, v9

    aget v15, p1, v15

    add-float/2addr v14, v15

    const/high16 v15, 0x3f000000    # 0.5f

    mul-float/2addr v14, v15

    aput v14, v10, v13

    add-int/lit8 v12, v12, 0x1

    goto :goto_3
.end method

.method conv([FIIIII)[F
    .locals 29

    .line 11
    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    mul-int v5, v1, v2

    div-int/lit8 v6, v5, 0x4

    mul-int/2addr v6, v4

    new-array v6, v6, [F

    iget-object v7, v0, Ltw/shiftcard/clock/Read;->w:[[F

    aget-object v7, v7, p6

    iget-object v8, v0, Ltw/shiftcard/clock/Read;->w:[[F

    add-int/lit8 v9, p6, 0x1

    aget-object v8, v8, v9

    .line 12
    add-int/lit8 v9, v2, 0x2

    add-int/lit8 v10, v1, 0x2

    mul-int/2addr v10, v9

    .line 13
    mul-int v11, v10, v3

    new-array v11, v11, [F

    .line 14
    const/4 v13, 0x0

    :goto_0
    if-lt v13, v3, :cond_6

    .line 15
    const/4 v14, 0x0

    :goto_1
    if-lt v14, v4, :cond_0

    .line 25
    return-object v6

    .line 16
    :cond_0
    new-array v15, v5, [F

    aget v13, v8, v14

    invoke-static {v15, v13}, Ljava/util/Arrays;->fill([FF)V

    .line 17
    const/4 v13, 0x0

    :goto_2
    if-lt v13, v3, :cond_3

    .line 23
    mul-int v13, v14, v1

    mul-int/2addr v13, v2

    div-int/lit8 v13, v13, 0x4

    .line 24
    const/4 v12, 0x0

    :goto_3
    if-lt v12, v1, :cond_1

    .line 15
    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    .line 24
    :cond_1
    const/4 v0, 0x0

    :goto_4
    if-lt v0, v2, :cond_2

    add-int/lit8 v12, v12, 0x2

    move-object/from16 v0, p0

    goto :goto_3

    :cond_2
    mul-int v16, v12, v2

    add-int v16, v16, v0

    add-int/lit8 v17, v13, 0x1

    aget v4, v15, v16

    add-int/lit8 v18, v16, 0x1

    move/from16 v19, v5

    aget v5, v15, v18

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    add-int v16, v16, v2

    aget v5, v15, v16

    add-int/lit8 v16, v16, 0x1

    move-object/from16 v18, v8

    aget v8, v15, v16

    invoke-static {v5, v8}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const/4 v5, 0x0

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    aput v4, v6, v13

    add-int/lit8 v0, v0, 0x2

    move/from16 v4, p5

    move/from16 v13, v17

    move-object/from16 v8, v18

    move/from16 v5, v19

    goto :goto_4

    .line 18
    :cond_3
    move/from16 v19, v5

    move-object/from16 v18, v8

    mul-int v0, v14, v3

    add-int/2addr v0, v13

    mul-int/lit8 v0, v0, 0x9

    .line 19
    aget v4, v7, v0

    add-int/lit8 v5, v0, 0x1

    aget v5, v7, v5

    add-int/lit8 v8, v0, 0x2

    aget v8, v7, v8

    add-int/lit8 v12, v0, 0x3

    aget v12, v7, v12

    add-int/lit8 v16, v0, 0x4

    aget v16, v7, v16

    add-int/lit8 v17, v0, 0x5

    aget v17, v7, v17

    add-int/lit8 v20, v0, 0x6

    aget v20, v7, v20

    add-int/lit8 v21, v0, 0x7

    aget v21, v7, v21

    add-int/lit8 v0, v0, 0x8

    aget v0, v7, v0

    .line 20
    const/4 v3, 0x0

    :goto_5
    if-lt v3, v1, :cond_4

    .line 17
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, p0

    move/from16 v3, p4

    move/from16 v4, p5

    move-object/from16 v8, v18

    move/from16 v5, v19

    goto/16 :goto_2

    .line 21
    :cond_4
    mul-int v22, v13, v10

    mul-int v23, v3, v9

    add-int v22, v22, v23

    mul-int v23, v3, v2

    .line 22
    move-object/from16 v24, v6

    const/4 v6, 0x0

    :goto_6
    if-lt v6, v2, :cond_5

    .line 20
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v6, v24

    goto :goto_5

    .line 22
    :cond_5
    aget v25, v15, v23

    aget v26, v11, v22

    mul-float v26, v26, v4

    add-int/lit8 v27, v22, 0x1

    aget v28, v11, v27

    mul-float v28, v28, v5

    add-float v26, v26, v28

    add-int/lit8 v28, v22, 0x2

    aget v28, v11, v28

    mul-float v28, v28, v8

    add-float v26, v26, v28

    add-int v22, v22, v9

    aget v28, v11, v22

    mul-float v28, v28, v12

    add-float v26, v26, v28

    add-int/lit8 v28, v22, 0x1

    aget v28, v11, v28

    mul-float v28, v28, v16

    add-float v26, v26, v28

    add-int/lit8 v28, v22, 0x2

    aget v28, v11, v28

    mul-float v28, v28, v17

    add-float v26, v26, v28

    add-int v22, v22, v9

    aget v28, v11, v22

    mul-float v28, v28, v20

    add-float v26, v26, v28

    add-int/lit8 v28, v22, 0x1

    aget v28, v11, v28

    mul-float v28, v28, v21

    add-float v26, v26, v28

    add-int/lit8 v22, v22, 0x2

    aget v22, v11, v22

    mul-float v22, v22, v0

    add-float v26, v26, v22

    add-float v25, v25, v26

    aput v25, v15, v23

    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v23, v23, 0x1

    move/from16 v22, v27

    goto :goto_6

    .line 14
    :cond_6
    move/from16 v19, v5

    move-object/from16 v24, v6

    move-object/from16 v18, v8

    const/4 v0, 0x0

    :goto_7
    if-lt v0, v1, :cond_7

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, p0

    move/from16 v3, p4

    move/from16 v4, p5

    move-object/from16 v8, v18

    move/from16 v5, v19

    move-object/from16 v6, v24

    goto/16 :goto_0

    :cond_7
    mul-int v3, v13, v1

    add-int/2addr v3, v0

    mul-int/2addr v3, v2

    mul-int v4, v13, v10

    add-int/lit8 v0, v0, 0x1

    mul-int v5, v0, v9

    add-int/2addr v4, v5

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v5, p1

    invoke-static {v5, v3, v11, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_7
.end method

.method predict([F)Ljava/lang/String;
    .locals 17

    .line 40
    move-object/from16 v7, p0

    move-object/from16 v1, p1

    array-length v0, v1

    const/4 v2, 0x0

    move v4, v2

    const/4 v3, 0x0

    :goto_0
    if-lt v3, v0, :cond_9

    array-length v0, v1

    int-to-float v0, v0

    div-float v5, v4, v0

    .line 41
    array-length v6, v1

    const/4 v0, 0x0

    :goto_1
    if-lt v0, v6, :cond_8

    array-length v0, v1

    int-to-float v0, v0

    div-float/2addr v2, v0

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v0, v2

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 42
    const/4 v0, 0x0

    :goto_2
    array-length v2, v1

    if-lt v0, v2, :cond_7

    .line 43
    const/16 v5, 0xc

    const/4 v6, 0x0

    const/16 v2, 0x18

    const/16 v3, 0x30

    const/4 v4, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v6}, Ltw/shiftcard/clock/Read;->conv([FIIIII)[F

    move-result-object v1

    const/16 v5, 0x18

    const/4 v6, 0x2

    const/16 v2, 0xc

    const/16 v3, 0x18

    const/16 v4, 0xc

    invoke-virtual/range {v0 .. v6}, Ltw/shiftcard/clock/Read;->conv([FIIIII)[F

    move-result-object v1

    const/16 v5, 0x28

    const/4 v6, 0x4

    const/4 v2, 0x6

    const/16 v3, 0xc

    const/16 v4, 0x18

    invoke-virtual/range {v0 .. v6}, Ltw/shiftcard/clock/Read;->conv([FIIIII)[F

    move-result-object v2

    .line 44
    nop

    .line 45
    const-string v4, ""

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    move-wide v9, v0

    move-object v11, v4

    const/4 v6, 0x0

    :goto_3
    const/4 v0, 0x4

    if-lt v6, v0, :cond_3

    .line 51
    const-string v0, "----"

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide v0, 0x3fe6666666666666L    # 0.7

    cmpl-double v0, v9, v0

    if-lez v0, :cond_0

    return-object v4

    .line 52
    :cond_0
    const-string v0, "-"

    invoke-virtual {v11, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    const-wide v0, 0x3fe0a3d70a3d70a4L    # 0.52

    cmpg-double v0, v9, v0

    if-ltz v0, :cond_2

    invoke-static {v11}, Ltw/shiftcard/clock/Read;->minutes(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_1

    goto :goto_4

    .line 53
    :cond_1
    return-object v11

    .line 52
    :cond_2
    :goto_4
    const-string v0, "?"

    return-object v0

    .line 46
    :cond_3
    nop

    .line 47
    mul-int/lit8 v12, v6, 0xb

    const v0, -0x800001

    const-wide/16 v13, 0x0

    move-wide v14, v13

    const/4 v1, 0x0

    move v13, v0

    move v0, v12

    :goto_5
    add-int/lit8 v3, v12, 0xb

    if-lt v0, v3, :cond_4

    .line 50
    float-to-double v12, v13

    invoke-static {v12, v13}, Ljava/lang/Math;->exp(D)D

    move-result-wide v12

    div-double/2addr v12, v14

    invoke-static {v9, v10, v12, v13}, Ljava/lang/Math;->min(DD)D

    move-result-wide v9

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "0123456789-"

    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 45
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 48
    :cond_4
    iget-object v3, v7, Ltw/shiftcard/clock/Read;->w:[[F

    const/4 v5, 0x7

    aget-object v3, v3, v5

    aget v3, v3, v0

    const/4 v5, 0x0

    :goto_6
    const/16 v8, 0x2d0

    if-lt v5, v8, :cond_6

    .line 49
    cmpl-float v5, v3, v13

    if-lez v5, :cond_5

    rem-int/lit8 v1, v0, 0xb

    move v13, v3

    :cond_5
    move-object v8, v4

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->exp(D)D

    move-result-wide v3

    add-double/2addr v14, v3

    .line 47
    add-int/lit8 v0, v0, 0x1

    move-object v4, v8

    goto :goto_5

    .line 48
    :cond_6
    move-object v8, v4

    aget v4, v2, v5

    move/from16 p1, v1

    iget-object v1, v7, Ltw/shiftcard/clock/Read;->w:[[F

    const/16 v16, 0x6

    aget-object v1, v1, v16

    move-object/from16 v16, v2

    mul-int/lit16 v2, v0, 0x2d0

    add-int/2addr v2, v5

    aget v1, v1, v2

    mul-float/2addr v4, v1

    add-float/2addr v3, v4

    add-int/lit8 v5, v5, 0x1

    move/from16 v1, p1

    move-object v4, v8

    move-object/from16 v2, v16

    goto :goto_6

    .line 42
    :cond_7
    aget v2, v1, v0

    sub-float v2, v5, v2

    div-float/2addr v2, v3

    const/high16 v4, 0x40400000    # 3.0f

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v4, -0x40000000    # -2.0f

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_2

    .line 41
    :cond_8
    aget v3, v1, v0

    sub-float v3, v5, v3

    mul-float/2addr v3, v3

    add-float/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1

    .line 40
    :cond_9
    aget v5, v1, v3

    add-float/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0
.end method
