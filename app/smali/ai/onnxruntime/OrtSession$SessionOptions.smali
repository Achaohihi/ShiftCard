.class public Lai/onnxruntime/OrtSession$SessionOptions;
.super Ljava/lang/Object;
.source "OrtSession.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lai/onnxruntime/OrtSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SessionOptions"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lai/onnxruntime/OrtSession$SessionOptions$ExecutionMode;,
        Lai/onnxruntime/OrtSession$SessionOptions$OptLevel;
    }
.end annotation


# instance fields
.field private closed:Z

.field private final configEntries:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final customLibraryHandles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final nativeHandle:J


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 706
    :try_start_0
    invoke-static {}, Lai/onnxruntime/OnnxRuntime;->init()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 709
    nop

    .line 710
    return-void

    .line 707
    :catch_0
    move-exception v0

    .line 708
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Failed to load onnx-runtime library"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public constructor <init>()V
    .locals 2

    .line 721
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 718
    const/4 v0, 0x0

    iput-boolean v0, p0, Lai/onnxruntime/OrtSession$SessionOptions;->closed:Z

    .line 722
    sget-wide v0, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    invoke-direct {p0, v0, v1}, Lai/onnxruntime/OrtSession$SessionOptions;->createOptions(J)J

    move-result-wide v0

    iput-wide v0, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    .line 723
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lai/onnxruntime/OrtSession$SessionOptions;->customLibraryHandles:Ljava/util/List;

    .line 724
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lai/onnxruntime/OrtSession$SessionOptions;->configEntries:Ljava/util/Map;

    .line 725
    return-void
.end method

