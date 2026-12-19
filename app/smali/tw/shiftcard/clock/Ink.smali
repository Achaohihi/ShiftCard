.class final Ltw/shiftcard/clock/Ink;
.super Ljava/lang/Object;
.source "Ink.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static blank([I)Z
    .locals 8

    .line 6
    nop

    .line 7
    const/4 v0, 0x0

    const/16 v1, 0x19

    move v2, v0

    :goto_0
    const/16 v3, 0xe7

    if-lt v1, v3, :cond_0

    .line 17
    const/4 p0, 0x1

    return p0

    .line 8
    :cond_0
    nop

    .line 9
    const/16 v3, 0x12

    move v4, v0

    :goto_1
    const/16 v5, 0x6e

    if-lt v3, v5, :cond_1

    goto :goto_2

    .line 10
    :cond_1
    mul-int/lit16 v5, v3, 0x100

    add-int/2addr v5, v1

    .line 11
    aget v6, p0, v5

    ushr-int/lit8 v6, v6, 0x8

    and-int/lit16 v6, v6, 0xff

    .line 12
    add-int/lit8 v7, v5, -0xa

    aget v7, p0, v7

    ushr-int/lit8 v7, v7, 0x8

    and-int/lit16 v7, v7, 0xff

    add-int/lit8 v5, v5, 0xa

    aget v5, p0, v5

    ushr-int/lit8 v5, v5, 0x8

    and-int/lit16 v5, v5, 0xff

    .line 13
    invoke-static {v7, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    sub-int/2addr v5, v6

    const/4 v6, 0x5

    if-lt v5, v6, :cond_3

    add-int/lit8 v4, v4, 0x1

    if-ne v4, v6, :cond_3

    add-int/lit8 v2, v2, 0x1

    .line 15
    :goto_2
    const/16 v3, 0x24

    if-lt v2, v3, :cond_2

    return v0

    .line 7
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 9
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1
.end method
