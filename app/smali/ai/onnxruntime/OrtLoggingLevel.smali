.class public final enum Lai/onnxruntime/OrtLoggingLevel;
.super Ljava/lang/Enum;
.source "OrtLoggingLevel.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lai/onnxruntime/OrtLoggingLevel;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lai/onnxruntime/OrtLoggingLevel;

.field public static final enum ORT_LOGGING_LEVEL_ERROR:Lai/onnxruntime/OrtLoggingLevel;

.field public static final enum ORT_LOGGING_LEVEL_FATAL:Lai/onnxruntime/OrtLoggingLevel;

.field public static final enum ORT_LOGGING_LEVEL_INFO:Lai/onnxruntime/OrtLoggingLevel;

.field public static final enum ORT_LOGGING_LEVEL_VERBOSE:Lai/onnxruntime/OrtLoggingLevel;

.field public static final enum ORT_LOGGING_LEVEL_WARNING:Lai/onnxruntime/OrtLoggingLevel;

.field private static final logger:Ljava/util/logging/Logger;

.field private static final values:[Lai/onnxruntime/OrtLoggingLevel;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lai/onnxruntime/OrtLoggingLevel;
    .locals 5

    .line 10
    sget-object v0, Lai/onnxruntime/OrtLoggingLevel;->ORT_LOGGING_LEVEL_VERBOSE:Lai/onnxruntime/OrtLoggingLevel;

    sget-object v1, Lai/onnxruntime/OrtLoggingLevel;->ORT_LOGGING_LEVEL_INFO:Lai/onnxruntime/OrtLoggingLevel;

    sget-object v2, Lai/onnxruntime/OrtLoggingLevel;->ORT_LOGGING_LEVEL_WARNING:Lai/onnxruntime/OrtLoggingLevel;

    sget-object v3, Lai/onnxruntime/OrtLoggingLevel;->ORT_LOGGING_LEVEL_ERROR:Lai/onnxruntime/OrtLoggingLevel;

    sget-object v4, Lai/onnxruntime/OrtLoggingLevel;->ORT_LOGGING_LEVEL_FATAL:Lai/onnxruntime/OrtLoggingLevel;

    filled-new-array {v0, v1, v2, v3, v4}, [Lai/onnxruntime/OrtLoggingLevel;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 6

    .line 12
    new-instance v0, Lai/onnxruntime/OrtLoggingLevel;

    const-string v1, "ORT_LOGGING_LEVEL_VERBOSE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lai/onnxruntime/OrtLoggingLevel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OrtLoggingLevel;->ORT_LOGGING_LEVEL_VERBOSE:Lai/onnxruntime/OrtLoggingLevel;

    .line 14
    new-instance v0, Lai/onnxruntime/OrtLoggingLevel;

    const-string v1, "ORT_LOGGING_LEVEL_INFO"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3, v3}, Lai/onnxruntime/OrtLoggingLevel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OrtLoggingLevel;->ORT_LOGGING_LEVEL_INFO:Lai/onnxruntime/OrtLoggingLevel;

    .line 16
    new-instance v0, Lai/onnxruntime/OrtLoggingLevel;

    const-string v1, "ORT_LOGGING_LEVEL_WARNING"

    const/4 v3, 0x2

    invoke-direct {v0, v1, v3, v3}, Lai/onnxruntime/OrtLoggingLevel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OrtLoggingLevel;->ORT_LOGGING_LEVEL_WARNING:Lai/onnxruntime/OrtLoggingLevel;

    .line 18
    new-instance v0, Lai/onnxruntime/OrtLoggingLevel;

    const-string v1, "ORT_LOGGING_LEVEL_ERROR"

    const/4 v3, 0x3

    invoke-direct {v0, v1, v3, v3}, Lai/onnxruntime/OrtLoggingLevel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OrtLoggingLevel;->ORT_LOGGING_LEVEL_ERROR:Lai/onnxruntime/OrtLoggingLevel;

    .line 20
    new-instance v0, Lai/onnxruntime/OrtLoggingLevel;

    const-string v1, "ORT_LOGGING_LEVEL_FATAL"

    const/4 v3, 0x4

    invoke-direct {v0, v1, v3, v3}, Lai/onnxruntime/OrtLoggingLevel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OrtLoggingLevel;->ORT_LOGGING_LEVEL_FATAL:Lai/onnxruntime/OrtLoggingLevel;

    .line 10
    invoke-static {}, Lai/onnxruntime/OrtLoggingLevel;->$values()[Lai/onnxruntime/OrtLoggingLevel;

    move-result-object v0

    sput-object v0, Lai/onnxruntime/OrtLoggingLevel;->$VALUES:[Lai/onnxruntime/OrtLoggingLevel;

    .line 23
    const-class v0, Lai/onnxruntime/OrtLoggingLevel;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lai/onnxruntime/OrtLoggingLevel;->logger:Ljava/util/logging/Logger;

    .line 24
    const/4 v0, 0x5

    new-array v0, v0, [Lai/onnxruntime/OrtLoggingLevel;

    sput-object v0, Lai/onnxruntime/OrtLoggingLevel;->values:[Lai/onnxruntime/OrtLoggingLevel;

    .line 27
    invoke-static {}, Lai/onnxruntime/OrtLoggingLevel;->values()[Lai/onnxruntime/OrtLoggingLevel;

    move-result-object v0

    array-length v1, v0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 28
    .local v3, "ot":Lai/onnxruntime/OrtLoggingLevel;
    sget-object v4, Lai/onnxruntime/OrtLoggingLevel;->values:[Lai/onnxruntime/OrtLoggingLevel;

    iget v5, v3, Lai/onnxruntime/OrtLoggingLevel;->value:I

    aput-object v3, v4, v5

    .line 27
    .end local v3    # "ot":Lai/onnxruntime/OrtLoggingLevel;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 30
    :cond_0
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .param p3, "value"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 32
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 33
    iput p3, p0, Lai/onnxruntime/OrtLoggingLevel;->value:I

    .line 34
    return-void
.end method

.method public static mapFromInt(I)Lai/onnxruntime/OrtLoggingLevel;
    .locals 3
    .param p0, "logLevel"    # I

    .line 52
    if-ltz p0, :cond_0

    sget-object v0, Lai/onnxruntime/OrtLoggingLevel;->values:[Lai/onnxruntime/OrtLoggingLevel;

    array-length v0, v0

    if-ge p0, v0, :cond_0

    .line 53
    sget-object v0, Lai/onnxruntime/OrtLoggingLevel;->values:[Lai/onnxruntime/OrtLoggingLevel;

    aget-object v0, v0, p0

    return-object v0

    .line 55
    :cond_0
    sget-object v0, Lai/onnxruntime/OrtLoggingLevel;->logger:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown logging level "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " setting to ORT_LOGGING_LEVEL_VERBOSE"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    .line 56
    sget-object v0, Lai/onnxruntime/OrtLoggingLevel;->ORT_LOGGING_LEVEL_VERBOSE:Lai/onnxruntime/OrtLoggingLevel;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lai/onnxruntime/OrtLoggingLevel;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 10
    const-class v0, Lai/onnxruntime/OrtLoggingLevel;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lai/onnxruntime/OrtLoggingLevel;

    return-object v0
.end method

.method public static values()[Lai/onnxruntime/OrtLoggingLevel;
    .locals 1

    .line 10
    sget-object v0, Lai/onnxruntime/OrtLoggingLevel;->$VALUES:[Lai/onnxruntime/OrtLoggingLevel;

    invoke-virtual {v0}, [Lai/onnxruntime/OrtLoggingLevel;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lai/onnxruntime/OrtLoggingLevel;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    .line 42
    iget v0, p0, Lai/onnxruntime/OrtLoggingLevel;->value:I

    return v0
.end method
