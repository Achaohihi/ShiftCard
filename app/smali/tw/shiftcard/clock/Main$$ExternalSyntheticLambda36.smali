.class public final synthetic Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda36;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ltw/shiftcard/clock/Main;

.field public final synthetic f$1:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(Ltw/shiftcard/clock/Main;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda36;->f$0:Ltw/shiftcard/clock/Main;

    iput-object p2, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda36;->f$1:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda36;->f$0:Ltw/shiftcard/clock/Main;

    iget-object v1, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda36;->f$1:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Ltw/shiftcard/clock/Main;->lambda$33$tw-shiftcard-clock-Main(Landroid/graphics/Bitmap;)V

    return-void
.end method
