.class Ltw/shiftcard/clock/NameReader;
.super Ljava/lang/Object;
.source "NameReader.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$0(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    .line 39
    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    invoke-static {p2, p0}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    return p0
.end method

.method static read(Landroid/content/Context;Landroid/graphics/Bitmap;)[Ljava/lang/String;
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 10
    move-object/from16 v0, p1

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 11
    :try_start_0
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    const-string v7, "traditional.txt"

    invoke-virtual {v6, v7}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v6

    const-string v7, "UTF-8"

    invoke-direct {v5, v6, v7}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_10

    .line 12
    nop

    :goto_0
    :try_start_1
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_e

    if-nez v5, :cond_20

    :try_start_2
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_10

    .line 13
    const-string v4, " "

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 15
    :try_start_3
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    const-string v5, "name.onnx"

    invoke-virtual {v4, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_d

    .line 16
    :try_start_4
    invoke-virtual {v4}, Ljava/io/InputStream;->available()I

    move-result v5

    new-array v5, v5, [B

    new-instance v6, Ljava/io/DataInputStream;

    invoke-direct {v6, v4}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v6, v5}, Ljava/io/DataInputStream;->readFully([B)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_b

    if-eqz v4, :cond_0

    :try_start_5
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_d

    .line 17
    :cond_0
    invoke-static {}, Lai/onnxruntime/OrtEnvironment;->getEnvironment()Lai/onnxruntime/OrtEnvironment;

    move-result-object v4

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 18
    :try_start_6
    new-instance v7, Lai/onnxruntime/OrtSession$SessionOptions;

    invoke-direct {v7}, Lai/onnxruntime/OrtSession$SessionOptions;-><init>()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_a

    .line 19
    const/4 v8, 0x2

    :try_start_7
    invoke-virtual {v7, v8}, Lai/onnxruntime/OrtSession$SessionOptions;->setIntraOpNumThreads(I)V

    const/4 v9, 0x1

    invoke-virtual {v7, v9}, Lai/onnxruntime/OrtSession$SessionOptions;->setInterOpNumThreads(I)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_8

    .line 20
    :try_start_8
    invoke-virtual {v4, v5, v7}, Lai/onnxruntime/OrtEnvironment;->createSession([BLai/onnxruntime/OrtSession$SessionOptions;)Lai/onnxruntime/OrtSession;

    move-result-object v5

    .line 21
    const/4 v10, 0x0

    move v11, v10

    :goto_1
    const/4 v12, 0x6

    if-lt v11, v12, :cond_2

    .line 38
    if-eqz v5, :cond_1

    invoke-virtual {v5}, Lai/onnxruntime/OrtSession;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    :cond_1
    :try_start_9
    invoke-virtual {v7}, Lai/onnxruntime/OrtSession$SessionOptions;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_a

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {v6}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v1, Ltw/shiftcard/clock/NameReader$$ExternalSyntheticLambda0;

    invoke-direct {v1, v6}, Ltw/shiftcard/clock/NameReader$$ExternalSyntheticLambda0;-><init>(Ljava/util/Map;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    new-array v1, v10, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0

    .line 22
    :cond_2
    const/4 v12, 0x4

    const/4 v13, 0x3

    if-ne v11, v9, :cond_3

    const/16 v14, 0x134

    const/16 v15, 0x82

    const/16 v3, 0x20

    const/16 v9, 0xf

    :try_start_a
    invoke-static {v0, v3, v9, v14, v15}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v3

    goto :goto_2

    .line 38
    :catchall_0
    move-exception v0

    move-object v3, v0

    goto/16 :goto_b

    .line 22
    :cond_3
    const/16 v3, 0xa

    if-ne v11, v8, :cond_4

    const/16 v9, 0x113

    const/16 v14, 0x7a

    const/16 v15, 0x1e

    invoke-static {v0, v15, v3, v9, v14}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v3

    goto :goto_2

    :cond_4
    if-ne v11, v13, :cond_5

    const/16 v9, 0x13f

    const/16 v14, 0x71

    const/16 v15, 0x12

    invoke-static {v0, v3, v15, v9, v14}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v3

    goto :goto_2

    :cond_5
    if-ne v11, v12, :cond_6

    const/16 v3, 0x15e

    const/16 v9, 0x6c

    const/16 v14, 0x17

    invoke-static {v0, v10, v14, v3, v9}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v3

    goto :goto_2

    :cond_6
    move-object v3, v0

    .line 23
    :goto_2
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    int-to-float v9, v9

    const/high16 v14, 0x42400000    # 48.0f

    mul-float/2addr v9, v14

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v14

    int-to-float v14, v14

    div-float/2addr v9, v14

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 24
    const/16 v14, 0x30

    const/4 v15, 0x1

    invoke-static {v3, v9, v14, v15}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v3

    const v15, 0xb400

    new-array v15, v15, [F
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 25
    move v13, v10

    :goto_3
    const/4 v8, 0x0

    if-lt v13, v14, :cond_14

    .line 30
    :try_start_b
    invoke-static {v15}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v3

    new-array v9, v12, [J

    fill-array-data v9, :array_0

    invoke-static {v4, v3, v9}, Lai/onnxruntime/OnnxTensor;->createTensor(Lai/onnxruntime/OrtEnvironment;Ljava/nio/FloatBuffer;[J)Lai/onnxruntime/OnnxTensor;

    move-result-object v3
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    .line 31
    :try_start_c
    invoke-virtual {v5}, Lai/onnxruntime/OrtSession;->getInputNames()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v9, v3}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v9

    invoke-virtual {v5, v9}, Lai/onnxruntime/OrtSession;->run(Ljava/util/Map;)Lai/onnxruntime/OrtSession$Result;

    move-result-object v9
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    .line 32
    :try_start_d
    invoke-virtual {v9, v10}, Lai/onnxruntime/OrtSession$Result;->get(I)Lai/onnxruntime/OnnxValue;

    move-result-object v12

    invoke-interface {v12}, Lai/onnxruntime/OnnxValue;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [[[F

    aget-object v12, v12, v10

    .line 33
    array-length v13, v12

    const/4 v14, -0x1

    move-object/from16 v18, v2

    move/from16 v16, v8

    move v15, v10

    :goto_4
    if-lt v15, v13, :cond_a

    .line 37
    const/4 v12, 0x2

    if-lt v10, v12, :cond_7

    const/4 v13, 0x5

    if-gt v10, v13, :cond_7

    int-to-float v10, v10

    div-float v16, v16, v10

    const v10, 0x3eeb851f    # 0.46f

    cmpl-float v10, v16, v10

    if-lez v10, :cond_7

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    move-object/from16 v10, v18

    invoke-interface {v6, v10, v8}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Float;

    invoke-virtual {v8}, Ljava/lang/Float;->floatValue()F

    move-result v8

    add-float v8, v8, v16

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    invoke-interface {v6, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    :cond_7
    if-eqz v9, :cond_8

    :try_start_e
    invoke-virtual {v9}, Lai/onnxruntime/OrtSession$Result;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    :cond_8
    if-eqz v3, :cond_9

    :try_start_f
    invoke-virtual {v3}, Lai/onnxruntime/OnnxTensor;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    .line 21
    :cond_9
    add-int/lit8 v11, v11, 0x1

    move v8, v12

    const/4 v9, 0x1

    const/4 v10, 0x0

    goto/16 :goto_1

    .line 33
    :cond_a
    move-object/from16 v17, v18

    const/16 v18, 0x2

    :try_start_10
    aget-object v8, v12, v15

    move-object/from16 v19, v2

    const/4 v0, 0x0

    const/4 v2, 0x1

    :goto_5
    move-object/from16 v20, v4

    array-length v4, v8

    if-lt v2, v4, :cond_c

    .line 34
    if-eq v0, v14, :cond_b

    if-lez v0, :cond_b

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_b

    .line 35
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v14, 0x1

    if-ne v4, v14, :cond_b

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v14

    const/16 v4, 0x3400

    if-lt v14, v4, :cond_b

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v14

    const v4, 0x9fff

    if-gt v14, v4, :cond_b

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static/range {v17 .. v17}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v4, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v10, v10, 0x1

    aget v4, v8, v0

    add-float v16, v16, v4

    move-object/from16 v17, v2

    .line 36
    :cond_b
    nop

    .line 33
    add-int/lit8 v15, v15, 0x1

    move v14, v0

    move-object/from16 v18, v17

    move-object/from16 v2, v19

    move-object/from16 v4, v20

    const/4 v8, 0x0

    move-object/from16 v0, p1

    goto/16 :goto_4

    :cond_c
    const/4 v4, 0x1

    aget v21, v8, v2

    aget v22, v8, v0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_1

    cmpl-float v21, v21, v22

    if-lez v21, :cond_d

    move v0, v2

    :cond_d
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v4, v20

    goto :goto_5

    .line 37
    :catchall_1
    move-exception v0

    move-object v1, v0

    if-eqz v9, :cond_e

    :try_start_11
    invoke-virtual {v9}, Lai/onnxruntime/OrtSession$Result;->close()V

    :cond_e
    throw v1
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_2

    :catchall_2
    move-exception v0

    goto :goto_6

    :catchall_3
    move-exception v0

    const/4 v1, 0x0

    :goto_6
    if-nez v1, :cond_f

    move-object v1, v0

    goto :goto_7

    :cond_f
    if-eq v1, v0, :cond_10

    :try_start_12
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_7

    :catchall_4
    move-exception v0

    move-object v3, v1

    goto :goto_8

    :cond_10
    :goto_7
    if-eqz v3, :cond_11

    invoke-virtual {v3}, Lai/onnxruntime/OnnxTensor;->close()V

    :cond_11
    throw v1
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_4

    :catchall_5
    move-exception v0

    const/4 v3, 0x0

    :goto_8
    if-eqz v3, :cond_13

    if-eq v3, v0, :cond_12

    :try_start_13
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_12
    move-object v0, v3

    :cond_13
    throw v0

    .line 25
    :cond_14
    move-object/from16 v19, v2

    move-object/from16 v20, v4

    const/4 v4, 0x1

    const/16 v18, 0x2

    const/4 v0, 0x0

    :goto_9
    if-lt v0, v9, :cond_15

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, p1

    move/from16 v8, v18

    move-object/from16 v2, v19

    move-object/from16 v4, v20

    const/4 v10, 0x0

    goto/16 :goto_3

    .line 26
    :cond_15
    invoke-virtual {v3, v0, v13}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v2

    const/4 v8, 0x0

    :goto_a
    const/4 v10, 0x3

    if-lt v8, v10, :cond_16

    .line 25
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 27
    :cond_16
    mul-int/lit8 v16, v8, 0x8

    ushr-int v4, v2, v16

    and-int/lit16 v4, v4, 0xff

    int-to-float v4, v4

    .line 28
    const/4 v10, 0x5

    if-ne v11, v10, :cond_17

    const/high16 v17, 0x432f0000    # 175.0f

    sub-float v4, v4, v17

    const v17, 0x40133333    # 2.3f

    mul-float v4, v4, v17

    const/high16 v17, 0x43610000    # 225.0f

    add-float v4, v4, v17

    const/4 v10, 0x0

    invoke-static {v10, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const/high16 v10, 0x437f0000    # 255.0f

    invoke-static {v10, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 29
    :cond_17
    mul-int/lit8 v10, v8, 0x30

    mul-int/lit16 v10, v10, 0x140

    mul-int/lit16 v12, v13, 0x140

    add-int/2addr v10, v12

    add-int/2addr v10, v0

    const/high16 v12, 0x42ff0000    # 127.5f

    div-float/2addr v4, v12

    const/high16 v12, 0x3f800000    # 1.0f

    sub-float/2addr v4, v12

    aput v4, v15, v10
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_0

    .line 26
    add-int/lit8 v8, v8, 0x1

    const/4 v4, 0x1

    const/4 v12, 0x4

    goto :goto_a

    .line 38
    :goto_b
    if-eqz v5, :cond_18

    :try_start_14
    invoke-virtual {v5}, Lai/onnxruntime/OrtSession;->close()V

    :cond_18
    throw v3
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_6

    :catchall_6
    move-exception v0

    goto :goto_c

    :catchall_7
    move-exception v0

    const/4 v3, 0x0

    :goto_c
    if-eqz v3, :cond_19

    if-eq v3, v0, :cond_1a

    :try_start_15
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_d

    :cond_19
    move-object v3, v0

    :cond_1a
    :goto_d
    throw v3
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_8

    :catchall_8
    move-exception v0

    move-object v3, v0

    :try_start_16
    invoke-virtual {v7}, Lai/onnxruntime/OrtSession$SessionOptions;->close()V

    throw v3
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_9

    :catchall_9
    move-exception v0

    goto :goto_e

    :catchall_a
    move-exception v0

    const/4 v3, 0x0

    :goto_e
    if-eqz v3, :cond_1b

    if-eq v3, v0, :cond_1c

    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_f

    :cond_1b
    move-object v3, v0

    :cond_1c
    :goto_f
    throw v3

    .line 16
    :catchall_b
    move-exception v0

    move-object v3, v0

    if-eqz v4, :cond_1d

    :try_start_17
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    :cond_1d
    throw v3
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_c

    :catchall_c
    move-exception v0

    goto :goto_10

    :catchall_d
    move-exception v0

    const/4 v3, 0x0

    :goto_10
    if-eqz v3, :cond_1e

    if-eq v3, v0, :cond_1f

    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_11

    :cond_1e
    move-object v3, v0

    :cond_1f
    :goto_11
    throw v3

    .line 12
    :cond_20
    move-object/from16 v19, v2

    :try_start_18
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_e

    move-object/from16 v0, p1

    move-object/from16 v2, v19

    goto/16 :goto_0

    :catchall_e
    move-exception v0

    move-object v3, v0

    :try_start_19
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    throw v3
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_f

    :catchall_f
    move-exception v0

    goto :goto_12

    :catchall_10
    move-exception v0

    const/4 v3, 0x0

    :goto_12
    if-eqz v3, :cond_21

    if-eq v3, v0, :cond_22

    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_13

    :cond_21
    move-object v3, v0

    :cond_22
    :goto_13
    throw v3

    :array_0
    .array-data 8
        0x1
        0x3
        0x30
        0x140
    .end array-data
.end method
