.class public final Lai/onnxruntime/OnnxSparseTensor;
.super Lai/onnxruntime/OnnxTensorLike;
.source "OnnxSparseTensor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;,
        Lai/onnxruntime/OnnxSparseTensor$SparseTensor;,
        Lai/onnxruntime/OnnxSparseTensor$CSRCTensor;,
        Lai/onnxruntime/OnnxSparseTensor$COOTensor;,
        Lai/onnxruntime/OnnxSparseTensor$BlockSparseTensor;
    }
.end annotation


# static fields
.field private static final logger:Ljava/util/logging/Logger;


# instance fields
.field private final indices:Ljava/nio/Buffer;

.field private final innerIndices:Ljava/nio/LongBuffer;

.field private final sparseTensorType:Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;

.field private final values:Ljava/nio/Buffer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    const-class v0, Lai/onnxruntime/OnnxSparseTensor;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lai/onnxruntime/OnnxSparseTensor;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method constructor <init>(JJILai/onnxruntime/TensorInfo;)V
    .locals 10
    .param p1, "nativeHandle"    # J
    .param p3, "allocatorHandle"    # J
    .param p5, "sparseType"    # I
    .param p6, "info"    # Lai/onnxruntime/TensorInfo;

    .line 43
    nop

    .line 46
    invoke-static {p5}, Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;->mapFromInt(I)Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;

    move-result-object v5

    .line 43
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    move-object/from16 v6, p6

    invoke-direct/range {v0 .. v9}, Lai/onnxruntime/OnnxSparseTensor;-><init>(JJLai/onnxruntime/OnnxSparseTensor$SparseTensorType;Lai/onnxruntime/TensorInfo;Ljava/nio/Buffer;Ljava/nio/LongBuffer;Ljava/nio/Buffer;)V

    .line 51
    return-void
.end method

.method constructor <init>(JJLai/onnxruntime/OnnxSparseTensor$SparseTensorType;Lai/onnxruntime/TensorInfo;Ljava/nio/Buffer;Ljava/nio/Buffer;)V
    .locals 10
    .param p1, "nativeHandle"    # J
    .param p3, "allocatorHandle"    # J
    .param p5, "sparseType"    # Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;
    .param p6, "info"    # Lai/onnxruntime/TensorInfo;
    .param p7, "indices"    # Ljava/nio/Buffer;
    .param p8, "values"    # Ljava/nio/Buffer;

    .line 70
    const/4 v8, 0x0

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    move-object v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v9, p8

    invoke-direct/range {v0 .. v9}, Lai/onnxruntime/OnnxSparseTensor;-><init>(JJLai/onnxruntime/OnnxSparseTensor$SparseTensorType;Lai/onnxruntime/TensorInfo;Ljava/nio/Buffer;Ljava/nio/LongBuffer;Ljava/nio/Buffer;)V

    .line 71
    return-void
.end method

.method constructor <init>(JJLai/onnxruntime/OnnxSparseTensor$SparseTensorType;Lai/onnxruntime/TensorInfo;Ljava/nio/Buffer;Ljava/nio/LongBuffer;Ljava/nio/Buffer;)V
    .locals 6
    .param p1, "nativeHandle"    # J
    .param p3, "allocatorHandle"    # J
    .param p5, "sparseType"    # Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;
    .param p6, "info"    # Lai/onnxruntime/TensorInfo;
    .param p7, "indices"    # Ljava/nio/Buffer;
    .param p8, "innerIndices"    # Ljava/nio/LongBuffer;
    .param p9, "values"    # Ljava/nio/Buffer;

    .line 94
    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    move-object v5, p6

    invoke-direct/range {v0 .. v5}, Lai/onnxruntime/OnnxTensorLike;-><init>(JJLai/onnxruntime/TensorInfo;)V

    .line 95
    iput-object p5, p0, Lai/onnxruntime/OnnxSparseTensor;->sparseTensorType:Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;

    .line 96
    iput-object p7, p0, Lai/onnxruntime/OnnxSparseTensor;->indices:Ljava/nio/Buffer;

    .line 97
    iput-object p8, p0, Lai/onnxruntime/OnnxSparseTensor;->innerIndices:Ljava/nio/LongBuffer;

    .line 98
    iput-object p9, p0, Lai/onnxruntime/OnnxSparseTensor;->values:Ljava/nio/Buffer;

    .line 99
    return-void
.end method

.method private native close(JJ)V
.end method

