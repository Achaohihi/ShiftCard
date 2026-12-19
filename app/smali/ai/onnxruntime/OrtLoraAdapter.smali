.class public final Lai/onnxruntime/OrtLoraAdapter;
.super Ljava/lang/Object;
.source "OrtLoraAdapter.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# instance fields
.field private closed:Z

.field private final nativeHandle:J


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 20
    :try_start_0
    invoke-static {}, Lai/onnxruntime/OnnxRuntime;->init()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 23
    nop

    .line 24
    return-void

    .line 21
    :catch_0
    move-exception v0

    .line 22
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Failed to load onnx-runtime library"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private constructor <init>(J)V
    .locals 1
    .param p1, "nativeHandle"    # J

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    const/4 v0, 0x0

    iput-boolean v0, p0, Lai/onnxruntime/OrtLoraAdapter;->closed:Z

    .line 31
    iput-wide p1, p0, Lai/onnxruntime/OrtLoraAdapter;->nativeHandle:J

    .line 32
    return-void
.end method

.method private static native close(JJ)V
.end method

.method public static create(Ljava/lang/String;)Lai/onnxruntime/OrtLoraAdapter;
    .locals 1
    .param p0, "adapterPath"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 106
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lai/onnxruntime/OrtLoraAdapter;->create(Ljava/lang/String;Lai/onnxruntime/OrtAllocator;)Lai/onnxruntime/OrtLoraAdapter;

    move-result-object v0

    return-object v0
.end method

.method static create(Ljava/lang/String;Lai/onnxruntime/OrtAllocator;)Lai/onnxruntime/OrtLoraAdapter;
    .locals 5
    .param p0, "adapterPath"    # Ljava/lang/String;
    .param p1, "allocator"    # Lai/onnxruntime/OrtAllocator;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 119
    if-nez p1, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_0
    iget-wide v0, p1, Lai/onnxruntime/OrtAllocator;->handle:J

    .line 120
    .local v0, "allocatorHandle":J
    :goto_0
    new-instance v2, Lai/onnxruntime/OrtLoraAdapter;

    sget-wide v3, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    .line 121
    invoke-static {v3, v4, p0, v0, v1}, Lai/onnxruntime/OrtLoraAdapter;->createLoraAdapter(JLjava/lang/String;J)J

    move-result-wide v3

    invoke-direct {v2, v3, v4}, Lai/onnxruntime/OrtLoraAdapter;-><init>(J)V

    .line 120
    return-object v2
.end method

.method public static create(Ljava/nio/ByteBuffer;)Lai/onnxruntime/OrtLoraAdapter;
    .locals 1
    .param p0, "loraBuffer"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 69
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lai/onnxruntime/OrtLoraAdapter;->create(Ljava/nio/ByteBuffer;Lai/onnxruntime/OrtAllocator;)Lai/onnxruntime/OrtLoraAdapter;

    move-result-object v0

    return-object v0
.end method

.method static create(Ljava/nio/ByteBuffer;Lai/onnxruntime/OrtAllocator;)Lai/onnxruntime/OrtLoraAdapter;
    .locals 9
    .param p0, "loraBuffer"    # Ljava/nio/ByteBuffer;
    .param p1, "allocator"    # Lai/onnxruntime/OrtAllocator;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 82
    const-string v0, "LoRA buffer must not be null"

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 83
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    if-eqz v0, :cond_2

    .line 85
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 88
    if-nez p1, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_0
    iget-wide v0, p1, Lai/onnxruntime/OrtAllocator;->handle:J

    :goto_0
    move-wide v7, v0

    .line 89
    .local v7, "allocatorHandle":J
    new-instance v0, Lai/onnxruntime/OrtLoraAdapter;

    sget-wide v2, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    .line 93
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v5

    .line 94
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v6

    .line 90
    move-object v4, p0

    invoke-static/range {v2 .. v8}, Lai/onnxruntime/OrtLoraAdapter;->createLoraAdapterFromBuffer(JLjava/nio/ByteBuffer;IIJ)J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Lai/onnxruntime/OrtLoraAdapter;-><init>(J)V

    .line 89
    return-object v0

    .line 86
    .end local v7    # "allocatorHandle":J
    :cond_1
    new-instance v0, Lai/onnxruntime/OrtException;

    const-string v1, "ByteBuffer is not direct."

    invoke-direct {v0, v1}, Lai/onnxruntime/OrtException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 84
    :cond_2
    new-instance v0, Lai/onnxruntime/OrtException;

    const-string v1, "Invalid LoRA buffer, no elements remaining."

    invoke-direct {v0, v1}, Lai/onnxruntime/OrtException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static create([B)Lai/onnxruntime/OrtLoraAdapter;
    .locals 1
    .param p0, "loraArray"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 42
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lai/onnxruntime/OrtLoraAdapter;->create([BLai/onnxruntime/OrtAllocator;)Lai/onnxruntime/OrtLoraAdapter;

    move-result-object v0

    return-object v0
.end method

.method static create([BLai/onnxruntime/OrtAllocator;)Lai/onnxruntime/OrtLoraAdapter;
    .locals 5
    .param p0, "loraArray"    # [B
    .param p1, "allocator"    # Lai/onnxruntime/OrtAllocator;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 55
    const-string v0, "LoRA array must not be null"

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 56
    if-nez p1, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_0
    iget-wide v0, p1, Lai/onnxruntime/OrtAllocator;->handle:J

    .line 57
    .local v0, "allocatorHandle":J
    :goto_0
    new-instance v2, Lai/onnxruntime/OrtLoraAdapter;

    sget-wide v3, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    .line 58
    invoke-static {v3, v4, p0, v0, v1}, Lai/onnxruntime/OrtLoraAdapter;->createLoraAdapterFromArray(J[BJ)J

    move-result-wide v3

    invoke-direct {v2, v3, v4}, Lai/onnxruntime/OrtLoraAdapter;-><init>(J)V

    .line 57
    return-object v2
.end method

.method private static native createLoraAdapter(JLjava/lang/String;J)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private static native createLoraAdapterFromArray(J[BJ)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private static native createLoraAdapterFromBuffer(JLjava/nio/ByteBuffer;IIJ)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method


# virtual methods
.method checkClosed()V
    .locals 2

    .line 135
    iget-boolean v0, p0, Lai/onnxruntime/OrtLoraAdapter;->closed:Z

    if-nez v0, :cond_0

    .line 138
    return-void

    .line 136
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Trying to use a closed OrtLoraAdapter"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public close()V
    .locals 4

    .line 142
    iget-boolean v0, p0, Lai/onnxruntime/OrtLoraAdapter;->closed:Z

    if-nez v0, :cond_0

    .line 143
    sget-wide v0, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v2, p0, Lai/onnxruntime/OrtLoraAdapter;->nativeHandle:J

    invoke-static {v0, v1, v2, v3}, Lai/onnxruntime/OrtLoraAdapter;->close(JJ)V

    .line 144
    const/4 v0, 0x1

    iput-boolean v0, p0, Lai/onnxruntime/OrtLoraAdapter;->closed:Z

    .line 148
    return-void

    .line 146
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Trying to close an already closed OrtLoraAdapter"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method getNativeHandle()J
    .locals 2

    .line 130
    iget-wide v0, p0, Lai/onnxruntime/OrtLoraAdapter;->nativeHandle:J

    return-wide v0
.end method
