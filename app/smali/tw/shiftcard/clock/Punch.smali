.class final Ltw/shiftcard/clock/Punch;
.super Ljava/lang/Object;
.source "Punch.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static amount(IZ)Ljava/lang/String;
    .locals 1

    .line 40
    if-gez p0, :cond_0

    const-string p0, "\u5f85\u88dc"

    return-object p0

    .line 41
    :cond_0
    if-eqz p1, :cond_1

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    div-int/lit8 v0, p0, 0x3c

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    rem-int/lit8 p0, p0, 0x3c

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%d:%02d"

    invoke-static {p1, v0, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 42
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    div-int/lit8 v0, p0, 0x3c

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    rem-int/lit8 p0, p0, 0x3c

    const/16 v0, 0x1e

    if-ne p0, v0, :cond_2

    const-string p0, ".5"

    goto :goto_0

    :cond_2
    const-string p0, ""

    :goto_0
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static arrange([Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;
    .locals 9

    .line 17
    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/String;

    .line 18
    array-length v2, p0

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    if-lt v4, v2, :cond_b

    .line 23
    const/4 v6, 0x2

    if-eq v5, v6, :cond_0

    if-eq v5, v0, :cond_0

    return-object p0

    .line 24
    :cond_0
    invoke-static {v1, v3, v5}, Ljava/util/Arrays;->sort([Ljava/lang/Object;II)V

    .line 25
    const/4 v7, 0x1

    move v2, v7

    :goto_1
    if-lt v2, v5, :cond_9

    .line 26
    new-array v0, v0, [Ljava/lang/String;

    const-string v2, ""

    aput-object v2, v0, v3

    aput-object v2, v0, v7

    aput-object v2, v0, v6

    const/4 v4, 0x3

    aput-object v2, v0, v4

    .line 27
    if-ne v5, v6, :cond_3

    .line 28
    aget-object v2, v1, v3

    aget-object v4, v1, v7

    invoke-static {v2, v4, v3}, Ltw/shiftcard/clock/Punch;->plausible(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v2

    aget-object v4, v1, v3

    aget-object v5, v1, v7

    invoke-static {v4, v5, v6}, Ltw/shiftcard/clock/Punch;->plausible(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v4

    .line 29
    if-ne v2, v4, :cond_1

    return-object p0

    .line 30
    :cond_1
    if-eqz v2, :cond_2

    move v6, v3

    .line 31
    :cond_2
    aget-object v2, v1, v3

    aput-object v2, v0, v6

    add-int/2addr v6, v7

    aget-object v1, v1, v7

    aput-object v1, v0, v6

    .line 32
    move-object v1, v0

    goto :goto_2

    .line 33
    :cond_3
    aget-object v0, v1, v3

    aget-object v2, v1, v7

    invoke-static {v0, v2, v3}, Ltw/shiftcard/clock/Punch;->plausible(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_8

    aget-object v0, v1, v6

    aget-object v2, v1, v4

    invoke-static {v0, v2, v6}, Ltw/shiftcard/clock/Punch;->plausible(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_4

    .line 34
    :cond_4
    aget-object v0, v1, v6

    invoke-static {v0}, Ltw/shiftcard/clock/Read;->minutes(Ljava/lang/String;)I

    move-result v0

    aget-object v2, v1, v7

    invoke-static {v2}, Ltw/shiftcard/clock/Read;->minutes(Ljava/lang/String;)I

    move-result v2

    sub-int/2addr v0, v2

    const/16 v2, 0x1e

    if-ge v0, v2, :cond_5

    return-object p0

    .line 35
    :cond_5
    nop

    .line 37
    :goto_2
    invoke-static {p0, v1}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    invoke-static {v1, p1}, Ltw/shiftcard/clock/Punch;->fits([Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_3

    :cond_6
    move-object p0, v1

    :cond_7
    :goto_3
    return-object p0

    .line 33
    :cond_8
    :goto_4
    return-object p0

    .line 25
    :cond_9
    aget-object v4, v1, v2

    add-int/lit8 v8, v2, -0x1

    aget-object v8, v1, v8

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    return-object p0

    :cond_a
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 18
    :cond_b
    aget-object v6, p0, v4

    .line 19
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_c

    goto :goto_5

    .line 20
    :cond_c
    invoke-static {v6}, Ltw/shiftcard/clock/Read;->minutes(Ljava/lang/String;)I

    move-result v7

    if-gez v7, :cond_d

    return-object p0

    .line 21
    :cond_d
    add-int/lit8 v7, v5, 0x1

    aput-object v6, v1, v5

    move v5, v7

    .line 18
    :goto_5
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0
.end method

.method static fits([Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 4

    .line 12
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x4

    if-lt v1, v2, :cond_0

    .line 13
    const/4 p0, 0x1

    return p0

    .line 12
    :cond_0
    aget-object v2, p1, v1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    aget-object v2, p0, v1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    aget-object v2, p0, v1

    aget-object v3, p1, v1

    invoke-static {v2, v3}, Ltw/shiftcard/clock/Times;->diff(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/16 v3, 0x1e

    if-le v2, v3, :cond_2

    :cond_1
    return v0

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method static plausible(Ljava/lang/String;Ljava/lang/String;I)Z
    .locals 3

    .line 6
    invoke-static {p0}, Ltw/shiftcard/clock/Times;->round(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ltw/shiftcard/clock/Read;->minutes(Ljava/lang/String;)I

    move-result p0

    invoke-static {p1}, Ltw/shiftcard/clock/Times;->round(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ltw/shiftcard/clock/Read;->minutes(Ljava/lang/String;)I

    move-result p1

    .line 7
    const/4 v0, 0x0

    if-ltz p0, :cond_4

    sub-int v1, p1, p0

    const/16 v2, 0x3c

    if-lt v1, v2, :cond_4

    const/16 v2, 0x1e0

    if-le v1, v2, :cond_0

    goto :goto_0

    .line 8
    :cond_0
    const/4 v1, 0x1

    if-nez p2, :cond_2

    const/16 p2, 0x1fe

    if-lt p0, p2, :cond_1

    const/16 p2, 0x2ee

    if-gt p0, p2, :cond_1

    const/16 p0, 0x2b2

    if-lt p1, p0, :cond_1

    const/16 p0, 0x3c0

    if-gt p1, p0, :cond_1

    return v1

    :cond_1
    return v0

    .line 9
    :cond_2
    const/16 p2, 0x384

    if-lt p0, p2, :cond_3

    const/16 p2, 0x492

    if-gt p0, p2, :cond_3

    const/16 p0, 0x456

    if-lt p1, p0, :cond_3

    const/16 p0, 0x564

    if-gt p1, p0, :cond_3

    return v1

    :cond_3
    return v0

    .line 7
    :cond_4
    :goto_0
    return v0
.end method

.method static split([Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 45
    invoke-static {p0}, Ltw/shiftcard/clock/Read;->overlap([Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "\u5f85\u6838\u5c0d"

    return-object p0

    .line 46
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    aget-object v2, p0, v1

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x1

    aget-object v3, p0, v2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    xor-int/2addr v0, v2

    new-instance v3, Ljava/lang/StringBuilder;

    const/4 v4, 0x2

    aget-object v5, p0, v4

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x3

    aget-object v6, p0, v5

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    .line 47
    xor-int/2addr v3, v2

    if-nez v0, :cond_1

    if-nez v3, :cond_1

    const-string p0, "\u2014"

    return-object p0

    .line 48
    :cond_1
    aget-object v6, p0, v1

    aget-object v7, p0, v2

    invoke-static {v6, v7}, Ltw/shiftcard/clock/Read;->shift(Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    aget-object v4, p0, v4

    aget-object p0, p0, v5

    invoke-static {v4, p0}, Ltw/shiftcard/clock/Read;->shift(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 49
    if-lez v6, :cond_2

    rem-int/lit8 v4, v6, 0x1e

    if-nez v4, :cond_3

    :cond_2
    if-lez p0, :cond_4

    rem-int/lit8 v4, p0, 0x1e

    if-nez v4, :cond_3

    goto :goto_0

    :cond_3
    move v1, v2

    .line 50
    :cond_4
    :goto_0
    if-eqz v0, :cond_5

    if-eqz v3, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {v6, v1}, Ltw/shiftcard/clock/Punch;->amount(IZ)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "+"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move v4, p0

    invoke-static {p0, v1}, Ltw/shiftcard/clock/Punch;->amount(IZ)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-nez v1, :split_done
    if-ltz v6, :split_done
    if-ltz v4, :split_done
    const-string v2, " \u5c0f\u6642"
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :split_done
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 51
    :cond_5
    if-eqz v0, :cond_6

    goto :goto_1

    :cond_6
    move v6, p0

    .line 52
    :goto_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-static {v6, v1}, Ltw/shiftcard/clock/Punch;->amount(IZ)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-ltz v6, :cond_7

    if-nez v1, :cond_7

    const-string v0, " \u5c0f\u6642"

    goto :goto_2

    :cond_7
    const-string v0, ""

    :goto_2
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
