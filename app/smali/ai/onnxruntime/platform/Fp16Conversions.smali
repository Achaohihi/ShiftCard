.class public final Lai/onnxruntime/platform/Fp16Conversions;
.super Ljava/lang/Object;
.source "Fp16Conversions.java"


# static fields
.field private static final logger:Ljava/util/logging/Logger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    const-class v0, Lai/onnxruntime/platform/Fp16Conversions;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lai/onnxruntime/platform/Fp16Conversions;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bf16ToFloat(S)F
    .locals 2
    .param p0, "input"    # S

    .line 220
    shl-int/lit8 v0, p0, 0x10

    .line 221
    .local v0, "bits":I
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    return v1
.end method

.method public static convertBf16BufferToFloatBuffer(Ljava/nio/ShortBuffer;)Ljava/nio/FloatBuffer;
    .locals 5
    .param p0, "buf"    # Ljava/nio/ShortBuffer;

    .line 89
    invoke-virtual {p0}, Ljava/nio/ShortBuffer;->position()I

    move-result v0

    .line 90
    .local v0, "pos":I
    invoke-virtual {p0}, Ljava/nio/ShortBuffer;->remaining()I

    move-result v1

    .line 91
    .local v1, "remaining":I
    mul-int/lit8 v2, v1, 0x4

    .line 92
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v2

    .line 93
    .local v2, "output":Ljava/nio/FloatBuffer;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-ge v3, v1, :cond_0

    .line 94
    add-int v4, v3, v0

    invoke-virtual {p0, v4}, Ljava/nio/ShortBuffer;->get(I)S

    move-result v4

    invoke-static {v4}, Lai/onnxruntime/platform/Fp16Conversions;->bf16ToFloat(S)F

    move-result v4

    invoke-virtual {v2, v3, v4}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 93
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 96
    .end local v3    # "i":I
    :cond_0
    return-object v2
.end method

.method public static convertFloatBufferToBf16Buffer(Ljava/nio/FloatBuffer;)Ljava/nio/ShortBuffer;
    .locals 5
    .param p0, "buf"    # Ljava/nio/FloatBuffer;

    .line 70
    invoke-virtual {p0}, Ljava/nio/FloatBuffer;->position()I

    move-result v0

    .line 71
    .local v0, "pos":I
    invoke-virtual {p0}, Ljava/nio/FloatBuffer;->remaining()I

    move-result v1

    .line 72
    .local v1, "remaining":I
    mul-int/lit8 v2, v1, 0x2

    .line 73
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v2

    .line 74
    .local v2, "output":Ljava/nio/ShortBuffer;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-ge v3, v1, :cond_0

    .line 75
    add-int v4, v3, v0

    invoke-virtual {p0, v4}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v4

    invoke-static {v4}, Lai/onnxruntime/platform/Fp16Conversions;->floatToBf16(F)S

    move-result v4

    invoke-virtual {v2, v3, v4}, Ljava/nio/ShortBuffer;->put(IS)Ljava/nio/ShortBuffer;

    .line 74
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 77
    .end local v3    # "i":I
    :cond_0
    return-object v2
.end method

.method public static convertFloatBufferToFp16Buffer(Ljava/nio/FloatBuffer;)Ljava/nio/ShortBuffer;
    .locals 5
    .param p0, "buf"    # Ljava/nio/FloatBuffer;

    .line 32
    invoke-virtual {p0}, Ljava/nio/FloatBuffer;->position()I

    move-result v0

    .line 33
    .local v0, "pos":I
    invoke-virtual {p0}, Ljava/nio/FloatBuffer;->remaining()I

    move-result v1

    .line 34
    .local v1, "remaining":I
    mul-int/lit8 v2, v1, 0x2

    .line 35
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v2

    .line 36
    .local v2, "output":Ljava/nio/ShortBuffer;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-ge v3, v1, :cond_0

    .line 37
    add-int v4, v3, v0

    invoke-virtual {p0, v4}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v4

    invoke-static {v4}, Lai/onnxruntime/platform/Fp16Conversions;->floatToFp16(F)S

    move-result v4

    invoke-virtual {v2, v3, v4}, Ljava/nio/ShortBuffer;->put(IS)Ljava/nio/ShortBuffer;

    .line 36
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 39
    .end local v3    # "i":I
    :cond_0
    return-object v2
.end method

.method public static convertFp16BufferToFloatBuffer(Ljava/nio/ShortBuffer;)Ljava/nio/FloatBuffer;
    .locals 5
    .param p0, "buf"    # Ljava/nio/ShortBuffer;

    .line 51
    invoke-virtual {p0}, Ljava/nio/ShortBuffer;->position()I

    move-result v0

    .line 52
    .local v0, "pos":I
    invoke-virtual {p0}, Ljava/nio/ShortBuffer;->remaining()I

    move-result v1

    .line 53
    .local v1, "remaining":I
    mul-int/lit8 v2, v1, 0x4

    .line 54
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v2

    .line 55
    .local v2, "output":Ljava/nio/FloatBuffer;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-ge v3, v1, :cond_0

    .line 56
    add-int v4, v3, v0

    invoke-virtual {p0, v4}, Ljava/nio/ShortBuffer;->get(I)S

    move-result v4

    invoke-static {v4}, Lai/onnxruntime/platform/Fp16Conversions;->fp16ToFloat(S)F

    move-result v4

    invoke-virtual {v2, v3, v4}, Ljava/nio/FloatBuffer;->put(IF)Ljava/nio/FloatBuffer;

    .line 55
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 58
    .end local v3    # "i":I
    :cond_0
    return-object v2