.method private static native createCSRCSparseTensorFromBuffer(JJLjava/nio/Buffer;IJLjava/nio/Buffer;IJLjava/nio/Buffer;I[J[JI)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method public static createSparseTensor(Lai/onnxruntime/OrtEnvironment;Lai/onnxruntime/OnnxSparseTensor$SparseTensor;)Lai/onnxruntime/OnnxSparseTensor;
    .locals 1
    .param p0, "env"    # Lai/onnxruntime/OrtEnvironment;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/nio/Buffer;",
            ">(",
            "Lai/onnxruntime/OrtEnvironment;",
            "Lai/onnxruntime/OnnxSparseTensor$SparseTensor<",
            "TT;>;)",
            "Lai/onnxruntime/OnnxSparseTensor;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 112
    .local p1, "tensor":Lai/onnxruntime/OnnxSparseTensor$SparseTensor;, "Lai/onnxruntime/OnnxSparseTensor$SparseTensor<TT;>;"
    iget-object v0, p0, Lai/onnxruntime/OrtEnvironment;->defaultAllocator:Lai/onnxruntime/OrtAllocator;

    invoke-static {p0, v0, p1}, Lai/onnxruntime/OnnxSparseTensor;->createSparseTensor(Lai/onnxruntime/OrtEnvironment;Lai/onnxruntime/OrtAllocator;Lai/onnxruntime/OnnxSparseTensor$SparseTensor;)Lai/onnxruntime/OnnxSparseTensor;

    move-result-object v0

    return-object v0
.end method

.method static createSparseTensor(Lai/onnxruntime/OrtEnvironment;Lai/onnxruntime/OrtAllocator;Lai/onnxruntime/OnnxSparseTensor$SparseTensor;)Lai/onnxruntime/OnnxSparseTensor;
    .locals 34
    .param p0, "env"    # Lai/onnxruntime/OrtEnvironment;
    .param p1, "allocator"    # Lai/onnxruntime/OrtAllocator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/nio/Buffer;",
            ">(",
            "Lai/onnxruntime/OrtEnvironment;",
            "Lai/onnxruntime/OrtAllocator;",
            "Lai/onnxruntime/OnnxSparseTensor$SparseTensor<",
            "TT;>;)",
            "Lai/onnxruntime/OnnxSparseTensor;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 127
    .local p2, "tensor":Lai/onnxruntime/OnnxSparseTensor$SparseTensor;, "Lai/onnxruntime/OnnxSparseTensor$SparseTensor<TT;>;"
    move-object/from16 v0, p1

    invoke-virtual/range {p1 .. p1}, Lai/onnxruntime/OrtAllocator;->isClosed()Z

    move-result v1

    if-nez v1, :cond_2

    .line 128
    invoke-static/range {p2 .. p2}, Lai/onnxruntime/TensorInfo;->constructFromSparseTensor(Lai/onnxruntime/OnnxSparseTensor$SparseTensor;)Lai/onnxruntime/TensorInfo;

    move-result-object v1

    .line 129
    .local v1, "info":Lai/onnxruntime/TensorInfo;
    invoke-virtual/range {p2 .. p2}, Lai/onnxruntime/OnnxSparseTensor$SparseTensor;->getIndicesType()Lai/onnxruntime/OnnxJavaType;

    move-result-object v12

    .line 130
    .local v12, "indicesType":Lai/onnxruntime/OnnxJavaType;
    invoke-virtual/range {p2 .. p2}, Lai/onnxruntime/OnnxSparseTensor$SparseTensor;->getIndices()Ljava/nio/Buffer;

    move-result-object v2

    invoke-static {v2, v12}, Lai/onnxruntime/OrtUtil;->prepareBuffer(Ljava/nio/Buffer;Lai/onnxruntime/OnnxJavaType;)Lai/onnxruntime/OrtUtil$BufferTuple;

    move-result-object v13

    .line 131
    .local v13, "indicesTuple":Lai/onnxruntime/OrtUtil$BufferTuple;
    invoke-virtual/range {p2 .. p2}, Lai/onnxruntime/OnnxSparseTensor$SparseTensor;->getValues()Ljava/nio/Buffer;

    move-result-object v2

    iget-object v3, v1, Lai/onnxruntime/TensorInfo;->type:Lai/onnxruntime/OnnxJavaType;

    invoke-static {v2, v3}, Lai/onnxruntime/OrtUtil;->prepareBuffer(Ljava/nio/Buffer;Lai/onnxruntime/OnnxJavaType;)Lai/onnxruntime/OrtUtil$BufferTuple;

    move-result-object v14

    .line 132
    .local v14, "valuesTuple":Lai/onnxruntime/OrtUtil$BufferTuple;
    iget-object v2, v13, Lai/onnxruntime/OrtUtil$BufferTuple;->data:Ljava/nio/Buffer;

    instance-of v2, v2, Ljava/nio/LongBuffer;

    if-nez v2, :cond_1

    iget-object v2, v13, Lai/onnxruntime/OrtUtil$BufferTuple;->data:Ljava/nio/Buffer;

    instance-of v2, v2, Ljava/nio/IntBuffer;

    if-eqz v2, :cond_0

    goto :goto_0

    .line 134
    :cond_0
    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unexpected type of indices buffer, found "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v13, Lai/onnxruntime/OrtUtil$BufferTuple;->data:Ljava/nio/Buffer;

    .line 136
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", expected IntBuffer or LongBuffer"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 140
    :cond_1
    :goto_0
    sget-object v2, Lai/onnxruntime/OnnxSparseTensor$1;->$SwitchMap$ai$onnxruntime$OnnxSparseTensor$SparseTensorType:[I

    invoke-virtual/range {p2 .. p2}, Lai/onnxruntime/OnnxSparseTensor$SparseTensor;->getSparsityType()Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;

    move-result-object v3

    invoke-virtual {v3}, Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_0

    .line 188
    move-object/from16 v31, v1

    .end local v1    # "info":Lai/onnxruntime/TensorInfo;
    .local v31, "info":Lai/onnxruntime/TensorInfo;
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Cannot create an UNDEFINED sparse tensor."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 163
    .end local v31    # "info":Lai/onnxruntime/TensorInfo;
    .restart local v1    # "info":Lai/onnxruntime/TensorInfo;
    :pswitch_0
    move-object/from16 v2, p2

    check-cast v2, Lai/onnxruntime/OnnxSparseTensor$CSRCTensor;

    .line 164
    invoke-virtual {v2}, Lai/onnxruntime/OnnxSparseTensor$CSRCTensor;->getInnerIndices()Ljava/nio/LongBuffer;

    move-result-object v2

    invoke-static {v2, v12}, Lai/onnxruntime/OrtUtil;->prepareBuffer(Ljava/nio/Buffer;Lai/onnxruntime/OnnxJavaType;)Lai/onnxruntime/OrtUtil$BufferTuple;

    move-result-object v15

    .line 165
    .local v15, "innerIndicesTuple":Lai/onnxruntime/OrtUtil$BufferTuple;
    new-instance v16, Lai/onnxruntime/OnnxSparseTensor;

    sget-wide v17, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v2, v0, Lai/onnxruntime/OrtAllocator;->handle:J

    move-wide/from16 v19, v2

    iget-object v2, v13, Lai/onnxruntime/OrtUtil$BufferTuple;->data:Ljava/nio/Buffer;

    move-object/from16 v21, v2

    iget v2, v13, Lai/onnxruntime/OrtUtil$BufferTuple;->pos:I

    move/from16 v22, v2

    iget-wide v2, v13, Lai/onnxruntime/OrtUtil$BufferTuple;->size:J

    move-wide/from16 v23, v2

    iget-object v2, v15, Lai/onnxruntime/OrtUtil$BufferTuple;->data:Ljava/nio/Buffer;

    move-object/from16 v25, v2

    iget v2, v15, Lai/onnxruntime/OrtUtil$BufferTuple;->pos:I

    move/from16 v26, v2

    iget-wide v2, v15, Lai/onnxruntime/OrtUtil$BufferTuple;->size:J

    move-wide/from16 v27, v2

    iget-object v2, v14, Lai/onnxruntime/OrtUtil$BufferTuple;->data:Ljava/nio/Buffer;

    move-object/from16 v29, v2

    iget v2, v14, Lai/onnxruntime/OrtUtil$BufferTuple;->pos:I

    move/from16 v30, v2

    iget-object v2, v1, Lai/onnxruntime/TensorInfo;->shape:[J

    move-object/from16 v31, v2

    .line 178
    invoke-virtual/range {p2 .. p2}, Lai/onnxruntime/OnnxSparseTensor$SparseTensor;->getValuesShape()[J

    move-result-object v32

    iget-object v2, v1, Lai/onnxruntime/TensorInfo;->onnxType:Lai/onnxruntime/TensorInfo$OnnxTensorType;

    iget v2, v2, Lai/onnxruntime/TensorInfo$OnnxTensorType;->value:I

    move/from16 v33, v2

    .line 166
    invoke-static/range {v17 .. v33}, Lai/onnxruntime/OnnxSparseTensor;->createCSRCSparseTensorFromBuffer(JJLjava/nio/Buffer;IJLjava/nio/Buffer;IJLjava/nio/Buffer;I[J[JI)J

    move-result-wide v3

    iget-wide v5, v0, Lai/onnxruntime/OrtAllocator;->handle:J

    .line 181
    invoke-virtual/range {p2 .. p2}, Lai/onnxruntime/OnnxSparseTensor$SparseTensor;->getSparsityType()Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;

    move-result-object v7

    iget-object v9, v13, Lai/onnxruntime/OrtUtil$BufferTuple;->data:Ljava/nio/Buffer;

    iget-object v2, v15, Lai/onnxruntime/OrtUtil$BufferTuple;->data:Ljava/nio/Buffer;

    move-object v10, v2

    check-cast v10, Ljava/nio/LongBuffer;

    iget-object v11, v14, Lai/onnxruntime/OrtUtil$BufferTuple;->data:Ljava/nio/Buffer;

    move-object/from16 v2, v16

    move-object v8, v1

    invoke-direct/range {v2 .. v11}, Lai/onnxruntime/OnnxSparseTensor;-><init>(JJLai/onnxruntime/OnnxSparseTensor$SparseTensorType;Lai/onnxruntime/TensorInfo;Ljava/nio/Buffer;Ljava/nio/LongBuffer;Ljava/nio/Buffer;)V

    .line 165
    return-object v16

    .line 143
    .end local v15    # "innerIndicesTuple":Lai/onnxruntime/OrtUtil$BufferTuple;
    :pswitch_1
    new-instance v11, Lai/onnxruntime/OnnxSparseTensor;

    sget-wide v15, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v2, v0, Lai/onnxruntime/OrtAllocator;->handle:J

    iget-object v4, v13, Lai/onnxruntime/OrtUtil$BufferTuple;->data:Ljava/nio/Buffer;

    iget v5, v13, Lai/onnxruntime/OrtUtil$BufferTuple;->pos:I

    iget-wide v6, v13, Lai/onnxruntime/OrtUtil$BufferTuple;->size:J

    iget-object v8, v14, Lai/onnxruntime/OrtUtil$BufferTuple;->data:Ljava/nio/Buffer;

    iget v9, v14, Lai/onnxruntime/OrtUtil$BufferTuple;->pos:I

    iget-object v10, v1, Lai/onnxruntime/TensorInfo;->shape:[J

    .line 153
    invoke-virtual/range {p2 .. p2}, Lai/onnxruntime/OnnxSparseTensor$SparseTensor;->getIndicesShape()[J

    move-result-object v26

    .line 154
    invoke-virtual/range {p2 .. p2}, Lai/onnxruntime/OnnxSparseTensor$SparseTensor;->getValuesShape()[J

    move-result-object v27

    move-object/from16 v30, v12

    .end local v12    # "indicesType":Lai/onnxruntime/OnnxJavaType;
    .local v30, "indicesType":Lai/onnxruntime/OnnxJavaType;
    iget-object v12, v1, Lai/onnxruntime/TensorInfo;->onnxType:Lai/onnxruntime/TensorInfo$OnnxTensorType;

    iget v12, v12, Lai/onnxruntime/TensorInfo$OnnxTensorType;->value:I

    .line 156
    move-object/from16 v31, v1

    .end local v1    # "info":Lai/onnxruntime/TensorInfo;
    .restart local v31    # "info":Lai/onnxruntime/TensorInfo;
    invoke-virtual/range {p2 .. p2}, Lai/onnxruntime/OnnxSparseTensor$SparseTensor;->getSparsityType()Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;

    move-result-object v1

    iget v1, v1, Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;->value:I

    .line 144
    move-wide/from16 v17, v2

    move-object/from16 v19, v4

    move/from16 v20, v5

    move-wide/from16 v21, v6

    move-object/from16 v23, v8

    move/from16 v24, v9

    move-object/from16 v25, v10

    move/from16 v28, v12

    move/from16 v29, v1

    invoke-static/range {v15 .. v29}, Lai/onnxruntime/OnnxSparseTensor;->createSparseTensorFromBuffer(JJLjava/nio/Buffer;IJLjava/nio/Buffer;I[J[J[JII)J

    move-result-wide v3

    iget-wide v5, v0, Lai/onnxruntime/OrtAllocator;->handle:J

    .line 158
    invoke-virtual/range {p2 .. p2}, Lai/onnxruntime/OnnxSparseTensor$SparseTensor;->getSparsityType()Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;

    move-result-object v7

    iget-object v9, v13, Lai/onnxruntime/OrtUtil$BufferTuple;->data:Ljava/nio/Buffer;

    iget-object v10, v14, Lai/onnxruntime/OrtUtil$BufferTuple;->data:Ljava/nio/Buffer;

    move-object v2, v11

    move-object/from16 v8, v31

    invoke-direct/range {v2 .. v10}, Lai/onnxruntime/OnnxSparseTensor;-><init>(JJLai/onnxruntime/OnnxSparseTensor$SparseTensorType;Lai/onnxruntime/TensorInfo;Ljava/nio/Buffer;Ljava/nio/Buffer;)V

    .line 143
    return-object v11

    .line 191
    .end local v13    # "indicesTuple":Lai/onnxruntime/OrtUtil$BufferTuple;
    .end local v14    # "valuesTuple":Lai/onnxruntime/OrtUtil$BufferTuple;
    .end local v30    # "indicesType":Lai/onnxruntime/OnnxJavaType;
    .end local v31    # "info":Lai/onnxruntime/TensorInfo;
    :cond_2
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Trying to create an OnnxSparseTensor on a closed OrtAllocator."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static native createSparseTensorFromBuffer(JJLjava/nio/Buffer;IJLjava/nio/Buffer;I[J[J[JII)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native getIndicesBuffer(JJ)Ljava/nio/ByteBuffer;
.end method

.method private native getIndicesShape(JJ)[J
.end method

.method private native getInnerIndicesBuffer(JJ)Ljava/nio/ByteBuffer;
.end method

.method private native getInnerIndicesShape(JJ)[J
.end method

.method private native getValuesBuffer(JJ)Ljava/nio/ByteBuffer;
.end method

.method private native getValuesShape(JJ)[J
.end method


# virtual methods
.method public declared-synchronized close()V
    .locals 4

    monitor-enter p0

    .line 241
    :try_start_0
    iget-boolean v0, p0, Lai/onnxruntime/OnnxSparseTensor;->closed:Z

    if-nez v0, :cond_0

    .line 242
    sget-wide v0, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v2, p0, Lai/onnxruntime/OnnxSparseTensor;->nativeHandle:J

    invoke-direct {p0, v0, v1, v2, v3}, Lai/onnxruntime/OnnxSparseTensor;->close(JJ)V

    .line 243
    const/4 v0, 0x1

    iput-boolean v0, p0, Lai/onnxruntime/OnnxSparseTensor;->closed:Z

    goto :goto_0

    .line 245
    .end local p0    # "this":Lai/onnxruntime/OnnxSparseTensor;
    :cond_0
    sget-object v0, Lai/onnxruntime/OnnxSparseTensor;->logger:Ljava/util/logging/Logger;

    const-string v1, "Closing an already closed OnnxSparseTensor."

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 247
    :goto_0
    monitor-exit p0

    return-void

    .line 240
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getIndicesBuffer()Ljava/nio/Buffer;
    .locals 4

    .line 268
    invoke-virtual {p0}, Lai/onnxruntime/OnnxSparseTensor;->checkClosed()V

    .line 269
    sget-object v0, Lai/onnxruntime/OnnxSparseTensor$1;->$SwitchMap$ai$onnxruntime$OnnxSparseTensor$SparseTensorType:[I

    iget-object v1, p0, Lai/onnxruntime/OnnxSparseTensor;->sparseTensorType:Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;

    invoke-virtual {v1}, Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 295
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "UNDEFINED sparse tensor type."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 284
    :pswitch_0
    sget-wide v0, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v2, p0, Lai/onnxruntime/OnnxSparseTensor;->nativeHandle:J

    .line 285
    invoke-direct {p0, v0, v1, v2, v3}, Lai/onnxruntime/OnnxSparseTensor;->getIndicesBuffer(JJ)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 286
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 287
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;

    move-result-object v0

    .line 288
    .local v0, "intBuf":Ljava/nio/IntBuffer;
    invoke-virtual {v0}, Ljava/nio/IntBuffer;->capacity()I

    move-result v1

    invoke-static {v1}, Ljava/nio/IntBuffer;->allocate(I)Ljava/nio/IntBuffer;

    move-result-object v1

    .line 289
    .local v1, "output":Ljava/nio/IntBuffer;
    invoke-virtual {v1, v0}, Ljava/nio/IntBuffer;->put(Ljava/nio/IntBuffer;)Ljava/nio/IntBuffer;

    .line 290
    invoke-virtual {v1}, Ljava/nio/IntBuffer;->rewind()Ljava/nio/Buffer;

    .line 291
    return-object v1

    .line 273
    .end local v0    # "intBuf":Ljava/nio/IntBuffer;
    .end local v1    # "output":Ljava/nio/IntBuffer;
    :pswitch_1
    sget-wide v0, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v2, p0, Lai/onnxruntime/OnnxSparseTensor;->nativeHandle:J

    .line 274
    invoke-direct {p0, v0, v1, v2, v3}, Lai/onnxruntime/OnnxSparseTensor;->getIndicesBuffer(JJ)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 275
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 276
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asLongBuffer()Ljava/nio/LongBuffer;

    move-result-object v0

    .line 277
    .local v0, "longBuf":Ljava/nio/LongBuffer;
    invoke-virtual {v0}, Ljava/nio/LongBuffer;->capacity()I

    move-result v1

    invoke-static {v1}, Ljava/nio/LongBuffer;->allocate(I)Ljava/nio/LongBuffer;

    move-result-object v1

    .line 278
    .local v1, "output":Ljava/nio/LongBuffer;
    invoke-virtual {v1, v0}, Ljava/nio/LongBuffer;->put(Ljava/nio/LongBuffer;)Ljava/nio/LongBuffer;

    .line 279
    invoke-virtual {v1}, Ljava/nio/LongBuffer;->rewind()Ljava/nio/Buffer;

    .line 280
    return-object v1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public getIndicesShape()[J
    .locals 4

    .line 410
    invoke-virtual {p0}, Lai/onnxruntime/OnnxSparseTensor;->checkClosed()V

    .line 411
    sget-wide v0, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v2, p0, Lai/onnxruntime/OnnxSparseTensor;->nativeHandle:J

    invoke-direct {p0, v0, v1, v2, v3}, Lai/onnxruntime/OnnxSparseTensor;->getIndicesShape(JJ)[J

    move-result-object v0

    return-object v0
.end method

.method public getInnerIndicesBuffer()Ljava/nio/LongBuffer;
    .locals 4

    .line 307
    invoke-virtual {p0}, Lai/onnxruntime/OnnxSparseTensor;->checkClosed()V

    .line 308
    iget-object v0, p0, Lai/onnxruntime/OnnxSparseTensor;->sparseTensorType:Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;

    sget-object v1, Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;->CSRC:Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;

    if-ne v0, v1, :cond_0

    .line 309
    sget-wide v0, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v2, p0, Lai/onnxruntime/OnnxSparseTensor;->nativeHandle:J

    .line 310
    invoke-direct {p0, v0, v1, v2, v3}, Lai/onnxruntime/OnnxSparseTensor;->getInnerIndicesBuffer(JJ)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 311
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 312
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asLongBuffer()Ljava/nio/LongBuffer;

    move-result-object v0

    .line 313
    .local v0, "buf":Ljava/nio/LongBuffer;
    invoke-virtual {v0}, Ljava/nio/LongBuffer;->capacity()I

    move-result v1

    invoke-static {v1}, Ljava/nio/LongBuffer;->allocate(I)Ljava/nio/LongBuffer;

    move-result-object v1

    .line 314
    .local v1, "output":Ljava/nio/LongBuffer;
    invoke-virtual {v1, v0}, Ljava/nio/LongBuffer;->put(Ljava/nio/LongBuffer;)Ljava/nio/LongBuffer;

    .line 315
    invoke-virtual {v1}, Ljava/nio/LongBuffer;->rewind()Ljava/nio/Buffer;

    .line 316
    return-object v1

    .line 318
    .end local v0    # "buf":Ljava/nio/LongBuffer;
    .end local v1    # "output":Ljava/nio/LongBuffer;
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Inner indices are only available for CSRC sparse tensors, this sparse tensor is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lai/onnxruntime/OnnxSparseTensor;->sparseTensorType:Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getInnerIndicesShape()[J
    .locals 4

    .line 420
    invoke-virtual {p0}, Lai/onnxruntime/OnnxSparseTensor;->checkClosed()V

    .line 421
    iget-object v0, p0, Lai/onnxruntime/OnnxSparseTensor;->sparseTensorType:Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;

    sget-object v1, Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;->CSRC:Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;

    if-ne v0, v1, :cond_0

    .line 422
    sget-wide v0, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v2, p0, Lai/onnxruntime/OnnxSparseTensor;->nativeHandle:J

    invoke-direct {p0, v0, v1, v2, v3}, Lai/onnxruntime/OnnxSparseTensor;->getInnerIndicesShape(JJ)[J

    move-result-object v0

    return-object v0

    .line 424
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Inner indices are only available for CSRC sparse tensors, this sparse tensor is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lai/onnxruntime/OnnxSparseTensor;->sparseTensorType:Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getSparseTensorType()Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;
    .locals 1

    .line 255
    iget-object v0, p0, Lai/onnxruntime/OnnxSparseTensor;->sparseTensorType:Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;

    return-object v0
.end method

.method public getType()Lai/onnxruntime/OnnxValue$OnnxValueType;
    .locals 1

    .line 198
    sget-object v0, Lai/onnxruntime/OnnxValue$OnnxValueType;->ONNX_TYPE_SPARSETENSOR:Lai/onnxruntime/OnnxValue$OnnxValueType;

    return-object v0
.end method

.method public getValue()Lai/onnxruntime/OnnxSparseTensor$SparseTensor;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lai/onnxruntime/OnnxSparseTensor$SparseTensor<",
            "+",
            "Ljava/nio/Buffer;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 203
    invoke-virtual {p0}, Lai/onnxruntime/OnnxSparseTensor;->checkClosed()V

    .line 204
    invoke-virtual {p0}, Lai/onnxruntime/OnnxSparseTensor;->getValuesBuffer()Ljava/nio/Buffer;

    move-result-object v9

    .line 205
    .local v9, "buffer":Ljava/nio/Buffer;
    sget-wide v0, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v2, p0, Lai/onnxruntime/OnnxSparseTensor;->nativeHandle:J

    invoke-direct {p0, v0, v1, v2, v3}, Lai/onnxruntime/OnnxSparseTensor;->getIndicesShape(JJ)[J

    move-result-object v10

    .line 206
    .local v10, "indicesShape":[J
    sget-object v0, Lai/onnxruntime/OnnxSparseTensor$1;->$SwitchMap$ai$onnxruntime$OnnxSparseTensor$SparseTensorType:[I

    iget-object v1, p0, Lai/onnxruntime/OnnxSparseTensor;->sparseTensorType:Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;

    invoke-virtual {v1}, Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 235
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Undefined sparsity type in this sparse tensor."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 216
    :pswitch_0
    new-instance v8, Lai/onnxruntime/OnnxSparseTensor$CSRCTensor;

    .line 217
    invoke-virtual {p0}, Lai/onnxruntime/OnnxSparseTensor;->getIndicesBuffer()Ljava/nio/Buffer;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/nio/LongBuffer;

    .line 218
    invoke-virtual {p0}, Lai/onnxruntime/OnnxSparseTensor;->getInnerIndicesBuffer()Ljava/nio/LongBuffer;

    move-result-object v2

    iget-object v0, p0, Lai/onnxruntime/OnnxSparseTensor;->info:Lai/onnxruntime/TensorInfo;

    iget-object v4, v0, Lai/onnxruntime/TensorInfo;->shape:[J

    iget-object v0, p0, Lai/onnxruntime/OnnxSparseTensor;->info:Lai/onnxruntime/TensorInfo;

    iget-object v5, v0, Lai/onnxruntime/TensorInfo;->type:Lai/onnxruntime/OnnxJavaType;

    .line 222
    invoke-virtual {v9}, Ljava/nio/Buffer;->remaining()I

    move-result v0

    int-to-long v6, v0

    move-object v0, v8

    move-object v3, v9

    invoke-direct/range {v0 .. v7}, Lai/onnxruntime/OnnxSparseTensor$CSRCTensor;-><init>(Ljava/nio/LongBuffer;Ljava/nio/LongBuffer;Ljava/nio/Buffer;[JLai/onnxruntime/OnnxJavaType;J)V

    .line 216
    return-object v8

    .line 224
    :pswitch_1
    sget-wide v0, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v2, p0, Lai/onnxruntime/OnnxSparseTensor;->nativeHandle:J

    invoke-direct {p0, v0, v1, v2, v3}, Lai/onnxruntime/OnnxSparseTensor;->getValuesShape(JJ)[J

    move-result-object v11

    .line 225
    .local v11, "valuesShape":[J
    new-instance v12, Lai/onnxruntime/OnnxSparseTensor$BlockSparseTensor;

    .line 226
    invoke-virtual {p0}, Lai/onnxruntime/OnnxSparseTensor;->getIndicesBuffer()Ljava/nio/Buffer;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/nio/IntBuffer;

    iget-object v0, p0, Lai/onnxruntime/OnnxSparseTensor;->info:Lai/onnxruntime/TensorInfo;

    iget-object v5, v0, Lai/onnxruntime/TensorInfo;->shape:[J

    iget-object v0, p0, Lai/onnxruntime/OnnxSparseTensor;->info:Lai/onnxruntime/TensorInfo;

    iget-object v6, v0, Lai/onnxruntime/TensorInfo;->type:Lai/onnxruntime/OnnxJavaType;

    .line 232
    invoke-virtual {v9}, Ljava/nio/Buffer;->remaining()I

    move-result v0

    int-to-long v7, v0

    move-object v0, v12

    move-object v2, v10

    move-object v3, v9

    move-object v4, v11

    invoke-direct/range {v0 .. v8}, Lai/onnxruntime/OnnxSparseTensor$BlockSparseTensor;-><init>(Ljava/nio/IntBuffer;[JLjava/nio/Buffer;[J[JLai/onnxruntime/OnnxJavaType;J)V

    .line 225
    return-object v12

    .line 208
    .end local v11    # "valuesShape":[J
    :pswitch_2
    new-instance v8, Lai/onnxruntime/OnnxSparseTensor$COOTensor;

    .line 209
    invoke-virtual {p0}, Lai/onnxruntime/OnnxSparseTensor;->getIndicesBuffer()Ljava/nio/Buffer;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/nio/LongBuffer;

    iget-object v0, p0, Lai/onnxruntime/OnnxSparseTensor;->info:Lai/onnxruntime/TensorInfo;

    iget-object v4, v0, Lai/onnxruntime/TensorInfo;->shape:[J

    iget-object v0, p0, Lai/onnxruntime/OnnxSparseTensor;->info:Lai/onnxruntime/TensorInfo;

    iget-object v5, v0, Lai/onnxruntime/TensorInfo;->type:Lai/onnxruntime/OnnxJavaType;

    .line 214
    invoke-virtual {v9}, Ljava/nio/Buffer;->remaining()I

    move-result v0

    int-to-long v6, v0

    move-object v0, v8

    move-object v2, v10

    move-object v3, v9

    invoke-direct/range {v0 .. v7}, Lai/onnxruntime/OnnxSparseTensor$COOTensor;-><init>(Ljava/nio/LongBuffer;[JLjava/nio/Buffer;[JLai/onnxruntime/OnnxJavaType;J)V

    .line 208
    return-object v8

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public bridge synthetic getValue()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 25
    invoke-virtual {p0}, Lai/onnxruntime/OnnxSparseTensor;->getValue()Lai/onnxruntime/OnnxSparseTensor$SparseTensor;

    move-result-object v0

    return-object v0
.end method

.method public getValuesBuffer()Ljava/nio/Buffer;
    .locals 4

    .line 333
    invoke-virtual {p0}, Lai/onnxruntime/OnnxSparseTensor;->checkClosed()V

    .line 334
    sget-wide v0, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v2, p0, Lai/onnxruntime/OnnxSparseTensor;->nativeHandle:J

    .line 335
    invoke-direct {p0, v0, v1, v2, v3}, Lai/onnxruntime/OnnxSparseTensor;->getValuesBuffer(JJ)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 336
    .local v0, "buffer":Ljava/nio/ByteBuffer;
    sget-object v1, Lai/onnxruntime/OnnxSparseTensor$1;->$SwitchMap$ai$onnxruntime$OnnxJavaType:[I

    iget-object v2, p0, Lai/onnxruntime/OnnxSparseTensor;->info:Lai/onnxruntime/TensorInfo;

    iget-object v2, v2, Lai/onnxruntime/TensorInfo;->type:Lai/onnxruntime/OnnxJavaType;

    invoke-virtual {v2}, Lai/onnxruntime/OnnxJavaType;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    .line 400
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Unsupported data type"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 397
    :pswitch_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Unsupported data type String"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 391
    :pswitch_1
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v1

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 392
    .local v1, "output":Ljava/nio/ByteBuffer;
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 393
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 394
    return-object v1

    .line 381
    .end local v1    # "output":Ljava/nio/ByteBuffer;
    :pswitch_2
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asLongBuffer()Ljava/nio/LongBuffer;

    move-result-object v1

    .line 382
    .local v1, "longBuf":Ljava/nio/LongBuffer;
    invoke-virtual {v1}, Ljava/nio/LongBuffer;->capacity()I

    move-result v2

    invoke-static {v2}, Ljava/nio/LongBuffer;->allocate(I)Ljava/nio/LongBuffer;

    move-result-object v2

    .line 383
    .local v2, "output":Ljava/nio/LongBuffer;
    invoke-virtual {v2, v1}, Ljava/nio/LongBuffer;->put(Ljava/nio/LongBuffer;)Ljava/nio/LongBuffer;

    .line 384
    invoke-virtual {v2}, Ljava/nio/LongBuffer;->rewind()Ljava/nio/Buffer;

    .line 385
    return-object v2

    .line 373
    .end local v1    # "longBuf":Ljava/nio/LongBuffer;
    .end local v2    # "output":Ljava/nio/LongBuffer;
    :pswitch_3
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;

    move-result-object v1

    .line 374
    .local v1, "intBuf":Ljava/nio/IntBuffer;
    invoke-virtual {v1}, Ljava/nio/IntBuffer;->capacity()I

    move-result v2

    invoke-static {v2}, Ljava/nio/IntBuffer;->allocate(I)Ljava/nio/IntBuffer;

    move-result-object v2

    .line 375
    .local v2, "output":Ljava/nio/IntBuffer;
    invoke-virtual {v2, v1}, Ljava/nio/IntBuffer;->put(Ljava/nio/IntBuffer;)Ljava/nio/IntBuffer;

    .line 376
    invoke-virtual {v2}, Ljava/nio/IntBuffer;->rewind()Ljava/nio/Buffer;

    .line 377
    return-object v2

    .line 365
    .end local v1    # "intBuf":Ljava/nio/IntBuffer;
    .end local v2    # "output":Ljava/nio/IntBuffer;
    :pswitch_4
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v1

    .line 366
    .local v1, "shortBuf":Ljava/nio/ShortBuffer;
    invoke-virtual {v1}, Ljava/nio/ShortBuffer;->capacity()I

    move-result v2

    invoke-static {v2}, Ljava/nio/ShortBuffer;->allocate(I)Ljava/nio/ShortBuffer;

    move-result-object v2

    .line 367
    .local v2, "output":Ljava/nio/ShortBuffer;
    invoke-virtual {v2, v1}, Ljava/nio/ShortBuffer;->put(Ljava/nio/ShortBuffer;)Ljava/nio/ShortBuffer;

    .line 368
    invoke-virtual {v2}, Ljava/nio/ShortBuffer;->rewind()Ljava/nio/Buffer;

    .line 369
    return-object v2

    .line 357
    .end local v1    # "shortBuf":Ljava/nio/ShortBuffer;
    .end local v2    # "output":Ljava/nio/ShortBuffer;
    :pswitch_5
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asDoubleBuffer()Ljava/nio/DoubleBuffer;

    move-result-object v1

    .line 358
    .local v1, "doubleBuf":Ljava/nio/DoubleBuffer;
    invoke-virtual {v1}, Ljava/nio/DoubleBuffer;->capacity()I

    move-result v2

    invoke-static {v2}, Ljava/nio/DoubleBuffer;->allocate(I)Ljava/nio/DoubleBuffer;

    move-result-object v2

    .line 359
    .local v2, "output":Ljava/nio/DoubleBuffer;
    invoke-virtual {v2, v1}, Ljava/nio/DoubleBuffer;->put(Ljava/nio/DoubleBuffer;)Ljava/nio/DoubleBuffer;

    .line 360
    invoke-virtual {v2}, Ljava/nio/DoubleBuffer;->rewind()Ljava/nio/Buffer;

    .line 361
    return-object v2

    .line 352
    .end local v1    # "doubleBuf":Ljava/nio/DoubleBuffer;
    .end local v2    # "output":Ljava/nio/DoubleBuffer;
    :pswitch_6
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v1

    .line 353
    .local v1, "shortBuffer":Ljava/nio/ShortBuffer;
    invoke-static {v1}, Lai/onnxruntime/platform/Fp16Conversions;->convertBf16BufferToFloatBuffer(Ljava/nio/ShortBuffer;)Ljava/nio/FloatBuffer;

    move-result-object v2

    return-object v2

    .line 347
    .end local v1    # "shortBuffer":Ljava/nio/ShortBuffer;
    :pswitch_7
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v1

    .line 348
    .restart local v1    # "shortBuffer":Ljava/nio/ShortBuffer;
    invoke-static {v1}, Lai/onnxruntime/platform/Fp16Conversions;->convertFp16BufferToFloatBuffer(Ljava/nio/ShortBuffer;)Ljava/nio/FloatBuffer;

    move-result-object v2

    return-object v2

    .line 339
    .end local v1    # "shortBuffer":Ljava/nio/ShortBuffer;
    :pswitch_8
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v1

    .line 340
    .local v1, "floatBuf":Ljava/nio/FloatBuffer;
    invoke-virtual {v1}, Ljava/nio/FloatBuffer;->capacity()I

    move-result v2

    invoke-static {v2}, Ljava/nio/FloatBuffer;->allocate(I)Ljava/nio/FloatBuffer;

    move-result-object v2

    .line 341
    .local v2, "output":Ljava/nio/FloatBuffer;
    invoke-virtual {v2, v1}, Ljava/nio/FloatBuffer;->put(Ljava/nio/FloatBuffer;)Ljava/nio/FloatBuffer;

    .line 342
    invoke-virtual {v2}, Ljava/nio/FloatBuffer;->rewind()Ljava/nio/Buffer;

    .line 343
    return-object v2

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getValuesShape()[J
    .locals 4

    .line 436
    invoke-virtual {p0}, Lai/onnxruntime/OnnxSparseTensor;->checkClosed()V

    .line 437
    sget-wide v0, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v2, p0, Lai/onnxruntime/OnnxSparseTensor;->nativeHandle:J

    invoke-direct {p0, v0, v1, v2, v3}, Lai/onnxruntime/OnnxSparseTensor;->getValuesShape(JJ)[J

    move-result-object v0

    return-object v0
.end method
