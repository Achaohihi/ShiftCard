.class public final synthetic Ltw/shiftcard/clock/Find$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 0
    check-cast p1, Ltw/shiftcard/clock/Find$Band;

    check-cast p2, Ltw/shiftcard/clock/Find$Band;

    invoke-static {p1, p2}, Ltw/shiftcard/clock/Find;->lambda$1(Ltw/shiftcard/clock/Find$Band;Ltw/shiftcard/clock/Find$Band;)I

    move-result p1

    return p1
.end method
