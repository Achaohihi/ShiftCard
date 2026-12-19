.class Ltw/shiftcard/clock/Times;
.super Ljava/lang/Object;
.source "Times.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static code(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 7
    invoke-static {p0}, Ltw/shiftcard/clock/Read;->minutes(Ljava/lang/String;)I

    move-result p0

    add-int/lit16 p0, p0, -0x21c

    if-ltz p0, :cond_0

    const/16 v0, 0x32a

    if-gt p0, v0, :cond_0

    rem-int/lit8 v0, p0, 0x1e

    if-nez v0, :cond_0

    div-int/lit8 p0, p0, 0x1e

    invoke-static {p0}, Ltw/shiftcard/clock/Times;->label(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method static diff(Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    .line 10
    invoke-static {p0}, Ltw/shiftcard/clock/Read;->minutes(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_2

    invoke-static {p1}, Ltw/shiftcard/clock/Read;->minutes(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p0}, Ltw/shiftcard/clock/Read;->minutes(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p0}, Ltw/shiftcard/clock/Read;->minutes(Ljava/lang/String;)I

    move-result p0

    add-int/lit8 p0, p0, 0xf

    div-int/lit8 p0, p0, 0x1e

    mul-int/lit8 p0, p0, 0x1e

    goto :goto_0

    :cond_1
    invoke-static {p1}, Ltw/shiftcard/clock/Read;->minutes(Ljava/lang/String;)I

    move-result p0

    :goto_0
    sub-int/2addr v0, p0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v0, 0x0

    :goto_2
    return v0
.end method

.method static flag([Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 4

    .line 16
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x4

    if-lt v1, v2, :cond_0

    return v0

    :cond_0
    aget-object v2, p0, v1

    aget-object v3, p1, v1

    invoke-static {v1, v2, v3}, Ltw/shiftcard/clock/Times;->warning(ILjava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method static floorEnd(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 9
    invoke-static {p0}, Ltw/shiftcard/clock/Read;->minutes(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    div-int/lit8 v0, v0, 0x1e

    mul-int/lit8 v0, v0, 0x1e

    invoke-static {v0}, Ltw/shiftcard/clock/Times;->time(I)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method static label(I)Ljava/lang/String;
    .locals 2

    .line 5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    div-int/lit8 v1, p0, 0x2

    add-int/lit8 v1, v1, 0x41

    int-to-char v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    rem-int/lit8 p0, p0, 0x2

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    const-string p0, "1"

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static late(ILjava/lang/String;Ljava/lang/String;)I
    .locals 2

    .line 11
    const/4 v0, 0x0

    if-eqz p0, :cond_0

    const/4 v1, 0x2

    if-ne p0, v1, :cond_1

    :cond_0
    invoke-static {p1, p2}, Ltw/shiftcard/clock/Times;->diff(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result v0

    :cond_1
    return v0
.end method

.method static round(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 8
    invoke-static {p0}, Ltw/shiftcard/clock/Read;->minutes(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v0, 0xf

    div-int/lit8 v0, v0, 0x1e

    mul-int/lit8 v0, v0, 0x1e

    invoke-static {v0}, Ltw/shiftcard/clock/Times;->time(I)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method static slot(I)Ljava/lang/String;
    .locals 0

    .line 6
    mul-int/lit8 p0, p0, 0x1e

    add-int/lit16 p0, p0, 0x21c

    invoke-static {p0}, Ltw/shiftcard/clock/Times;->time(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static time(I)Ljava/lang/String;
    .locals 2

    .line 4
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    div-int/lit8 v1, p0, 0x3c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    rem-int/lit8 p0, p0, 0x3c

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%02d%02d"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static used([Ljava/lang/String;[Ljava/lang/String;ZZ)[Ljava/lang/String;
    .locals 5

    .line 18
    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v0, :cond_0

    return-object v1

    :cond_0
    if-eqz p2, :cond_1

    aget-object v3, p1, v2

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    aget-object v3, p1, v2

    goto :goto_1

    :cond_1
    if-eqz p3, :cond_2

    aget-object v3, p0, v2

    goto :goto_1

    :cond_2
    rem-int/lit8 v3, v2, 0x2

    const/4 v4, 0x1

    if-ne v3, v4, :cond_3

    aget-object v3, p0, v2

    invoke-static {v3}, Ltw/shiftcard/clock/Times;->floorEnd(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_3
    aget-object v3, p0, v2

    invoke-static {v3}, Ltw/shiftcard/clock/Times;->round(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_1
    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method static warning(ILjava/lang/String;Ljava/lang/String;)Z
    .locals 3

    .line 13
    invoke-static {p1, p2}, Ltw/shiftcard/clock/Times;->diff(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 14
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p0, v1, :cond_2

    const/4 v2, 0x3

    if-ne p0, v2, :cond_0

    goto :goto_0

    .line 15
    :cond_0
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p0

    const/16 p1, 0xa

    if-le p0, p1, :cond_1

    return v1

    :cond_1
    return v0

    .line 14
    :cond_2
    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_3

    const/16 p0, -0xa

    if-ge p1, p0, :cond_3

    return v1

    :cond_3
    return v0
.end method
