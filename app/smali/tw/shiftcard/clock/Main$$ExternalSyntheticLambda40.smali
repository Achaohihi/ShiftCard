.class public final synthetic Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda40;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ltw/shiftcard/clock/Main;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ltw/shiftcard/clock/Grid;


# direct methods
.method public synthetic constructor <init>(Ltw/shiftcard/clock/Main;ZLtw/shiftcard/clock/Grid;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda40;->f$0:Ltw/shiftcard/clock/Main;

    iput-boolean p2, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda40;->f$1:Z

    iput-object p3, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda40;->f$2:Ltw/shiftcard/clock/Grid;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda40;->f$0:Ltw/shiftcard/clock/Main;

    iget-boolean v1, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda40;->f$1:Z

    iget-object v2, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda40;->f$2:Ltw/shiftcard/clock/Grid;

    invoke-virtual {v0, v1, v2}, Ltw/shiftcard/clock/Main;->lambda$53$tw-shiftcard-clock-Main(ZLtw/shiftcard/clock/Grid;)V

    return-void
.end method
