.class public interface abstract Lai/onnxruntime/providers/OrtFlags;
.super Ljava/lang/Object;
.source "OrtFlags.java"


# direct methods
.method public static aggregateToInt(Ljava/util/EnumSet;)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;:",
            "Lai/onnxruntime/providers/OrtFlags;",
            ">(",
            "Ljava/util/EnumSet<",
            "TE;>;)I"
        }
    .end annotation

    .line 27
    .local p0, "set":Ljava/util/EnumSet;, "Ljava/util/EnumSet<TE;>;"
    const/4 v0, 0x0

    .line 29
    .local v0, "value":I
    invoke-virtual {p0}, Ljava/util/EnumSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lai/onnxruntime/providers/OrtFlags;

    .line 30
    .local v2, "flag":Lai/onnxruntime/providers/OrtFlags;
    invoke-interface {v2}, Lai/onnxruntime/providers/OrtFlags;->getValue()I

    move-result v3

    or-int/2addr v0, v3

    .line 31
    .end local v2    # "flag":Lai/onnxruntime/providers/OrtFlags;
    goto :goto_0

    .line 33
    :cond_0
    return v0
.end method


# virtual methods
.method public abstract getValue()I
.end method
