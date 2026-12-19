.class Ltw/shiftcard/clock/StampReader;
.super Ljava/lang/Object;
.source "StampReader.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static read(Landroid/content/Context;Landroid/graphics/Bitmap;[[Ljava/lang/String;)[[Ljava/lang/String;
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 10
    move-object/from16 v0, p2

    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "stamp.onnx"

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_d

    .line 11
    :try_start_1
    invoke-virtual {v2}, Ljava/io/InputStream;->available()I

    move-result v3

    new-array v3, v3, [B

    new-instance v4, Ljava/io/DataInputStream;

    invoke-direct {v4, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v4, v3}, Ljava/io/DataInputStream;->readFully([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_b

    if-eqz v2, :cond_0

    :try_start_2
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_d

    .line 12
    :cond_0
    array-length v2, v0

    const/4 v4, 0x2

    new-array v5, v4, [I

    const/4 v6, 0x1

    const/4 v7, 0x4

    aput v7, v5, v6

    const/4 v8, 0x0

    aput v2, v5, v8

    const-class v2, Ljava/lang/String;

    invoke-static {v2, v5}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[Ljava/lang/String;

    invoke-static {}, Lai/onnxruntime/OrtEnvironment;->getEnvironment()Lai/onnxruntime/OrtEnvironment;

    move-result-object v5

    .line 13
    :try_start_3
    new-instance v9, Lai/onnxruntime/OrtSession$SessionOptions;

    invoke-direct {v9}, Lai/onnxruntime/OrtSession$SessionOptions;-><init>()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_a

    .line 14
    :try_start_4
    invoke-virtual {v9, v4}, Lai/onnxruntime/OrtSession$SessionOptions;->setIntraOpNumThreads(I)V

    invoke-virtual {v9, v6}, Lai/onnxruntime/OrtSession$SessionOptions;->setInterOpNumThreads(I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_8

    .line 15
    :try_start_5
    invoke-virtual {v5, v3, v9}, Lai/onnxruntime/OrtEnvironment;->createSession([BLai/onnxruntime/OrtSession$SessionOptions;)Lai/onnxruntime/OrtSession;

    move-result-object v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_7

    .line 16
    const v4, 0x8000

    :try_start_6
    new-array v4, v4, [I

    const/16 v6, 0x5a00

    new-array v6, v6, [F

    .line 17
    invoke-virtual {v3}, Lai/onnxruntime/OrtSession;->getInputNames()Ljava/util/Set;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v15, v10

    check-cast v15, Ljava/lang/String;

    .line 18
    move v14, v8

    :goto_0
    array-length v10, v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    if-lt v14, v10, :cond_2

    .line 24
    if-eqz v3, :cond_1

    :try_start_7
    invoke-virtual {v3}, Lai/onnxruntime/OrtSession;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    :cond_1
    :try_start_8
    invoke-virtual {v9}, Lai/onnxruntime/OrtSession$SessionOptions;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_a

    .line 25
    return-object v2

    .line 18
    :cond_2
    move v13, v8

    :goto_1
    if-lt v13, v7, :cond_3

    add-int/lit8 v14, v14, 0x1

    goto :goto_0

    .line 19
    :cond_3
    mul-int/lit16 v12, v13, 0x100

    mul-int/lit16 v11, v14, 0x80

    const/16 v16, 0x100

    const/16 v17, 0x80

    const/16 v18, 0x0

    const/16 v19, 0x100

    move-object/from16 v10, p1

    move/from16 v20, v11

    move-object v11, v4

    move/from16 v21, v12

    move/from16 v12, v18

    move/from16 v18, v13

    move/from16 v13, v19

    move/from16 v19, v14

    move/from16 v14, v21

    move-object v1, v15

    move/from16 v15, v20

    :try_start_9
    invoke-virtual/range {v10 .. v17}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 20
    invoke-static {v4, v6}, Ltw/shiftcard/clock/Rescue;->prepare([I[F)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    .line 21
    :try_start_a
    invoke-static {v6}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v10

    new-array v11, v7, [J

    fill-array-data v11, :array_0

    invoke-static {v5, v10, v11}, Lai/onnxruntime/OnnxTensor;->createTensor(Lai/onnxruntime/OrtEnvironment;Ljava/nio/FloatBuffer;[J)Lai/onnxruntime/OnnxTensor;

    move-result-object v10
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 22
    :try_start_b
    invoke-static {v1, v10}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v11

    invoke-virtual {v3, v11}, Lai/onnxruntime/OrtSession;->run(Ljava/util/Map;)Lai/onnxruntime/OrtSession$Result;

    move-result-object v11
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    .line 23
    :try_start_c
    aget-object v12, v2, v19

    invoke-virtual {v11, v8}, Lai/onnxruntime/OrtSession$Result;->get(I)Lai/onnxruntime/OnnxValue;

    move-result-object v13

    invoke-interface {v13}, Lai/onnxruntime/OnnxValue;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, [[F

    aget-object v14, v0, v19

    aget-object v14, v14, v18

    invoke-static {v13, v14}, Ltw/shiftcard/clock/Match;->decide([[FLjava/lang/String;)Ljava/lang/String;

    move-result-object v13

    aput-object v13, v12, v18
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    if-eqz v11, :cond_4

    :try_start_d
    invoke-virtual {v11}, Lai/onnxruntime/OrtSession$Result;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    :cond_4
    if-eqz v10, :cond_5

    :try_start_e
    invoke-virtual {v10}, Lai/onnxruntime/OnnxTensor;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    .line 18
    :cond_5
    add-int/lit8 v13, v18, 0x1

    move-object v15, v1

    move/from16 v14, v19

    goto :goto_1

    .line 23
    :catchall_0
    move-exception v0

    move-object v1, v0

    if-eqz v11, :cond_6

    :try_start_f
    invoke-virtual {v11}, Lai/onnxruntime/OrtSession$Result;->close()V

    :cond_6
    throw v1
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_1

    :catchall_1
    move-exception v0

    goto :goto_2

    :catchall_2
    move-exception v0

    const/4 v1, 0x0

    :goto_2
    if-nez v1, :cond_7

    move-object v1, v0

    goto :goto_3

    :cond_7
    if-eq v1, v0, :cond_8

    :try_start_10
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_3

    :catchall_3
    move-exception v0

    goto :goto_4

    :cond_8
    :goto_3
    if-eqz v10, :cond_9

    invoke-virtual {v10}, Lai/onnxruntime/OnnxTensor;->close()V

    :cond_9
    throw v1
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_3

    :catchall_4
    move-exception v0

    const/4 v1, 0x0

    :goto_4
    if-eqz v1, :cond_b

    if-eq v1, v0, :cond_a

    :try_start_11
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a
    move-object v0, v1

    :cond_b
    throw v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_5

    .line 24
    :catchall_5
    move-exception v0

    move-object v1, v0

    if-eqz v3, :cond_c

    :try_start_12
    invoke-virtual {v3}, Lai/onnxruntime/OrtSession;->close()V

    :cond_c
    throw v1
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_6

    :catchall_6
    move-exception v0

    goto :goto_5

    :catchall_7
    move-exception v0

    const/4 v1, 0x0

    :goto_5
    if-eqz v1, :cond_d

    if-eq v1, v0, :cond_e

    :try_start_13
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_6

    :cond_d
    move-object v1, v0

    :cond_e
    :goto_6
    throw v1
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_8

    :catchall_8
    move-exception v0

    move-object v1, v0

    :try_start_14
    invoke-virtual {v9}, Lai/onnxruntime/OrtSession$SessionOptions;->close()V

    throw v1
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_9

    :catchall_9
    move-exception v0

    goto :goto_7

    :catchall_a
    move-exception v0

    const/4 v1, 0x0

    :goto_7
    if-eqz v1, :cond_f

    if-eq v1, v0, :cond_10

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_8

    :cond_f
    move-object v1, v0

    :cond_10
    :goto_8
    throw v1

    .line 11
    :catchall_b
    move-exception v0

    move-object v1, v0

    if-eqz v2, :cond_11

    :try_start_15
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    :cond_11
    throw v1
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_c

    :catchall_c
    move-exception v0

    goto :goto_9

    :catchall_d
    move-exception v0

    const/4 v1, 0x0

    :goto_9
    if-eqz v1, :cond_12

    if-eq v1, v0, :cond_13

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_a

    :cond_12
    move-object v1, v0

    :cond_13
    :goto_a
    throw v1

    :array_0
    .array-data 8
        0x5
        0x1
        0x30
        0x60
    .end array-data
.end method