.method private native addACL(JJZ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native addArmNN(JJI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native addCPU(JJI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native addCUDA(JJI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native addCUDAV2(JJJ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native addConfigEntry(JJLjava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native addCoreML(JJI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native addDirectML(JJI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native addDnnl(JJI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native addExecutionProvider(JJLjava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private addExecutionProvider(Ljava/lang/String;Ljava/util/Map;)V
    .locals 11
    .param p1, "providerName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 1285
    .local p2, "providerOptions":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 1286
    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 1287
    .local v0, "providerOptionKey":[Ljava/lang/String;
    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result v1

    new-array v9, v1, [Ljava/lang/String;

    .line 1288
    .local v9, "providerOptionVal":[Ljava/lang/String;
    const/4 v1, 0x0

    .line 1289
    .local v1, "i":I
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v10, v1

    .end local v1    # "i":I
    .local v10, "i":I
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1290
    .local v1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    aput-object v3, v0, v10

    .line 1291
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    aput-object v3, v9, v10

    .line 1292
    nop

    .end local v1    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    add-int/lit8 v10, v10, 0x1

    .line 1293
    goto :goto_0

    .line 1294
    :cond_0
    sget-wide v2, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v4, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    move-object v1, p0

    move-object v6, p1

    move-object v7, v0

    move-object v8, v9

    invoke-direct/range {v1 .. v8}, Lai/onnxruntime/OrtSession$SessionOptions;->addExecutionProvider(JJLjava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 1300
    return-void
.end method

.method private native addExternalInitializers(JJ[Ljava/lang/String;[J)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native addFreeDimensionOverrideByName(JJLjava/lang/String;J)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native addInitializer(JJLjava/lang/String;J)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native addNnapi(JJI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native addOpenVINO(JJLjava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native addROCM(JJI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native addTensorrt(JJI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native addTensorrtV2(JJJ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native addTvm(JJLjava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private checkClosed()V
    .locals 2

    .line 747
    iget-boolean v0, p0, Lai/onnxruntime/OrtSession$SessionOptions;->closed:Z

    if-nez v0, :cond_0

    .line 750
    return-void

    .line 748
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Trying to use a closed SessionOptions"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private native closeCustomLibraries([J)V
.end method

.method private native closeOptions(JJ)V
.end method

.method private native createOptions(J)J
.end method

.method private native disablePerSessionThreads(JJ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native disableProfiling(JJ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native enableProfiling(JJLjava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native registerCustomOpLibrary(JJLjava/lang/String;)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native registerCustomOpsUsingFunction(JJLjava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native setCPUArenaAllocator(JJZ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native setDeterministicCompute(JJZ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native setExecutionMode(JJI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native setInterOpNumThreads(JJI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native setIntraOpNumThreads(JJI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native setLoggerId(JJLjava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native setMemoryPatternOptimization(JJZ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native setOptimizationLevel(JJI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native setOptimizationModelFilePath(JJLjava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native setSessionLogLevel(JJI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method

.method private native setSessionLogVerbosityLevel(JJI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation
.end method


# virtual methods
.method public addACL(Z)V
    .locals 6
    .param p1, "enableFastMath"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 1239
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 1240
    sget-wide v1, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v3, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    move-object v0, p0

    move v5, p1

    invoke-direct/range {v0 .. v5}, Lai/onnxruntime/OrtSession$SessionOptions;->addACL(JJZ)V

    .line 1241
    return-void
.end method

.method public addArmNN(Z)V
    .locals 6
    .param p1, "useArena"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 1250
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 1251
    sget-wide v1, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v3, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    move-object v0, p0

    move v5, p1

    invoke-direct/range {v0 .. v5}, Lai/onnxruntime/OrtSession$SessionOptions;->addArmNN(JJI)V

    .line 1252
    return-void
.end method

.method public addCPU(Z)V
    .locals 6
    .param p1, "useArena"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 1120
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 1121
    sget-wide v1, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v3, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    move-object v0, p0

    move v5, p1

    invoke-direct/range {v0 .. v5}, Lai/onnxruntime/OrtSession$SessionOptions;->addCPU(JJI)V

    .line 1122
    return-void
.end method

.method public addCUDA()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 1048
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lai/onnxruntime/OrtSession$SessionOptions;->addCUDA(I)V

    .line 1049
    return-void
.end method

.method public addCUDA(I)V
    .locals 7
    .param p1, "deviceNum"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 1058
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 1059
    invoke-static {}, Lai/onnxruntime/OnnxRuntime;->extractCUDA()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1060
    sget-wide v2, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v4, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    move-object v1, p0

    move v6, p1

    invoke-direct/range {v1 .. v6}, Lai/onnxruntime/OrtSession$SessionOptions;->addCUDA(JJI)V

    .line 1065
    return-void

    .line 1062
    :cond_0
    new-instance v0, Lai/onnxruntime/OrtException;

    sget-object v1, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_EP_FAIL:Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v2, "Failed to find CUDA shared provider"

    invoke-direct {v0, v1, v2}, Lai/onnxruntime/OrtException;-><init>(Lai/onnxruntime/OrtException$OrtErrorCode;Ljava/lang/String;)V

    throw v0
.end method

.method public addCUDA(Lai/onnxruntime/providers/OrtCUDAProviderOptions;)V
    .locals 8
    .param p1, "cudaOpts"    # Lai/onnxruntime/providers/OrtCUDAProviderOptions;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 1074
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 1075
    invoke-static {}, Lai/onnxruntime/OnnxRuntime;->extractCUDA()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1077
    invoke-virtual {p1}, Lai/onnxruntime/OrtProviderOptions;->applyToNative()V

    .line 1078
    sget-wide v2, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v4, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    iget-wide v6, p1, Lai/onnxruntime/providers/OrtCUDAProviderOptions;->nativeHandle:J

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lai/onnxruntime/OrtSession$SessionOptions;->addCUDAV2(JJJ)V

    .line 1083
    return-void

    .line 1080
    :cond_0
    new-instance v0, Lai/onnxruntime/OrtException;

    sget-object v1, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_EP_FAIL:Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v2, "Failed to find CUDA shared provider"

    invoke-direct {v0, v1, v2}, Lai/onnxruntime/OrtException;-><init>(Lai/onnxruntime/OrtException$OrtErrorCode;Ljava/lang/String;)V

    throw v0
.end method

.method public addConfigEntry(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7
    .param p1, "configKey"    # Ljava/lang/String;
    .param p2, "configValue"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 979
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 980
    sget-wide v1, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v3, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    move-object v0, p0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lai/onnxruntime/OrtSession$SessionOptions;->addConfigEntry(JJLjava/lang/String;Ljava/lang/String;)V

    .line 981
    iget-object v0, p0, Lai/onnxruntime/OrtSession$SessionOptions;->configEntries:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 982
    return-void
.end method

.method public addCoreML()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 1260
    const-class v0, Lai/onnxruntime/providers/CoreMLFlags;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    invoke-virtual {p0, v0}, Lai/onnxruntime/OrtSession$SessionOptions;->addCoreML(Ljava/util/EnumSet;)V

    .line 1261
    return-void
.end method

.method public addCoreML(Ljava/util/EnumSet;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/EnumSet<",
            "Lai/onnxruntime/providers/CoreMLFlags;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 1270
    .local p1, "flags":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Lai/onnxruntime/providers/CoreMLFlags;>;"
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 1271
    sget-wide v1, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v3, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    invoke-static {p1}, Lai/onnxruntime/providers/OrtFlags;->aggregateToInt(Ljava/util/EnumSet;)I

    move-result v5

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lai/onnxruntime/OrtSession$SessionOptions;->addCoreML(JJI)V

    .line 1272
    return-void
.end method

.method public addCoreML(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 1338
    .local p1, "providerOptions":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v0, "CoreML"

    .line 1339
    .local v0, "CoreMLProviderName":Ljava/lang/String;
    invoke-direct {p0, v0, p1}, Lai/onnxruntime/OrtSession$SessionOptions;->addExecutionProvider(Ljava/lang/String;Ljava/util/Map;)V

    .line 1340
    return-void
.end method

.method public addDirectML(I)V
    .locals 6
    .param p1, "deviceId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 1228
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 1229
    sget-wide v1, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v3, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    move-object v0, p0

    move v5, p1

    invoke-direct/range {v0 .. v5}, Lai/onnxruntime/OrtSession$SessionOptions;->addDirectML(JJI)V

    .line 1230
    return-void
.end method

.method public addDnnl(Z)V
    .locals 7
    .param p1, "useArena"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 1131
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 1132
    invoke-static {}, Lai/onnxruntime/OnnxRuntime;->extractDNNL()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1133
    sget-wide v2, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v4, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    move-object v1, p0

    move v6, p1

    invoke-direct/range {v1 .. v6}, Lai/onnxruntime/OrtSession$SessionOptions;->addDnnl(JJI)V

    .line 1138
    return-void

    .line 1135
    :cond_0
    new-instance v0, Lai/onnxruntime/OrtException;

    sget-object v1, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_EP_FAIL:Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v2, "Failed to find DNNL shared provider"

    invoke-direct {v0, v1, v2}, Lai/onnxruntime/OrtException;-><init>(Lai/onnxruntime/OrtException$OrtErrorCode;Ljava/lang/String;)V

    throw v0
.end method

.method public addExternalInitializers(Ljava/util/Map;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lai/onnxruntime/OnnxTensorLike;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 1008
    .local p1, "initializers":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lai/onnxruntime/OnnxTensorLike;>;"
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 1009
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1010
    return-void

    .line 1012
    :cond_0
    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 1013
    .local v0, "names":[Ljava/lang/String;
    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    new-array v8, v1, [J

    .line 1014
    .local v8, "handles":[J
    const/4 v1, 0x0

    .line 1015
    .local v1, "i":I
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v9, v1

    .end local v1    # "i":I
    .local v9, "i":I
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1016
    .local v1, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Lai/onnxruntime/OnnxTensorLike;>;"
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    aput-object v3, v0, v9

    .line 1017
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lai/onnxruntime/OnnxTensorLike;

    iget-wide v3, v3, Lai/onnxruntime/OnnxTensorLike;->nativeHandle:J

    aput-wide v3, v8, v9

    .line 1018
    nop

    .end local v1    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Lai/onnxruntime/OnnxTensorLike;>;"
    add-int/lit8 v9, v9, 0x1

    .line 1019
    goto :goto_0

    .line 1020
    :cond_1
    sget-wide v2, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v4, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    move-object v1, p0

    move-object v6, v0

    move-object v7, v8

    invoke-direct/range {v1 .. v7}, Lai/onnxruntime/OrtSession$SessionOptions;->addExternalInitializers(JJ[Ljava/lang/String;[J)V

    .line 1021
    return-void
.end method

.method public addInitializer(Ljava/lang/String;Lai/onnxruntime/OnnxTensorLike;)V
    .locals 9
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "initializer"    # Lai/onnxruntime/OnnxTensorLike;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 1035
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 1036
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1039
    sget-wide v2, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v4, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    invoke-virtual {p2}, Lai/onnxruntime/OnnxTensorLike;->getNativeHandle()J

    move-result-wide v7

    move-object v1, p0

    move-object v6, p1

    invoke-direct/range {v1 .. v8}, Lai/onnxruntime/OrtSession$SessionOptions;->addInitializer(JJLjava/lang/String;J)V

    .line 1040
    return-void

    .line 1037
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Initializer name was blank"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public addNnapi()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 1196
    const-class v0, Lai/onnxruntime/providers/NNAPIFlags;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    invoke-virtual {p0, v0}, Lai/onnxruntime/OrtSession$SessionOptions;->addNnapi(Ljava/util/EnumSet;)V

    .line 1197
    return-void
.end method

.method public addNnapi(Ljava/util/EnumSet;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/EnumSet<",
            "Lai/onnxruntime/providers/NNAPIFlags;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 1206
    .local p1, "flags":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Lai/onnxruntime/providers/NNAPIFlags;>;"
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 1207
    sget-wide v1, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v3, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    invoke-static {p1}, Lai/onnxruntime/providers/OrtFlags;->aggregateToInt(Ljava/util/EnumSet;)I

    move-result v5

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lai/onnxruntime/OrtSession$SessionOptions;->addNnapi(JJI)V

    .line 1208
    return-void
.end method

.method public addOpenVINO(Ljava/lang/String;)V
    .locals 7
    .param p1, "deviceId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 1147
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 1148
    invoke-static {}, Lai/onnxruntime/OnnxRuntime;->extractOpenVINO()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1149
    sget-wide v2, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v4, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    move-object v1, p0

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Lai/onnxruntime/OrtSession$SessionOptions;->addOpenVINO(JJLjava/lang/String;)V

    .line 1154
    return-void

    .line 1151
    :cond_0
    new-instance v0, Lai/onnxruntime/OrtException;

    sget-object v1, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_EP_FAIL:Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v2, "Failed to find OpenVINO shared provider"

    invoke-direct {v0, v1, v2}, Lai/onnxruntime/OrtException;-><init>(Lai/onnxruntime/OrtException$OrtErrorCode;Ljava/lang/String;)V

    throw v0
.end method

.method public addQnn(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 1322
    .local p1, "providerOptions":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v0, "QNN"

    .line 1326
    .local v0, "qnnProviderName":Ljava/lang/String;
    invoke-static {}, Lai/onnxruntime/OnnxRuntime;->extractQNN()Z

    .line 1327
    invoke-direct {p0, v0, p1}, Lai/onnxruntime/OrtSession$SessionOptions;->addExecutionProvider(Ljava/lang/String;Ljava/util/Map;)V

    .line 1328
    return-void
.end method

.method public addROCM()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 1091
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lai/onnxruntime/OrtSession$SessionOptions;->addROCM(I)V

    .line 1092
    return-void
.end method

.method public addROCM(I)V
    .locals 7
    .param p1, "deviceNum"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 1101
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 1102
    invoke-static {}, Lai/onnxruntime/OnnxRuntime;->extractROCM()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1103
    sget-wide v2, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v4, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    move-object v1, p0

    move v6, p1

    invoke-direct/range {v1 .. v6}, Lai/onnxruntime/OrtSession$SessionOptions;->addROCM(JJI)V

    .line 1108
    return-void

    .line 1105
    :cond_0
    new-instance v0, Lai/onnxruntime/OrtException;

    sget-object v1, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_EP_FAIL:Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v2, "Failed to find ROCM shared provider"

    invoke-direct {v0, v1, v2}, Lai/onnxruntime/OrtException;-><init>(Lai/onnxruntime/OrtException$OrtErrorCode;Ljava/lang/String;)V

    throw v0
.end method

.method public addTensorrt(I)V
    .locals 7
    .param p1, "deviceNum"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 1163
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 1164
    invoke-static {}, Lai/onnxruntime/OnnxRuntime;->extractTensorRT()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1165
    sget-wide v2, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v4, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    move-object v1, p0

    move v6, p1

    invoke-direct/range {v1 .. v6}, Lai/onnxruntime/OrtSession$SessionOptions;->addTensorrt(JJI)V

    .line 1170
    return-void

    .line 1167
    :cond_0
    new-instance v0, Lai/onnxruntime/OrtException;

    sget-object v1, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_EP_FAIL:Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v2, "Failed to find TensorRT shared provider"

    invoke-direct {v0, v1, v2}, Lai/onnxruntime/OrtException;-><init>(Lai/onnxruntime/OrtException$OrtErrorCode;Ljava/lang/String;)V

    throw v0
.end method

.method public addTensorrt(Lai/onnxruntime/providers/OrtTensorRTProviderOptions;)V
    .locals 8
    .param p1, "tensorRTOpts"    # Lai/onnxruntime/providers/OrtTensorRTProviderOptions;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 1179
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 1180
    invoke-static {}, Lai/onnxruntime/OnnxRuntime;->extractTensorRT()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1182
    invoke-virtual {p1}, Lai/onnxruntime/OrtProviderOptions;->applyToNative()V

    .line 1183
    sget-wide v2, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v4, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    iget-wide v6, p1, Lai/onnxruntime/providers/OrtTensorRTProviderOptions;->nativeHandle:J

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lai/onnxruntime/OrtSession$SessionOptions;->addTensorrtV2(JJJ)V

    .line 1188
    return-void

    .line 1185
    :cond_0
    new-instance v0, Lai/onnxruntime/OrtException;

    sget-object v1, Lai/onnxruntime/OrtException$OrtErrorCode;->ORT_EP_FAIL:Lai/onnxruntime/OrtException$OrtErrorCode;

    const-string v2, "Failed to find TensorRT shared provider"

    invoke-direct {v0, v1, v2}, Lai/onnxruntime/OrtException;-><init>(Lai/onnxruntime/OrtException$OrtErrorCode;Ljava/lang/String;)V

    throw v0
.end method

.method public addTvm(Ljava/lang/String;)V
    .locals 6
    .param p1, "settings"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 1217
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 1218
    sget-wide v1, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v3, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    move-object v0, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lai/onnxruntime/OrtSession$SessionOptions;->addTvm(JJLjava/lang/String;)V

    .line 1219
    return-void
.end method

.method public addWebGPU(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 1350
    .local p1, "providerOptions":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v0, "WebGPU"

    .line 1351
    .local v0, "webGpuProviderName":Ljava/lang/String;
    invoke-direct {p0, v0, p1}, Lai/onnxruntime/OrtSession$SessionOptions;->addExecutionProvider(Ljava/lang/String;Ljava/util/Map;)V

    .line 1352
    return-void
.end method

.method public addXnnpack(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 1310
    .local p1, "providerOptions":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v0, "XNNPACK"

    .line 1311
    .local v0, "xnnpackProviderName":Ljava/lang/String;
    invoke-direct {p0, v0, p1}, Lai/onnxruntime/OrtSession$SessionOptions;->addExecutionProvider(Ljava/lang/String;Ljava/util/Map;)V

    .line 1312
    return-void
.end method

.method public close()V
    .locals 4

    .line 730
    iget-boolean v0, p0, Lai/onnxruntime/OrtSession$SessionOptions;->closed:Z

    if-nez v0, :cond_2

    .line 731
    iget-object v0, p0, Lai/onnxruntime/OrtSession$SessionOptions;->customLibraryHandles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 732
    iget-object v0, p0, Lai/onnxruntime/OrtSession$SessionOptions;->customLibraryHandles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [J

    .line 733
    .local v0, "longArray":[J
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lai/onnxruntime/OrtSession$SessionOptions;->customLibraryHandles:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 734
    iget-object v2, p0, Lai/onnxruntime/OrtSession$SessionOptions;->customLibraryHandles:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    aput-wide v2, v0, v1

    .line 733
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 736
    .end local v1    # "i":I
    :cond_0
    invoke-direct {p0, v0}, Lai/onnxruntime/OrtSession$SessionOptions;->closeCustomLibraries([J)V

    .line 738
    .end local v0    # "longArray":[J
    :cond_1
    sget-wide v0, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v2, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    invoke-direct {p0, v0, v1, v2, v3}, Lai/onnxruntime/OrtSession$SessionOptions;->closeOptions(JJ)V

    .line 739
    const/4 v0, 0x1

    iput-boolean v0, p0, Lai/onnxruntime/OrtSession$SessionOptions;->closed:Z

    .line 743
    return-void

    .line 741
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Trying to close a closed SessionOptions."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public disablePerSessionThreads()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 967
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 968
    sget-wide v0, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v2, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    invoke-direct {p0, v0, v1, v2, v3}, Lai/onnxruntime/OrtSession$SessionOptions;->disablePerSessionThreads(JJ)V

    .line 969
    return-void
.end method

.method public disableProfiling()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 846
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 847
    sget-wide v0, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v2, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    invoke-direct {p0, v0, v1, v2, v3}, Lai/onnxruntime/OrtSession$SessionOptions;->disableProfiling(JJ)V

    .line 848
    return-void
.end method

.method public enableProfiling(Ljava/lang/String;)V
    .locals 6
    .param p1, "filePath"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 836
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 837
    sget-wide v1, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v3, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    move-object v0, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lai/onnxruntime/OrtSession$SessionOptions;->enableProfiling(JJLjava/lang/String;)V

    .line 838
    return-void
.end method

.method public getConfigEntries()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 990
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 991
    iget-object v0, p0, Lai/onnxruntime/OrtSession$SessionOptions;->configEntries:Ljava/util/Map;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method getNativeHandle()J
    .locals 2

    .line 758
    iget-wide v0, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    return-wide v0
.end method

.method public registerCustomOpLibrary(Ljava/lang/String;)V
    .locals 7
    .param p1, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 903
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 904
    const-string v0, "path must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 905
    sget-wide v2, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v4, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    move-object v1, p0

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Lai/onnxruntime/OrtSession$SessionOptions;->registerCustomOpLibrary(JJLjava/lang/String;)J

    move-result-wide v0

    .line 906
    .local v0, "customHandle":J
    iget-object v2, p0, Lai/onnxruntime/OrtSession$SessionOptions;->customLibraryHandles:Ljava/util/List;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 907
    return-void
.end method

.method public registerCustomOpsUsingFunction(Ljava/lang/String;)V
    .locals 6
    .param p1, "registrationFuncName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 927
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 928
    sget-wide v1, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v3, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    move-object v0, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lai/onnxruntime/OrtSession$SessionOptions;->registerCustomOpsUsingFunction(JJLjava/lang/String;)V

    .line 929
    return-void
.end method

.method public setCPUArenaAllocator(Z)V
    .locals 6
    .param p1, "useArena"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 870
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 871
    sget-wide v1, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v3, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    move-object v0, p0

    move v5, p1

    invoke-direct/range {v0 .. v5}, Lai/onnxruntime/OrtSession$SessionOptions;->setCPUArenaAllocator(JJZ)V

    .line 872
    return-void
.end method

.method public setDeterministicCompute(Z)V
    .locals 6
    .param p1, "value"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 956
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 957
    sget-wide v1, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v3, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    move-object v0, p0

    move v5, p1

    invoke-direct/range {v0 .. v5}, Lai/onnxruntime/OrtSession$SessionOptions;->setDeterministicCompute(JJZ)V

    .line 958
    return-void
.end method

.method public setExecutionMode(Lai/onnxruntime/OrtSession$SessionOptions$ExecutionMode;)V
    .locals 6
    .param p1, "mode"    # Lai/onnxruntime/OrtSession$SessionOptions$ExecutionMode;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 768
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 769
    sget-wide v1, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v3, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    invoke-virtual {p1}, Lai/onnxruntime/OrtSession$SessionOptions$ExecutionMode;->getID()I

    move-result v5

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lai/onnxruntime/OrtSession$SessionOptions;->setExecutionMode(JJI)V

    .line 770
    return-void
.end method

.method public setInterOpNumThreads(I)V
    .locals 6
    .param p1, "numThreads"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 791
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 792
    sget-wide v1, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v3, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    move-object v0, p0

    move v5, p1

    invoke-direct/range {v0 .. v5}, Lai/onnxruntime/OrtSession$SessionOptions;->setInterOpNumThreads(JJI)V

    .line 793
    return-void
.end method

.method public setIntraOpNumThreads(I)V
    .locals 6
    .param p1, "numThreads"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 803
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 804
    sget-wide v1, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v3, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    move-object v0, p0

    move v5, p1

    invoke-direct/range {v0 .. v5}, Lai/onnxruntime/OrtSession$SessionOptions;->setIntraOpNumThreads(JJI)V

    .line 805
    return-void
.end method

.method public setLoggerId(Ljava/lang/String;)V
    .locals 6
    .param p1, "loggerId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 825
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 826
    sget-wide v1, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v3, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    move-object v0, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lai/onnxruntime/OrtSession$SessionOptions;->setLoggerId(JJLjava/lang/String;)V

    .line 827
    return-void
.end method

.method public setMemoryPatternOptimization(Z)V
    .locals 6
    .param p1, "memoryPatternOptimization"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 858
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 859
    sget-wide v1, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v3, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    move-object v0, p0

    move v5, p1

    invoke-direct/range {v0 .. v5}, Lai/onnxruntime/OrtSession$SessionOptions;->setMemoryPatternOptimization(JJZ)V

    .line 861
    return-void
.end method

.method public setOptimizationLevel(Lai/onnxruntime/OrtSession$SessionOptions$OptLevel;)V
    .locals 6
    .param p1, "level"    # Lai/onnxruntime/OrtSession$SessionOptions$OptLevel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 779
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 780
    sget-wide v1, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v3, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    invoke-virtual {p1}, Lai/onnxruntime/OrtSession$SessionOptions$OptLevel;->getID()I

    move-result v5

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lai/onnxruntime/OrtSession$SessionOptions;->setOptimizationLevel(JJI)V

    .line 781
    return-void
.end method

.method public setOptimizedModelFilePath(Ljava/lang/String;)V
    .locals 6
    .param p1, "outputPath"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 814
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 815
    sget-wide v1, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v3, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    move-object v0, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lai/onnxruntime/OrtSession$SessionOptions;->setOptimizationModelFilePath(JJLjava/lang/String;)V

    .line 816
    return-void
.end method

.method public setSessionLogLevel(Lai/onnxruntime/OrtLoggingLevel;)V
    .locals 6
    .param p1, "logLevel"    # Lai/onnxruntime/OrtLoggingLevel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 881
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 882
    sget-wide v1, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v3, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    invoke-virtual {p1}, Lai/onnxruntime/OrtLoggingLevel;->getValue()I

    move-result v5

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lai/onnxruntime/OrtSession$SessionOptions;->setSessionLogLevel(JJI)V

    .line 883
    return-void
.end method

.method public setSessionLogVerbosityLevel(I)V
    .locals 6
    .param p1, "logLevel"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 892
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 893
    sget-wide v1, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v3, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    move-object v0, p0

    move v5, p1

    invoke-direct/range {v0 .. v5}, Lai/onnxruntime/OrtSession$SessionOptions;->setSessionLogVerbosityLevel(JJI)V

    .line 894
    return-void
.end method

.method public setSymbolicDimensionValue(Ljava/lang/String;J)V
    .locals 8
    .param p1, "dimensionName"    # Ljava/lang/String;
    .param p2, "dimensionValue"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lai/onnxruntime/OrtException;
        }
    .end annotation

    .line 941
    invoke-direct {p0}, Lai/onnxruntime/OrtSession$SessionOptions;->checkClosed()V

    .line 942
    sget-wide v1, Lai/onnxruntime/OnnxRuntime;->ortApiHandle:J

    iget-wide v3, p0, Lai/onnxruntime/OrtSession$SessionOptions;->nativeHandle:J

    move-object v0, p0

    move-object v5, p1

    move-wide v6, p2

    invoke-direct/range {v0 .. v7}, Lai/onnxruntime/OrtSession$SessionOptions;->addFreeDimensionOverrideByName(JJLjava/lang/String;J)V

    .line 944
    return-void
.end method
