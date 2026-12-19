.class public final synthetic Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda35;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ltw/shiftcard/clock/Main;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/graphics/Bitmap;

.field public final synthetic f$4:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Ltw/shiftcard/clock/Main;IILandroid/graphics/Bitmap;Ljava/util/ArrayList;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda35;->f$0:Ltw/shiftcard/clock/Main;

    iput p2, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda35;->f$1:I

    iput p3, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda35;->f$2:I

    iput-object p4, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda35;->f$3:Landroid/graphics/Bitmap;

    iput-object p5, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda35;->f$4:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda35;->f$0:Ltw/shiftcard/clock/Main;

    iget v1, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda35;->f$1:I

    iget v2, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda35;->f$2:I

    iget-object v3, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda35;->f$3:Landroid/graphics/Bitmap;

    iget-object v4, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda35;->f$4:Ljava/util/ArrayList;

    invoke-virtual {v0, v1, v2, v3, v4}, Ltw/shiftcard/clock/Main;->lambda$32$tw-shiftcard-clock-Main(IILandroid/graphics/Bitmap;Ljava/util/ArrayList;)V

    return-void
.end method
