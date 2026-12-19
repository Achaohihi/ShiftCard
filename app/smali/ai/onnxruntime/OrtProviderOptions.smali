.class public abstract Lai/onnxruntime/OrtProviderOptions;
.super Ljava/lang/Object;
.source "OrtProviderOptions.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lai/onnxruntime/OrtProviderOptions$OrtProviderSupplier;
    }
.end annotation


# static fields
.field private static final logger:Ljava/util/logging/Logger;


# instance fields
.field protected closed:Z

.field protected final nativeHandle:J


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 14
    const-class v0, Lai/onnxruntime/OrtProviderOptions;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lai/onnxruntime/OrtProviderOptions;->logger:Ljava/util/logging/Logger;

    .line 18
    :try_start_0
    invoke-static {}, Lai/onnxruntime/OnnxRuntime;->init()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 21
    nop

    .line 22
    return-void

    .line 19
    :catch_0
    move-exception v0

    .line 20
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Failed to load onnx-runtime library"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method protected constructor <init>(J)V
    .locals 1
    .param p1, "nativeHandle"    # J

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-wide p1, p0, Lai/onnxruntime/OrtProviderOptions;->nativeHandle:J

    .line 37
    const/4 v0, 0x0

    iput-boolean v0, p0, Lai/onnxruntime/OrtProviderOptions;->closed:Z

    .line 38
    return-void
.end method

.method protected static getApiHandle()J
    .locals 2

    .line 46
    sget-wide v0, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    return-wide v0
.end method

.method protected static loadLibraryAndCreate(Lai/onnxruntime/OrtProvider;Lai/onnxruntime/OrtProviderOptions$OrtProviderSupplier;)J
    .locals 3
    .param p0, "provider"    # Lai/onnxruntime/OrtProvider;
    .param p1, "createFunction"    # Lai/onnxruntime/OrtProviderOptions$OrtProviderSupplier;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 108
    sget-object v0, Lai/onnxruntime/OrtProviderOptions$1;->$SwitchMap$ai$onnxruntime$OrtProvider:[I

    invoke-virtual {p0}, Lai/onnxruntime/OrtProvider;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 134
    :pswitch_0
    invoke-static {}, Lai/onnxruntime/OnnxRuntime;->extractTensorRT()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 135
    :cond_0
    new-instance v0, Lai/onnxruntime/OrtException;

    sget-object v1, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_EP_FAIL:Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v2, "Failed to find TensorRT shared provider"

    invoke-direct {v0, v1, v2}, Lai/onnxruntime/OrtException;-><init>(Lai/onnxruntime/OrtException$OrtErrorCode;Ljava/lang/String;)V

    throw v0

    .line 128
    :pswitch_1
    invoke-static {}, Lai/onnxruntime/OnnxRuntime;->extractROCM()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 129
    :cond_1
    new-instance v0, Lai/onnxruntime/OrtException;

    sget-object v1, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_EP_FAIL:Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v2, "Failed to find ROCm shared provider"

    invoke-direct {v0, v1, v2}, Lai/onnxruntime/OrtException;-><init>(Lai/onnxruntime/OrtException$OrtErrorCode;Ljava/lang/String;)V

    throw v0

    .line 122
    :pswitch_2
    invoke-static {}, Lai/onnxruntime/OnnxRuntime;->extractOpenVINO()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 123
    :cond_2
    new-instance v0, Lai/onnxruntime/OrtException;

    sget-object v1, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_EP_FAIL:Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v2, "Failed to find OpenVINO shared provider"

    invoke-direct {v0, v1, v2}, Lai/onnxruntime/OrtException;-><init>(Lai/onnxruntime/OrtException$OrtErrorCode;Ljava/lang/String;)V

    throw v0

    .line 116
    :pswitch_3
    invoke-static {}, Lai/onnxruntime/OnnxRuntime;->extractDNNL()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    .line 117
    :cond_3
    new-instance v0, Lai/onnxruntime/OrtException;

    sget-object v1, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_EP_FAIL:Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v2, "Failed to find DNNL shared provider"

    invoke-direct {v0, v1, v2}, Lai/onnxruntime/OrtException;-><init>(Lai/onnxruntime/OrtException$OrtErrorCode;Ljava/lang/String;)V

    throw v0

    .line 110
    :pswitch_4
    invoke-static {}, Lai/onnxruntime/OnnxRuntime;->extractCUDA()Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_0

    .line 111
    :cond_4
    new-instance v0, Lai/onnxruntime/OrtException;

    sget-object v1, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_EP_FAIL:Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v2, "Failed to find CUDA shared provider"

    invoke-direct {v0, v1, v2}, Lai/onnxruntime/OrtException;-><init>(Lai/onnxruntime/OrtException$OrtErrorCode;Ljava/lang/String;)V

    throw v0

    .line 141
    :goto_0
    invoke-interface {p1}, Lai/onnxruntime/OrtProviderOptions$OrtProviderSupplier;->create()J

    move-result-wide v0

    return-wide v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method protected abstract applyToNative()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method protected checkClosed()V
    .locals 2

    .line 84
    iget-boolean v0, p0, Lai/onnxruntime/OrtProviderOptions;->closed:Z

    if-nez v0, :cond_0

    .line 87
    return-void

    .line 85
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Trying to use a closed OrtProviderOptions"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public close()V
    .locals 4

    .line 74
    iget-boolean v0, p0, Lai/onnxruntime/OrtProviderOptions;->closed:Z

    if-nez v0, :cond_0

    .line 75
    sget-wide v0, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v2, p0, Lai/onnxruntime/OrtProviderOptions;->nativeHandle:J

    invoke-virtual {p0, v0, v1, v2, v3}, Lai/onnxruntime/OrtProviderOptions;->close(JJ)V

    .line 76
    const/4 v0, 0x1

    iput-boolean v0, p0, Lai/onnxruntime/OrtProviderOptions;->closed:Z

    goto :goto_0

    .line 78
    :cond_0
    sget-object v0, Lai/onnxruntime/OrtProviderOptions;->logger:Ljava/util/logging/Logger;

    const-string v1, "Closing an already closed tensor."

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    .line 80
    :goto_0
    return-void
.end method

.method protected abstract close(JJ)V
.end method

.method public abstract getProvider()Lai/onnxruntime/OrtProvider;
.end method

.method public declared-synchronized isClosed()Z
    .locals 1

    monitor-enter p0

    .line 69
    :try_start_0
    iget-boolean v0, p0, Lai/onnxruntime/OrtProviderOptions;->closed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 69
    .end local p0    # "this":Lai/onnxruntime/OrtProviderOptions;
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
