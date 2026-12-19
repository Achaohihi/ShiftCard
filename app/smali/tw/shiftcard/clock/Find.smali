.class Ltw/shiftcard/clock/Find;
.super Ljava/lang/Object;
.source "Find.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltw/shiftcard/clock/Find$Band;,
        Ltw/shiftcard/clock/Find$Card;,
        Ltw/shiftcard/clock/Find$Line;
    }
.end annotation


# instance fields
.field g:[I

.field h:I

.field n:I

.field w:I


# direct methods
.method constructor <init>([IIII)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Ltw/shiftcard/clock/Find;->w:I

    iput p3, p0, Ltw/shiftcard/clock/Find;->h:I

    iput-object p1, p0, Ltw/shiftcard/clock/Find;->g:[I

    iput p4, p0, Ltw/shiftcard/clock/Find;->n:I

    return-void
.end method

.method static find([IIII)Ljava/util/ArrayList;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([IIII)",
            "Ljava/util/ArrayList<",
            "Ltw/shiftcard/clock/Find$Card;",
            ">;"
        }
    .end annotation

    .line 128
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 129
    const-wide/16 v1, 0x0

    move/from16 v4, p2

    move-wide v5, v1

    const/4 v7, 0x0

    move-object/from16 v1, p0

    move/from16 v2, p1

    :goto_0
    const/4 v8, 0x2

    const/4 v9, 0x1

    if-lt v7, v8, :cond_2

    .line 137
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v9

    :goto_1
    if-gez v1, :cond_0

    .line 138
    return-object v0

    .line 137
    :cond_0
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ltw/shiftcard/clock/Find$Card;

    iget-wide v2, v2, Ltw/shiftcard/clock/Find$Card;->score:D

    const-wide v7, 0x3fda3d70a3d70a3dL    # 0.41

    mul-double/2addr v7, v5

    cmpg-double v2, v2, v7

    if-gez v2, :cond_1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_1

    .line 130
    :cond_2
    new-instance v8, Ltw/shiftcard/clock/Find;

    move/from16 v10, p3

    invoke-direct {v8, v1, v2, v4, v10}, Ltw/shiftcard/clock/Find;-><init>([IIII)V

    .line 131
    invoke-virtual {v8}, Ltw/shiftcard/clock/Find;->bands()Ljava/util/ArrayList;

    move-result-object v11

    invoke-virtual {v11}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-nez v12, :cond_6

    .line 135
    if-nez v7, :cond_5

    array-length v8, v1

    new-array v8, v8, [I

    const/4 v11, 0x0

    :goto_3
    if-lt v11, v2, :cond_3

    move-object v1, v8

    move/from16 v17, v4

    move v4, v2

    move/from16 v2, v17

    goto :goto_5

    :cond_3
    const/4 v12, 0x0

    :goto_4
    if-lt v12, v4, :cond_4

    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    :cond_4
    mul-int v13, v11, v4

    add-int/2addr v13, v12

    mul-int v14, v12, v2

    add-int/2addr v14, v2

    sub-int/2addr v14, v9

    sub-int/2addr v14, v11

    aget v14, v1, v14

    aput v14, v8, v13

    add-int/lit8 v12, v12, 0x1

    goto :goto_4

    .line 129
    :cond_5
    :goto_5
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 131
    :cond_6
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ltw/shiftcard/clock/Find$Band;

    .line 132
    invoke-virtual {v8, v12}, Ltw/shiftcard/clock/Find;->solve(Ltw/shiftcard/clock/Find$Band;)Ltw/shiftcard/clock/Find$Card;

    move-result-object v12

    if-nez v12, :cond_7

    goto :goto_2

    .line 133
    :cond_7
    if-ne v7, v9, :cond_9

    const/4 v13, 0x0

    :goto_6
    const/16 v14, 0x8

    if-lt v13, v14, :cond_8

    goto :goto_7

    :cond_8
    iget-object v14, v12, Ltw/shiftcard/clock/Find$Card;->p:[F

    aget v14, v14, v13

    iget-object v15, v12, Ltw/shiftcard/clock/Find$Card;->p:[F

    int-to-float v3, v4

    iget-object v9, v12, Ltw/shiftcard/clock/Find$Card;->p:[F

    add-int/lit8 v16, v13, 0x1

    aget v9, v9, v16

    sub-float/2addr v3, v9

    aput v3, v15, v13

    iget-object v3, v12, Ltw/shiftcard/clock/Find$Card;->p:[F

    aput v14, v3, v16

    add-int/lit8 v13, v13, 0x2

    const/4 v9, 0x1

    goto :goto_6

    .line 134
    :cond_9
    :goto_7
    iput v7, v12, Ltw/shiftcard/clock/Find$Card;->rot:I

    iget-wide v13, v12, Ltw/shiftcard/clock/Find$Card;->score:D

    invoke-static {v5, v6, v13, v14}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    invoke-virtual {v0, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v9, 0x1

    goto :goto_2
.end method

.method static synthetic lambda$0(Ltw/shiftcard/clock/Find$Line;Ltw/shiftcard/clock/Find$Line;)I
    .locals 2

    .line 32
    iget-wide v0, p1, Ltw/shiftcard/clock/Find$Line;->s:D

    iget-wide p0, p0, Ltw/shiftcard/clock/Find$Line;->s:D

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Double;->compare(DD)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$1(Ltw/shiftcard/clock/Find$Band;Ltw/shiftcard/clock/Find$Band;)I
    .locals 2

    .line 60
    iget-wide v0, p1, Ltw/shiftcard/clock/Find$Band;->s:D

    iget-wide p0, p0, Ltw/shiftcard/clock/Find$Band;->s:D

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Double;->compare(DD)I

    move-result p0

    return p0
.end method


# virtual methods
.method bands()Ljava/util/ArrayList;
    .locals 35
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ltw/shiftcard/clock/Find$Band;",
            ">;"
        }
    .end annotation

    .line 45
    invoke-virtual/range {p0 .. p0}, Ltw/shiftcard/clock/Find;->vertical()Ljava/util/ArrayList;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 46
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_8

    .line 60
    new-instance v2, Ltw/shiftcard/clock/Find$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Ltw/shiftcard/clock/Find$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 61
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_3

    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Ltw/shiftcard/clock/Find$Band;

    .line 62
    iget-wide v6, v5, Ltw/shiftcard/clock/Find$Band;->s:D

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ltw/shiftcard/clock/Find$Band;

    iget-wide v8, v2, Ltw/shiftcard/clock/Find$Band;->s:D

    const-wide v10, 0x3fd47ae147ae147bL    # 0.32

    mul-double/2addr v8, v10

    const-wide v10, 0x40a1300000000000L    # 2200.0

    invoke-static {v10, v11, v8, v9}, Ljava/lang/Math;->max(DD)D

    move-result-wide v8

    cmpg-double v2, v6, v8

    if-gez v2, :cond_2

    goto :goto_3

    .line 63
    :cond_2
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_7

    .line 64
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v5, 0x4

    if-ne v2, v5, :cond_0

    .line 65
    :goto_3
    return-object v3

    .line 64
    :cond_5
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ltw/shiftcard/clock/Find$Line;

    iget-wide v7, v5, Ltw/shiftcard/clock/Find$Band;->y:D

    invoke-virtual {v6, v7, v8}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v7

    iget-object v9, v5, Ltw/shiftcard/clock/Find$Band;->l:Ltw/shiftcard/clock/Find$Line;

    iget-wide v10, v5, Ltw/shiftcard/clock/Find$Band;->y:D

    invoke-virtual {v9, v10, v11}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v9

    sub-double/2addr v7, v9

    iget-object v9, v5, Ltw/shiftcard/clock/Find$Band;->r:Ltw/shiftcard/clock/Find$Line;

    iget-wide v10, v5, Ltw/shiftcard/clock/Find$Band;->y:D

    invoke-virtual {v9, v10, v11}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v9

    iget-object v11, v5, Ltw/shiftcard/clock/Find$Band;->l:Ltw/shiftcard/clock/Find$Line;

    iget-wide v12, v5, Ltw/shiftcard/clock/Find$Band;->y:D

    invoke-virtual {v11, v12, v13}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v11

    sub-double/2addr v9, v11

    div-double/2addr v7, v9

    iget-object v9, v5, Ltw/shiftcard/clock/Find$Band;->m1:Ltw/shiftcard/clock/Find$Line;

    const-wide v10, 0x3f9eb851eb851eb8L    # 0.03

    if-nez v9, :cond_6

    const-wide v12, 0x3fd54fdf3b645a1dL    # 0.333

    sub-double v12, v7, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->abs(D)D

    move-result-wide v12

    cmpg-double v9, v12, v10

    if-gez v9, :cond_6

    iput-object v6, v5, Ltw/shiftcard/clock/Find$Band;->m1:Ltw/shiftcard/clock/Find$Line;

    :cond_6
    iget-object v9, v5, Ltw/shiftcard/clock/Find$Band;->m2:Ltw/shiftcard/clock/Find$Line;

    if-nez v9, :cond_4

    const-wide v12, 0x3fe55810624dd2f2L    # 0.667

    sub-double/2addr v7, v12

    invoke-static {v7, v8}, Ljava/lang/Math;->abs(D)D

    move-result-wide v7

    cmpg-double v7, v7, v10

    if-gez v7, :cond_4

    iput-object v6, v5, Ltw/shiftcard/clock/Find$Band;->m2:Ltw/shiftcard/clock/Find$Line;

    goto :goto_2

    .line 63
    :cond_7
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ltw/shiftcard/clock/Find$Band;

    iget-object v7, v2, Ltw/shiftcard/clock/Find$Band;->r:Ltw/shiftcard/clock/Find$Line;

    iget-wide v8, v5, Ltw/shiftcard/clock/Find$Band;->y:D

    invoke-virtual {v7, v8, v9}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v7

    iget-object v9, v5, Ltw/shiftcard/clock/Find$Band;->l:Ltw/shiftcard/clock/Find$Line;

    iget-wide v10, v5, Ltw/shiftcard/clock/Find$Band;->y:D

    invoke-virtual {v9, v10, v11}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v9

    cmpl-double v7, v7, v9

    if-lez v7, :cond_3

    iget-object v2, v2, Ltw/shiftcard/clock/Find$Band;->l:Ltw/shiftcard/clock/Find$Line;

    iget-wide v7, v5, Ltw/shiftcard/clock/Find$Band;->y:D

    invoke-virtual {v2, v7, v8}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v7

    iget-object v2, v5, Ltw/shiftcard/clock/Find$Band;->r:Ltw/shiftcard/clock/Find$Line;

    iget-wide v9, v5, Ltw/shiftcard/clock/Find$Band;->y:D

    invoke-virtual {v2, v9, v10}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v9

    cmpg-double v2, v7, v9

    if-gez v2, :cond_3

    goto/16 :goto_1

    .line 46
    :cond_8
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ltw/shiftcard/clock/Find$Line;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_4
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_9

    goto/16 :goto_0

    :cond_9
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Ltw/shiftcard/clock/Find$Line;

    .line 47
    iget-wide v4, v3, Ltw/shiftcard/clock/Find$Line;->y:D

    iget-wide v7, v6, Ltw/shiftcard/clock/Find$Line;->y:D

    add-double/2addr v4, v7

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    div-double/2addr v4, v7

    invoke-virtual {v6, v4, v5}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v7

    invoke-virtual {v3, v4, v5}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v9

    sub-double/2addr v7, v9

    const-wide/high16 v9, 0x4018000000000000L    # 6.0

    div-double v12, v7, v9

    .line 48
    const-wide/high16 v14, 0x4037000000000000L    # 23.0

    cmpg-double v14, v12, v14

    if-ltz v14, :cond_11

    move-object/from16 v14, p0

    iget v15, v14, Ltw/shiftcard/clock/Find;->h:I

    int-to-double v9, v15

    const-wide v18, 0x401b333333333333L    # 6.8

    div-double v9, v9, v18

    cmpl-double v9, v12, v9

    if-gtz v9, :cond_11

    iget-wide v9, v6, Ltw/shiftcard/clock/Find$Line;->b:D

    iget-wide v14, v3, Ltw/shiftcard/clock/Find$Line;->b:D

    sub-double/2addr v9, v14

    invoke-static {v9, v10}, Ljava/lang/Math;->abs(D)D

    move-result-wide v9

    const-wide v14, 0x3fc70a3d70a3d70aL    # 0.18

    cmpl-double v9, v9, v14

    if-gtz v9, :cond_11

    iget-wide v9, v6, Ltw/shiftcard/clock/Find$Line;->y:D

    iget-wide v14, v3, Ltw/shiftcard/clock/Find$Line;->y:D

    sub-double/2addr v9, v14

    invoke-static {v9, v10}, Ljava/lang/Math;->abs(D)D

    move-result-wide v9

    const-wide v14, 0x3fe199999999999aL    # 0.55

    mul-double/2addr v14, v7

    cmpl-double v9, v9, v14

    if-lez v9, :cond_a

    goto :goto_4

    .line 49
    :cond_a
    iget-wide v9, v3, Ltw/shiftcard/clock/Find$Line;->s:D

    iget-wide v14, v6, Ltw/shiftcard/clock/Find$Line;->s:D

    add-double/2addr v9, v14

    iget-wide v14, v3, Ltw/shiftcard/clock/Find$Line;->y:D

    move-wide/from16 v18, v9

    iget-wide v9, v6, Ltw/shiftcard/clock/Find$Line;->y:D

    add-double/2addr v14, v9

    .line 50
    const/4 v9, 0x1

    const/4 v10, 0x2

    :goto_5
    move-object/from16 v20, v2

    const/4 v2, 0x6

    if-lt v9, v2, :cond_c

    .line 58
    if-lt v10, v2, :cond_b

    new-instance v2, Ltw/shiftcard/clock/Find$Band;

    int-to-double v4, v10

    mul-double v18, v18, v4

    const-wide/high16 v7, 0x401c000000000000L    # 7.0

    div-double v7, v18, v7

    div-double v9, v14, v4

    move-object v4, v2

    move-object v5, v3

    invoke-direct/range {v4 .. v10}, Ltw/shiftcard/clock/Find$Band;-><init>(Ltw/shiftcard/clock/Find$Line;Ltw/shiftcard/clock/Find$Line;DD)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_b
    move-object/from16 v2, v20

    goto/16 :goto_4

    .line 51
    :cond_c
    invoke-virtual {v3, v4, v5}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v21

    move-object/from16 v23, v1

    int-to-double v1, v9

    mul-double v24, v1, v12

    add-double v21, v21, v24

    move-object/from16 v24, v11

    move-wide/from16 v25, v12

    iget-wide v11, v3, Ltw/shiftcard/clock/Find$Line;->b:D

    move-wide/from16 v27, v7

    iget-wide v7, v6, Ltw/shiftcard/clock/Find$Line;->b:D

    move-wide/from16 v29, v4

    iget-wide v4, v3, Ltw/shiftcard/clock/Find$Line;->b:D

    sub-double/2addr v7, v4

    mul-double/2addr v1, v7

    const-wide/high16 v4, 0x4018000000000000L    # 6.0

    div-double/2addr v1, v4

    add-double/2addr v11, v1

    .line 52
    nop

    .line 53
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-wide/16 v7, 0x0

    move-wide/from16 v16, v7

    move-wide/from16 v31, v16

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_e

    .line 57
    cmpl-double v1, v16, v7

    if-lez v1, :cond_d

    add-double v18, v18, v16

    add-double v14, v14, v31

    add-int/lit8 v10, v10, 0x1

    .line 50
    :cond_d
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v2, v20

    move-object/from16 v1, v23

    move-object/from16 v11, v24

    move-wide/from16 v12, v25

    move-wide/from16 v7, v27

    move-wide/from16 v4, v29

    goto :goto_5

    .line 53
    :cond_e
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ltw/shiftcard/clock/Find$Line;

    .line 54
    move-wide/from16 v4, v29

    invoke-virtual {v2, v4, v5}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v29

    sub-double v29, v29, v21

    invoke-static/range {v29 .. v30}, Ljava/lang/Math;->abs(D)D

    move-result-wide v29

    const-wide/high16 v33, 0x3fe8000000000000L    # 0.75

    mul-double v33, v33, v27

    iget-wide v7, v2, Ltw/shiftcard/clock/Find$Line;->b:D

    sub-double/2addr v7, v11

    invoke-static {v7, v8}, Ljava/lang/Math;->abs(D)D

    move-result-wide v7

    mul-double v33, v33, v7

    add-double v29, v29, v33

    .line 55
    const-wide v7, 0x3fceb851eb851eb8L    # 0.24

    mul-double v7, v7, v25

    cmpg-double v7, v29, v7

    if-gez v7, :cond_10

    iget-wide v7, v2, Ltw/shiftcard/clock/Find$Line;->y:D

    sub-double/2addr v7, v4

    invoke-static {v7, v8}, Ljava/lang/Math;->abs(D)D

    move-result-wide v7

    const-wide v33, 0x3fe3333333333333L    # 0.6

    mul-double v33, v33, v27

    cmpg-double v7, v7, v33

    if-gez v7, :cond_10

    .line 56
    iget-wide v7, v2, Ltw/shiftcard/clock/Find$Line;->s:D

    const-wide v33, 0x3fd1eb851eb851ecL    # 0.28

    mul-double v33, v33, v25

    div-double v29, v29, v33

    const-wide/high16 v33, 0x3ff0000000000000L    # 1.0

    sub-double v33, v33, v29

    mul-double v7, v7, v33

    cmpl-double v13, v7, v16

    if-lez v13, :cond_f

    move-object v13, v0

    move-object/from16 v29, v1

    iget-wide v0, v2, Ltw/shiftcard/clock/Find$Line;->y:D

    move-wide/from16 v31, v0

    move-wide/from16 v16, v7

    move-object v0, v13

    move-object/from16 v1, v29

    const-wide/16 v7, 0x0

    move-wide/from16 v29, v4

    const-wide/high16 v4, 0x4018000000000000L    # 6.0

    goto/16 :goto_6

    :cond_f
    move-object v13, v0

    move-object/from16 v29, v1

    goto :goto_7

    .line 55
    :cond_10
    move-object v13, v0

    move-object/from16 v29, v1

    .line 53
    :goto_7
    move-object v0, v13

    move-object/from16 v1, v29

    const-wide/16 v7, 0x0

    move-wide/from16 v29, v4

    const-wide/high16 v4, 0x4018000000000000L    # 6.0

    goto/16 :goto_6

    .line 48
    :cond_11
    move-object v13, v0

    move-object/from16 v23, v1

    move-object/from16 v20, v2

    move-object/from16 v24, v11

    goto/16 :goto_4
.end method

.method peak([DDI)D
    .locals 10

    .line 68
    invoke-static {p2, p3}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    const/4 v1, 0x0

    sub-int v2, v0, p4

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    const-wide/16 v2, 0x0

    :goto_0
    iget v4, p0, Ltw/shiftcard/clock/Find;->h:I

    add-int/lit8 v4, v4, -0x1

    add-int v5, v0, p4

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-le v1, v4, :cond_0

    return-wide v2

    :cond_0
    aget-wide v4, p1, v1

    int-to-double v6, v1

    sub-double v6, p2, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    const-wide v8, 0x3fcc28f5c28f5c29L    # 0.22

    mul-double/2addr v6, v8

    add-int/lit8 v8, p4, 0x1

    int-to-double v8, v8

    div-double/2addr v6, v8

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v8, v6

    mul-double/2addr v4, v8

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method profile(Ltw/shiftcard/clock/Find$Band;D)[D
    .locals 18

    .line 84
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Ltw/shiftcard/clock/Find;->h:I

    new-array v2, v2, [D

    iget-object v3, v1, Ltw/shiftcard/clock/Find$Band;->r:Ltw/shiftcard/clock/Find$Line;

    iget-wide v4, v1, Ltw/shiftcard/clock/Find$Band;->y:D

    invoke-virtual {v3, v4, v5}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v3

    iget-object v5, v1, Ltw/shiftcard/clock/Find$Band;->l:Ltw/shiftcard/clock/Find$Line;

    iget-wide v6, v1, Ltw/shiftcard/clock/Find$Band;->y:D

    invoke-virtual {v5, v6, v7}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v5

    sub-double/2addr v3, v5

    const-wide v5, 0x4055400000000000L    # 85.0

    div-double/2addr v3, v5

    double-to-int v3, v3

    const/4 v4, 0x3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 85
    const/4 v5, 0x0

    :goto_0
    iget v6, v0, Ltw/shiftcard/clock/Find;->h:I

    if-lt v5, v6, :cond_0

    .line 91
    return-object v2

    .line 86
    :cond_0
    iget-object v6, v1, Ltw/shiftcard/clock/Find$Band;->l:Ltw/shiftcard/clock/Find$Line;

    int-to-double v7, v5

    invoke-virtual {v6, v7, v8}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v9

    iget-object v6, v1, Ltw/shiftcard/clock/Find$Band;->r:Ltw/shiftcard/clock/Find$Line;

    invoke-virtual {v6, v7, v8}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v11

    sub-double/2addr v11, v9

    .line 87
    const/16 v6, -0x3c

    :goto_1
    const/16 v13, 0x3c

    if-le v6, v13, :cond_1

    .line 85
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 88
    :cond_1
    int-to-double v13, v6

    mul-double/2addr v13, v11

    const-wide/high16 v15, 0x4060000000000000L    # 128.0

    div-double/2addr v13, v15

    const-wide/high16 v15, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v15, v11

    add-double/2addr v15, v9

    move/from16 v17, v5

    add-double v4, v15, v13

    double-to-int v4, v4

    mul-double v13, v13, p2

    add-double/2addr v13, v7

    invoke-static {v13, v14}, Ljava/lang/Math;->round(D)J

    move-result-wide v13

    long-to-int v5, v13

    .line 89
    if-ltz v4, :cond_3

    iget v13, v0, Ltw/shiftcard/clock/Find;->w:I

    if-ge v4, v13, :cond_3

    if-lt v5, v3, :cond_3

    iget v13, v0, Ltw/shiftcard/clock/Find;->h:I

    sub-int/2addr v13, v3

    if-lt v5, v13, :cond_2

    goto :goto_2

    .line 90
    :cond_2
    iget v13, v0, Ltw/shiftcard/clock/Find;->w:I

    mul-int/2addr v5, v13

    add-int/2addr v5, v4

    aget-wide v13, v2, v17

    iget-object v4, v0, Ltw/shiftcard/clock/Find;->g:[I

    iget v15, v0, Ltw/shiftcard/clock/Find;->w:I

    mul-int/2addr v15, v3

    sub-int v15, v5, v15

    aget v4, v4, v15

    iget-object v15, v0, Ltw/shiftcard/clock/Find;->g:[I

    iget v1, v0, Ltw/shiftcard/clock/Find;->w:I

    mul-int/2addr v1, v3

    add-int/2addr v1, v5

    aget v1, v15, v1

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget-object v4, v0, Ltw/shiftcard/clock/Find;->g:[I

    aget v4, v4, v5

    sub-int/2addr v1, v4

    const/16 v4, 0x22

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v4, 0x0

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-double v4, v1

    const-wide v15, 0x405e400000000000L    # 121.0

    div-double/2addr v4, v15

    add-double/2addr v13, v4

    aput-wide v13, v2, v17

    .line 87
    :cond_3
    :goto_2
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v1, p1

    move/from16 v5, v17

    goto :goto_1
.end method

.method slopeAt(Ltw/shiftcard/clock/Find$Band;DDD)D
    .locals 29

    .line 70
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    iget-object v4, v1, Ltw/shiftcard/clock/Find$Band;->l:Ltw/shiftcard/clock/Find$Line;

    invoke-virtual {v4, v2, v3}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v4

    iget-object v6, v1, Ltw/shiftcard/clock/Find$Band;->r:Ltw/shiftcard/clock/Find$Line;

    invoke-virtual {v6, v2, v3}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v6

    add-double/2addr v4, v6

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v4, v6

    iget-object v6, v1, Ltw/shiftcard/clock/Find$Band;->r:Ltw/shiftcard/clock/Find$Line;

    invoke-virtual {v6, v2, v3}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v6

    iget-object v1, v1, Ltw/shiftcard/clock/Find$Band;->l:Ltw/shiftcard/clock/Find$Line;

    invoke-virtual {v1, v2, v3}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v8

    sub-double/2addr v6, v8

    .line 71
    const-wide v8, 0x4055400000000000L    # 85.0

    div-double v8, v6, v8

    const-wide/high16 v10, 0x4008000000000000L    # 3.0

    invoke-static {v10, v11, v8, v9}, Ljava/lang/Math;->max(DD)D

    move-result-wide v8

    double-to-int v1, v8

    .line 72
    sub-double v8, p4, p6

    const-wide/high16 v10, -0x4010000000000000L    # -1.0

    move-wide/from16 v12, p4

    :goto_0
    add-double v14, p4, p6

    cmpg-double v14, v8, v14

    if-lez v14, :cond_0

    .line 82
    return-wide v12

    .line 73
    :cond_0
    const-wide/16 v15, 0x0

    const/4 v14, 0x0

    :goto_1
    move-wide/from16 v17, v12

    const/16 v12, 0xd

    if-lt v14, v12, :cond_2

    .line 81
    cmpl-double v12, v15, v10

    if-lez v12, :cond_1

    move-wide v12, v8

    move-wide v10, v15

    goto :goto_2

    :cond_1
    move-wide/from16 v12, v17

    .line 72
    :goto_2
    const-wide v14, 0x3fe3333333333333L    # 0.6

    div-double/2addr v14, v6

    add-double/2addr v8, v14

    goto :goto_0

    .line 74
    :cond_2
    add-int/lit8 v12, v14, -0x6

    int-to-double v12, v12

    mul-double/2addr v12, v6

    const-wide/high16 v19, 0x4028000000000000L    # 12.0

    div-double v12, v12, v19

    add-double/2addr v12, v2

    .line 75
    const-wide/high16 v19, 0x4038000000000000L    # 24.0

    div-double v19, v6, v19

    sub-double v2, v12, v19

    double-to-int v2, v2

    const/4 v3, 0x0

    :goto_3
    move-wide/from16 v21, v10

    int-to-double v10, v2

    add-double v23, v12, v19

    cmpg-double v23, v10, v23

    if-ltz v23, :cond_3

    .line 80
    mul-int/2addr v3, v3

    int-to-double v2, v3

    add-double/2addr v15, v2

    .line 73
    add-int/lit8 v14, v14, 0x1

    move-wide/from16 v2, p2

    move-wide/from16 v12, v17

    move-wide/from16 v10, v21

    goto :goto_1

    .line 76
    :cond_3
    const/16 v23, -0x27

    move-wide/from16 v24, v12

    move/from16 v12, v23

    const/4 v13, 0x0

    :goto_4
    move/from16 v23, v14

    const/16 v14, 0x27

    if-le v12, v14, :cond_4

    .line 79
    invoke-static {v3, v13}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 75
    add-int/lit8 v2, v2, 0x1

    move-wide/from16 v10, v21

    move/from16 v14, v23

    move-wide/from16 v12, v24

    goto :goto_3

    .line 77
    :cond_4
    move/from16 v26, v2

    move v14, v3

    int-to-double v2, v12

    mul-double/2addr v2, v6

    const-wide/high16 v27, 0x4055000000000000L    # 84.0

    div-double v2, v2, v27

    add-double/2addr v2, v4

    double-to-int v2, v2

    move-wide/from16 v27, v6

    int-to-double v6, v2

    sub-double/2addr v6, v4

    mul-double/2addr v6, v8

    add-double/2addr v6, v10

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v6

    long-to-int v3, v6

    if-ltz v2, :cond_6

    iget v6, v0, Ltw/shiftcard/clock/Find;->w:I

    if-ge v2, v6, :cond_6

    if-lt v3, v1, :cond_6

    iget v6, v0, Ltw/shiftcard/clock/Find;->h:I

    sub-int/2addr v6, v1

    if-lt v3, v6, :cond_5

    const/4 v3, 0x0

    goto :goto_5

    .line 78
    :cond_5
    iget v6, v0, Ltw/shiftcard/clock/Find;->w:I

    mul-int/2addr v3, v6

    add-int/2addr v3, v2

    iget-object v2, v0, Ltw/shiftcard/clock/Find;->g:[I

    iget v6, v0, Ltw/shiftcard/clock/Find;->w:I

    mul-int/2addr v6, v1

    sub-int v6, v3, v6

    aget v2, v2, v6

    iget-object v6, v0, Ltw/shiftcard/clock/Find;->g:[I

    iget v7, v0, Ltw/shiftcard/clock/Find;->w:I

    mul-int/2addr v7, v1

    add-int/2addr v7, v3

    aget v6, v6, v7

    invoke-static {v2, v6}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget-object v6, v0, Ltw/shiftcard/clock/Find;->g:[I

    aget v3, v6, v3

    sub-int/2addr v2, v3

    const/16 v3, 0x20

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/2addr v13, v2

    goto :goto_5

    .line 77
    :cond_6
    const/4 v3, 0x0

    .line 76
    :goto_5
    add-int/lit8 v12, v12, 0x1

    move v3, v14

    move/from16 v14, v23

    move/from16 v2, v26

    move-wide/from16 v6, v27

    goto :goto_4
.end method

.method solve(Ltw/shiftcard/clock/Find$Band;)Ltw/shiftcard/clock/Find$Card;
    .locals 49

    .line 93
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    iget-object v0, v9, Ltw/shiftcard/clock/Find$Band;->r:Ltw/shiftcard/clock/Find$Line;

    iget-wide v1, v9, Ltw/shiftcard/clock/Find$Band;->y:D

    invoke-virtual {v0, v1, v2}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v0

    iget-object v2, v9, Ltw/shiftcard/clock/Find$Band;->l:Ltw/shiftcard/clock/Find$Line;

    iget-wide v3, v9, Ltw/shiftcard/clock/Find$Band;->y:D

    invoke-virtual {v2, v3, v4}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v2

    sub-double/2addr v0, v2

    const-wide/high16 v2, 0x4028000000000000L    # 12.0

    div-double v10, v0, v2

    .line 94
    iget-wide v2, v9, Ltw/shiftcard/clock/Find$Band;->y:D

    iget-object v0, v9, Ltw/shiftcard/clock/Find$Band;->l:Ltw/shiftcard/clock/Find$Line;

    iget-wide v0, v0, Ltw/shiftcard/clock/Find$Line;->b:D

    iget-object v4, v9, Ltw/shiftcard/clock/Find$Band;->r:Ltw/shiftcard/clock/Find$Line;

    iget-wide v4, v4, Ltw/shiftcard/clock/Find$Line;->b:D

    add-double/2addr v0, v4

    neg-double v0, v0

    const-wide/high16 v12, 0x3fe0000000000000L    # 0.5

    mul-double v4, v0, v12

    const-wide v6, 0x3fb126e978d4fdf4L    # 0.067

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {v0 .. v7}, Ltw/shiftcard/clock/Find;->slopeAt(Ltw/shiftcard/clock/Find$Band;DDD)D

    move-result-wide v0

    .line 95
    invoke-virtual {v8, v9, v0, v1}, Ltw/shiftcard/clock/Find;->profile(Ltw/shiftcard/clock/Find$Band;D)[D

    move-result-object v2

    .line 96
    const-wide v3, 0x3fb1eb851eb851ecL    # 0.07

    mul-double/2addr v3, v10

    double-to-int v3, v3

    const/4 v4, 0x1

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 97
    const-wide/16 v5, 0x0

    move-wide v15, v5

    move-wide/from16 v17, v15

    move-wide/from16 v19, v17

    const/4 v14, -0x1

    :goto_0
    const-wide/high16 v21, 0x3ff0000000000000L    # 1.0

    const/4 v7, 0x2

    if-le v14, v4, :cond_9

    .line 114
    cmpl-double v2, v15, v5

    if-nez v2, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 115
    :cond_0
    new-instance v13, Ltw/shiftcard/clock/Find$Card;

    invoke-direct {v13}, Ltw/shiftcard/clock/Find$Card;-><init>()V

    iget-wide v2, v9, Ltw/shiftcard/clock/Find$Band;->s:D

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    mul-double/2addr v2, v15

    iput-wide v2, v13, Ltw/shiftcard/clock/Find$Card;->score:D

    .line 116
    cmpl-double v2, v17, v19

    if-lez v2, :cond_1

    move v2, v4

    goto :goto_1

    :cond_1
    const/4 v2, -0x1

    :goto_1
    int-to-double v2, v2

    .line 117
    const/4 v12, 0x0

    :goto_2
    const/4 v10, 0x4

    if-lt v12, v10, :cond_2

    .line 125
    return-object v13

    .line 118
    :cond_2
    if-ge v12, v7, :cond_3

    move-wide/from16 v10, v19

    goto :goto_3

    :cond_3
    move-wide/from16 v10, v17

    :goto_3
    if-eq v12, v4, :cond_5

    if-ne v12, v7, :cond_4

    goto :goto_4

    :cond_4
    move-wide v14, v5

    goto :goto_5

    :cond_5
    :goto_4
    const-wide v14, 0x3fe5555555555555L    # 0.6666666666666666

    :goto_5
    cmpg-double v16, v2, v5

    if-gez v16, :cond_6

    sub-double v14, v21, v14

    .line 119
    :cond_6
    iget-object v5, v9, Ltw/shiftcard/clock/Find$Band;->l:Ltw/shiftcard/clock/Find$Line;

    invoke-virtual {v5, v10, v11}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v5

    iget-object v7, v9, Ltw/shiftcard/clock/Find$Band;->r:Ltw/shiftcard/clock/Find$Line;

    invoke-virtual {v7, v10, v11}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v27

    sub-double v27, v27, v5

    .line 120
    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    sub-double v29, v14, v5

    mul-double v29, v29, v27

    mul-double v29, v29, v0

    .line 121
    add-double v10, v10, v29

    .line 122
    iget-object v5, v9, Ltw/shiftcard/clock/Find$Band;->l:Ltw/shiftcard/clock/Find$Line;

    invoke-virtual {v5, v10, v11}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v5

    sub-double v27, v21, v14

    mul-double v5, v5, v27

    iget-object v7, v9, Ltw/shiftcard/clock/Find$Band;->r:Ltw/shiftcard/clock/Find$Line;

    invoke-virtual {v7, v10, v11}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v27

    mul-double v27, v27, v14

    add-double v5, v5, v27

    .line 123
    const-wide v27, 0x3fc999999999999aL    # 0.2

    cmpl-double v7, v14, v27

    if-lez v7, :cond_8

    const-wide v27, 0x3fe999999999999aL    # 0.8

    cmpg-double v7, v14, v27

    if-gez v7, :cond_8

    const-wide/high16 v23, 0x3fe0000000000000L    # 0.5

    cmpl-double v7, v14, v23

    if-lez v7, :cond_7

    iget-object v7, v9, Ltw/shiftcard/clock/Find$Band;->m2:Ltw/shiftcard/clock/Find$Line;

    goto :goto_6

    :cond_7
    iget-object v7, v9, Ltw/shiftcard/clock/Find$Band;->m1:Ltw/shiftcard/clock/Find$Line;

    :goto_6
    if-eqz v7, :cond_8

    invoke-virtual {v7, v10, v11}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v5

    .line 124
    :cond_8
    iget-object v7, v13, Ltw/shiftcard/clock/Find$Card;->p:[F

    mul-int/lit8 v14, v12, 0x2

    const-wide/high16 v15, 0x3fe0000000000000L    # 0.5

    add-double/2addr v5, v15

    double-to-float v5, v5

    aput v5, v7, v14

    iget-object v5, v13, Ltw/shiftcard/clock/Find$Card;->p:[F

    add-int/2addr v14, v4

    add-double/2addr v10, v15

    double-to-float v6, v10

    aput v6, v5, v14

    .line 117
    add-int/lit8 v12, v12, 0x1

    const-wide/16 v5, 0x0

    const/4 v7, 0x2

    goto/16 :goto_2

    .line 98
    :cond_9
    iget-wide v5, v9, Ltw/shiftcard/clock/Find$Band;->y:D

    iget v7, v8, Ltw/shiftcard/clock/Find;->n:I

    mul-int/2addr v7, v14

    int-to-double v12, v7

    mul-double/2addr v12, v10

    const-wide/high16 v24, 0x3fe0000000000000L    # 0.5

    mul-double v12, v12, v24

    add-double/2addr v5, v12

    const-wide/high16 v12, 0x4008000000000000L    # 3.0

    mul-double/2addr v12, v10

    sub-double/2addr v5, v12

    double-to-int v5, v5

    :goto_7
    int-to-double v6, v5

    move/from16 v29, v5

    iget-wide v4, v9, Ltw/shiftcard/clock/Find$Band;->y:D

    move-wide/from16 v30, v0

    iget v0, v8, Ltw/shiftcard/clock/Find;->n:I

    mul-int/2addr v0, v14

    int-to-double v0, v0

    mul-double/2addr v0, v10

    const-wide/high16 v24, 0x3fe0000000000000L    # 0.5

    mul-double v0, v0, v24

    add-double/2addr v4, v0

    add-double/2addr v4, v12

    cmpg-double v0, v6, v4

    if-ltz v0, :cond_a

    .line 97
    add-int/lit8 v14, v14, 0x2

    move-wide/from16 v12, v24

    move-wide/from16 v0, v30

    const/4 v4, 0x1

    const-wide/16 v5, 0x0

    goto/16 :goto_0

    .line 99
    :cond_a
    if-ltz v29, :cond_18

    iget v0, v8, Ltw/shiftcard/clock/Find;->h:I

    move/from16 v5, v29

    if-ge v5, v0, :cond_17

    aget-wide v0, v2, v5

    const-wide/high16 v32, 0x4000000000000000L    # 2.0

    cmpg-double v0, v0, v32

    if-ltz v0, :cond_17

    aget-wide v0, v2, v5

    add-int/lit8 v4, v5, -0x1

    move-wide/from16 v32, v12

    const/4 v12, 0x0

    invoke-static {v12, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    aget-wide v12, v2, v4

    cmpg-double v0, v0, v12

    if-ltz v0, :cond_16

    aget-wide v0, v2, v5

    iget v4, v8, Ltw/shiftcard/clock/Find;->h:I

    const/4 v12, 0x1

    sub-int/2addr v4, v12

    add-int/lit8 v12, v5, 0x1

    invoke-static {v4, v12}, Ljava/lang/Math;->min(II)I

    move-result v4

    aget-wide v12, v2, v4

    cmpg-double v0, v0, v12

    if-gez v0, :cond_b

    move v12, v3

    move-wide/from16 v41, v10

    move/from16 v38, v14

    const/16 v26, 0x2

    const/16 v27, 0x1

    goto/16 :goto_f

    .line 100
    :cond_b
    iget v0, v8, Ltw/shiftcard/clock/Find;->n:I

    mul-int/2addr v0, v14

    int-to-double v0, v0

    mul-double/2addr v0, v10

    sub-double v0, v6, v0

    iget v4, v8, Ltw/shiftcard/clock/Find;->n:I

    int-to-double v12, v4

    mul-double/2addr v12, v10

    const-wide v34, 0x3fc3333333333333L    # 0.15

    mul-double v12, v12, v34

    sub-double/2addr v0, v12

    double-to-int v0, v0

    :goto_8
    int-to-double v12, v0

    iget v1, v8, Ltw/shiftcard/clock/Find;->n:I

    mul-int/2addr v1, v14

    move v4, v14

    move-wide/from16 v36, v15

    int-to-double v14, v1

    mul-double/2addr v14, v10

    sub-double v14, v6, v14

    iget v1, v8, Ltw/shiftcard/clock/Find;->n:I

    move/from16 v29, v3

    move/from16 v38, v4

    int-to-double v3, v1

    mul-double/2addr v3, v10

    mul-double v3, v3, v34

    add-double/2addr v14, v3

    cmpg-double v1, v12, v14

    if-ltz v1, :cond_c

    move-wide/from16 v41, v10

    move/from16 v12, v29

    move-wide/from16 v15, v36

    const/16 v26, 0x2

    const/16 v27, 0x1

    goto/16 :goto_f

    .line 101
    :cond_c
    if-ltz v0, :cond_15

    iget v1, v8, Ltw/shiftcard/clock/Find;->h:I

    if-ge v0, v1, :cond_15

    aget-wide v3, v2, v0

    const-wide v14, 0x3ffccccccccccccdL    # 1.8

    cmpg-double v1, v3, v14

    if-gez v1, :cond_d

    move-wide/from16 v41, v10

    move/from16 v12, v29

    const/16 v26, 0x2

    const/16 v27, 0x1

    goto/16 :goto_c

    .line 102
    :cond_d
    sub-int v1, v5, v0

    int-to-double v3, v1

    iget v1, v8, Ltw/shiftcard/clock/Find;->n:I

    int-to-double v14, v1

    div-double/2addr v3, v14

    iget-object v1, v9, Ltw/shiftcard/clock/Find$Band;->r:Ltw/shiftcard/clock/Find$Line;

    invoke-virtual {v1, v6, v7}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v14

    iget-object v1, v9, Ltw/shiftcard/clock/Find$Band;->l:Ltw/shiftcard/clock/Find$Line;

    invoke-virtual {v1, v6, v7}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v39

    sub-double v14, v14, v39

    iget-object v1, v9, Ltw/shiftcard/clock/Find$Band;->r:Ltw/shiftcard/clock/Find$Line;

    invoke-virtual {v1, v12, v13}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v39

    iget-object v1, v9, Ltw/shiftcard/clock/Find$Band;->l:Ltw/shiftcard/clock/Find$Line;

    invoke-virtual {v1, v12, v13}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v41

    sub-double v39, v39, v41

    div-double v14, v14, v39

    .line 103
    nop

    .line 104
    const/4 v1, 0x0

    const/4 v9, 0x0

    const-wide/16 v39, 0x0

    :goto_9
    move-wide/from16 v41, v10

    iget v10, v8, Ltw/shiftcard/clock/Find;->n:I

    move-wide/from16 v43, v12

    if-le v1, v10, :cond_13

    .line 107
    int-to-double v9, v9

    iget v1, v8, Ltw/shiftcard/clock/Find;->n:I

    int-to-double v11, v1

    const-wide v45, 0x3fe7ae147ae147aeL    # 0.74

    mul-double v11, v11, v45

    cmpg-double v1, v9, v11

    if-gez v1, :cond_e

    move/from16 v12, v29

    const/16 v26, 0x2

    const/16 v27, 0x1

    goto/16 :goto_c

    .line 108
    :cond_e
    div-double v10, v3, v14

    .line 109
    iget v1, v8, Ltw/shiftcard/clock/Find;->n:I

    const/16 v12, 0xf

    if-ne v1, v12, :cond_f

    const/4 v1, 0x3

    new-array v1, v1, [D

    const/4 v13, 0x0

    aput-wide v21, v1, v13

    const-wide v14, 0x3ffa666666666666L    # 1.65

    const/16 v27, 0x1

    aput-wide v14, v1, v27

    const-wide v14, 0x400399999999999aL    # 2.45

    const/4 v9, 0x2

    aput-wide v14, v1, v9

    goto :goto_a

    :cond_f
    const/4 v9, 0x2

    const/4 v13, 0x0

    const/16 v27, 0x1

    new-array v1, v9, [D

    const-wide v14, 0x3fe6666666666666L    # 0.7

    aput-wide v14, v1, v13

    const-wide v14, 0x3ff6e147ae147ae1L    # 1.43

    aput-wide v14, v1, v27

    :goto_a
    array-length v14, v1

    move v15, v13

    :goto_b
    if-lt v15, v14, :cond_12

    .line 110
    const-wide/high16 v10, 0x4040000000000000L    # 32.0

    aget-wide v14, v2, v5

    invoke-static {v10, v11, v14, v15}, Ljava/lang/Math;->min(DD)D

    move-result-wide v10

    const-wide v14, 0x3ff999999999999aL    # 1.6

    mul-double/2addr v10, v14

    add-double v14, v6, v3

    move/from16 v1, v29

    invoke-virtual {v8, v2, v14, v15, v1}, Ltw/shiftcard/clock/Find;->peak([DDI)D

    move-result-wide v14

    const-wide v28, 0x3ffb333333333333L    # 1.7

    mul-double v14, v14, v28

    sub-double/2addr v10, v14

    add-double v39, v39, v10

    .line 111
    iget v10, v8, Ltw/shiftcard/clock/Find;->n:I

    if-ne v10, v12, :cond_10

    const-wide v10, 0x3fe6147ae147ae14L    # 0.69

    mul-double/2addr v3, v10

    add-double/2addr v3, v6

    add-int/lit8 v10, v1, 0x1

    invoke-virtual {v8, v2, v3, v4, v10}, Ltw/shiftcard/clock/Find;->peak([DDI)D

    move-result-wide v3

    add-double v39, v39, v3

    .line 112
    :cond_10
    cmpl-double v3, v39, v36

    move v12, v1

    if-lez v3, :cond_11

    move-wide/from16 v17, v6

    move/from16 v26, v9

    move-wide/from16 v15, v39

    move-wide/from16 v19, v43

    goto/16 :goto_d

    :cond_11
    move/from16 v26, v9

    goto/16 :goto_c

    .line 109
    :cond_12
    move/from16 v12, v29

    aget-wide v28, v1, v15

    mul-double v28, v28, v10

    move-wide/from16 v45, v10

    sub-double v9, v43, v28

    add-int/lit8 v11, v12, 0x1

    invoke-virtual {v8, v2, v9, v10, v11}, Ltw/shiftcard/clock/Find;->peak([DDI)D

    move-result-wide v9

    move/from16 v28, v14

    const-wide/high16 v13, 0x4033000000000000L    # 19.0

    invoke-static {v13, v14, v9, v10}, Ljava/lang/Math;->min(DD)D

    move-result-wide v9

    const-wide v13, 0x3ff7333333333333L    # 1.45

    mul-double/2addr v9, v13

    add-double v39, v39, v9

    add-int/lit8 v15, v15, 0x1

    move/from16 v29, v12

    move/from16 v14, v28

    move-wide/from16 v10, v45

    const/4 v9, 0x2

    const/16 v12, 0xf

    const/4 v13, 0x0

    goto :goto_b

    .line 105
    :cond_13
    move/from16 v12, v29

    const/16 v26, 0x2

    const/16 v27, 0x1

    int-to-double v11, v1

    mul-double v45, v3, v11

    sub-double v47, v21, v14

    mul-double v47, v47, v11

    iget v10, v8, Ltw/shiftcard/clock/Find;->n:I

    int-to-double v10, v10

    div-double v47, v47, v10

    add-double v47, v14, v47

    div-double v45, v45, v47

    add-double v10, v43, v45

    .line 106
    move/from16 v12, v29

    invoke-virtual {v8, v2, v10, v11, v12}, Ltw/shiftcard/clock/Find;->peak([DDI)D

    move-result-wide v10

    move-wide/from16 v28, v14

    const-wide/high16 v13, 0x4033000000000000L    # 19.0

    invoke-static {v10, v11, v13, v14}, Ljava/lang/Math;->min(DD)D

    move-result-wide v13

    add-double v39, v39, v13

    const-wide/high16 v13, 0x4010000000000000L    # 4.0

    cmpl-double v10, v10, v13

    if-lez v10, :cond_14

    add-int/lit8 v9, v9, 0x1

    .line 104
    :cond_14
    add-int/lit8 v1, v1, 0x1

    move-wide/from16 v14, v28

    move-wide/from16 v10, v41

    move/from16 v29, v12

    move-wide/from16 v12, v43

    goto/16 :goto_9

    .line 101
    :cond_15
    move-wide/from16 v41, v10

    move/from16 v12, v29

    const/16 v26, 0x2

    const/16 v27, 0x1

    .line 100
    :goto_c
    move-wide/from16 v15, v36

    :goto_d
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v9, p1

    move v3, v12

    move/from16 v14, v38

    move-wide/from16 v10, v41

    goto/16 :goto_8

    .line 99
    :cond_16
    move v12, v3

    move-wide/from16 v41, v10

    move/from16 v38, v14

    const/16 v26, 0x2

    const/16 v27, 0x1

    goto :goto_f

    :cond_17
    move-wide/from16 v41, v10

    move-wide/from16 v32, v12

    move/from16 v38, v14

    goto :goto_e

    :cond_18
    move-wide/from16 v41, v10

    move-wide/from16 v32, v12

    move/from16 v38, v14

    move/from16 v5, v29

    :goto_e
    const/16 v26, 0x2

    const/16 v27, 0x1

    move v12, v3

    .line 98
    :goto_f
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v9, p1

    move v3, v12

    move/from16 v4, v27

    move-wide/from16 v0, v30

    move-wide/from16 v12, v32

    move/from16 v14, v38

    move-wide/from16 v10, v41

    goto/16 :goto_7
.end method

.method vertical()Ljava/util/ArrayList;
    .locals 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ltw/shiftcard/clock/Find$Line;",
            ">;"
        }
    .end annotation

    .line 16
    move-object/from16 v0, p0

    iget v1, v0, Ltw/shiftcard/clock/Find;->h:I

    div-int/lit8 v1, v1, 0x3

    add-int/lit8 v1, v1, 0xa

    iget v2, v0, Ltw/shiftcard/clock/Find;->w:I

    mul-int/lit8 v3, v1, 0x2

    add-int/2addr v2, v3

    iget v3, v0, Ltw/shiftcard/clock/Find;->h:I

    const/4 v4, 0x5

    div-int/2addr v3, v4

    .line 17
    mul-int/lit8 v5, v3, 0x2

    add-int/lit8 v5, v5, 0x1

    mul-int/2addr v5, v2

    new-array v6, v5, [I

    .line 18
    const/4 v7, 0x2

    move v8, v7

    :goto_0
    iget v9, v0, Ltw/shiftcard/clock/Find;->h:I

    sub-int/2addr v9, v7

    const/16 v10, 0x8

    const/16 v11, 0x24

    if-lt v8, v9, :cond_b

    .line 27
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 28
    move v8, v2

    :goto_1
    sub-int v12, v5, v2

    if-lt v8, v12, :cond_7

    .line 32
    new-instance v1, Ltw/shiftcard/clock/Find$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Ltw/shiftcard/clock/Find$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 33
    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_0
    :goto_2
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_5

    :cond_1
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ltw/shiftcard/clock/Find$Line;

    .line 34
    invoke-virtual {v15}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_3
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_5

    .line 35
    const-wide/16 v2, 0x0

    move-wide v5, v2

    const/4 v7, 0x0

    :goto_4
    iget v8, v0, Ltw/shiftcard/clock/Find;->h:I

    if-lt v7, v8, :cond_2

    .line 39
    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    div-double/2addr v2, v5

    iput-wide v2, v1, Ltw/shiftcard/clock/Find$Line;->y:D

    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/16 v2, 0x40

    if-ne v1, v2, :cond_0

    .line 40
    :goto_5
    return-object v15

    .line 36
    :cond_2
    int-to-double v8, v7

    invoke-virtual {v1, v8, v9}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    long-to-int v8, v8

    if-lt v8, v4, :cond_4

    iget v9, v0, Ltw/shiftcard/clock/Find;->w:I

    sub-int/2addr v9, v4

    if-lt v8, v9, :cond_3

    goto :goto_6

    :cond_3
    iget v9, v0, Ltw/shiftcard/clock/Find;->w:I

    mul-int/2addr v9, v7

    add-int/2addr v9, v8

    .line 37
    iget-object v8, v0, Ltw/shiftcard/clock/Find;->g:[I

    add-int/lit8 v16, v9, -0x4

    aget v8, v8, v16

    iget-object v4, v0, Ltw/shiftcard/clock/Find;->g:[I

    add-int/lit8 v16, v9, 0x4

    aget v4, v4, v16

    invoke-static {v8, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    iget-object v8, v0, Ltw/shiftcard/clock/Find;->g:[I

    aget v8, v8, v9

    iget-object v13, v0, Ltw/shiftcard/clock/Find;->g:[I

    add-int/lit8 v14, v9, -0x1

    aget v13, v13, v14

    iget-object v14, v0, Ltw/shiftcard/clock/Find;->g:[I

    add-int/lit8 v9, v9, 0x1

    aget v9, v14, v9

    invoke-static {v13, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    sub-int/2addr v4, v8

    .line 38
    if-le v4, v10, :cond_4

    invoke-static {v4, v11}, Ljava/lang/Math;->min(II)I

    move-result v8

    int-to-double v8, v8

    add-double/2addr v5, v8

    invoke-static {v4, v11}, Ljava/lang/Math;->min(II)I

    move-result v4

    mul-int/2addr v4, v7

    int-to-double v8, v4

    add-double/2addr v2, v8

    .line 35
    :cond_4
    :goto_6
    add-int/lit8 v7, v7, 0x1

    const/4 v4, 0x5

    goto :goto_4

    .line 34
    :cond_5
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ltw/shiftcard/clock/Find$Line;

    iget v3, v0, Ltw/shiftcard/clock/Find;->h:I

    int-to-double v3, v3

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v3, v5

    invoke-virtual {v1, v3, v4}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v3

    iget v7, v0, Ltw/shiftcard/clock/Find;->h:I

    int-to-double v7, v7

    mul-double/2addr v7, v5

    invoke-virtual {v2, v7, v8}, Ltw/shiftcard/clock/Find$Line;->at(D)D

    move-result-wide v5

    sub-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    const-wide/high16 v5, 0x4018000000000000L    # 6.0

    cmpg-double v3, v3, v5

    if-gez v3, :cond_6

    iget-wide v3, v1, Ltw/shiftcard/clock/Find$Line;->b:D

    iget-wide v5, v2, Ltw/shiftcard/clock/Find$Line;->b:D

    sub-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    const-wide v4, 0x3f9eb851eb851eb8L    # 0.03

    cmpg-double v2, v2, v4

    if-gez v2, :cond_6

    const/4 v4, 0x5

    goto/16 :goto_2

    :cond_6
    const/4 v4, 0x5

    goto/16 :goto_3

    .line 28
    :cond_7
    const/4 v4, 0x0

    :goto_7
    iget v12, v0, Ltw/shiftcard/clock/Find;->w:I

    if-lt v4, v12, :cond_8

    add-int/2addr v8, v2

    const/4 v4, 0x5

    goto/16 :goto_1

    .line 29
    :cond_8
    add-int v12, v8, v4

    add-int/2addr v12, v1

    aget v13, v6, v12

    const/16 v14, 0x1ae

    if-lt v13, v14, :cond_a

    add-int/lit8 v14, v12, -0x1

    aget v14, v6, v14

    if-lt v13, v14, :cond_a

    add-int/lit8 v14, v12, 0x1

    aget v14, v6, v14

    if-lt v13, v14, :cond_a

    sub-int v14, v12, v2

    aget v14, v6, v14

    if-lt v13, v14, :cond_a

    add-int/2addr v12, v2

    aget v12, v6, v12

    if-ge v13, v12, :cond_9

    move/from16 v17, v8

    move-object/from16 v27, v15

    goto :goto_8

    .line 30
    :cond_9
    div-int v12, v8, v2

    sub-int v12, v3, v12

    int-to-double v11, v12

    iget v14, v0, Ltw/shiftcard/clock/Find;->h:I

    move/from16 v17, v8

    int-to-double v7, v14

    div-double v21, v11, v7

    .line 31
    new-instance v7, Ltw/shiftcard/clock/Find$Line;

    int-to-double v11, v4

    iget v8, v0, Ltw/shiftcard/clock/Find;->h:I

    const/4 v14, 0x2

    div-int/2addr v8, v14

    move-object/from16 v27, v15

    int-to-double v14, v8

    mul-double v14, v14, v21

    sub-double v19, v11, v14

    iget v8, v0, Ltw/shiftcard/clock/Find;->h:I

    int-to-double v11, v8

    const-wide/high16 v14, 0x3fe0000000000000L    # 0.5

    mul-double v23, v11, v14

    int-to-double v11, v13

    move-object/from16 v18, v7

    move-wide/from16 v25, v11

    invoke-direct/range {v18 .. v26}, Ltw/shiftcard/clock/Find$Line;-><init>(DDDD)V

    invoke-virtual {v9, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 29
    :cond_a
    move/from16 v17, v8

    move-object/from16 v27, v15

    .line 28
    :goto_8
    add-int/lit8 v4, v4, 0x1

    move/from16 v8, v17

    move-object/from16 v15, v27

    const/4 v7, 0x2

    const/16 v11, 0x24

    goto :goto_7

    .line 18
    :cond_b
    const/4 v4, 0x5

    :goto_9
    iget v7, v0, Ltw/shiftcard/clock/Find;->w:I

    const/4 v9, 0x5

    sub-int/2addr v7, v9

    if-lt v4, v7, :cond_c

    add-int/lit8 v8, v8, 0x2

    move v4, v9

    const/4 v7, 0x2

    goto/16 :goto_0

    .line 19
    :cond_c
    iget v7, v0, Ltw/shiftcard/clock/Find;->w:I

    mul-int/2addr v7, v8

    add-int/2addr v7, v4

    iget-object v11, v0, Ltw/shiftcard/clock/Find;->g:[I

    aget v11, v11, v7

    .line 20
    iget-object v12, v0, Ltw/shiftcard/clock/Find;->g:[I

    add-int/lit8 v13, v7, -0x1

    aget v12, v12, v13

    if-gt v11, v12, :cond_11

    iget-object v12, v0, Ltw/shiftcard/clock/Find;->g:[I

    add-int/lit8 v13, v7, 0x1

    aget v12, v12, v13

    if-ge v11, v12, :cond_11

    iget-object v12, v0, Ltw/shiftcard/clock/Find;->g:[I

    add-int/lit8 v13, v7, -0x2

    aget v12, v12, v13

    if-gt v11, v12, :cond_11

    iget-object v12, v0, Ltw/shiftcard/clock/Find;->g:[I

    add-int/lit8 v13, v7, 0x2

    aget v12, v12, v13

    if-le v11, v12, :cond_d

    move/from16 v16, v8

    const/4 v13, 0x2

    goto :goto_b

    .line 21
    :cond_d
    iget-object v12, v0, Ltw/shiftcard/clock/Find;->g:[I

    add-int/lit8 v13, v7, -0x4

    aget v12, v12, v13

    iget-object v13, v0, Ltw/shiftcard/clock/Find;->g:[I

    add-int/lit8 v7, v7, 0x4

    aget v7, v13, v7

    invoke-static {v12, v7}, Ljava/lang/Math;->min(II)I

    move-result v13

    sub-int/2addr v13, v11

    .line 22
    if-lt v13, v10, :cond_10

    invoke-static {v12, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    const/16 v11, 0x4a

    if-ge v7, v11, :cond_e

    move/from16 v16, v8

    const/4 v13, 0x2

    goto :goto_b

    .line 23
    :cond_e
    const/16 v7, 0x24

    invoke-static {v7, v13}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 24
    iget v12, v0, Ltw/shiftcard/clock/Find;->h:I

    const/4 v13, 0x2

    div-int/2addr v12, v13

    sub-int v12, v8, v12

    int-to-double v14, v12

    iget v12, v0, Ltw/shiftcard/clock/Find;->h:I

    move/from16 v16, v8

    int-to-double v7, v12

    div-double/2addr v14, v7

    add-int v7, v4, v1

    int-to-double v7, v7

    int-to-double v9, v3

    mul-double/2addr v9, v14

    sub-double/2addr v7, v9

    const-wide/high16 v9, 0x3fe0000000000000L    # 0.5

    add-double/2addr v7, v9

    .line 25
    const/4 v9, 0x0

    :goto_a
    if-lt v9, v5, :cond_f

    goto :goto_b

    :cond_f
    double-to-int v10, v7

    add-int/2addr v10, v9

    aget v17, v6, v10

    add-int v17, v17, v11

    aput v17, v6, v10

    add-int/2addr v9, v2

    add-double/2addr v7, v14

    goto :goto_a

    .line 22
    :cond_10
    move/from16 v16, v8

    const/4 v13, 0x2

    goto :goto_b

    .line 20
    :cond_11
    move/from16 v16, v8

    const/4 v13, 0x2

    .line 18
    :goto_b
    add-int/lit8 v4, v4, 0x1

    move/from16 v8, v16

    const/16 v10, 0x8

    goto/16 :goto_9
.end method
