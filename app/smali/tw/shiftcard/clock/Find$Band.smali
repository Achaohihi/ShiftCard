.class Ltw/shiftcard/clock/Find$Band;
.super Ljava/lang/Object;
.source "Find.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltw/shiftcard/clock/Find;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Band"
.end annotation


# instance fields
.field l:Ltw/shiftcard/clock/Find$Line;

.field m1:Ltw/shiftcard/clock/Find$Line;

.field m2:Ltw/shiftcard/clock/Find$Line;

.field r:Ltw/shiftcard/clock/Find$Line;

.field s:D

.field y:D


# direct methods
.method constructor <init>(Ltw/shiftcard/clock/Find$Line;Ltw/shiftcard/clock/Find$Line;DD)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltw/shiftcard/clock/Find$Band;->l:Ltw/shiftcard/clock/Find$Line;

    iput-object p2, p0, Ltw/shiftcard/clock/Find$Band;->r:Ltw/shiftcard/clock/Find$Line;

    iput-wide p3, p0, Ltw/shiftcard/clock/Find$Band;->s:D

    iput-wide p5, p0, Ltw/shiftcard/clock/Find$Band;->y:D

    return-void
.end method