.end method

.method public static floatToBf16(F)S
    .locals 4
    .param p0, "input"    # F

    .line 233
    invoke-static {p0}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v0

    .line 234
    .local v0, "bits":I
    shr-int/lit8 v1, v0, 0x10

    and-int/lit8 v1, v1, 0x1

    .line 235
    .local v1, "lsb":I
    add-int/lit16 v2, v1, 0x7fff

    .line 236
    .local v2, "roundingBias":I
    add-int/2addr v0, v2

    .line 237
    shr-int/lit8 v3, v0, 0x10

    int-to-short v3, v3

    return v3
.end method

.method public static floatToFp16(F)S
    .locals 1
    .param p0, "input"    # F

    .line 120
    invoke-static {p0}, Lai/onnxruntime/platform/Fp16Conversions;->mlasFloatToFp16(F)S

    move-result v0

    return v0
.end method

.method public static fp16ToFloat(S)F
    .locals 1
    .param p0, "input"    # S

    .line 108
    invoke-static {p0}, Lai/onnxruntime/platform/Fp16Conversions;->mlasFp16ToFloat(S)F

    move-result v0

    return v0
.end method

.method public static mlasFloatToFp16(F)S
    .locals 10
    .param p0, "input"    # F

    .line 170
    invoke-static {p0}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v0

    .line 171
    .local v0, "bits":I
    const/high16 v1, 0x7f800000    # Float.POSITIVE_INFINITY

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    .line 172
    .local v1, "F32_INFINITY":I
    const/high16 v2, 0x47800000    # 65536.0f

    .line 173
    .local v2, "F16_MAX":I
    const/high16 v3, 0x3f000000    # 0.5f

    .line 174
    .local v3, "DENORM_MAGIC":I
    const/high16 v4, -0x80000000

    .line 175
    .local v4, "SIGN_MASK":I
    const v5, -0x37fff001

    .line 177
    .local v5, "ROUNDING_CONST":I
    const/high16 v6, -0x80000000

    and-int/2addr v6, v0

    .line 179
    .local v6, "sign":I
    xor-int/2addr v0, v6

    .line 182
    const/high16 v7, 0x47800000    # 65536.0f

    if-lt v0, v7, :cond_1

    .line 184
    if-le v0, v1, :cond_0

    const/16 v7, 0x7e00

    goto :goto_0

    :cond_0
    const/16 v7, 0x7c00

    .local v7, "output":S
    :goto_0
    goto :goto_1

    .line 186
    .end local v7    # "output":S
    :cond_1
    const/high16 v7, 0x38800000

    if-ge v0, v7, :cond_2

    .line 191
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    const/high16 v8, 0x3f000000    # 0.5f

    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    add-float/2addr v7, v9

    .line 194
    .local v7, "tmp":F
    invoke-static {v7}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v9

    sub-int/2addr v9, v8

    int-to-short v7, v9

    .line 195
    .local v7, "output":S
    goto :goto_1

    .line 196
    .end local v7    # "output":S
    :cond_2
    shr-int/lit8 v7, v0, 0xd

    and-int/lit8 v7, v7, 0x1

    .line 199
    .local v7, "mant_odd":I
    const v8, 0x37fff001

    sub-int/2addr v0, v8

    .line 201
    add-int/2addr v0, v7

    .line 203
    shr-int/lit8 v8, v0, 0xd

    int-to-short v8, v8

    move v7, v8

    .line 208
    .local v7, "output":S
    :goto_1
    shr-int/lit8 v8, v6, 0x10

    int-to-short v8, v8

    or-int/2addr v8, v7

    int-to-short v7, v8

    .line 210
    return v7
.end method

.method public static mlasFp16ToFloat(S)F
    .locals 6
    .param p0, "input"    # S

    .line 131
    const/high16 v0, 0x38800000

    .line 133
    .local v0, "MAGIC":I
    const/high16 v1, 0xf800000

    .line 136
    .local v1, "SHIFTED_EXP":I
    and-int/lit16 v2, p0, 0x7fff

    shl-int/lit8 v2, v2, 0xd

    .line 138
    .local v2, "bits":I
    const/high16 v3, 0xf800000

    and-int v4, v2, v3

    .line 140
    .local v4, "exp":I
    const/high16 v5, 0x38000000

    add-int/2addr v2, v5

    .line 143
    if-ne v4, v3, :cond_0

    .line 146
    add-int/2addr v2, v5

    goto :goto_0

    .line 147
    :cond_0
    if-nez v4, :cond_1

    .line 150
    const/high16 v3, 0x800000

    add-int/2addr v2, v3

    .line 152
    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    const/high16 v5, 0x38800000

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    sub-float/2addr v3, v5

    .line 153
    .local v3, "tmp":F
    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v2

    .line 157
    .end local v3    # "tmp":F
    :cond_1
    :goto_0
    const v3, 0x8000

    and-int/2addr v3, p0

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v2, v3

    .line 159
    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    return v3
.end method
