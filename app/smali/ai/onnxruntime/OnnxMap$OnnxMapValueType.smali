.class public final enum Lai/onnxruntime/OnnxMap$OnnxMapValueType;
.super Ljava/lang/Enum;
.source "OnnxMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lai/onnxruntime/OnnxMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "OnnxMapValueType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lai/onnxruntime/OnnxMap$OnnxMapValueType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lai/onnxruntime/OnnxMap$OnnxMapValueType;

.field public static final enum DOUBLE:Lai/onnxruntime/OnnxMap$OnnxMapValueType;

.field public static final enum FLOAT:Lai/onnxruntime/OnnxMap$OnnxMapValueType;

.field public static final enum INVALID:Lai/onnxruntime/OnnxMap$OnnxMapValueType;

.field public static final enum LONG:Lai/onnxruntime/OnnxMap$OnnxMapValueType;

.field public static final enum STRING:Lai/onnxruntime/OnnxMap$OnnxMapValueType;

.field private static final values:[Lai/onnxruntime/OnnxMap$OnnxMapValueType;


# instance fields
.field final value:I


# direct methods
.method private static synthetic $values()[Lai/onnxruntime/OnnxMap$OnnxMapValueType;
    .locals 5

    .line 31
    sget-object v0, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->INVALID:Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    sget-object v1, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->STRING:Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    sget-object v2, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->LONG:Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    sget-object v3, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->FLOAT:Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    sget-object v4, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->DOUBLE:Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    filled-new-array {v0, v1, v2, v3, v4}, [Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 6

    .line 33
    new-instance v0, Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    const-string v1, "INVALID"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lai/onnxruntime/OnnxMap$OnnxMapValueType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->INVALID:Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    .line 35
    new-instance v0, Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    const-string v1, "STRING"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3, v3}, Lai/onnxruntime/OnnxMap$OnnxMapValueType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->STRING:Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    .line 37
    new-instance v0, Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    const-string v1, "LONG"

    const/4 v3, 0x2

    invoke-direct {v0, v1, v3, v3}, Lai/onnxruntime/OnnxMap$OnnxMapValueType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->LONG:Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    .line 39
    new-instance v0, Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    const-string v1, "FLOAT"

    const/4 v3, 0x3

    invoke-direct {v0, v1, v3, v3}, Lai/onnxruntime/OnnxMap$OnnxMapValueType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->FLOAT:Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    .line 41
    new-instance v0, Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    const-string v1, "DOUBLE"

    const/4 v3, 0x4

    invoke-direct {v0, v1, v3, v3}, Lai/onnxruntime/OnnxMap$OnnxMapValueType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->DOUBLE:Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    .line 31
    invoke-static {}, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->$values()[Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    move-result-object v0

    sput-object v0, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->$VALUES:[Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    .line 50
    const/4 v0, 0x5

    new-array v0, v0, [Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    sput-object v0, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->values:[Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    .line 53
    invoke-static {}, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->values()[Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    move-result-object v0

    array-length v1, v0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 54
    .local v3, "ot":Lai/onnxruntime/OnnxMap$OnnxMapValueType;
    sget-object v4, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->values:[Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    iget v5, v3, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->value:I

    aput-object v3, v4, v5

    .line 53
    .end local v3    # "ot":Lai/onnxruntime/OnnxMap$OnnxMapValueType;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 56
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

    .line 46
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 47
    iput p3, p0, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->value:I

    .line 48
    return-void
.end method

.method public static mapFromInt(I)Lai/onnxruntime/OnnxMap$OnnxMapValueType;
    .locals 1
    .param p0, "value"    # I

    .line 65
    if-lez p0, :cond_0

    sget-object v0, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->values:[Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    array-length v0, v0

    if-ge p0, v0, :cond_0

    .line 66
    sget-object v0, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->values:[Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    aget-object v0, v0, p0

    return-object v0

    .line 68
    :cond_0
    sget-object v0, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->INVALID:Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    return-object v0
.end method

.method public static mapFromOnnxJavaType(Lai/onnxruntime/OnnxJavaType;)Lai/onnxruntime/OnnxMap$OnnxMapValueType;
    .locals 2
    .param p0, "type"    # Lai/onnxruntime/OnnxJavaType;

    .line 80
    sget-object v0, Lai/onnxruntime/OnnxMap$1;->$SwitchMap$ai$onnxruntime$OnnxJavaType:[I

    invoke-virtual {p0}, Lai/onnxruntime/OnnxJavaType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 96
    sget-object v0, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->INVALID:Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    return-object v0

    .line 88
    :pswitch_0
    sget-object v0, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->STRING:Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    return-object v0

    .line 86
    :pswitch_1
    sget-object v0, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->LONG:Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    return-object v0

    .line 84
    :pswitch_2
    sget-object v0, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->DOUBLE:Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    return-object v0

    .line 82
    :pswitch_3
    sget-object v0, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->FLOAT:Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static valueOf(Ljava/lang/String;)Lai/onnxruntime/OnnxMap$OnnxMapValueType;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 31
    const-class v0, Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    return-object v0
.end method

.method public static values()[Lai/onnxruntime/OnnxMap$OnnxMapValueType;
    .locals 1

    .line 31
    sget-object v0, Lai/onnxruntime/OnnxMap$OnnxMapValueType;->$VALUES:[Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    invoke-virtual {v0}, [Lai/onnxruntime/OnnxMap$OnnxMapValueType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lai/onnxruntime/OnnxMap$OnnxMapValueType;

    return-object v0
.end method
