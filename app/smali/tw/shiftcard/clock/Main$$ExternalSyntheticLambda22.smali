.class public final synthetic Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Ltw/shiftcard/clock/Main;

.field public final synthetic f$1:[Ljava/lang/String;

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Ltw/shiftcard/clock/Main;[Ljava/lang/String;ILandroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda22;->f$0:Ltw/shiftcard/clock/Main;

    iput-object p2, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda22;->f$1:[Ljava/lang/String;

    iput p3, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda22;->f$2:I

    iput-object p4, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda22;->f$3:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 0
    iget-object v0, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda22;->f$0:Ltw/shiftcard/clock/Main;

    iget-object v1, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda22;->f$1:[Ljava/lang/String;

    iget v2, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda22;->f$2:I

    iget-object v3, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda22;->f$3:Landroid/widget/TextView;

    move-object v4, p1

    move v5, p2

    invoke-virtual/range {v0 .. v5}, Ltw/shiftcard/clock/Main;->lambda$25$tw-shiftcard-clock-Main([Ljava/lang/String;ILandroid/widget/TextView;Landroid/content/DialogInterface;I)V

    return-void
.end method
