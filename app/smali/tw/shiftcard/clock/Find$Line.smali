.class Ltw/shiftcard/clock/Find$Line;
.super Ljava/lang/Object;
.source "Find.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltw/shiftcard/clock/Find;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Line"
.end annotation


# instance fields
.field a:D

.field b:D

.field s:D

.field y:D


# direct methods
.method constructor <init>(DDDD)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Ltw/shiftcard/clock/Find$Line;->a:D

    iput-wide p3, p0, Ltw/shiftcard/clock/Find$Line;->b:D

    iput-wide p5, p0, Ltw/shiftcard/clock/Find$Line;->y:D

    iput-wide p7, p0, Ltw/shiftcard/clock/Find$Line;->s:D

    return-void
.end method


# virtual methods
.method at(D)D
    .locals 4

    .line 7
    iget-wide v0, p0, Ltw/shiftcard/clock/Find$Line;->a:D

    iget-wide v2, p0, Ltw/shiftcard/clock/Find$Line;->b:D

    mul-double/2addr v2, p1

    add-double/2addr v0, v2

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    .line 9
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-wide v1, p0, Ltw/shiftcard/clock/Find$Line;->a:D

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    iget-wide v2, p0, Ltw/shiftcard/clock/Find$Line;->b:D

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    iget-wide v3, p0, Ltw/shiftcard/clock/Find$Line;->y:D

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    iget-wide v4, p0, Ltw/shiftcard/clock/Find$Line;->s:D

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%.1f %.3f @%.0f : %.0f"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
