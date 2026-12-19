.class public abstract Lai/onnxruntime/OnnxSparseTensor$SparseTensor;
.super Ljava/lang/Object;
.source "OnnxSparseTensor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lai/onnxruntime/OnnxSparseTensor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "SparseTensor"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/nio/Buffer;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final denseShape:[J

.field final indices:Ljava/nio/Buffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private final indicesShape:[J

.field private final numNonZero:J

.field private final type:Lai/onnxruntime/OnnxJavaType;

.field final values:Ljava/nio/Buffer;

.field private final valuesShape:[J


# direct methods
.method constructor <init>(Ljava/nio/Buffer;[JLjava/nio/Buffer;[J[JLai/onnxruntime/OnnxJavaType;J)V
    .locals 3
    .param p2, "indicesShape"    # [J
    .param p3, "values"    # Ljava/nio/Buffer;
    .param p4, "valuesShape"    # [J
    .param p5, "denseShape"    # [J
    .param p6, "type"    # Lai/onnxruntime/OnnxJavaType;
    .param p7, "numNonZero"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;[J",
            "Ljava/nio/Buffer;",
            "[J[J",
            "Lai/onnxruntime/OnnxJavaType;",
            "J)V"
        }
    .end annotation

    .line 651
    .local p0, "this":Lai/onnxruntime/OnnxSparseTensor$SparseTensor;, "Lai/onnxruntime/OnnxSparseTensor$SparseTensor<TT;>;"
    .local p1, "indices":Ljava/nio/Buffer;, "TT;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 652
    iput-object p1, p0, Lai/onnxruntime/OnnxSparseTensor$SparseTensor;->indices:Ljava/nio/Buffer;

    .line 653
    iput-object p2, p0, Lai/onnxruntime/OnnxSparseTensor$SparseTensor;->indicesShape:[J

    .line 654
    iput-object p3, p0, Lai/onnxruntime/OnnxSparseTensor$SparseTensor;->values:Ljava/nio/Buffer;

    .line 655
    iput-object p4, p0, Lai/onnxruntime/OnnxSparseTensor$SparseTensor;->valuesShape:[J

    .line 656
    iput-object p5, p0, Lai/onnxruntime/OnnxSparseTensor$SparseTensor;->denseShape:[J

    .line 657
    iput-object p6, p0, Lai/onnxruntime/OnnxSparseTensor$SparseTensor;->type:Lai/onnxruntime/OnnxJavaType;

    .line 658
    iput-wide p7, p0, Lai/onnxruntime/OnnxSparseTensor$SparseTensor;->numNonZero:J

    .line 659
    invoke-virtual {p3}, Ljava/nio/Buffer;->remaining()I

    move-result v0

    int-to-long v0, v0

    cmp-long v0, v0, p7

    if-nez v0, :cond_1

    .line 667
    sget-object v0, Lai/onnxruntime/OnnxJavaType;->STRING:Lai/onnxruntime/OnnxJavaType;

    if-eq p6, v0, :cond_0

    .line 670
    return-void

    .line 668
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "String SparseTensors are not supported."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 660
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Expected numNonZero and data.remaining to be equal, found "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p7, p8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " and "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 664
    invoke-virtual {p3}, Ljava/nio/Buffer;->remaining()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " respectively"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public getDenseShape()[J
    .locals 1

    .line 678
    .local p0, "this":Lai/onnxruntime/OnnxSparseTensor$SparseTensor;, "Lai/onnxruntime/OnnxSparseTensor$SparseTensor<TT;>;"
    iget-object v0, p0, Lai/onnxruntime/OnnxSparseTensor$SparseTensor;->denseShape:[J

    return-object v0
.end method

.method public getIndices()Ljava/nio/Buffer;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 705
    .local p0, "this":Lai/onnxruntime/OnnxSparseTensor$SparseTensor;, "Lai/onnxruntime/OnnxSparseTensor$SparseTensor<TT;>;"
    iget-object v0, p0, Lai/onnxruntime/OnnxSparseTensor$SparseTensor;->indices:Ljava/nio/Buffer;

    return-object v0
.end method

.method public getIndicesShape()[J
    .locals 1

    .line 732
    .local p0, "this":Lai/onnxruntime/OnnxSparseTensor$SparseTensor;, "Lai/onnxruntime/OnnxSparseTensor$SparseTensor<TT;>;"
    iget-object v0, p0, Lai/onnxruntime/OnnxSparseTensor$SparseTensor;->indicesShape:[J

    return-object v0
.end method

.method public abstract getIndicesType()Lai/onnxruntime/OnnxJavaType;
.end method

.method public getNumNonZeroElements()J
    .locals 2

    .line 696
    .local p0, "this":Lai/onnxruntime/OnnxSparseTensor$SparseTensor;, "Lai/onnxruntime/OnnxSparseTensor$SparseTensor<TT;>;"
    iget-wide v0, p0, Lai/onnxruntime/OnnxSparseTensor$SparseTensor;->numNonZero:J

    return-wide v0
.end method

.method public abstract getSparsityType()Lai/onnxruntime/OnnxSparseTensor$SparseTensorType;
.end method

.method public getType()Lai/onnxruntime/OnnxJavaType;
    .locals 1

    .line 687
    .local p0, "this":Lai/onnxruntime/OnnxSparseTensor$SparseTensor;, "Lai/onnxruntime/OnnxSparseTensor$SparseTensor<TT;>;"
    iget-object v0, p0, Lai/onnxruntime/OnnxSparseTensor$SparseTensor;->type:Lai/onnxruntime/OnnxJavaType;

    return-object v0
.end method

.method public getValues()Ljava/nio/Buffer;
    .locals 1

    .line 714
    .local p0, "this":Lai/onnxruntime/OnnxSparseTensor$SparseTensor;, "Lai/onnxruntime/OnnxSparseTensor$SparseTensor<TT;>;"
    iget-object v0, p0, Lai/onnxruntime/OnnxSparseTensor$SparseTensor;->values:Ljava/nio/Buffer;

    return-object v0
.end method

.method public getValuesShape()[J
    .locals 1

    .line 723
    .local p0, "this":Lai/onnxruntime/OnnxSparseTensor$SparseTensor;, "Lai/onnxruntime/OnnxSparseTensor$SparseTensor<TT;>;"
    iget-object v0, p0, Lai/onnxruntime/OnnxSparseTensor$SparseTensor;->valuesShape:[J

    return-object v0
.end method
