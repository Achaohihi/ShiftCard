.class public final synthetic Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Ltw/shiftcard/clock/Main;

.field public final synthetic f$1:I

.field public final synthetic f$2:[Ljava/lang/String;

.field public final synthetic f$3:Landroid/widget/CheckBox;


# direct methods
.method public synthetic constructor <init>(Ltw/shiftcard/clock/Main;I[Ljava/lang/String;Landroid/widget/CheckBox;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda3;->f$0:Ltw/shiftcard/clock/Main;

    iput p2, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda3;->f$1:I

    iput-object p3, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda3;->f$2:[Ljava/lang/String;

    iput-object p4, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda3;->f$3:Landroid/widget/CheckBox;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 0
    iget-object v0, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda3;->f$0:Ltw/shiftcard/clock/Main;

    iget v1, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda3;->f$1:I

    iget-object v2, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda3;->f$2:[Ljava/lang/String;

    iget-object v3, p0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda3;->f$3:Landroid/widget/CheckBox;

    move-object v4, p1

    move v5, p2

    invoke-virtual/range {v0 .. v5}, Ltw/shiftcard/clock/Main;->lambda$30$tw-shiftcard-clock-Main(I[Ljava/lang/String;Landroid/widget/CheckBox;Landroid/content/DialogInterface;I)V

    return-void
.end method
