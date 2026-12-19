.class Ltw/shiftcard/clock/Mesh;
.super Ljava/lang/Object;
.source "Mesh.java"


# static fields
.field static final U:I = 0x40

.field static final W:I = 0x280


# instance fields
.field img:[I

.field x:[[F

.field y:[[F


# direct methods
.method constructor <init>([II)V
    .locals 6

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    iput-object p1, p0, Ltw/shiftcard/clock/Mesh;->img:[I

    add-int/lit8 p1, p2, 0x1

    const/4 v0, 0x2

    new-array v1, v0, [I

    const/4 v2, 0x1

    const/4 v3, 0x5

    aput v3, v1, v2

    const/4 v4, 0x0

    aput p1, v1, v4

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[F

    iput-object v1, p0, Ltw/shiftcard/clock/Mesh;->x:[[F

    new-array v0, v0, [I

    aput v3, v0, v2

    aput p1, v0, v4

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    iput-object v0, p0, Ltw/shiftcard/clock/Mesh;->y:[[F

    .line 7
    move v0, v4

    :goto_0
    if-le v0, p2, :cond_4

    .line 8
    move v0, v4

    :goto_1
    const/4 v1, 0x4

    if-le v0, v1, :cond_3

    .line 9
    const/4 p1, 0x0

    iput-object p1, p0, Ltw/shiftcard/clock/Mesh;->img:[I

    .line 10
    move v3, v2

    :goto_2
    if-lt v3, p2, :cond_0

    .line 13
    return-void

    .line 10
    :cond_0
    move p1, v4

    :goto_3
    if-le p1, v1, :cond_1

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 11
    :cond_1
    iget-object v0, p0, Ltw/shiftcard/clock/Mesh;->y:[[F

    add-int/lit8 v2, v3, -0x1

    aget-object v0, v0, v2

    aget v0, v0, p1

    iget-object v2, p0, Ltw/shiftcard/clock/Mesh;->y:[[F

    add-int/lit8 v5, v3, 0x1

    aget-object v2, v2, v5

    aget v2, v2, p1

    add-float/2addr v0, v2

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v0, v2

    .line 12
    iget-object v2, p0, Ltw/shiftcard/clock/Mesh;->y:[[F

    aget-object v2, v2, v3

    aget v2, v2, p1

    sub-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v5, 0x41500000    # 13.0f

    cmpl-float v2, v2, v5

    if-lez v2, :cond_2

    iget-object v2, p0, Ltw/shiftcard/clock/Mesh;->y:[[F

    aget-object v2, v2, v3

    aput v0, v2, p1

    .line 10
    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    .line 8
    :cond_3
    invoke-virtual {p0, v4, v0, p1}, Ltw/shiftcard/clock/Mesh;->trace(ZII)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 7
    :cond_4
    invoke-virtual {p0, v2, v0, v3}, Ltw/shiftcard/clock/Mesh;->trace(ZII)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method cell(IIFFF)[F
    .locals 7

    .line 40
    const/16 v0, 0x8

    new-array v1, v0, [F

    iget-object v2, p0, Ltw/shiftcard/clock/Mesh;->x:[[F

    aget-object v2, v2, p1

    aget v2, v2, p2

    const/4 v3, 0x0

    aput v2, v1, v3

    iget-object v2, p0, Ltw/shiftcard/clock/Mesh;->y:[[F

    aget-object v2, v2, p1

    aget v2, v2, p2

    const/4 v4, 0x1

    aput v2, v1, v4

    iget-object v2, p0, Ltw/shiftcard/clock/Mesh;->x:[[F

    aget-object v2, v2, p1

    add-int/lit8 v5, p2, 0x1

    aget v2, v2, v5

    const/4 v6, 0x2

    aput v2, v1, v6

    iget-object v2, p0, Ltw/shiftcard/clock/Mesh;->y:[[F

    aget-object v2, v2, p1

    aget v2, v2, v5

    const/4 v6, 0x3

    aput v2, v1, v6

    iget-object v2, p0, Ltw/shiftcard/clock/Mesh;->x:[[F

    add-int/2addr p1, v4

    aget-object v2, v2, p1

    aget v2, v2, v5

    const/4 v4, 0x4

    aput v2, v1, v4

    iget-object v2, p0, Ltw/shiftcard/clock/Mesh;->y:[[F

    aget-object v2, v2, p1

    aget v2, v2, v5

    const/4 v4, 0x5

    aput v2, v1, v4

    iget-object v2, p0, Ltw/shiftcard/clock/Mesh;->x:[[F

    aget-object v2, v2, p1

    aget v2, v2, p2

    const/4 v4, 0x6

    aput v2, v1, v4

    iget-object v2, p0, Ltw/shiftcard/clock/Mesh;->y:[[F

    aget-object p1, v2, p1

    aget p1, p1, p2

    const/4 p2, 0x7

    aput p1, v1, p2

    .line 41
    nop

    :goto_0
    if-lt v3, v0, :cond_0

    return-object v1

    :cond_0
    aget p1, v1, v3

    mul-float/2addr p1, p3

    rem-int/lit8 p2, v3, 0x2

    if-nez p2, :cond_1

    move p2, p4

    goto :goto_1

    :cond_1
    move p2, p5

    :goto_1
    add-float/2addr p1, p2

    aput p1, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method trace(ZII)V
    .locals 20

    .line 15
    move-object/from16 v0, p0

    move/from16 v1, p3

    if-eqz p1, :cond_0

    const/16 v2, 0x1b

    goto :goto_0

    :cond_0
    const/16 v2, 0x19

    :goto_0
    mul-int/lit8 v3, v2, 0x2

    const/4 v4, 0x1

    add-int/2addr v3, v4

    .line 16
    const/4 v5, 0x2

    new-array v6, v5, [I

    aput v3, v6, v4

    const/4 v7, 0x0

    aput v1, v6, v7

    sget-object v8, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v8, v6}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [[F

    new-array v8, v5, [I

    aput v3, v8, v4

    aput v1, v8, v7

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v9, v8}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [[I

    .line 17
    const/16 v9, 0x280

    if-eqz p1, :cond_1

    move v10, v9

    goto :goto_1

    :cond_1
    move v10, v4

    :goto_1
    if-eqz p1, :cond_2

    move v9, v4

    .line 18
    :cond_2
    move v11, v7

    :goto_2
    if-lt v11, v1, :cond_9

    .line 32
    move v5, v4

    move v9, v7

    :goto_3
    if-lt v5, v3, :cond_7

    .line 33
    add-int/lit8 v3, v1, -0x1

    aget-object v5, v6, v3

    aget v5, v5, v9

    int-to-float v1, v1

    div-float/2addr v5, v1

    const/high16 v1, 0x40800000    # 4.0f

    cmpl-float v1, v5, v1

    if-lez v1, :cond_3

    move v10, v4

    goto :goto_4

    :cond_3
    move v10, v7

    .line 34
    :goto_4
    nop

    :goto_5
    if-gez v3, :cond_4

    .line 38
    return-void

    .line 35
    :cond_4
    if-eqz v10, :cond_5

    sub-int v1, v9, v2

    goto :goto_6

    :cond_5
    move v1, v7

    .line 36
    :goto_6
    const/high16 v4, 0x3f000000    # 0.5f

    if-eqz p1, :cond_6

    iget-object v5, v0, Ltw/shiftcard/clock/Mesh;->y:[[F

    aget-object v5, v5, p2

    mul-int/lit8 v6, p2, 0x40

    add-int/2addr v6, v1

    int-to-float v1, v6

    add-float/2addr v1, v4

    aput v1, v5, v3

    goto :goto_7

    :cond_6
    iget-object v5, v0, Ltw/shiftcard/clock/Mesh;->x:[[F

    aget-object v5, v5, v3

    mul-int/lit8 v6, p2, 0x2

    mul-int/lit8 v6, v6, 0x40

    add-int/2addr v6, v1

    int-to-float v1, v6

    add-float/2addr v1, v4

    aput v1, v5, p2

    .line 37
    :goto_7
    aget-object v1, v8, v3

    aget v9, v1, v9

    .line 34
    add-int/lit8 v3, v3, -0x1

    goto :goto_5

    .line 32
    :cond_7
    add-int/lit8 v10, v1, -0x1

    aget-object v11, v6, v10

    aget v11, v11, v5

    aget-object v10, v6, v10

    aget v10, v10, v9

    cmpl-float v10, v11, v10

    if-lez v10, :cond_8

    move v9, v5

    :cond_8
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 18
    :cond_9
    move v12, v7

    :goto_8
    if-lt v12, v3, :cond_a

    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    .line 19
    :cond_a
    sub-int v13, v12, v2

    .line 20
    if-eqz p1, :cond_b

    move/from16 v14, p2

    goto :goto_9

    :cond_b
    mul-int/lit8 v14, p2, 0x2

    :goto_9
    mul-int/lit8 v14, v14, 0x40

    add-int/lit8 v14, v14, 0x40

    add-int/2addr v14, v13

    mul-int/2addr v14, v10

    if-eqz p1, :cond_c

    mul-int/lit8 v15, v11, 0x2

    goto :goto_a

    :cond_c
    move v15, v11

    :goto_a
    mul-int/lit8 v15, v15, 0x40

    add-int/lit8 v15, v15, 0x40

    mul-int/2addr v15, v9

    add-int/2addr v14, v15

    .line 21
    nop

    .line 22
    const/4 v15, 0x0

    const/16 v16, -0x37

    move v5, v7

    move/from16 v4, v16

    :goto_b
    const/16 v7, 0x37

    if-le v4, v7, :cond_10

    .line 26
    int-to-float v4, v5

    div-float/2addr v15, v4

    invoke-static {v13}, Ljava/lang/Math;->abs(I)I

    move-result v4

    int-to-float v4, v4

    const v5, 0x3df5c28f    # 0.12f

    mul-float/2addr v4, v5

    sub-float v7, v15, v4

    .line 27
    if-nez v11, :cond_d

    aget-object v4, v6, v11

    aput v7, v4, v12

    goto :goto_d

    .line 28
    :cond_d
    add-int/lit8 v4, v12, -0xa

    const/4 v5, 0x0

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    const v5, -0x39e3c000    # -10000.0f

    :goto_c
    add-int/lit8 v13, v3, -0x1

    add-int/lit8 v14, v12, 0xa

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v13

    if-le v4, v13, :cond_e

    .line 31
    aget-object v4, v6, v11

    add-float/2addr v5, v7

    aput v5, v4, v12

    .line 18
    :goto_d
    add-int/lit8 v12, v12, 0x1

    const/4 v4, 0x1

    const/4 v5, 0x2

    const/4 v7, 0x0

    goto :goto_8

    .line 29
    :cond_e
    sub-int v13, v4, v12

    invoke-static {v13}, Ljava/lang/Math;->abs(I)I

    move-result v13

    add-int/lit8 v14, v11, -0x1

    aget-object v14, v6, v14

    aget v14, v14, v4

    int-to-float v13, v13

    const v15, 0x3ea3d70a    # 0.32f

    mul-float/2addr v15, v13

    sub-float/2addr v14, v15

    const v15, 0x3d3851ec    # 0.045f

    mul-float/2addr v15, v13

    mul-float/2addr v15, v13

    sub-float/2addr v14, v15

    .line 30
    cmpl-float v13, v14, v5

    if-lez v13, :cond_f

    aget-object v5, v8, v11

    aput v4, v5, v12

    move v5, v14

    .line 28
    :cond_f
    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    .line 23
    :cond_10
    if-nez v11, :cond_11

    const/4 v7, 0x2

    if-lt v4, v7, :cond_12

    :cond_11
    add-int/lit8 v7, v1, -0x1

    if-ne v11, v7, :cond_13

    const/4 v7, -0x2

    if-le v4, v7, :cond_13

    .line 22
    :cond_12
    move/from16 v19, v2

    move/from16 v18, v3

    const/4 v3, 0x0

    const/16 v17, 0x2

    goto :goto_e

    .line 24
    :cond_13
    mul-int v7, v4, v9

    add-int/2addr v7, v14

    iget-object v1, v0, Ltw/shiftcard/clock/Mesh;->img:[I

    mul-int/lit8 v18, v10, 0x6

    sub-int v19, v7, v18

    aget v1, v1, v19

    move/from16 v19, v2

    iget-object v2, v0, Ltw/shiftcard/clock/Mesh;->img:[I

    add-int v18, v7, v18

    aget v2, v2, v18

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget-object v2, v0, Ltw/shiftcard/clock/Mesh;->img:[I

    sub-int v18, v7, v10

    aget v2, v2, v18

    move/from16 v18, v3

    iget-object v3, v0, Ltw/shiftcard/clock/Mesh;->img:[I

    aget v3, v3, v7

    const/16 v17, 0x2

    mul-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    iget-object v3, v0, Ltw/shiftcard/clock/Mesh;->img:[I

    add-int/2addr v7, v10

    aget v3, v3, v7

    add-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x4

    sub-int/2addr v1, v2

    .line 25
    const/16 v2, 0x2e

    const/4 v3, 0x0

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v15, v1

    add-int/lit8 v5, v5, 0x1

    .line 22
    :goto_e
    add-int/lit8 v4, v4, 0x2

    move/from16 v1, p3

    move v7, v3

    move/from16 v3, v18

    move/from16 v2, v19

    goto/16 :goto_b
.end method
