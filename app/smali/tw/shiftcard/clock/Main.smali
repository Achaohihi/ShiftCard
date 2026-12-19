.class public Ltw/shiftcard/clock/Main;
.super Landroid/app/Activity;
.source "Main.java"


# static fields
.field static final CREDIT:Ljava/lang/String; = "\u8d85 \u88fd\u4f5c"

.field static final RELEASE:Ljava/lang/String; = "\u6e2c\u8a66\u7248 v1.3"

.field static bg:I

.field static cream:I

.field static gray:I

.field static green:I

.field static ink:I

.field static mint:I

.field static warn:I

.field static white:I


# instance fields
.field applyPlan:[Z

.field busy:Z

.field checked:[Z

.field data:[[Ljava/lang/String;

.field exact:Z

.field filter:I

.field grid:Ltw/shiftcard/clock/Grid;

.field keep:[Z

.field namePhoto:Landroid/graphics/Bitmap;

.field names:[Ljava/lang/String;

.field opened:I

.field person:Ljava/lang/String;

.field plan:[[Ljava/lang/String;

.field prefs:Landroid/content/SharedPreferences;

.field red:I

.field root:Landroid/widget/LinearLayout;

.field scans:[Landroid/graphics/Bitmap;

.field scroll:Landroid/widget/ScrollView;

.field selecting:Z

.field side:I

.field suggestions:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 18
    const v0, -0xf8a6b0

    sput v0, Ltw/shiftcard/clock/Main;->green:I

    const v0, -0xe9c5cc

    sput v0, Ltw/shiftcard/clock/Main;->ink:I

    const v0, -0xad9298

    sput v0, Ltw/shiftcard/clock/Main;->gray:I

    const v0, -0xf0a0d

    sput v0, Ltw/shiftcard/clock/Main;->bg:I

    const v0, -0x270b17

    sput v0, Ltw/shiftcard/clock/Main;->mint:I

    const v0, -0x5cb3eb

    sput v0, Ltw/shiftcard/clock/Main;->warn:I

    const/16 v0, -0x1431

    sput v0, Ltw/shiftcard/clock/Main;->cream:I

    const/4 v0, -0x1

    sput v0, Ltw/shiftcard/clock/Main;->white:I

    return-void
.end method

.method public constructor <init>()V
    .locals 7

    .line 15
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 19
    const/4 v0, 0x2

    new-array v1, v0, [Landroid/graphics/Bitmap;

    iput-object v1, p0, Ltw/shiftcard/clock/Main;->scans:[Landroid/graphics/Bitmap;

    new-array v1, v0, [I

    const/4 v2, 0x1

    const/4 v3, 0x4

    aput v3, v1, v2

    const/4 v4, 0x0

    const/16 v5, 0x1f

    aput v5, v1, v4

    const-class v6, Ljava/lang/String;

    invoke-static {v6, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[Ljava/lang/String;

    iput-object v1, p0, Ltw/shiftcard/clock/Main;->data:[[Ljava/lang/String;

    new-array v1, v5, [Z

    iput-object v1, p0, Ltw/shiftcard/clock/Main;->checked:[Z

    .line 104
    iput v4, p0, Ltw/shiftcard/clock/Main;->filter:I

    const/4 v1, -0x1

    iput v1, p0, Ltw/shiftcard/clock/Main;->opened:I

    .line 105
    const-string v1, ""

    iput-object v1, p0, Ltw/shiftcard/clock/Main;->person:Ljava/lang/String;

    new-array v1, v4, [Ljava/lang/String;

    iput-object v1, p0, Ltw/shiftcard/clock/Main;->suggestions:[Ljava/lang/String;

    .line 196
    new-array v0, v0, [I

    aput v3, v0, v2

    aput v5, v0, v4

    const-class v1, Ljava/lang/String;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Ljava/lang/String;

    iput-object v0, p0, Ltw/shiftcard/clock/Main;->plan:[[Ljava/lang/String;

    new-array v0, v5, [Z

    iput-object v0, p0, Ltw/shiftcard/clock/Main;->applyPlan:[Z

    iput-boolean v4, p0, Ltw/shiftcard/clock/Main;->exact:Z

    .line 197
    const v0, -0x50dadb

    iput v0, p0, Ltw/shiftcard/clock/Main;->red:I

    const-string v0, "\u665a\u4e0a\u73ed"

    const-string v1, "\u665a\u4e0b\u73ed"

    const-string v2, "\u65e9\u4e0a\u73ed"

    const-string v3, "\u65e9\u4e0b\u73ed"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ltw/shiftcard/clock/Main;->names:[Ljava/lang/String;

    .line 198
    new-array v0, v5, [Z

    iput-object v0, p0, Ltw/shiftcard/clock/Main;->keep:[Z

    .line 15
    return-void
.end method

.method static fmt(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 62
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "\u2014"

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    const-string p0, "\u5f85\u88dc"

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method static hours(I)Ljava/lang/String;
    .locals 2

    .line 61
    if-gez p0, :cond_0

    const-string p0, "\u5f85\u88dc"

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    div-int/lit8 v1, p0, 0x3c

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " \u5c0f\u6642 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    rem-int/lit8 p0, p0, 0x3c

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u5206"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method static synthetic lambda$0(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 4

    .line 34
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v1

    or-int/2addr v0, v1

    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    iget v1, v0, Landroid/graphics/Insets;->left:I

    iget v2, v0, Landroid/graphics/Insets;->top:I

    iget v3, v0, Landroid/graphics/Insets;->right:I

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {p0, v1, v2, v3, v0}, Landroid/view/View;->setPadding(IIII)V

    return-object p1
.end method

.method static synthetic lambda$49(Landroid/widget/EditText;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 350
    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$51([ZLandroid/content/DialogInterface;IZ)V
    .locals 0

    .line 364
    aput-boolean p3, p0, p2

    return-void
.end method

.method static synthetic lambda$7(Landroid/widget/EditText;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 122
    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static pair([Ljava/lang/String;I)Ljava/lang/String;
    .locals 3

    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    aget-object v1, p0, p1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v1, p1, 0x1

    aget-object v2, p0, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "\u2014"

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    aget-object p1, p0, p1

    invoke-static {p1}, Ltw/shiftcard/clock/Main;->fmt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "\u2013"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    aget-object p0, p0, v1

    invoke-static {p0}, Ltw/shiftcard/clock/Main;->fmt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method


# virtual methods
.method add(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    .locals 3

    .line 25
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p3}, Ltw/shiftcard/clock/Main;->dp(I)I

    move-result p3

    iput p3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method alerts()V
    .locals 8

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 68
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x1f

    if-lt v3, v4, :cond_1

    .line 69
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v0, "\u76ee\u524d\u6c92\u6709\u8d85\u904e 10 \u5206\u9418\u7684\u504f\u5dee"

    invoke-virtual {p0, v0}, Ltw/shiftcard/clock/Main;->tell(Ljava/lang/String;)V

    return-void

    .line 70
    :cond_0
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v4, "\u504f\u5dee\u8d85\u904e 10 \u5206\u9418"

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/CharSequence;

    new-instance v2, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda15;

    invoke-direct {v2, p0, v1}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda15;-><init>(Ltw/shiftcard/clock/Main;Ljava/util/ArrayList;)V

    invoke-virtual {v3, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u8fd4\u56de"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 68
    :cond_1
    invoke-virtual {p0, v3}, Ltw/shiftcard/clock/Main;->flagged(I)Z

    move-result v4

    if-eqz v4, :cond_4

    new-instance v4, Ljava/lang/StringBuilder;

    add-int/lit8 v5, v3, 0x1

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, " \u65e5"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move v5, v2

    :goto_1
    const/4 v6, 0x4

    if-lt v5, v6, :cond_2

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_2
    invoke-virtual {p0, v3}, Ltw/shiftcard/clock/Main;->punches(I)[Ljava/lang/String;

    move-result-object v6

    aget-object v6, v6, v5

    iget-object v7, p0, Ltw/shiftcard/clock/Main;->plan:[[Ljava/lang/String;

    aget-object v7, v7, v3

    aget-object v7, v7, v5

    invoke-static {v5, v6, v7}, Ltw/shiftcard/clock/Times;->warning(ILjava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "\n"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p0, v3, v5}, Ltw/shiftcard/clock/Main;->detail(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_4
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0
.end method

.method attention(I)Z
    .locals 3

    .line 108
    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->corrected(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ltw/shiftcard/clock/Main;->checked:[Z

    aget-boolean v0, v0, p1

    if-eqz v0, :cond_1

    :cond_0
    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->used(I)[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ltw/shiftcard/clock/Main;->problem([Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->flagged(I)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Ltw/shiftcard/clock/Main;->lateAt(II)I

    move-result v1

    const/4 v2, 0x2

    invoke-virtual {p0, p1, v2}, Ltw/shiftcard/clock/Main;->lateAt(II)I

    move-result p1

    add-int/2addr v1, p1

    if-gtz v1, :cond_1

    return v0

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method autoGrid(Landroid/graphics/Bitmap;Ltw/shiftcard/clock/Find$Card;)Ltw/shiftcard/clock/Grid;
    .locals 2

    .line 264
    new-instance v0, Ltw/shiftcard/clock/Grid;

    iget v1, p0, Ltw/shiftcard/clock/Main;->side:I

    add-int/lit8 v1, v1, 0xf

    invoke-direct {v0, p0, p1, v1}, Ltw/shiftcard/clock/Grid;-><init>(Landroid/content/Context;Landroid/graphics/Bitmap;I)V

    iget-object p1, p2, Ltw/shiftcard/clock/Find$Card;->p:[F

    iput-object p1, v0, Ltw/shiftcard/clock/Grid;->p:[F

    const/4 p1, 0x4

    iput p1, v0, Ltw/shiftcard/clock/Grid;->count:I

    return-object v0
.end method

.method box(Z)Landroid/widget/LinearLayout;
    .locals 1

    .line 21
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 p1, 0x10

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setGravity(I)V

    return-object v0
.end method

.method button(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 3

    .line 28
    if-eqz p2, :cond_0

    sget v0, Ltw/shiftcard/clock/Main;->white:I

    goto :goto_0

    :cond_0
    sget v0, Ltw/shiftcard/clock/Main;->green:I

    :goto_0
    const/4 v1, 0x1

    const/16 v2, 0xf

    invoke-virtual {p0, p1, v2, v0, v1}, Ltw/shiftcard/clock/Main;->t(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p2, :cond_1

    sget p2, Ltw/shiftcard/clock/Main;->green:I

    goto :goto_1

    :cond_1
    sget p2, Ltw/shiftcard/clock/Main;->mint:I

    :goto_1
    const/16 v0, 0xd

    invoke-virtual {p0, p1, p2, v0}, Ltw/shiftcard/clock/Main;->color(Landroid/view/View;II)V

    const/16 p2, 0x11

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p2, 0x4

    const/16 v0, 0xa

    invoke-virtual {p0, p1, p2, v0}, Ltw/shiftcard/clock/Main;->pad(Landroid/view/View;II)V

    const/16 p2, 0x2e

    invoke-virtual {p0, p2}, Ltw/shiftcard/clock/Main;->dp(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method choice(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 215
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "\u672a\u6307\u5b9a"

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ltw/shiftcard/clock/Times;->code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Ltw/shiftcard/clock/Main;->fmt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method choose(Landroid/graphics/Bitmap;Ljava/util/ArrayList;)V
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/ArrayList<",
            "Ltw/shiftcard/clock/Find$Card;",
            ">;)V"
        }
    .end annotation

    .line 266
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const/4 v3, 0x1

    iput-boolean v3, v0, Ltw/shiftcard/clock/Main;->selecting:Z

    const/4 v4, 0x0

    iput-object v4, v0, Ltw/shiftcard/clock/Main;->grid:Ltw/shiftcard/clock/Grid;

    iget-object v4, v0, Ltw/shiftcard/clock/Main;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 267
    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    if-ne v4, v3, :cond_0

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ltw/shiftcard/clock/Find$Card;

    invoke-virtual {v0, v1, v2}, Ltw/shiftcard/clock/Main;->autoGrid(Landroid/graphics/Bitmap;Ltw/shiftcard/clock/Find$Card;)Ltw/shiftcard/clock/Grid;

    move-result-object v1

    invoke-virtual {v0, v1}, Ltw/shiftcard/clock/Main;->preview(Ltw/shiftcard/clock/Grid;)V

    return-void

    .line 268
    :cond_0
    invoke-virtual {v0, v5}, Ltw/shiftcard/clock/Main;->box(Z)Landroid/widget/LinearLayout;

    move-result-object v4

    const/16 v6, 0x10

    invoke-virtual {v0, v4, v6, v6}, Ltw/shiftcard/clock/Main;->pad(Landroid/view/View;II)V

    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1

    const-string v6, "\u627e\u4e0d\u5230\u5b8c\u6574\u6253\u5361\u683c"

    goto :goto_0

    :cond_1
    const-string v6, "\u9ede\u9078\u4f60\u7684\u6253\u5361\u5361\u7247"

    :goto_0
    const/16 v7, 0x16

    sget v8, Ltw/shiftcard/clock/Main;->ink:I

    invoke-virtual {v0, v6, v7, v8, v3}, Ltw/shiftcard/clock/Main;->t(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v0, v4, v6, v5}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 269
    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2

    const-string v6, "\u8acb\u62cd\u4e00\u5f35\u5b8c\u6574\u3001\u5e73\u6574\u7684\u5361\uff0c\u4fdd\u7559\u65e5\u671f\u8207\u52a0\u73ed\u6b04\uff0c\u907f\u958b\u53cd\u5149\u3002\u4e5f\u53ef\u4ee5\u624b\u52d5\u5b9a\u4f4d\u3002"

    goto :goto_1

    :cond_2
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u627e\u5230 "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->size()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u5f35\u5361\u3002\u8acb\u9ede\u9078\u8981\u8fa8\u8b58\u7684\u5361\u7247\u3002"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_1
    sget v7, Ltw/shiftcard/clock/Main;->gray:I

    const/16 v8, 0xe

    invoke-virtual {v0, v6, v8, v7, v5}, Ltw/shiftcard/clock/Main;->t(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v6

    const/4 v7, 0x7

    invoke-virtual {v0, v4, v6, v7}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 270
    invoke-virtual {v0, v3}, Ltw/shiftcard/clock/Main;->box(Z)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 271
    move v7, v5

    :goto_2
    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-lt v7, v9, :cond_3

    .line 280
    new-instance v2, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda8;

    invoke-direct {v2, v0}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda8;-><init>(Ltw/shiftcard/clock/Main;)V

    const-string v3, "\u91cd\u65b0\u62cd\u7167"

    invoke-virtual {v0, v3, v5, v2}, Ltw/shiftcard/clock/Main;->button(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0xc

    invoke-virtual {v0, v4, v2, v3}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 281
    new-instance v2, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda9;

    invoke-direct {v2, v0, v1}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda9;-><init>(Ltw/shiftcard/clock/Main;Landroid/graphics/Bitmap;)V

    const-string v1, "\u624b\u52d5\u5b9a\u4f4d"

    invoke-virtual {v0, v1, v5, v2}, Ltw/shiftcard/clock/Main;->button(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v0, v4, v1, v2}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    new-instance v1, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda10;

    invoke-direct {v1, v0}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda10;-><init>(Ltw/shiftcard/clock/Main;)V

    const-string v3, "\u8fd4\u56de"

    invoke-virtual {v0, v3, v5, v1}, Ltw/shiftcard/clock/Main;->button(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v4, v1, v2}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 282
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    iget-object v2, v0, Ltw/shiftcard/clock/Main;->root:Landroid/widget/LinearLayout;

    const/4 v3, -0x1

    invoke-virtual {v2, v1, v3, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    return-void

    .line 272
    :cond_3
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ltw/shiftcard/clock/Find$Card;

    invoke-virtual {v0, v1, v9}, Ltw/shiftcard/clock/Main;->autoGrid(Landroid/graphics/Bitmap;Ltw/shiftcard/clock/Find$Card;)Ltw/shiftcard/clock/Grid;

    move-result-object v9

    .line 273
    const/16 v10, 0x35c

    sget-object v11, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v12, 0x1a4

    invoke-static {v12, v10, v11}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v10

    new-instance v11, Landroid/graphics/Canvas;

    invoke-direct {v11, v10}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    sget v12, Ltw/shiftcard/clock/Main;->white:I

    invoke-virtual {v11, v12}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 274
    const/16 v12, 0xf0

    int-to-float v12, v12

    iget v13, v9, Ltw/shiftcard/clock/Grid;->rows:I

    mul-int/lit8 v13, v13, 0x1e

    int-to-float v13, v13

    invoke-virtual {v9, v12, v13, v3}, Ltw/shiftcard/clock/Grid;->project(FFZ)Landroid/graphics/Matrix;

    move-result-object v12

    const/high16 v13, 0x422c0000    # 43.0f

    const v14, 0x438e8000    # 285.0f

    invoke-virtual {v12, v13, v14}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    new-instance v13, Landroid/graphics/Paint;

    const/4 v14, 0x3

    invoke-direct {v13, v14}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v11, v1, v12, v13}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 275
    new-instance v15, Landroid/graphics/Paint;

    invoke-direct {v15, v3}, Landroid/graphics/Paint;-><init>(I)V

    const v12, -0xff637f

    invoke-virtual {v15, v12}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v12, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v15, v12}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v12, 0x40800000    # 4.0f

    invoke-virtual {v15, v12}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/16 v12, 0x11b

    int-to-float v14, v12

    iget v12, v9, Ltw/shiftcard/clock/Grid;->rows:I

    mul-int/lit8 v12, v12, 0x1e

    add-int/lit16 v12, v12, 0x11d

    int-to-float v13, v12

    const/high16 v12, 0x422c0000    # 43.0f

    const v16, 0x438e8000    # 285.0f

    move/from16 v17, v13

    move/from16 v13, v16

    move-object/from16 v16, v15

    move/from16 v15, v17

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 276
    invoke-virtual {v0, v5}, Ltw/shiftcard/clock/Main;->box(Z)Landroid/widget/LinearLayout;

    move-result-object v11

    new-instance v12, Landroid/widget/ImageView;

    invoke-direct {v12, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v12, v3}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    invoke-virtual {v12, v10}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v11, v12, v5}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 277
    new-instance v10, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda6;

    invoke-direct {v10, v0, v9}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda6;-><init>(Ltw/shiftcard/clock/Main;Ltw/shiftcard/clock/Grid;)V

    invoke-virtual {v12, v10}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v12, "\u9078\u7b2c "

    invoke-direct {v10, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v12, v7, 0x1

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v13, " \u5f35"

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    new-instance v13, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda7;

    invoke-direct {v13, v0, v9}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda7;-><init>(Ltw/shiftcard/clock/Main;Ltw/shiftcard/clock/Grid;)V

    invoke-virtual {v0, v10, v3, v13}, Ltw/shiftcard/clock/Main;->button(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v9

    const/4 v10, 0x6

    invoke-virtual {v0, v11, v9, v10}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    rem-int/lit8 v9, v7, 0x2

    if-nez v9, :cond_4

    move v10, v5

    goto :goto_3

    :cond_4
    const/16 v10, 0xa

    :goto_3
    invoke-virtual {v0, v6, v11, v10}, Ltw/shiftcard/clock/Main;->part(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 278
    if-eq v9, v3, :cond_5

    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->size()I

    move-result v9

    sub-int/2addr v9, v3

    if-ne v7, v9, :cond_6

    :cond_5
    invoke-virtual {v0, v4, v6, v8}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    invoke-virtual {v0, v3}, Ltw/shiftcard/clock/Main;->box(Z)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 271
    :cond_6
    move v7, v12

    goto/16 :goto_2
.end method

.method clearAll()V
    .locals 3

    .line 132
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u6e05\u9664\u6574\u5f35\u5361\uff1f"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u6703\u6e05\u9664\u76ee\u524d\u7684\u7167\u7247\u8207\u6253\u5361\u7d00\u9304\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda11;-><init>(Ltw/shiftcard/clock/Main;)V

    const-string v2, "\u6e05\u9664"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 134
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method codes([Ljava/lang/String;ILandroid/widget/TextView;)V
    .locals 18

    .line 217
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v9, p2

    const/4 v10, 0x0

    invoke-virtual {v7, v10}, Ltw/shiftcard/clock/Main;->box(Z)Landroid/widget/LinearLayout;

    move-result-object v11

    const/16 v0, 0xa

    const/4 v1, 0x6

    invoke-virtual {v7, v11, v0, v1}, Ltw/shiftcard/clock/Main;->pad(Landroid/view/View;II)V

    .line 218
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, v7}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, v7, Ltw/shiftcard/clock/Main;->names:[Ljava/lang/String;

    aget-object v2, v2, v9

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "  \u00b7  \u9078\u64c7\u4ee3\u78bc"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda22;

    move-object/from16 v12, p3

    invoke-direct {v1, v7, v8, v9, v12}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda22;-><init>(Ltw/shiftcard/clock/Main;[Ljava/lang/String;ILandroid/widget/TextView;)V

    const-string v2, "\u6e05\u9664\u9019\u683c"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v13

    .line 219
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v7}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v11}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {v13, v0}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    .line 220
    move v14, v10

    :goto_0
    const/4 v0, 0x7

    if-lt v14, v0, :cond_0

    .line 224
    invoke-virtual {v13}, Landroid/app/AlertDialog;->show()V

    return-void

    .line 220
    :cond_0
    const/4 v0, 0x1

    invoke-virtual {v7, v0}, Ltw/shiftcard/clock/Main;->box(Z)Landroid/widget/LinearLayout;

    move-result-object v15

    .line 221
    move v6, v10

    :goto_1
    const/4 v5, 0x4

    if-lt v6, v5, :cond_1

    .line 223
    const/4 v0, 0x5

    invoke-virtual {v7, v11, v15, v0}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 220
    add-int/lit8 v14, v14, 0x1

    goto :goto_0

    .line 221
    :cond_1
    mul-int/lit8 v0, v14, 0x4

    add-int/2addr v0, v6

    invoke-static {v0}, Ltw/shiftcard/clock/Times;->slot(I)Ljava/lang/String;

    move-result-object v4

    .line 222
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ltw/shiftcard/clock/Times;->label(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v4}, Ltw/shiftcard/clock/Main;->fmt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aget-object v0, v8, v9

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    new-instance v1, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda23;

    move-object v0, v1

    move-object v10, v1

    move-object/from16 v1, p0

    move v8, v2

    move-object/from16 v2, p1

    move-object v9, v3

    move/from16 v3, p2

    move-object/from16 v16, v11

    move v11, v5

    move-object/from16 v5, p3

    move/from16 v17, v6

    move-object v6, v13

    invoke-direct/range {v0 .. v6}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda23;-><init>(Ltw/shiftcard/clock/Main;[Ljava/lang/String;ILjava/lang/String;Landroid/widget/TextView;Landroid/app/AlertDialog;)V

    invoke-virtual {v7, v9, v8, v10}, Ltw/shiftcard/clock/Main;->button(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v7, v15, v0, v11}, Ltw/shiftcard/clock/Main;->part(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 221
    add-int/lit8 v6, v17, 0x1

    move-object/from16 v8, p1

    move/from16 v9, p2

    move-object/from16 v11, v16

    const/4 v10, 0x0

    goto :goto_1
.end method

.method color(Landroid/view/View;II)V
    .locals 1

    .line 23
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p0, p3}, Ltw/shiftcard/clock/Main;->dp(I)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method compareRead([[Ljava/lang/String;)V
    .locals 10

    .line 358
    const/4 v0, 0x0

    iput-boolean v0, p0, Ltw/shiftcard/clock/Main;->busy:Z

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 359
    move v3, v0

    :goto_0
    array-length v4, p1

    if-lt v3, v4, :cond_1

    .line 362
    invoke-virtual {p0, v0}, Ltw/shiftcard/clock/Main;->home(I)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string p1, "\u672a\u6838\u5c0d\u7684\u65e5\u671f\u6c92\u6709\u65b0\u7684\u6642\u9593\u5efa\u8b70\uff0c\u5df2\u4fdd\u7559\u539f\u7d00\u9304"

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->tell(Ljava/lang/String;)V

    return-void

    .line 363
    :cond_0
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    new-array v3, v3, [Z

    const/4 v4, 0x1

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([ZZ)V

    .line 364
    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v5, "\u52fe\u9078\u8981\u66f4\u65b0\u7684\u6642\u9593"

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/CharSequence;

    new-instance v2, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda24;

    invoke-direct {v2, v3}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda24;-><init>([Z)V

    invoke-virtual {v4, v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "\u5168\u90e8\u4fdd\u7559"

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda25;

    invoke-direct {v2, p0, v1, v3, p1}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda25;-><init>(Ltw/shiftcard/clock/Main;Ljava/util/ArrayList;[Z[[Ljava/lang/String;)V

    const-string p1, "\u66f4\u65b0\u52fe\u9078\u9805\u76ee"

    invoke-virtual {v0, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 365
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 359
    :cond_1
    iget v4, p0, Ltw/shiftcard/clock/Main;->side:I

    mul-int/lit8 v4, v4, 0xf

    add-int/2addr v4, v3

    iget-object v5, p0, Ltw/shiftcard/clock/Main;->checked:[Z

    aget-boolean v5, v5, v4

    if-eqz v5, :cond_2

    goto :goto_2

    .line 360
    :cond_2
    move v5, v0

    :goto_1
    const/4 v6, 0x4

    if-lt v5, v6, :cond_3

    .line 359
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 360
    :cond_3
    aget-object v7, p1, v3

    aget-object v7, v7, v5

    iget-object v8, p0, Ltw/shiftcard/clock/Main;->data:[[Ljava/lang/String;

    aget-object v8, v8, v4

    aget-object v8, v8, v5

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_5

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    if-eq v9, v6, :cond_4

    const-string v6, "?"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_5

    .line 361
    :cond_4
    mul-int/lit8 v6, v4, 0x4

    add-int/2addr v6, v5

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v6, Ljava/lang/StringBuilder;

    add-int/lit8 v9, v4, 0x1

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v9, " \u65e5  "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v9, p0, Ltw/shiftcard/clock/Main;->names:[Ljava/lang/String;

    aget-object v9, v9, v5

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, "   "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v8}, Ltw/shiftcard/clock/Main;->fmt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " \u2192 "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v7}, Ltw/shiftcard/clock/Main;->fmt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 360
    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_1
.end method

.method confirmPerson(I)V
    .locals 10

    .line 344
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ltw/shiftcard/clock/Main;->box(Z)Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x12

    const/16 v3, 0x8

    invoke-virtual {p0, v1, v2, v3}, Ltw/shiftcard/clock/Main;->pad(Landroid/view/View;II)V

    .line 345
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iget-object v4, p0, Ltw/shiftcard/clock/Main;->namePhoto:Landroid/graphics/Bitmap;

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    const/16 v5, 0x5f

    invoke-virtual {p0, v5}, Ltw/shiftcard/clock/Main;->dp(I)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setMaxHeight(I)V

    invoke-virtual {p0, v1, v2, v0}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 346
    iget-object v2, p0, Ltw/shiftcard/clock/Main;->suggestions:[Ljava/lang/String;

    array-length v2, v2

    if-nez v2, :cond_0

    const-string v2, ""

    goto :goto_0

    :cond_0
    iget-object v2, p0, Ltw/shiftcard/clock/Main;->suggestions:[Ljava/lang/String;

    aget-object v2, v2, v0

    .line 347
    :goto_0
    iget-object v5, p0, Ltw/shiftcard/clock/Main;->person:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    iget-object v5, p0, Ltw/shiftcard/clock/Main;->person:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    move v5, v4

    goto :goto_1

    :cond_1
    move v5, v0

    .line 348
    :goto_1
    if-eqz v5, :cond_2

    const-string v6, "\u5169\u9762\u59d3\u540d\u53ef\u80fd\u4e0d\u540c\uff0c\u8acb\u78ba\u8a8d\u662f\u5426\u9078\u5230\u540c\u4e00\u4eba\u3002"

    goto :goto_2

    :cond_2
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3

    const-string v6, "\u59d3\u540d\u4e0d\u6e05\u695a\uff0c\u53ef\u76f4\u63a5\u8f38\u5165\u6216\u7a0d\u5f8c\u88dc\u586b\u3002"

    goto :goto_2

    :cond_3
    const-string v6, "\u8acb\u5c0d\u7167\u624b\u5beb\u59d3\u540d\uff0c\u78ba\u8a8d\u6216\u4fee\u6539\u3002"

    :goto_2
    if-eqz v5, :cond_4

    iget v5, p0, Ltw/shiftcard/clock/Main;->red:I

    goto :goto_3

    :cond_4
    sget v5, Ltw/shiftcard/clock/Main;->gray:I

    :goto_3
    const/16 v7, 0xe

    invoke-virtual {p0, v6, v7, v5, v0}, Ltw/shiftcard/clock/Main;->t(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v5

    const/4 v6, 0x6

    invoke-virtual {p0, v1, v5, v6}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 349
    new-instance v5, Landroid/widget/EditText;

    invoke-direct {v5, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string v7, "\u59d3\u540d"

    invoke-virtual {v5, v7}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    invoke-virtual {v5, v4}, Landroid/widget/EditText;->setSingleLine(Z)V

    new-array v7, v4, [Landroid/text/InputFilter;

    new-instance v8, Landroid/text/InputFilter$LengthFilter;

    const/16 v9, 0x18

    invoke-direct {v8, v9}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v8, v7, v0

    invoke-virtual {v5, v7}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    iget-object v7, p0, Ltw/shiftcard/clock/Main;->person:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_5

    goto :goto_4

    :cond_5
    iget-object v2, p0, Ltw/shiftcard/clock/Main;->person:Ljava/lang/String;

    :goto_4
    invoke-virtual {v5, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v5, v4}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    invoke-virtual {p0, v1, v5, v6}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 350
    invoke-virtual {p0, v4}, Ltw/shiftcard/clock/Main;->box(Z)Landroid/widget/LinearLayout;

    move-result-object v2

    move v4, v0

    :goto_5
    iget-object v6, p0, Ltw/shiftcard/clock/Main;->suggestions:[Ljava/lang/String;

    array-length v6, v6

    const/4 v7, 0x3

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    const/4 v7, 0x4

    if-lt v4, v6, :cond_6

    invoke-virtual {p0, v1, v2, v7}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 351
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u8b80\u5230 "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " \u500b\u5019\u9078\u6642\u9593\u3002\u8acb\u6838\u5c0d\u7a7a\u767d\u65e5\u548c\u624b\u5beb\u6642\u9593\uff0c\u8fa8\u8b58\u4e0d\u78ba\u5b9a\u7684\u683c\u5b50\u6703\u986f\u793a\u300c\u5f85\u88dc\u300d\u3002"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v2, 0xd

    sget v4, Ltw/shiftcard/clock/Main;->gray:I

    invoke-virtual {p0, p1, v2, v4, v0}, Ltw/shiftcard/clock/Main;->t(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p0, v1, p1, v3}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 352
    new-instance p1, Landroid/widget/ScrollView;

    invoke-direct {p1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 353
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u78ba\u8a8d\u59d3\u540d"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u7a0d\u5f8c"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0, v5}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda17;-><init>(Ltw/shiftcard/clock/Main;Landroid/widget/EditText;)V

    const-string v1, "\u5132\u5b58"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 350
    :cond_6
    iget-object v6, p0, Ltw/shiftcard/clock/Main;->suggestions:[Ljava/lang/String;

    aget-object v6, v6, v4

    new-instance v8, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda16;

    invoke-direct {v8, v5, v6}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda16;-><init>(Landroid/widget/EditText;Ljava/lang/String;)V

    invoke-virtual {p0, v6, v0, v8}, Ltw/shiftcard/clock/Main;->button(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {p0, v2, v6, v7}, Ltw/shiftcard/clock/Main;->part(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_5
.end method

.method copy()V
    .locals 13

    .line 237
    new-instance v0, Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u59d3\u540d\t"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Ltw/shiftcard/clock/Main;->person:Ljava/lang/String;

    const-string v3, "\t"

    const-string v4, " "

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u65e5\u671f\t\u539f\u683c\u65e9\u4e0a\t\u539f\u683c\u65e9\u4e0b\t\u539f\u683c\u665a\u4e0a\t\u539f\u683c\u665a\u4e0b\t\u6392\u73ed\u4ee3\u78bc\t\u8a08\u7b97\u65e9\u73ed\t\u8a08\u7b97\u665a\u73ed\t\u65e9\uff0b\u665a\u5de5\u6642\t\u72c0\u614b\t\u504f\u5dee\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 238
    const/4 v1, 0x0

    move v2, v1

    move v5, v2

    :goto_0
    const/16 v6, 0x1f

    if-lt v2, v6, :cond_0

    .line 240
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u66ab\u8a08\uff08\u6bcf\u73ed\u626330\u5206\uff09 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Ltw/shiftcard/clock/Main;->hours(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 241
    const-string v1, "clipboard"

    invoke-virtual {p0, v1}, Ltw/shiftcard/clock/Main;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    const-string v2, "\u6253\u5361\u5c0f\u8a08"

    invoke-static {v2, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    const-string v0, "\u5df2\u8907\u88fd\uff0c\u53ef\u8cbc\u5230\u8a66\u7b97\u8868"

    invoke-virtual {p0, v0}, Ltw/shiftcard/clock/Main;->tell(Ljava/lang/String;)V

    return-void

    .line 238
    :cond_0
    add-int/lit8 v6, v2, 0x1

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v7, p0, Ltw/shiftcard/clock/Main;->data:[[Ljava/lang/String;

    aget-object v7, v7, v2

    array-length v8, v7

    move v9, v1

    :goto_1
    if-lt v9, v8, :cond_9

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Ltw/shiftcard/clock/Main;->plan:[[Ljava/lang/String;

    aget-object v10, v7, v2

    array-length v11, v10

    move v7, v1

    :goto_2
    if-lt v7, v11, :cond_7

    .line 239
    invoke-virtual {p0, v2}, Ltw/shiftcard/clock/Main;->used(I)[Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v2}, Ltw/shiftcard/clock/Main;->net(I)I

    move-result v8

    add-int/2addr v8, v5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v7, v1}, Ltw/shiftcard/clock/Main;->pair([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/4 v9, 0x2

    invoke-static {v7, v9}, Ltw/shiftcard/clock/Main;->pair([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v7}, Ltw/shiftcard/clock/Punch;->split([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {p0, v2}, Ltw/shiftcard/clock/Main;->corrected(I)Z

    move-result v9

    if-eqz v9, :cond_1

    const-string v9, "\u5df2\u79fb\u683c\u30fb"

    goto :goto_3

    :cond_1
    const-string v9, ""

    :goto_3
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {p0, v7}, Ltw/shiftcard/clock/Main;->problem([Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    const-string v7, "\u7570\u5e38"

    goto :goto_4

    :cond_2
    iget-object v7, p0, Ltw/shiftcard/clock/Main;->checked:[Z

    aget-boolean v7, v7, v2

    if-eqz v7, :cond_3

    const-string v7, "\u5df2\u6838\u5c0d"

    goto :goto_4

    :cond_3
    const-string v7, "\u672a\u6838\u5c0d"

    :goto_4
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v5, v1

    :goto_5
    const/4 v7, 0x4

    if-lt v5, v7, :cond_4

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 238
    move v2, v6

    move v5, v8

    goto/16 :goto_0

    .line 239
    :cond_4
    invoke-virtual {p0, v2}, Ltw/shiftcard/clock/Main;->punches(I)[Ljava/lang/String;

    move-result-object v7

    aget-object v7, v7, v5

    iget-object v9, p0, Ltw/shiftcard/clock/Main;->plan:[[Ljava/lang/String;

    aget-object v9, v9, v2

    aget-object v9, v9, v5

    invoke-static {v5, v7, v9}, Ltw/shiftcard/clock/Times;->warning(ILjava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_5

    invoke-virtual {p0, v2}, Ltw/shiftcard/clock/Main;->punches(I)[Ljava/lang/String;

    move-result-object v7

    aget-object v7, v7, v5

    iget-object v9, p0, Ltw/shiftcard/clock/Main;->plan:[[Ljava/lang/String;

    aget-object v9, v9, v2

    aget-object v9, v9, v5

    invoke-static {v5, v7, v9}, Ltw/shiftcard/clock/Times;->late(ILjava/lang/String;Ljava/lang/String;)I

    move-result v7

    if-lez v7, :cond_6

    :cond_5
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2, v5}, Ltw/shiftcard/clock/Main;->detail(II)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 238
    :cond_7
    aget-object v8, v10, v7

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_8

    const-string v8, "\u2014"

    goto :goto_6

    :cond_8
    invoke-static {v8}, Ltw/shiftcard/clock/Times;->code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :goto_6
    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v9, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_2

    :cond_9
    aget-object v10, v7, v9

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v10}, Ltw/shiftcard/clock/Main;->fmt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_1
.end method

.method corrected(I)Z
    .locals 2

    .line 200
    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->punches(I)[Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ltw/shiftcard/clock/Main;->data:[[Ljava/lang/String;

    aget-object p1, v1, p1

    if-eq v0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method decode(Landroid/net/Uri;)Landroid/graphics/Bitmap;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 312
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 313
    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    :try_start_1
    invoke-static {v3, v2, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    if-eqz v3, :cond_0

    :try_start_2
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    .line 314
    :cond_0
    const/4 v4, 0x0

    iput-boolean v4, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    iput v1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    :goto_0
    iget v3, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v5, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v5, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    div-int/2addr v3, v5

    const/16 v5, 0xc80

    const/4 v6, 0x2

    if-gt v3, v5, :cond_c

    .line 315
    :try_start_3
    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    new-instance v5, Landroid/media/ExifInterface;

    invoke-direct {v5, v3}, Landroid/media/ExifInterface;-><init>(Ljava/io/InputStream;)V

    const-string v7, "Orientation"

    invoke-virtual {v5, v7, v1}, Landroid/media/ExifInterface;->getAttributeInt(Ljava/lang/String;I)I

    move-result v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v3, :cond_4

    :try_start_5
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_2

    :catchall_0
    move-exception v5

    if-eqz v3, :cond_1

    :try_start_6
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    :cond_1
    throw v5
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    move-exception v3

    goto :goto_1

    :catchall_2
    move-exception v3

    move-object v5, v2

    :goto_1
    if-eqz v5, :cond_3

    if-eq v5, v3, :cond_2

    :try_start_7
    invoke-virtual {v5, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    move-object v3, v5

    :cond_3
    throw v3
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    :catch_0
    move-exception v3

    .line 316
    :cond_4
    :goto_2
    :try_start_8
    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :try_start_9
    invoke-static {p1, v2, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v7
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    if-eqz p1, :cond_5

    :try_start_a
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 317
    :cond_5
    if-eqz v7, :cond_8

    .line 318
    new-instance v12, Landroid/graphics/Matrix;

    invoke-direct {v12}, Landroid/graphics/Matrix;-><init>()V

    const/16 p1, 0x9

    new-array p1, p1, [I

    const/4 v0, 0x3

    const/16 v2, 0xb4

    aput v2, p1, v0

    const/4 v0, 0x4

    aput v2, p1, v0

    const/4 v2, 0x5

    const/16 v3, 0x5a

    aput v3, p1, v2

    const/4 v5, 0x6

    aput v3, p1, v5

    const/4 v3, 0x7

    const/16 v5, 0x10e

    aput v5, p1, v3

    const/16 v8, 0x8

    aput v5, p1, v8

    invoke-static {v8, v1}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    aget p1, p1, v4

    int-to-float p1, p1

    invoke-virtual {v12, p1}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 319
    if-eq v1, v6, :cond_6

    if-eq v1, v0, :cond_6

    if-eq v1, v2, :cond_6

    if-ne v1, v3, :cond_7

    :cond_6
    const/high16 p1, -0x40800000    # -1.0f

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {v12, p1, v0}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 320
    :cond_7
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    const/4 v13, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v7 .. v13}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    .line 317
    :cond_8
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1

    .line 316
    :catchall_3
    move-exception v2

    if-eqz p1, :cond_9

    :try_start_b
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_9
    throw v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    :catchall_4
    move-exception p1

    if-eqz v2, :cond_b

    if-eq v2, p1, :cond_a

    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a
    move-object p1, v2

    :cond_b
    throw p1

    .line 314
    :cond_c
    iget v3, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    mul-int/2addr v3, v6

    iput v3, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    goto/16 :goto_0

    .line 313
    :catchall_5
    move-exception v2

    if-eqz v3, :cond_d

    :try_start_c
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    :cond_d
    throw v2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    :catchall_6
    move-exception p1

    if-eqz v2, :cond_f

    if-eq v2, p1, :cond_e

    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_e
    move-object p1, v2

    :cond_f
    throw p1
.end method

.method detail(II)Ljava/lang/String;
    .locals 8

    .line 205
    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->punches(I)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, p2

    iget-object v1, p0, Ltw/shiftcard/clock/Main;->plan:[[Ljava/lang/String;

    aget-object v1, v1, p1

    aget-object v1, v1, p2

    invoke-static {v0, v1}, Ltw/shiftcard/clock/Times;->diff(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 206
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const-string v4, ""

    if-eqz v3, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v4

    .line 207
    :cond_0
    const-string v3, "?"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    iget-object v0, p0, Ltw/shiftcard/clock/Main;->names:[Ljava/lang/String;

    aget-object p2, v0, p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p2, "  \u8fa8\u8b58\u4e0d\u78ba\u5b9a\uff0c\u8acb\u5c0d\u7167\u7167\u7247\u88dc\u586b"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 208
    :cond_1
    const/4 v3, 0x1

    const-string v5, " \u5206"

    const-string v6, "  \u76f8\u7b26"

    const-string v7, "  "

    if-eq p2, v3, :cond_2

    const/4 v3, 0x3

    if-ne p2, v3, :cond_7

    :cond_2
    invoke-static {v0}, Ltw/shiftcard/clock/Read;->minutes(Ljava/lang/String;)I

    move-result v3

    if-ltz v3, :cond_7

    .line 209
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Ltw/shiftcard/clock/Main;->names:[Ljava/lang/String;

    aget-object v2, v2, p2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Ltw/shiftcard/clock/Main;->fmt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->used(I)[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, p2

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "  \u00b7  \u8a08\u7b97 "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->used(I)[Ljava/lang/String;

    move-result-object p1

    aget-object p1, p1, p2

    invoke-static {p1}, Ltw/shiftcard/clock/Main;->fmt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_0
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 210
    :cond_4
    new-instance p1, Ljava/lang/StringBuilder;

    iget-object v3, p0, Ltw/shiftcard/clock/Main;->names:[Ljava/lang/String;

    aget-object p2, v3, p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {v0}, Ltw/shiftcard/clock/Main;->fmt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "  \u00b7  \u6392 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {v1}, Ltw/shiftcard/clock/Main;->fmt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-lez v2, :cond_5

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "  \u665a "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " \u5206\uff08\u6b63\u5e38\uff09"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    :goto_1
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_2

    :cond_5
    if-gez v2, :cond_6

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "  \u65e9 "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    neg-int v0, v2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    goto :goto_1

    :cond_6
    :goto_2
    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 211
    :cond_7
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_8

    invoke-static {v0}, Ltw/shiftcard/clock/Times;->round(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_3

    :cond_8
    move-object p1, v1

    .line 212
    :goto_3
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_9

    const-string v3, "\u6700\u8fd1 "

    goto :goto_4

    :cond_9
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u6392 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Ltw/shiftcard/clock/Times;->code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 213
    :goto_4
    invoke-static {p2, v0, v1}, Ltw/shiftcard/clock/Times;->late(ILjava/lang/String;Ljava/lang/String;)I

    move-result v4

    if-lez v4, :cond_c

    new-instance v4, Ljava/lang/StringBuilder;

    if-nez p2, :cond_a

    const-string p2, "\u65e9\u73ed"

    goto :goto_5

    :cond_a
    const-string p2, "\u665a\u73ed"

    :goto_5
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v4, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_b

    const-string p2, "\u7591\u4f3c\u9072\u5230 "

    goto :goto_6

    :cond_b
    const-string p2, "\u9072\u5230 "

    :goto_6
    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " \u5206\u9418  \u00b7  "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {v0}, Ltw/shiftcard/clock/Main;->fmt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\uff08"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p1}, Ltw/shiftcard/clock/Main;->fmt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\uff09"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 214
    :cond_c
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v4, p0, Ltw/shiftcard/clock/Main;->names:[Ljava/lang/String;

    aget-object p2, v4, p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {v0}, Ltw/shiftcard/clock/Main;->fmt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "  \u00b7  "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p1}, Ltw/shiftcard/clock/Main;->fmt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {v0}, Ltw/shiftcard/clock/Read;->minutes(Ljava/lang/String;)I

    move-result p2

    if-gez p2, :cond_d

    const-string v6, "  \u7f3a\u5361"

    goto :goto_8

    :cond_d
    if-nez v2, :cond_e

    goto :goto_8

    :cond_e
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-gez v2, :cond_f

    const-string v0, "\u65e9"

    goto :goto_7

    :cond_f
    const-string v0, "\u665a"

    :goto_7
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_8
    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method detect(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 243
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Ltw/shiftcard/clock/Main;->detect(Landroid/graphics/Bitmap;Z)V

    return-void
.end method

.method detect(Landroid/graphics/Bitmap;Z)V
    .locals 4

    .line 245
    const/4 v0, 0x1

    iput-boolean v0, p0, Ltw/shiftcard/clock/Main;->busy:Z

    iget-object v1, p0, Ltw/shiftcard/clock/Main;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v1, p0, Ltw/shiftcard/clock/Main;->root:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/ProgressBar;

    invoke-direct {v2, p0}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v2, v3}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    const/16 v1, 0x10

    sget v2, Ltw/shiftcard/clock/Main;->green:I

    const-string v3, "\u6b63\u5728\u627e\u5361\u7247\u3001\u6821\u6b63\u65b9\u5411\u2026"

    invoke-virtual {p0, v3, v1, v2, v0}, Ltw/shiftcard/clock/Main;->t(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v1, p0, Ltw/shiftcard/clock/Main;->root:Landroid/widget/LinearLayout;

    const/16 v2, 0xc

    invoke-virtual {p0, v1, v0, v2}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 246
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda29;

    invoke-direct {v1, p0, p1, p2}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda29;-><init>(Ltw/shiftcard/clock/Main;Landroid/graphics/Bitmap;Z)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 263
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method dp(I)I
    .locals 1

    .line 20
    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method duration(I)Ljava/lang/String;
    .locals 3

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    div-int/lit8 v1, p1, 0x3c

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " \u5c0f\u6642"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    rem-int/lit8 p1, p1, 0x3c

    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " \u5206"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method edit(I)V
    .locals 16

    .line 289
    move-object/from16 v7, p0

    move/from16 v5, p1

    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Ltw/shiftcard/clock/Main;->box(Z)Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x11

    const/16 v3, 0x8

    invoke-virtual {v7, v1, v2, v3}, Ltw/shiftcard/clock/Main;->pad(Landroid/view/View;II)V

    const/4 v2, 0x1

    const/16 v4, 0xf

    if-ge v5, v4, :cond_0

    move v6, v0

    goto :goto_0

    :cond_0
    move v6, v2

    .line 290
    :goto_0
    iget-object v8, v7, Ltw/shiftcard/clock/Main;->scans:[Landroid/graphics/Bitmap;

    aget-object v8, v8, v6

    const/4 v9, 0x4

    if-eqz v8, :cond_1

    new-instance v8, Landroid/widget/ImageView;

    invoke-direct {v8, v7}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v2}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    iget-object v10, v7, Ltw/shiftcard/clock/Main;->scans:[Landroid/graphics/Bitmap;

    aget-object v10, v10, v6

    mul-int/2addr v6, v4

    sub-int v4, v5, v6

    const/16 v6, 0x80

    mul-int/2addr v4, v6

    const/16 v11, 0x400

    invoke-static {v10, v0, v4, v11, v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v8, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    invoke-static {v7, v1, v8, v5}, Ltw/shiftcard/clock/Review;->show(Ltw/shiftcard/clock/Main;Landroid/widget/LinearLayout;Landroid/widget/ImageView;I)V

    .line 291
    :cond_1
    invoke-virtual/range {p0 .. p1}, Ltw/shiftcard/clock/Main;->punches(I)[Ljava/lang/String;

    move-result-object v4

    .line 292
    invoke-virtual/range {p0 .. p1}, Ltw/shiftcard/clock/Main;->corrected(I)Z

    move-result v6

    const/16 v8, 0xe

    if-eqz v6, :cond_2

    const-string v6, "\u4e0b\u65b9\u5df2\u4f9d\u73ed\u6b21\u8abf\u6574\u6b04\u4f4d\uff0c\u7167\u7247\u4ecd\u662f\u539f\u59cb\u6253\u5361\u3002"

    sget v10, Ltw/shiftcard/clock/Main;->green:I

    invoke-virtual {v7, v6, v8, v10, v2}, Ltw/shiftcard/clock/Main;->t(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v6

    const/4 v10, 0x5

    invoke-virtual {v7, v1, v6, v10}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 293
    :cond_2
    const-string v6, "24 \u5c0f\u6642\u5236\uff0c\u4f8b\u5982 0930 \u6216 1800\u3002\u4f11\u73ed\u7559\u7a7a\uff0c\u8acb\u6838\u5c0d\u7d05\u5b57\u548c\u624b\u5beb\u6642\u9593\u3002"

    sget v10, Ltw/shiftcard/clock/Main;->gray:I

    invoke-virtual {v7, v6, v8, v10, v0}, Ltw/shiftcard/clock/Main;->t(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v7, v1, v6, v3}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 294
    new-array v3, v9, [Landroid/widget/EditText;

    .line 295
    const/4 v6, 0x0

    move v10, v0

    move-object v11, v6

    :goto_1
    if-lt v10, v9, :cond_3

    .line 298
    const-string v2, ""

    sget v9, Ltw/shiftcard/clock/Main;->warn:I

    invoke-virtual {v7, v2, v8, v9, v0}, Ltw/shiftcard/clock/Main;->t(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v8

    const/4 v0, 0x6

    invoke-virtual {v7, v1, v8, v0}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v7}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 299
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v7}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    add-int/lit8 v9, v5, 0x1

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v2, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v9, " \u65e5  \u00b7  "

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual/range {p0 .. p1}, Ltw/shiftcard/clock/Main;->used(I)[Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ltw/shiftcard/clock/Punch;->split([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u53d6\u6d88"

    invoke-virtual {v0, v1, v6}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda12;

    invoke-direct {v1, v7, v5}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda12;-><init>(Ltw/shiftcard/clock/Main;I)V

    const-string v2, "\u4f11\u5047"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u78ba\u8a8d\u5132\u5b58"

    invoke-virtual {v0, v1, v6}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v6

    .line 300
    const/4 v0, -0x1

    invoke-virtual {v6, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v9

    new-instance v10, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda13;

    move-object v0, v10

    move-object/from16 v1, p0

    move-object v2, v3

    move-object v3, v8

    move/from16 v5, p1

    invoke-direct/range {v0 .. v6}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda13;-><init>(Ltw/shiftcard/clock/Main;[Landroid/widget/EditText;Landroid/widget/TextView;[Ljava/lang/String;ILandroid/app/AlertDialog;)V

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 302
    return-void

    .line 296
    :cond_3
    rem-int/lit8 v12, v10, 0x2

    const/4 v13, 0x2

    if-nez v12, :cond_5

    if-nez v10, :cond_4

    const-string v11, "\u65e9\u73ed"

    goto :goto_2

    :cond_4
    const-string v11, "\u665a\u73ed"

    :goto_2
    sget v14, Ltw/shiftcard/clock/Main;->green:I

    invoke-virtual {v7, v11, v8, v14, v2}, Ltw/shiftcard/clock/Main;->t(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v11

    const/16 v14, 0xa

    invoke-virtual {v7, v1, v11, v14}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    invoke-virtual {v7, v2}, Ltw/shiftcard/clock/Main;->box(Z)Landroid/widget/LinearLayout;

    move-result-object v11

    invoke-virtual {v7, v1, v11, v13}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 297
    :cond_5
    new-instance v14, Landroid/widget/EditText;

    invoke-direct {v14, v7}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    aput-object v14, v3, v10

    invoke-virtual {v14, v13}, Landroid/widget/EditText;->setInputType(I)V

    invoke-virtual {v14}, Landroid/widget/EditText;->setSingleLine()V

    new-array v13, v2, [Landroid/text/InputFilter;

    new-instance v15, Landroid/text/InputFilter$LengthFilter;

    invoke-direct {v15, v9}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v15, v13, v0

    invoke-virtual {v14, v13}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    const/high16 v13, 0x41a00000    # 20.0f

    invoke-virtual {v14, v13}, Landroid/widget/EditText;->setTextSize(F)V

    sget v13, Ltw/shiftcard/clock/Main;->ink:I

    invoke-virtual {v14, v13}, Landroid/widget/EditText;->setTextColor(I)V

    aget-object v13, v4, v10

    const-string v15, "?"

    invoke-virtual {v13, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_6

    const-string v12, "\u5f85\u88dc"

    goto :goto_3

    :cond_6
    if-nez v12, :cond_7

    const-string v12, "\u4e0a\u73ed"

    goto :goto_3

    :cond_7
    const-string v12, "\u4e0b\u73ed"

    :goto_3
    invoke-virtual {v14, v12}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    aget-object v12, v4, v10

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    if-ne v12, v9, :cond_8

    aget-object v12, v4, v10

    invoke-virtual {v14, v12}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_8
    invoke-virtual {v14, v2}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    invoke-virtual {v7, v11, v14, v9}, Ltw/shiftcard/clock/Main;->part(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 295
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_1
.end method

.method editName()V
    .locals 9

    .line 118
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ltw/shiftcard/clock/Main;->box(Z)Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x12

    const/16 v3, 0x8

    invoke-virtual {p0, v1, v2, v3}, Ltw/shiftcard/clock/Main;->pad(Landroid/view/View;II)V

    .line 119
    iget-object v2, p0, Ltw/shiftcard/clock/Main;->namePhoto:Landroid/graphics/Bitmap;

    const/4 v4, 0x4

    const/4 v5, 0x1

    if-eqz v2, :cond_0

    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iget-object v6, p0, Ltw/shiftcard/clock/Main;->namePhoto:Landroid/graphics/Bitmap;

    invoke-virtual {v2, v6}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    invoke-virtual {p0, v1, v2, v4}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 120
    :cond_0
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setSingleLine(Z)V

    iget-object v6, p0, Ltw/shiftcard/clock/Main;->person:Ljava/lang/String;

    invoke-virtual {v2, v6}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const-string v6, "\u8acb\u8f38\u5165\u59d3\u540d"

    invoke-virtual {v2, v6}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    new-array v6, v5, [Landroid/text/InputFilter;

    new-instance v7, Landroid/text/InputFilter$LengthFilter;

    const/16 v8, 0x18

    invoke-direct {v7, v8}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v7, v6, v0

    invoke-virtual {v2, v6}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    invoke-virtual {p0, v1, v2, v3}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 121
    iget-object v6, p0, Ltw/shiftcard/clock/Main;->suggestions:[Ljava/lang/String;

    array-length v6, v6

    if-lez v6, :cond_2

    const/16 v6, 0xd

    sget v7, Ltw/shiftcard/clock/Main;->gray:I

    const-string v8, "\u9ede\u9078\u8fa8\u8b58\u7d50\u679c\u6216\u76f4\u63a5\u4fee\u6539"

    invoke-virtual {p0, v8, v6, v7, v0}, Ltw/shiftcard/clock/Main;->t(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {p0, v1, v6, v3}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 122
    invoke-virtual {p0, v5}, Ltw/shiftcard/clock/Main;->box(Z)Landroid/widget/LinearLayout;

    move-result-object v3

    move v5, v0

    :goto_0
    iget-object v6, p0, Ltw/shiftcard/clock/Main;->suggestions:[Ljava/lang/String;

    array-length v6, v6

    const/4 v7, 0x3

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    if-lt v5, v6, :cond_1

    invoke-virtual {p0, v1, v3, v4}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    goto :goto_1

    :cond_1
    iget-object v6, p0, Ltw/shiftcard/clock/Main;->suggestions:[Ljava/lang/String;

    aget-object v6, v6, v5

    new-instance v7, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda57;

    invoke-direct {v7, v2, v6}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda57;-><init>(Landroid/widget/EditText;Ljava/lang/String;)V

    invoke-virtual {p0, v6, v0, v7}, Ltw/shiftcard/clock/Main;->button(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {p0, v3, v6, v4}, Ltw/shiftcard/clock/Main;->part(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 123
    :cond_2
    :goto_1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "\u59d3\u540d"

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u53d6\u6d88"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda58;

    invoke-direct {v1, p0, v2}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda58;-><init>(Ltw/shiftcard/clock/Main;Landroid/widget/EditText;)V

    const-string v2, "\u5132\u5b58"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method empty([Ljava/lang/String;)Z
    .locals 1

    .line 65
    const-string v0, ""

    invoke-static {v0, p1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    return p1
.end method

.method file(I)Ljava/io/File;
    .locals 4

    .line 30
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->getFilesDir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "rows"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ".png"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method flagged(I)Z
    .locals 2

    .line 203
    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->punches(I)[Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ltw/shiftcard/clock/Main;->plan:[[Ljava/lang/String;

    aget-object p1, v1, p1

    invoke-static {v0, p1}, Ltw/shiftcard/clock/Times;->flag([Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method home(I)V
    .locals 1
    invoke-static {p0, p1}, Ltw/shiftcard/clock/Home;->render(Ltw/shiftcard/clock/Main;I)V
    return-void
.end method

.method ignoreBlank(Landroid/graphics/Bitmap;I[Ljava/lang/String;Z)I
    .locals 11

    .line 49
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    const/16 v1, 0x400

    const/4 v2, 0x0

    if-ne v0, v1, :cond_5

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    add-int/lit8 v1, p2, 0x1

    mul-int/lit16 v1, v1, 0x80

    if-ge v0, v1, :cond_0

    goto :goto_2

    .line 50
    :cond_0
    nop

    .line 51
    const/4 v0, 0x0

    move v1, v2

    :goto_0
    const/4 v3, 0x4

    if-lt v2, v3, :cond_1

    .line 57
    return v1

    .line 52
    :cond_1
    aget-object v3, p3, v2

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    if-nez p4, :cond_2

    aget-object v3, p3, v2

    const-string v4, "?"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    .line 53
    :cond_2
    if-nez v0, :cond_3

    const v0, 0x8000

    new-array v0, v0, [I

    .line 54
    :cond_3
    mul-int/lit16 v7, v2, 0x100

    mul-int/lit16 v8, p2, 0x80

    const/16 v9, 0x100

    const/16 v10, 0x80

    const/4 v5, 0x0

    const/16 v6, 0x100

    move-object v3, p1

    move-object v4, v0

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 55
    invoke-static {v0}, Ltw/shiftcard/clock/Ink;->blank([I)Z

    move-result v3

    if-eqz v3, :cond_4

    const-string v3, ""

    aput-object v3, p3, v2

    add-int/lit8 v1, v1, 0x1

    .line 51
    :cond_4
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 49
    :cond_5
    :goto_2
    return v2
.end method

.method synthetic lambda$1$tw-shiftcard-clock-Main(Ljava/util/ArrayList;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 70
    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->edit(I)V

    return-void
.end method

.method synthetic lambda$10$tw-shiftcard-clock-Main(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 130
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->mode(Z)V

    return-void
.end method

.method synthetic lambda$11$tw-shiftcard-clock-Main(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 130
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->mode(Z)V

    return-void
.end method

.method synthetic lambda$12$tw-shiftcard-clock-Main(Landroid/content/DialogInterface;I)V
    .locals 5

    .line 133
    iget-object p1, p0, Ltw/shiftcard/clock/Main;->plan:[[Ljava/lang/String;

    array-length p2, p1

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const-string v2, ""

    if-lt v1, p2, :cond_2

    iget-object p1, p0, Ltw/shiftcard/clock/Main;->applyPlan:[Z

    invoke-static {p1, v0}, Ljava/util/Arrays;->fill([ZZ)V

    iget-object v3, p0, Ltw/shiftcard/clock/Main;->data:[[Ljava/lang/String;

    array-length v4, v3

    move p1, v0

    :goto_1
    if-lt p1, v4, :cond_1

    iget-object p1, p0, Ltw/shiftcard/clock/Main;->checked:[Z

    invoke-static {p1, v0}, Ljava/util/Arrays;->fill([ZZ)V

    iget-object p1, p0, Ltw/shiftcard/clock/Main;->keep:[Z

    invoke-static {p1, v0}, Ljava/util/Arrays;->fill([ZZ)V

    move p1, v0

    :goto_2
    const/4 p2, 0x2

    const/4 v1, 0x0

    if-lt p1, p2, :cond_0

    .line 134
    invoke-virtual {p0, v2}, Ltw/shiftcard/clock/Main;->setName(Ljava/lang/String;)V

    iput-object v1, p0, Ltw/shiftcard/clock/Main;->namePhoto:Landroid/graphics/Bitmap;

    new-array p1, v0, [Ljava/lang/String;

    iput-object p1, p0, Ltw/shiftcard/clock/Main;->suggestions:[Ljava/lang/String;

    const/4 p1, -0x1

    iput p1, p0, Ltw/shiftcard/clock/Main;->opened:I

    iput v0, p0, Ltw/shiftcard/clock/Main;->filter:I

    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->save()V

    invoke-virtual {p0, v0}, Ltw/shiftcard/clock/Main;->home(I)V

    return-void

    .line 133
    :cond_0
    iget-object p2, p0, Ltw/shiftcard/clock/Main;->scans:[Landroid/graphics/Bitmap;

    aput-object v1, p2, p1

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->file(I)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_1
    aget-object p2, v3, p1

    invoke-static {p2, v2}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_2
    aget-object v3, p1, v1

    invoke-static {v3, v2}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method synthetic lambda$13$tw-shiftcard-clock-Main(Landroid/view/View;)V
    .locals 5

    .line 140
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->box(Z)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x18

    const/16 v2, 0xf

    invoke-virtual {p0, v0, v1, v2}, Ltw/shiftcard/clock/Main;->pad(Landroid/view/View;II)V

    .line 141
    sget v1, Ltw/shiftcard/clock/Main;->ink:I

    const/4 v2, 0x1

    const-string v3, "\u6253\u5361\u5c0f\u8a08"

    const/16 v4, 0x15

    invoke-virtual {p0, v3, v4, v1, v2}, Ltw/shiftcard/clock/Main;->t(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 142
    const/16 v1, 0xe

    sget v2, Ltw/shiftcard/clock/Main;->green:I

    const-string v3, "\u8d85 \u88fd\u4f5c   \u00b7   \u6e2c\u8a66\u7248 v1.3"

    invoke-virtual {p0, v3, v1, v2, p1}, Ltw/shiftcard/clock/Main;->t(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 v1, 0x4

    invoke-virtual {p0, v0, p1, v1}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 143
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setCustomTitle(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u9072\u5230\u7d71\u8a08"

    const-string v1, "\u6e05\u9664\u91cd\u7b97"

    const-string v2, "\u8a08\u7b97\u65b9\u5f0f"

    const-string v3, "\u8907\u88fd\u660e\u7d30"

    const-string v4, "\u67e5\u770b\u504f\u5dee"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda38;

    invoke-direct {v1, p0}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda38;-><init>(Ltw/shiftcard/clock/Main;)V

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$14$tw-shiftcard-clock-Main(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 143
    if-nez p2, :cond_0

    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->settings()V

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    if-ne p2, p1, :cond_1

    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->copy()V

    goto :goto_0

    :cond_1
    const/4 p1, 0x2

    if-ne p2, p1, :cond_2

    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->alerts()V

    goto :goto_0

    :cond_2
    const/4 p1, 0x3

    if-ne p2, p1, :cond_3

    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->lateSummary()V

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->clearAll()V

    :goto_0
    return-void
.end method

.method synthetic lambda$15$tw-shiftcard-clock-Main(Landroid/view/View;)V
    .locals 0

    .line 145
    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->editName()V

    return-void
.end method

.method synthetic lambda$16$tw-shiftcard-clock-Main(Landroid/view/View;)V
    .locals 0

    .line 151
    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->settings()V

    return-void
.end method

.method synthetic lambda$17$tw-shiftcard-clock-Main(ILandroid/view/View;)V
    .locals 0

    .line 156
    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->sheet(I)V

    return-void
.end method

.method synthetic lambda$18$tw-shiftcard-clock-Main(ILandroid/view/View;)V
    .locals 0

    .line 160
    iput p1, p0, Ltw/shiftcard/clock/Main;->filter:I

    const/4 p1, -0x1

    iput p1, p0, Ltw/shiftcard/clock/Main;->opened:I

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->home(I)V

    return-void
.end method

.method synthetic lambda$19$tw-shiftcard-clock-Main(ILandroid/view/View;)V
    .locals 0

    .line 174
    iget p2, p0, Ltw/shiftcard/clock/Main;->opened:I

    if-ne p2, p1, :cond_0

    const/4 p1, -0x1

    :cond_0
    iput p1, p0, Ltw/shiftcard/clock/Main;->opened:I

    iget-object p1, p0, Ltw/shiftcard/clock/Main;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p1}, Landroid/widget/ScrollView;->getScrollY()I

    move-result p1

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->home(I)V

    return-void
.end method

.method synthetic lambda$2$tw-shiftcard-clock-Main(Landroid/view/View;)V
    .locals 0

    .line 92
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->home(I)V

    return-void
.end method

.method synthetic lambda$20$tw-shiftcard-clock-Main(IZLandroid/view/View;)V
    .locals 0

    .line 185
    iget-object p3, p0, Ltw/shiftcard/clock/Main;->keep:[Z

    aput-boolean p2, p3, p1

    iget-object p2, p0, Ltw/shiftcard/clock/Main;->checked:[Z

    const/4 p3, 0x0

    aput-boolean p3, p2, p1

    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->save()V

    iget-object p1, p0, Ltw/shiftcard/clock/Main;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p1}, Landroid/widget/ScrollView;->getScrollY()I

    move-result p1

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->home(I)V

    return-void
.end method

.method synthetic lambda$21$tw-shiftcard-clock-Main(ILandroid/view/View;)V
    .locals 1

    .line 186
    iget-object p2, p0, Ltw/shiftcard/clock/Main;->checked:[Z

    const/4 v0, 0x1

    aput-boolean v0, p2, p1

    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->save()V

    iget-object p1, p0, Ltw/shiftcard/clock/Main;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p1}, Landroid/widget/ScrollView;->getScrollY()I

    move-result p1

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->home(I)V

    return-void
.end method

.method synthetic lambda$22$tw-shiftcard-clock-Main(ILandroid/view/View;)V
    .locals 0

    .line 191
    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->edit(I)V

    return-void
.end method

.method synthetic lambda$23$tw-shiftcard-clock-Main(ILandroid/view/View;)V
    .locals 0

    .line 191
    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->planDay(I)V

    return-void
.end method

.method synthetic lambda$24$tw-shiftcard-clock-Main(I)V
    .locals 2

    .line 195
    iget-object v0, p0, Ltw/shiftcard/clock/Main;->scroll:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Landroid/widget/ScrollView;->scrollTo(II)V

    return-void
.end method

.method synthetic lambda$25$tw-shiftcard-clock-Main([Ljava/lang/String;ILandroid/widget/TextView;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 218
    const-string p4, ""

    aput-object p4, p1, p2

    invoke-virtual {p0, p4}, Ltw/shiftcard/clock/Main;->choice(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$26$tw-shiftcard-clock-Main([Ljava/lang/String;ILjava/lang/String;Landroid/widget/TextView;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 222
    aput-object p3, p1, p2

    invoke-virtual {p0, p3}, Ltw/shiftcard/clock/Main;->choice(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p5}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method

.method synthetic lambda$27$tw-shiftcard-clock-Main([Ljava/lang/String;ILandroid/view/View;)V
    .locals 0

    .line 230
    check-cast p3, Landroid/widget/TextView;

    invoke-virtual {p0, p1, p2, p3}, Ltw/shiftcard/clock/Main;->codes([Ljava/lang/String;ILandroid/widget/TextView;)V

    return-void
.end method

.method synthetic lambda$28$tw-shiftcard-clock-Main([Ljava/lang/String;I[Landroid/widget/TextView;Landroid/view/View;)V
    .locals 2

    .line 231
    const/4 p4, 0x0

    :goto_0
    const/4 v0, 0x4

    if-lt p4, v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Ltw/shiftcard/clock/Main;->plan:[[Ljava/lang/String;

    add-int/lit8 v1, p2, -0x1

    aget-object v0, v0, v1

    aget-object v0, v0, p4

    aput-object v0, p1, p4

    aget-object v0, p3, p4

    aget-object v1, p1, p4

    invoke-virtual {p0, v1}, Ltw/shiftcard/clock/Main;->choice(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    add-int/lit8 p4, p4, 0x1

    goto :goto_0
.end method

.method synthetic lambda$29$tw-shiftcard-clock-Main(ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 235
    iget-object p2, p0, Ltw/shiftcard/clock/Main;->plan:[[Ljava/lang/String;

    aget-object p2, p2, p1

    const-string p3, ""

    invoke-static {p2, p3}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object p2, p0, Ltw/shiftcard/clock/Main;->applyPlan:[Z

    const/4 p3, 0x0

    aput-boolean p3, p2, p1

    iget-object p2, p0, Ltw/shiftcard/clock/Main;->checked:[Z

    aput-boolean p3, p2, p1

    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->save()V

    iget-object p1, p0, Ltw/shiftcard/clock/Main;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p1}, Landroid/widget/ScrollView;->getScrollY()I

    move-result p1

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->home(I)V

    return-void
.end method

.method synthetic lambda$3$tw-shiftcard-clock-Main(Ltw/shiftcard/clock/Grid;Landroid/view/View;)V
    .locals 0

    .line 93
    iget p2, p0, Ltw/shiftcard/clock/Main;->side:I

    rsub-int/lit8 p2, p2, 0x1

    iput p2, p0, Ltw/shiftcard/clock/Main;->side:I

    iget-object p1, p1, Ltw/shiftcard/clock/Grid;->photo:Landroid/graphics/Bitmap;

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Ltw/shiftcard/clock/Main;->detect(Landroid/graphics/Bitmap;Z)V

    return-void
.end method

.method synthetic lambda$30$tw-shiftcard-clock-Main(I[Ljava/lang/String;Landroid/widget/CheckBox;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 235
    iget-object p4, p0, Ltw/shiftcard/clock/Main;->plan:[[Ljava/lang/String;

    aput-object p2, p4, p1

    iget-object p4, p0, Ltw/shiftcard/clock/Main;->applyPlan:[Z

    invoke-virtual {p3}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p3

    const/4 p5, 0x0

    if-eqz p3, :cond_0

    invoke-virtual {p0, p2}, Ltw/shiftcard/clock/Main;->empty([Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    move p2, p5

    :goto_0
    aput-boolean p2, p4, p1

    iget-object p2, p0, Ltw/shiftcard/clock/Main;->checked:[Z

    aput-boolean p5, p2, p1

    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->save()V

    iget-object p1, p0, Ltw/shiftcard/clock/Main;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p1}, Landroid/widget/ScrollView;->getScrollY()I

    move-result p1

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->home(I)V

    return-void
.end method

.method synthetic lambda$31$tw-shiftcard-clock-Main(Landroid/graphics/Bitmap;Z)V
    .locals 17

    .line 248
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-double v2, v2

    const-wide/high16 v4, 0x4098000000000000L    # 1536.0

    div-double/2addr v4, v2

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    .line 249
    int-to-double v4, v0

    mul-double/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    long-to-int v4, v4

    const/4 v5, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-double v9, v1

    mul-double/2addr v9, v2

    invoke-static {v9, v10}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int v2, v2

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 250
    invoke-static {v8, v4, v2, v5}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v9

    mul-int v3, v4, v2

    new-array v6, v3, [I

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v11, 0x0

    move-object v10, v6

    move v12, v4

    move v15, v4

    move/from16 v16, v2

    invoke-virtual/range {v9 .. v16}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 251
    invoke-virtual {v6}, [I->clone()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [I

    const/4 v11, 0x0

    :goto_0
    if-lt v11, v3, :cond_9

    .line 252
    iget v11, v7, Ltw/shiftcard/clock/Main;->side:I

    .line 253
    add-int/lit8 v3, v11, 0xf

    invoke-static {v6, v4, v2, v3}, Ltw/shiftcard/clock/Find;->find([IIII)Ljava/util/ArrayList;

    move-result-object v3

    .line 254
    nop

    .line 255
    if-eqz p2, :cond_3

    .line 256
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_0

    rsub-int/lit8 v5, v11, 0x1

    move-object v15, v6

    goto :goto_2

    .line 257
    :cond_0
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v12

    const-wide/16 v13, 0x0

    :goto_1
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-nez v15, :cond_2

    .line 258
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v9

    move-object v15, v6

    int-to-double v5, v9

    div-double/2addr v13, v5

    const-wide/high16 v5, 0x4010000000000000L    # 4.0

    cmpl-double v5, v13, v5

    if-lez v5, :cond_1

    const/4 v5, 0x0

    goto :goto_2

    :cond_1
    const-wide/high16 v5, -0x3ff0000000000000L    # -4.0

    cmpg-double v5, v13, v5

    if-gez v5, :cond_4

    const/4 v5, 0x1

    goto :goto_2

    .line 257
    :cond_2
    move-object v15, v6

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ltw/shiftcard/clock/Find$Card;

    iget-object v5, v5, Ltw/shiftcard/clock/Find$Card;->p:[F

    invoke-static {v9, v4, v2, v5}, Ltw/shiftcard/clock/Face;->color([III[F)D

    move-result-wide v5

    add-double/2addr v13, v5

    move-object v6, v15

    const/4 v5, 0x1

    goto :goto_1

    .line 255
    :cond_3
    move-object v15, v6

    .line 259
    :cond_4
    move v5, v11

    :goto_2
    if-ne v5, v11, :cond_5

    goto :goto_3

    :cond_5
    add-int/lit8 v3, v5, 0xf

    move-object v6, v15

    invoke-static {v6, v4, v2, v3}, Ltw/shiftcard/clock/Find;->find([IIII)Ljava/util/ArrayList;

    move-result-object v3

    :goto_3
    move-object v6, v3

    .line 260
    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_6

    .line 261
    new-instance v0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda35;

    move-object v1, v0

    move-object/from16 v2, p0

    move v3, v5

    move v4, v11

    move-object/from16 v5, p1

    invoke-direct/range {v1 .. v6}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda35;-><init>(Ltw/shiftcard/clock/Main;IILandroid/graphics/Bitmap;Ljava/util/ArrayList;)V

    invoke-virtual {v7, v0}, Ltw/shiftcard/clock/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 262
    goto :goto_8

    .line 260
    :cond_6
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ltw/shiftcard/clock/Find$Card;

    const/4 v12, 0x0

    :goto_5
    const/16 v13, 0x8

    if-lt v12, v13, :cond_7

    goto :goto_4

    :cond_7
    iget-object v13, v9, Ltw/shiftcard/clock/Find$Card;->p:[F

    aget v14, v13, v12

    rem-int/lit8 v15, v12, 0x2

    if-nez v15, :cond_8

    int-to-float v15, v0

    int-to-float v10, v4

    div-float/2addr v15, v10

    goto :goto_6

    :cond_8
    int-to-float v10, v1

    int-to-float v15, v2

    div-float v15, v10, v15

    :goto_6
    mul-float/2addr v14, v15

    aput v14, v13, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_5

    .line 251
    :cond_9
    aget v5, v6, v11

    invoke-static {v5}, Landroid/graphics/Color;->green(I)I

    move-result v5

    aput v5, v6, v11
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v11, v11, 0x1

    const/4 v5, 0x1

    goto/16 :goto_0

    .line 262
    :catch_0
    move-exception v0

    goto :goto_7

    :catch_1
    move-exception v0

    :goto_7
    new-instance v0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda36;

    invoke-direct {v0, v7, v8}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda36;-><init>(Ltw/shiftcard/clock/Main;Landroid/graphics/Bitmap;)V

    invoke-virtual {v7, v0}, Ltw/shiftcard/clock/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 263
    :goto_8
    return-void
.end method

.method synthetic lambda$32$tw-shiftcard-clock-Main(IILandroid/graphics/Bitmap;Ljava/util/ArrayList;)V
    .locals 1

    .line 261
    const/4 v0, 0x0

    iput-boolean v0, p0, Ltw/shiftcard/clock/Main;->busy:Z

    iput p1, p0, Ltw/shiftcard/clock/Main;->side:I

    iget p1, p0, Ltw/shiftcard/clock/Main;->side:I

    if-eq p1, p2, :cond_1

    iget p1, p0, Ltw/shiftcard/clock/Main;->side:I

    if-nez p1, :cond_0

    const-string p1, "\u5075\u6e2c\u5230\u6b63\u9762 1\u201315 \u65e5"

    goto :goto_0

    :cond_0
    const-string p1, "\u5075\u6e2c\u5230\u53cd\u9762 16\u201331 \u65e5"

    :goto_0
    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->tell(Ljava/lang/String;)V

    :cond_1
    invoke-virtual {p0, p3, p4}, Ltw/shiftcard/clock/Main;->choose(Landroid/graphics/Bitmap;Ljava/util/ArrayList;)V

    return-void
.end method

.method synthetic lambda$33$tw-shiftcard-clock-Main(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 262
    const/4 v0, 0x0

    iput-boolean v0, p0, Ltw/shiftcard/clock/Main;->busy:Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, p1, v0}, Ltw/shiftcard/clock/Main;->choose(Landroid/graphics/Bitmap;Ljava/util/ArrayList;)V

    return-void
.end method

.method synthetic lambda$34$tw-shiftcard-clock-Main(Ltw/shiftcard/clock/Grid;Landroid/view/View;)V
    .locals 0

    .line 277
    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->preview(Ltw/shiftcard/clock/Grid;)V

    return-void
.end method

.method synthetic lambda$35$tw-shiftcard-clock-Main(Ltw/shiftcard/clock/Grid;Landroid/view/View;)V
    .locals 0

    .line 277
    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->preview(Ltw/shiftcard/clock/Grid;)V

    return-void
.end method

.method synthetic lambda$36$tw-shiftcard-clock-Main(Landroid/view/View;)V
    .locals 1

    .line 280
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->home(I)V

    iget p1, p0, Ltw/shiftcard/clock/Main;->side:I

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Ltw/shiftcard/clock/Main;->pick(IZ)V

    return-void
.end method

.method synthetic lambda$37$tw-shiftcard-clock-Main(Landroid/graphics/Bitmap;Landroid/view/View;)V
    .locals 0

    .line 281
    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->showGrid(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method synthetic lambda$38$tw-shiftcard-clock-Main(Landroid/view/View;)V
    .locals 0

    .line 281
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->home(I)V

    return-void
.end method

.method synthetic lambda$39$tw-shiftcard-clock-Main(Landroid/content/DialogInterface;)V
    .locals 0

    .line 286
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->home(I)V

    return-void
.end method

.method synthetic lambda$4$tw-shiftcard-clock-Main(Ltw/shiftcard/clock/Grid;Landroid/view/View;)V
    .locals 0

    .line 94
    iget-object p2, p1, Ltw/shiftcard/clock/Grid;->photo:Landroid/graphics/Bitmap;

    invoke-virtual {p0, p2}, Ltw/shiftcard/clock/Main;->showGrid(Landroid/graphics/Bitmap;)V

    iget-object p2, p0, Ltw/shiftcard/clock/Main;->grid:Ltw/shiftcard/clock/Grid;

    iget-object p1, p1, Ltw/shiftcard/clock/Grid;->p:[F

    invoke-virtual {p1}, [F->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    iput-object p1, p2, Ltw/shiftcard/clock/Grid;->p:[F

    iget-object p1, p0, Ltw/shiftcard/clock/Main;->grid:Ltw/shiftcard/clock/Grid;

    const/4 p2, 0x4

    iput p2, p1, Ltw/shiftcard/clock/Grid;->count:I

    iget-object p1, p0, Ltw/shiftcard/clock/Main;->grid:Ltw/shiftcard/clock/Grid;

    invoke-virtual {p1}, Ltw/shiftcard/clock/Grid;->invalidate()V

    return-void
.end method

.method synthetic lambda$40$tw-shiftcard-clock-Main(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 286
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->home(I)V

    return-void
.end method

.method synthetic lambda$41$tw-shiftcard-clock-Main(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 286
    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->runScan()V

    return-void
.end method

.method synthetic lambda$42$tw-shiftcard-clock-Main(ILandroid/content/DialogInterface;I)V
    .locals 1

    .line 299
    iget-object p2, p0, Ltw/shiftcard/clock/Main;->keep:[Z

    const/4 p3, 0x0

    aput-boolean p3, p2, p1

    iget-object p2, p0, Ltw/shiftcard/clock/Main;->data:[[Ljava/lang/String;

    aget-object p2, p2, p1

    const-string v0, ""

    invoke-static {p2, v0}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object p2, p0, Ltw/shiftcard/clock/Main;->plan:[[Ljava/lang/String;

    aget-object p2, p2, p1

    invoke-static {p2, v0}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object p2, p0, Ltw/shiftcard/clock/Main;->applyPlan:[Z

    aput-boolean p3, p2, p1

    iget-object p2, p0, Ltw/shiftcard/clock/Main;->checked:[Z

    const/4 p3, 0x1

    aput-boolean p3, p2, p1

    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->save()V

    iget-object p1, p0, Ltw/shiftcard/clock/Main;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p1}, Landroid/widget/ScrollView;->getScrollY()I

    move-result p1

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->home(I)V

    return-void
.end method

.method synthetic lambda$43$tw-shiftcard-clock-Main([Landroid/widget/EditText;Landroid/widget/TextView;[Ljava/lang/String;ILandroid/app/AlertDialog;Landroid/view/View;)V
    .locals 5

    .line 300
    const/4 p6, 0x4

    new-array v0, p6, [Ljava/lang/String;

    const/4 v1, 0x0

    :goto_0
    if-lt v1, p6, :cond_2

    .line 301
    invoke-virtual {p0, v0}, Ltw/shiftcard/clock/Main;->problem([Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "\u8acb\u6aa2\u67e5\u6642\u9593\u3001\u7f3a\u5361\u6216\u91cd\u758a\uff0c\u6bcf\u73ed\u9700\u540c\u65e5\u4e14\u81f3\u5c11 30 \u5206\u9418\u3002"

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 302
    :cond_0
    invoke-static {v0, p3}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result p1

    const/4 p2, 0x1

    if-nez p1, :cond_1

    iget-object p1, p0, Ltw/shiftcard/clock/Main;->data:[[Ljava/lang/String;

    aput-object v0, p1, p4

    iget-object p1, p0, Ltw/shiftcard/clock/Main;->keep:[Z

    aput-boolean p2, p1, p4

    :cond_1
    iget-object p1, p0, Ltw/shiftcard/clock/Main;->checked:[Z

    aput-boolean p2, p1, p4

    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->save()V

    invoke-virtual {p5}, Landroid/app/AlertDialog;->dismiss()V

    iget-object p1, p0, Ltw/shiftcard/clock/Main;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p1}, Landroid/widget/ScrollView;->getScrollY()I

    move-result p1

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->home(I)V

    return-void

    .line 300
    :cond_2
    aget-object v2, p1, v1

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x3

    if-ne v3, v4, :cond_3

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "0"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_3
    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method synthetic lambda$44$tw-shiftcard-clock-Main(Landroid/view/View;)V
    .locals 0

    .line 333
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->home(I)V

    return-void
.end method

.method synthetic lambda$45$tw-shiftcard-clock-Main(Landroid/graphics/Bitmap;Landroid/view/View;)V
    .locals 7

    .line 334
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    const/high16 p2, -0x3d4c0000    # -90.0f

    invoke-virtual {v5, p2}, Landroid/graphics/Matrix;->setRotate(F)V

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v6, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->showGrid(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method synthetic lambda$46$tw-shiftcard-clock-Main(Landroid/view/View;)V
    .locals 1

    .line 335
    iget-object v0, p0, Ltw/shiftcard/clock/Main;->grid:Ltw/shiftcard/clock/Grid;

    invoke-virtual {v0}, Ltw/shiftcard/clock/Grid;->valid()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "\u5148\u6a19\u597d\u56db\u500b\u89d2\uff0c\u5c31\u80fd\u653e\u5927\u6838\u5c0d\u683c\u7dda"

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->tell(Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v0, p0, Ltw/shiftcard/clock/Main;->grid:Ltw/shiftcard/clock/Grid;

    invoke-virtual {v0}, Ltw/shiftcard/clock/Grid;->zoom()V

    check-cast p1, Landroid/widget/TextView;

    iget-object v0, p0, Ltw/shiftcard/clock/Main;->grid:Ltw/shiftcard/clock/Grid;

    iget-object v0, v0, Ltw/shiftcard/clock/Grid;->focus:Landroid/graphics/RectF;

    if-eqz v0, :cond_1

    const-string v0, "\u7e2e\u5c0f"

    goto :goto_0

    :cond_1
    const-string v0, "\u653e\u5927"

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$47$tw-shiftcard-clock-Main(Landroid/widget/TextView;Landroid/view/View;)V
    .locals 1

    .line 337
    iget-object p2, p0, Ltw/shiftcard/clock/Main;->grid:Ltw/shiftcard/clock/Grid;

    const/4 v0, 0x0

    iput v0, p2, Ltw/shiftcard/clock/Grid;->count:I

    iget-object p2, p0, Ltw/shiftcard/clock/Main;->grid:Ltw/shiftcard/clock/Grid;

    const/4 v0, 0x0

    iput-object v0, p2, Ltw/shiftcard/clock/Grid;->focus:Landroid/graphics/RectF;

    const-string p2, "\u653e\u5927"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Ltw/shiftcard/clock/Main;->grid:Ltw/shiftcard/clock/Grid;

    invoke-virtual {p1}, Ltw/shiftcard/clock/Grid;->invalidate()V

    return-void
.end method

.method synthetic lambda$48$tw-shiftcard-clock-Main(Landroid/view/View;)V
    .locals 0

    .line 339
    iget-object p1, p0, Ltw/shiftcard/clock/Main;->grid:Ltw/shiftcard/clock/Grid;

    invoke-virtual {p1}, Ltw/shiftcard/clock/Grid;->valid()Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "\u8acb\u4f9d\u9806\u5e8f\u9078\u597d\u540c\u4e00\u5f35\u6253\u5361\u8868\u7684\u56db\u500b\u89d2"

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->tell(Ljava/lang/String;)V

    return-void

    .line 341
    :cond_0
    iget-object p1, p0, Ltw/shiftcard/clock/Main;->grid:Ltw/shiftcard/clock/Grid;

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->preview(Ltw/shiftcard/clock/Grid;)V

    return-void
.end method

.method synthetic lambda$5$tw-shiftcard-clock-Main(Ltw/shiftcard/clock/Grid;Landroid/view/View;)V
    .locals 0

    .line 95
    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->startCard(Ltw/shiftcard/clock/Grid;)V

    return-void
.end method

.method synthetic lambda$50$tw-shiftcard-clock-Main(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 353
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->setName(Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->home(I)V

    return-void
.end method

.method synthetic lambda$52$tw-shiftcard-clock-Main(Ljava/util/ArrayList;[Z[[Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 4

    .line 365
    const/4 p4, 0x0

    move p5, p4

    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p5, v0, :cond_0

    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->save()V

    invoke-virtual {p0, p4}, Ltw/shiftcard/clock/Main;->home(I)V

    return-void

    :cond_0
    aget-boolean v0, p2, p5

    if-eqz v0, :cond_1

    invoke-virtual {p1, p5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    div-int/lit8 v0, v0, 0x4

    invoke-virtual {p1, p5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    rem-int/lit8 v1, v1, 0x4

    iget-object v2, p0, Ltw/shiftcard/clock/Main;->data:[[Ljava/lang/String;

    aget-object v2, v2, v0

    iget v3, p0, Ltw/shiftcard/clock/Main;->side:I

    mul-int/lit8 v3, v3, 0xf

    sub-int/2addr v0, v3

    aget-object v0, p3, v0

    aget-object v0, v0, v1

    aput-object v0, v2, v1

    :cond_1
    add-int/lit8 p5, p5, 0x1

    goto :goto_0
.end method

.method synthetic lambda$53$tw-shiftcard-clock-Main(ZLtw/shiftcard/clock/Grid;)V
    .locals 23

    .line 372
    move-object/from16 v8, p0

    move-object/from16 v9, p2

    if-eqz p1, :cond_0

    :try_start_0
    iget-object v0, v9, Ltw/shiftcard/clock/Grid;->photo:Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_0
    const/16 v0, 0x80

    invoke-virtual {v9, v0}, Ltw/shiftcard/clock/Grid;->warp(I)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_0
    move-object v3, v0

    iget v0, v9, Ltw/shiftcard/clock/Grid;->rows:I

    mul-int/lit8 v0, v0, 0x40

    const/4 v1, 0x1

    const/16 v2, 0x200

    invoke-static {v3, v2, v0, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    iget v2, v9, Ltw/shiftcard/clock/Grid;->rows:I

    mul-int/lit8 v2, v2, 0x18

    const/16 v4, 0xc0

    invoke-static {v0, v4, v2, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 373
    new-instance v2, Ltw/shiftcard/clock/Read;

    invoke-virtual/range {p0 .. p0}, Ltw/shiftcard/clock/Main;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    const-string v5, "clock.bin"

    invoke-virtual {v4, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v2, v4}, Ltw/shiftcard/clock/Read;-><init>(Ljava/io/InputStream;)V

    .line 374
    iget v4, v9, Ltw/shiftcard/clock/Grid;->rows:I

    const/4 v5, 0x2

    new-array v5, v5, [I

    const/4 v6, 0x4

    aput v6, v5, v1

    const/4 v7, 0x0

    aput v4, v5, v7

    const-class v4, Ljava/lang/String;

    invoke-static {v4, v5}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[Ljava/lang/String;

    const/16 v5, 0x480

    new-array v15, v5, [I

    .line 375
    move v14, v7

    :goto_1
    iget v10, v9, Ltw/shiftcard/clock/Grid;->rows:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_7
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_6

    if-lt v14, v10, :cond_b

    .line 380
    :try_start_1
    invoke-static {v8, v3, v4}, Ltw/shiftcard/clock/Edge;->read(Landroid/content/Context;Landroid/graphics/Bitmap;[[Ljava/lang/String;)[[Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_0

    move-object v4, v0

    goto :goto_3

    :catch_0
    move-exception v0

    goto :goto_2

    :catch_1
    move-exception v0

    goto :goto_2

    :catch_2
    move-exception v0

    .line 381
    :goto_2
    :try_start_2
    new-instance v0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda30;

    invoke-direct {v0, v8}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda30;-><init>(Ltw/shiftcard/clock/Main;)V

    invoke-virtual {v8, v0}, Ltw/shiftcard/clock/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 382
    :goto_3
    nop

    .line 383
    move v0, v7

    :goto_4
    array-length v2, v4

    if-lt v0, v2, :cond_a

    .line 384
    array-length v0, v4

    move v1, v7

    move v10, v1

    :goto_5
    if-lt v1, v0, :cond_7

    .line 385
    if-eqz p1, :cond_1

    new-instance v0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda31;

    invoke-direct {v0, v8, v4}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda31;-><init>(Ltw/shiftcard/clock/Main;[[Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ltw/shiftcard/clock/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 386
    :cond_1
    if-nez v10, :cond_2

    new-instance v0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda32;

    invoke-direct {v0, v8, v9}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda32;-><init>(Ltw/shiftcard/clock/Main;Ltw/shiftcard/clock/Grid;)V

    invoke-virtual {v8, v0}, Ltw/shiftcard/clock/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 387
    :cond_2
    const/4 v5, 0x0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_7
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2 .. :try_end_2} :catch_6

    .line 388
    :try_start_3
    invoke-virtual/range {p0 .. p0}, Ltw/shiftcard/clock/Main;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v0, 0x0
    new-array v0, v0, [Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_5
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_7

    :catch_3
    move-exception v0

    goto :goto_6

    :catch_4
    move-exception v0

    goto :goto_6

    :catch_5
    move-exception v0

    :goto_6
    :try_start_4
    new-array v0, v7, [Ljava/lang/String;

    :goto_7
    move-object v6, v0

    .line 389
    nop

    .line 390
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Ltw/shiftcard/clock/Main;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "temp.png"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_7
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4 .. :try_end_4} :catch_6

    const/4 v1, 0x0

    :try_start_5
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    sget-object v7, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v11, 0x64

    invoke-virtual {v3, v7, v11, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v7
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    if-eqz v7, :cond_4

    :try_start_7
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 391
    :try_start_8
    iget v1, v8, Ltw/shiftcard/clock/Main;->side:I

    invoke-virtual {v8, v1}, Ltw/shiftcard/clock/Main;->file(I)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 392
    new-instance v0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda33;

    move-object v1, v0

    move-object/from16 v2, p0

    move v7, v10

    invoke-direct/range {v1 .. v7}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda33;-><init>(Ltw/shiftcard/clock/Main;Landroid/graphics/Bitmap;[[Ljava/lang/String;Landroid/graphics/Bitmap;[Ljava/lang/String;I)V

    invoke-virtual {v8, v0}, Ltw/shiftcard/clock/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 396
    goto/16 :goto_d

    .line 391
    :cond_3
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_7
    .catch Ljava/lang/OutOfMemoryError; {:try_start_8 .. :try_end_8} :catch_6

    .line 390
    :cond_4
    :try_start_9
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    :catchall_0
    move-exception v0

    move-object v1, v0

    :try_start_a
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    throw v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    :catchall_1
    move-exception v0

    if-eqz v1, :cond_5

    if-eq v1, v0, :cond_6

    :try_start_b
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_8

    :cond_5
    move-object v1, v0

    :cond_6
    :goto_8
    throw v1

    .line 384
    :cond_7
    aget-object v2, v4, v1

    array-length v5, v2

    move v11, v7

    :goto_9
    if-lt v11, v5, :cond_8

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_5

    :cond_8
    aget-object v12, v2, v11

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    if-ne v12, v6, :cond_9

    add-int/lit8 v10, v10, 0x1

    :cond_9
    add-int/lit8 v11, v11, 0x1

    goto :goto_9

    .line 383
    :cond_a
    aget-object v2, v4, v0

    invoke-virtual {v8, v3, v0, v2, v1}, Ltw/shiftcard/clock/Main;->ignoreBlank(Landroid/graphics/Bitmap;I[Ljava/lang/String;Z)I

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_4

    .line 375
    :cond_b
    move v13, v7

    :goto_a
    if-lt v13, v6, :cond_c

    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_1

    .line 376
    :cond_c
    mul-int/lit8 v16, v13, 0x30

    mul-int/lit8 v17, v14, 0x18

    const/16 v18, 0x30

    const/16 v19, 0x18

    const/4 v12, 0x0

    const/16 v20, 0x30

    move-object v10, v0

    move-object v11, v15

    move/from16 v21, v13

    move/from16 v13, v20

    move/from16 v20, v14

    move/from16 v14, v16

    move-object/from16 v22, v15

    move/from16 v15, v17

    move/from16 v16, v18

    move/from16 v17, v19

    invoke-virtual/range {v10 .. v17}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 377
    new-array v10, v5, [F

    move v11, v7

    :goto_b
    if-lt v11, v5, :cond_d

    .line 378
    aget-object v11, v4, v20

    invoke-virtual {v2, v10}, Ltw/shiftcard/clock/Read;->check([F)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v11, v21

    .line 375
    add-int/lit8 v13, v21, 0x1

    move/from16 v14, v20

    move-object/from16 v15, v22

    goto :goto_a

    .line 377
    :cond_d
    aget v12, v22, v11

    invoke-static {v12}, Landroid/graphics/Color;->green(I)I

    move-result v12

    int-to-float v12, v12

    aput v12, v10, v11
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_7
    .catch Ljava/lang/OutOfMemoryError; {:try_start_b .. :try_end_b} :catch_6

    add-int/lit8 v11, v11, 0x1

    goto :goto_b

    .line 396
    :catch_6
    move-exception v0

    goto :goto_c

    :catch_7
    move-exception v0

    :goto_c
    new-instance v0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda34;

    invoke-direct {v0, v8, v9}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda34;-><init>(Ltw/shiftcard/clock/Main;Ltw/shiftcard/clock/Grid;)V

    invoke-virtual {v8, v0}, Ltw/shiftcard/clock/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 397
    :goto_d
    return-void
.end method

.method synthetic lambda$54$tw-shiftcard-clock-Main()V
    .locals 1

    .line 381
    const-string v0, "\u65b0\u7248\u6642\u9593\u6a21\u578b\u7121\u6cd5\u8f09\u5165\uff0c\u5df2\u6539\u7528\u820a\u7248\u8fa8\u8b58\uff0c\u8acb\u4ed4\u7d30\u6838\u5c0d\u3002"

    invoke-virtual {p0, v0}, Ltw/shiftcard/clock/Main;->tell(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$55$tw-shiftcard-clock-Main([[Ljava/lang/String;)V
    .locals 0

    .line 385
    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->compareRead([[Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$56$tw-shiftcard-clock-Main(Ltw/shiftcard/clock/Grid;)V
    .locals 1

    .line 386
    const/4 v0, 0x0

    iput-boolean v0, p0, Ltw/shiftcard/clock/Main;->busy:Z

    iget-object p1, p1, Ltw/shiftcard/clock/Grid;->photo:Landroid/graphics/Bitmap;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, p1, v0}, Ltw/shiftcard/clock/Main;->choose(Landroid/graphics/Bitmap;Ljava/util/ArrayList;)V

    const-string p1, "\u672a\u8b80\u5230\u5b8c\u6574\u6642\u9593\uff0c\u8acb\u6539\u7528\u6e05\u6670\u8fd1\u62cd\u3002\u539f\u8cc7\u6599\u5df2\u4fdd\u7559\u3002"

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->tell(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$57$tw-shiftcard-clock-Main(Landroid/graphics/Bitmap;[[Ljava/lang/String;Landroid/graphics/Bitmap;[Ljava/lang/String;I)V
    .locals 4

    .line 393
    iget-object v0, p0, Ltw/shiftcard/clock/Main;->scans:[Landroid/graphics/Bitmap;

    iget v1, p0, Ltw/shiftcard/clock/Main;->side:I

    aput-object p1, v0, v1

    const/4 p1, 0x0

    move v0, p1

    :goto_0
    array-length v1, p2

    if-lt v0, v1, :cond_0

    .line 394
    iput-object p3, p0, Ltw/shiftcard/clock/Main;->namePhoto:Landroid/graphics/Bitmap;

    iput-object p4, p0, Ltw/shiftcard/clock/Main;->suggestions:[Ljava/lang/String;

    const/4 p2, -0x1

    iput p2, p0, Ltw/shiftcard/clock/Main;->opened:I

    iput p1, p0, Ltw/shiftcard/clock/Main;->filter:I

    .line 395
    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->save()V

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->home(I)V



    return-void

    .line 393
    :cond_0
    iget-object v1, p0, Ltw/shiftcard/clock/Main;->keep:[Z

    iget v2, p0, Ltw/shiftcard/clock/Main;->side:I

    mul-int/lit8 v2, v2, 0xf

    add-int/2addr v2, v0

    aput-boolean p1, v1, v2

    iget-object v1, p0, Ltw/shiftcard/clock/Main;->data:[[Ljava/lang/String;

    iget v2, p0, Ltw/shiftcard/clock/Main;->side:I

    mul-int/lit8 v2, v2, 0xf

    add-int/2addr v2, v0

    aget-object v3, p2, v0

    aput-object v3, v1, v2

    iget-object v1, p0, Ltw/shiftcard/clock/Main;->checked:[Z

    iget v2, p0, Ltw/shiftcard/clock/Main;->side:I

    mul-int/lit8 v2, v2, 0xf

    add-int/2addr v2, v0

    aput-boolean p1, v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method synthetic lambda$58$tw-shiftcard-clock-Main(Ltw/shiftcard/clock/Grid;)V
    .locals 1

    .line 396
    const/4 v0, 0x0

    iput-boolean v0, p0, Ltw/shiftcard/clock/Main;->busy:Z

    iget-object p1, p1, Ltw/shiftcard/clock/Grid;->photo:Landroid/graphics/Bitmap;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, p1, v0}, Ltw/shiftcard/clock/Main;->choose(Landroid/graphics/Bitmap;Ljava/util/ArrayList;)V

    const-string p1, "\u8fa8\u8b58\u5931\u6557\uff0c\u8acb\u78ba\u8a8d\u53ef\u7528\u7a7a\u9593\u6216\u63db\u5f35\u6e05\u6670\u7167\u7247"

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->tell(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$6$tw-shiftcard-clock-Main(Ljava/util/ArrayList;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 103
    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->edit(I)V

    return-void
.end method

.method synthetic lambda$8$tw-shiftcard-clock-Main(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 123
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->setName(Ljava/lang/String;)V

    iget-object p1, p0, Ltw/shiftcard/clock/Main;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p1}, Landroid/widget/ScrollView;->getScrollY()I

    move-result p1

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->home(I)V

    return-void
.end method

.method synthetic lambda$9$tw-shiftcard-clock-Main(ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 127
    const/4 p2, 0x2

    if-ne p3, p2, :cond_0

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->retry(I)V

    goto :goto_1

    :cond_0
    if-nez p3, :cond_1

    const/4 p2, 0x1

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {p0, p1, p2}, Ltw/shiftcard/clock/Main;->pick(IZ)V

    :goto_1
    return-void
.end method

.method lateAt(II)I
    .locals 2

    .line 107
    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->punches(I)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, p2

    iget-object v1, p0, Ltw/shiftcard/clock/Main;->plan:[[Ljava/lang/String;

    aget-object p1, v1, p1

    aget-object p1, p1, p2

    invoke-static {p2, v0, p1}, Ltw/shiftcard/clock/Times;->late(ILjava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method lateSummary()V
    .locals 9

    .line 97
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 98
    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    move v5, v4

    :goto_0
    const/16 v6, 0x1f

    if-lt v3, v6, :cond_1

    .line 102
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v0, "\u76ee\u524d\u6c92\u6709\u9072\u5230\u7d00\u9304"

    invoke-virtual {p0, v0}, Ltw/shiftcard/clock/Main;->tell(Ljava/lang/String;)V

    return-void

    .line 103
    :cond_0
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u9072\u5230 "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u6b21\uff0c\u5171 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u5206\u9418\uff0c\u7591\u4f3c "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    sub-int/2addr v6, v4

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u6b21"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/CharSequence;

    new-instance v2, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda39;

    invoke-direct {v2, p0, v1}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda39;-><init>(Ltw/shiftcard/clock/Main;Ljava/util/ArrayList;)V

    invoke-virtual {v3, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u8fd4\u56de"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 98
    :cond_1
    move v6, v2

    :goto_1
    const/4 v7, 0x4

    if-lt v6, v7, :cond_2

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 99
    :cond_2
    invoke-virtual {p0, v3}, Ltw/shiftcard/clock/Main;->punches(I)[Ljava/lang/String;

    move-result-object v7

    aget-object v7, v7, v6

    iget-object v8, p0, Ltw/shiftcard/clock/Main;->plan:[[Ljava/lang/String;

    aget-object v8, v8, v3

    aget-object v8, v8, v6

    invoke-static {v6, v7, v8}, Ltw/shiftcard/clock/Times;->late(ILjava/lang/String;Ljava/lang/String;)I

    move-result v7

    if-gtz v7, :cond_3

    goto :goto_2

    .line 100
    :cond_3
    iget-object v8, p0, Ltw/shiftcard/clock/Main;->plan:[[Ljava/lang/String;

    aget-object v8, v8, v3

    aget-object v8, v8, v6

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_4

    add-int/lit8 v4, v4, 0x1

    add-int/2addr v5, v7

    .line 101
    :cond_4
    new-instance v7, Ljava/lang/StringBuilder;

    add-int/lit8 v8, v3, 0x1

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v8, " \u65e5  \u00b7  "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {p0, v3, v6}, Ltw/shiftcard/clock/Main;->detail(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 98
    :goto_2
    add-int/lit8 v6, v6, 0x2

    goto :goto_1
.end method

.method mode(Z)V
    .locals 2

    .line 66
    iget-boolean v0, p0, Ltw/shiftcard/clock/Main;->exact:Z

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    iput-boolean p1, p0, Ltw/shiftcard/clock/Main;->exact:Z

    iget-object v0, p0, Ltw/shiftcard/clock/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "exact"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->home(I)V

    return-void
.end method

.method net(I)I
    .locals 0

    .line 202
    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->used(I)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ltw/shiftcard/clock/Read;->day([Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 322
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 323
    const/4 v0, -0x1

    const/4 v1, 0x1

    if-eq p2, v0, :cond_1

    if-ne p1, v1, :cond_0

    invoke-static {p0}, Ltw/shiftcard/clock/CameraFile;->file(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    :cond_0
    return-void

    .line 324
    :cond_1
    if-ne p1, v1, :cond_2

    :try_start_0
    sget-object p2, Ltw/shiftcard/clock/CameraFile;->URI:Landroid/net/Uri;

    goto :goto_0

    :cond_2
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    :goto_0
    invoke-virtual {p0, p2}, Ltw/shiftcard/clock/Main;->decode(Landroid/net/Uri;)Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-virtual {p0, p2}, Ltw/shiftcard/clock/Main;->detect(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 325
    if-ne p1, v1, :cond_3

    goto :goto_2

    :catchall_0
    move-exception p2

    goto :goto_3

    .line 324
    :catch_0
    move-exception p2

    goto :goto_1

    :catch_1
    move-exception p2

    :goto_1
    :try_start_1
    const-string p2, "\u8b80\u4e0d\u5230\u5f71\u50cf\uff0c\u8acb\u6539\u7528 JPG \u6216\u7e2e\u5c0f\u7167\u7247\u5f8c\u91cd\u8a66"

    invoke-virtual {p0, p2}, Ltw/shiftcard/clock/Main;->tell(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 325
    if-ne p1, v1, :cond_3

    :goto_2
    invoke-static {p0}, Ltw/shiftcard/clock/CameraFile;->file(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    :cond_3
    return-void

    :goto_3
    if-ne p1, v1, :cond_4

    invoke-static {p0}, Ltw/shiftcard/clock/CameraFile;->file(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    :cond_4
    throw p2
.end method

.method public onBackPressed()V
    .locals 1

    .line 398
    iget-boolean v0, p0, Ltw/shiftcard/clock/Main;->busy:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Ltw/shiftcard/clock/Main;->selecting:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Ltw/shiftcard/clock/Main;->grid:Ltw/shiftcard/clock/Grid;

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ltw/shiftcard/clock/Main;->home(I)V

    :goto_1
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 11

    .line 32
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->getWindow()Landroid/view/Window;

    move-result-object p1

    sget v0, Ltw/shiftcard/clock/Main;->bg:I

    invoke-virtual {p1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->getWindow()Landroid/view/Window;

    move-result-object p1

    sget v0, Ltw/shiftcard/clock/Main;->bg:I

    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x2010

    invoke-virtual {p1, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 33
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->box(Z)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Ltw/shiftcard/clock/Main;->root:Landroid/widget/LinearLayout;

    iget-object v0, p0, Ltw/shiftcard/clock/Main;->root:Landroid/widget/LinearLayout;

    sget v1, Ltw/shiftcard/clock/Main;->bg:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    iget-object v0, p0, Ltw/shiftcard/clock/Main;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Ltw/shiftcard/clock/Main;->setContentView(Landroid/view/View;)V

    .line 34
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Ltw/shiftcard/clock/Main;->root:Landroid/widget/LinearLayout;

    new-instance v1, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda37;

    invoke-direct {v1}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda37;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 35
    :cond_0
    const-string v0, "work"

    invoke-virtual {p0, v0, p1}, Ltw/shiftcard/clock/Main;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Ltw/shiftcard/clock/Main;->prefs:Landroid/content/SharedPreferences;

    iget-object v0, p0, Ltw/shiftcard/clock/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "person"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ltw/shiftcard/clock/Main;->person:Ljava/lang/String;

    iget-object v0, p0, Ltw/shiftcard/clock/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "side"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ltw/shiftcard/clock/Main;->side:I

    .line 36
    move v0, p1

    :goto_0
    const-string v1, "_"

    const/4 v3, 0x4

    const/16 v4, 0x1f

    if-lt v0, v4, :cond_a

    .line 37
    move v0, p1

    :goto_1
    const/4 v5, 0x2

    if-lt v0, v5, :cond_8

    .line 38
    iget-object v0, p0, Ltw/shiftcard/clock/Main;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "exact"

    invoke-interface {v0, v6, p1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ltw/shiftcard/clock/Main;->exact:Z

    .line 39
    move v6, p1

    :goto_2
    if-lt v6, v4, :cond_6

    .line 40
    nop

    .line 41
    move v0, p1

    move v1, v0

    :goto_3
    if-lt v0, v5, :cond_2

    .line 46
    if-lez v1, :cond_1

    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->save()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u5df2\u5c07 "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u683c\u6c92\u6709\u7b46\u8de1\u7684\u5f85\u88dc\u9805\u76ee\u6539\u70ba\u7a7a\u767d"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ltw/shiftcard/clock/Main;->tell(Ljava/lang/String;)V

    .line 47
    :cond_1
    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->home(I)V

    return-void

    .line 41
    :cond_2
    iget-object v2, p0, Ltw/shiftcard/clock/Main;->scans:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v0

    if-eqz v2, :cond_5

    .line 42
    move v2, p1

    :goto_4
    add-int/lit8 v3, v0, 0xf

    if-lt v2, v3, :cond_3

    goto :goto_5

    .line 43
    :cond_3
    mul-int/lit8 v3, v0, 0xf

    add-int/2addr v3, v2

    .line 44
    iget-object v4, p0, Ltw/shiftcard/clock/Main;->checked:[Z

    aget-boolean v4, v4, v3

    if-nez v4, :cond_4

    iget-object v4, p0, Ltw/shiftcard/clock/Main;->keep:[Z

    aget-boolean v4, v4, v3

    if-nez v4, :cond_4

    iget-object v4, p0, Ltw/shiftcard/clock/Main;->scans:[Landroid/graphics/Bitmap;

    aget-object v4, v4, v0

    iget-object v6, p0, Ltw/shiftcard/clock/Main;->data:[[Ljava/lang/String;

    aget-object v3, v6, v3

    invoke-virtual {p0, v4, v2, v3, p1}, Ltw/shiftcard/clock/Main;->ignoreBlank(Landroid/graphics/Bitmap;I[Ljava/lang/String;Z)I

    move-result v3

    add-int/2addr v1, v3

    .line 42
    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 41
    :cond_5
    :goto_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 39
    :cond_6
    iget-object v0, p0, Ltw/shiftcard/clock/Main;->applyPlan:[Z

    iget-object v7, p0, Ltw/shiftcard/clock/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "use"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8, p1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    aput-boolean v7, v0, v6

    move v0, p1

    :goto_6
    if-lt v0, v3, :cond_7

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_7
    iget-object v7, p0, Ltw/shiftcard/clock/Main;->plan:[[Ljava/lang/String;

    aget-object v7, v7, v6

    iget-object v8, p0, Ltw/shiftcard/clock/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "plan"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 37
    :cond_8
    invoke-virtual {p0, v0}, Ltw/shiftcard/clock/Main;->file(I)Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_9

    iget-object v5, p0, Ltw/shiftcard/clock/Main;->scans:[Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0}, Ltw/shiftcard/clock/Main;->file(I)Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v6

    aput-object v6, v5, v0

    :cond_9
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1

    .line 36
    :cond_a
    iget-object v4, p0, Ltw/shiftcard/clock/Main;->checked:[Z

    iget-object v5, p0, Ltw/shiftcard/clock/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "ok"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6, p1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    aput-boolean v5, v4, v0

    iget-object v4, p0, Ltw/shiftcard/clock/Main;->keep:[Z

    iget-object v5, p0, Ltw/shiftcard/clock/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "keep"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Ltw/shiftcard/clock/Main;->checked:[Z

    aget-boolean v7, v7, v0

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    aput-boolean v5, v4, v0

    move v4, p1

    :goto_7
    if-lt v4, v3, :cond_b

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_b
    iget-object v5, p0, Ltw/shiftcard/clock/Main;->data:[[Ljava/lang/String;

    aget-object v5, v5, v0

    iget-object v6, p0, Ltw/shiftcard/clock/Main;->prefs:Landroid/content/SharedPreferences;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_7
.end method

.method pad(Landroid/view/View;II)V
    .locals 2

    .line 22
    invoke-virtual {p0, p2}, Ltw/shiftcard/clock/Main;->dp(I)I

    move-result v0

    invoke-virtual {p0, p3}, Ltw/shiftcard/clock/Main;->dp(I)I

    move-result v1

    invoke-virtual {p0, p2}, Ltw/shiftcard/clock/Main;->dp(I)I

    move-result p2

    invoke-virtual {p0, p3}, Ltw/shiftcard/clock/Main;->dp(I)I

    move-result p3

    invoke-virtual {p1, v0, v1, p2, p3}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

.method part(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    .locals 4

    .line 26
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, p3}, Ltw/shiftcard/clock/Main;->dp(I)I

    move-result p3

    iput p3, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method pick(IZ)V
    .locals 2

    .line 304
    iput p1, p0, Ltw/shiftcard/clock/Main;->side:I

    iget-object v0, p0, Ltw/shiftcard/clock/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "side"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 305
    if-eqz p2, :cond_0

    .line 306
    :try_start_0
    invoke-static {p0}, Ltw/shiftcard/clock/CameraFile;->file(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 307
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.media.action.IMAGE_CAPTURE"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string p2, "output"

    sget-object v0, Ltw/shiftcard/clock/CameraFile;->URI:Landroid/net/Uri;

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object p1

    .line 308
    const-string p2, "photo"

    sget-object v0, Ltw/shiftcard/clock/CameraFile;->URI:Landroid/net/Uri;

    invoke-static {p2, v0}, Landroid/content/ClipData;->newRawUri(Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    const/4 p2, 0x3

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2}, Ltw/shiftcard/clock/Main;->startActivityForResult(Landroid/content/Intent;I)V

    .line 309
    goto :goto_0

    :cond_0
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string p2, "android.intent.category.OPENABLE"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string p2, "image/*"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/4 p2, 0x2

    invoke-virtual {p0, p1, p2}, Ltw/shiftcard/clock/Main;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 310
    goto :goto_0

    :catch_0
    move-exception p1

    const-string p1, "\u7121\u6cd5\u958b\u555f\uff0c\u8acb\u6539\u7528\u76f8\u7c3f\u532f\u5165\u7167\u7247"

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->tell(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method planDay(I)V
    .locals 12

    .line 226
    iget-object v0, p0, Ltw/shiftcard/clock/Main;->plan:[[Ljava/lang/String;

    aget-object v0, v0, p1

    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ltw/shiftcard/clock/Main;->box(Z)Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v3, 0xf

    const/16 v4, 0x8

    invoke-virtual {p0, v2, v3, v4}, Ltw/shiftcard/clock/Main;->pad(Landroid/view/View;II)V

    .line 227
    const/16 v5, 0xe

    sget v6, Ltw/shiftcard/clock/Main;->gray:I

    const-string v7, "\u9ede\u9078\u7576\u5929\u73ed\u5225\u3002\u672a\u6307\u5b9a\u7684\u683c\u5b50\u6cbf\u7528\u6253\u5361\u63db\u7b97\uff0c\u539f\u59cb\u6642\u9593\u6703\u4fdd\u7559\u3002"

    invoke-virtual {p0, v7, v5, v6, v1}, Ltw/shiftcard/clock/Main;->t(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v5

    const/4 v6, 0x2

    invoke-virtual {p0, v2, v5, v6}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 228
    const/4 v5, 0x4

    new-array v6, v5, [Landroid/widget/TextView;

    .line 229
    move v7, v1

    :goto_0
    const/4 v8, 0x1

    if-lt v7, v5, :cond_2

    .line 231
    if-lez p1, :cond_0

    iget-object v3, p0, Ltw/shiftcard/clock/Main;->plan:[[Ljava/lang/String;

    add-int/lit8 v7, p1, -0x1

    aget-object v3, v3, v7

    invoke-virtual {p0, v3}, Ltw/shiftcard/clock/Main;->empty([Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    new-instance v3, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, v0, p1, v6}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda1;-><init>(Ltw/shiftcard/clock/Main;[Ljava/lang/String;I[Landroid/widget/TextView;)V

    const-string v6, "\u6cbf\u7528\u524d\u4e00\u5929\u7684\u4ee3\u78bc"

    invoke-virtual {p0, v6, v1, v3}, Ltw/shiftcard/clock/Main;->button(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {p0, v2, v3, v4}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 232
    :cond_0
    new-instance v3, Landroid/widget/CheckBox;

    invoke-direct {v3, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    const-string v4, "\u7528\u6307\u5b9a\u73ed\u5225\u4fee\u6b63\u5de5\u6642"

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    iget-object v4, p0, Ltw/shiftcard/clock/Main;->plan:[[Ljava/lang/String;

    aget-object v4, v4, p1

    invoke-virtual {p0, v4}, Ltw/shiftcard/clock/Main;->empty([Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    iget-object v4, p0, Ltw/shiftcard/clock/Main;->applyPlan:[Z

    aget-boolean v4, v4, p1

    if-nez v4, :cond_1

    move v8, v1

    :cond_1
    invoke-virtual {v3, v8}, Landroid/widget/CheckBox;->setChecked(Z)V

    sget v4, Ltw/shiftcard/clock/Main;->ink:I

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setTextColor(I)V

    const/16 v4, 0xa

    invoke-virtual {p0, v2, v3, v4}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 233
    const/16 v4, 0xd

    sget v6, Ltw/shiftcard/clock/Main;->gray:I

    const-string v7, "\u53d6\u6d88\u52fe\u9078\u53ef\u53ea\u6bd4\u5c0d\u6392\u73ed\u3002\u52fe\u9078\u6642\u5373\u4f7f\u7f3a\u5361\uff0c\u6307\u5b9a\u7684\u6642\u9593\u4e5f\u6703\u7d0d\u5165\u66ab\u8a08\u3002"

    invoke-virtual {p0, v7, v4, v6, v1}, Ltw/shiftcard/clock/Main;->t(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p0, v2, v1, v5}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 234
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 235
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v4, Ljava/lang/StringBuilder;

    add-int/lit8 v5, p1, 0x1

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, " \u65e5  \u00b7  \u6392\u73ed\u4ee3\u78bc"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u53d6\u6d88"

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p1}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda2;-><init>(Ltw/shiftcard/clock/Main;I)V

    const-string v4, "\u6e05\u9664\u73ed\u5225"

    invoke-virtual {v1, v4, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p1, v0, v3}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda3;-><init>(Ltw/shiftcard/clock/Main;I[Ljava/lang/String;Landroid/widget/CheckBox;)V

    const-string p1, "\u5132\u5b58"

    invoke-virtual {v1, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 229
    :cond_2
    invoke-virtual {p0, v8}, Ltw/shiftcard/clock/Main;->box(Z)Landroid/widget/LinearLayout;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    iget-object v11, p0, Ltw/shiftcard/clock/Main;->names:[Ljava/lang/String;

    aget-object v11, v11, v7

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v11, "  "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->punches(I)[Ljava/lang/String;

    move-result-object v11

    aget-object v11, v11, v7

    invoke-static {v11}, Ltw/shiftcard/clock/Main;->fmt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    sget v11, Ltw/shiftcard/clock/Main;->ink:I

    invoke-virtual {p0, v10, v3, v11, v8}, Ltw/shiftcard/clock/Main;->t(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {p0, v9, v8, v1}, Ltw/shiftcard/clock/Main;->part(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 230
    aget-object v8, v0, v7

    invoke-virtual {p0, v8}, Ltw/shiftcard/clock/Main;->choice(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v10, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda0;

    invoke-direct {v10, p0, v0, v7}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda0;-><init>(Ltw/shiftcard/clock/Main;[Ljava/lang/String;I)V

    invoke-virtual {p0, v8, v1, v10}, Ltw/shiftcard/clock/Main;->button(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v8

    aput-object v8, v6, v7

    aget-object v8, v6, v7

    invoke-virtual {p0, v9, v8, v5}, Ltw/shiftcard/clock/Main;->part(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    invoke-virtual {p0, v2, v9, v4}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 229
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0
.end method

.method preview(Ltw/shiftcard/clock/Grid;)V
    .locals 28

    .line 72
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iput-object v1, v0, Ltw/shiftcard/clock/Main;->grid:Ltw/shiftcard/clock/Grid;

    const/4 v2, 0x1

    iput-boolean v2, v0, Ltw/shiftcard/clock/Main;->selecting:Z

    iget-object v3, v0, Ltw/shiftcard/clock/Main;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 73
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ltw/shiftcard/clock/Main;->box(Z)Landroid/widget/LinearLayout;

    move-result-object v4

    const/16 v5, 0xf

    const/16 v6, 0xa

    invoke-virtual {v0, v4, v5, v6}, Ltw/shiftcard/clock/Main;->pad(Landroid/view/View;II)V

    iget v7, v0, Ltw/shiftcard/clock/Main;->side:I

    if-nez v7, :cond_0

    const-string v7, "\u6b63\u9762   \u00b7   1\u201315 \u65e5"

    goto :goto_0

    :cond_0
    const-string v7, "\u53cd\u9762   \u00b7   16\u201331 \u65e5"

    :goto_0
    const/16 v8, 0x15

    sget v9, Ltw/shiftcard/clock/Main;->ink:I

    invoke-virtual {v0, v7, v8, v9, v2}, Ltw/shiftcard/clock/Main;->t(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v0, v4, v7, v3}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 74
    const-string v7, "\u78ba\u8a8d\u7da0\u7dda\u6cbf\u8457\u5361\u7247\u683c\u7dda\uff0c\u5de6\u5074\u65e5\u671f\u9010\u5217\u5c0d\u9f4a\u3002"

    sget v8, Ltw/shiftcard/clock/Main;->gray:I

    const/16 v9, 0xe

    invoke-virtual {v0, v7, v9, v8, v3}, Ltw/shiftcard/clock/Main;->t(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v7

    const/4 v8, 0x4

    invoke-virtual {v0, v4, v7, v8}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 75
    iget-object v7, v0, Ltw/shiftcard/clock/Main;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7, v4, v3}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 76
    nop

    .line 77
    iget v4, v1, Ltw/shiftcard/clock/Grid;->rows:I

    const/16 v7, 0x48

    mul-int/2addr v4, v7

    const/16 v10, 0x40

    add-int/2addr v4, v10

    add-int/lit8 v4, v4, 0x34

    sget-object v11, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v12, 0x352

    invoke-static {v12, v4, v11}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 78
    new-instance v15, Landroid/graphics/Canvas;

    invoke-direct {v15, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const v11, -0x191016

    invoke-virtual {v15, v11}, Landroid/graphics/Canvas;->drawColor(I)V

    const/16 v11, 0x240

    int-to-float v11, v11

    iget v12, v1, Ltw/shiftcard/clock/Grid;->rows:I

    mul-int/2addr v12, v7

    int-to-float v12, v12

    invoke-virtual {v1, v11, v12, v2}, Ltw/shiftcard/clock/Grid;->project(FFZ)Landroid/graphics/Matrix;

    move-result-object v11

    const/16 v14, 0xa3

    int-to-float v13, v14

    int-to-float v12, v10

    invoke-virtual {v11, v13, v12}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    iget-object v14, v1, Ltw/shiftcard/clock/Grid;->photo:Landroid/graphics/Bitmap;

    new-instance v7, Landroid/graphics/Paint;

    const/4 v5, 0x3

    invoke-direct {v7, v5}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v15, v14, v11, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 79
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7, v5}, Landroid/graphics/Paint;-><init>(I)V

    sget v11, Ltw/shiftcard/clock/Main;->green:I

    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v14, 0x0

    const v17, 0x44548000    # 850.0f

    const/16 v18, 0x0

    move-object v11, v15

    move/from16 v23, v12

    move/from16 v12, v18

    move/from16 v24, v13

    move v13, v14

    const/16 v18, 0xa3

    move/from16 v14, v17

    move-object/from16 v25, v15

    move/from16 v15, v23

    move-object/from16 v16, v7

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    sget-object v11, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget v11, Ltw/shiftcard/clock/Main;->white:I

    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v11, 0x41f00000    # 30.0f

    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 80
    move v11, v3

    :goto_1
    if-lt v11, v8, :cond_b

    .line 81
    invoke-virtual/range {p1 .. p1}, Ltw/shiftcard/clock/Grid;->mesh()Ltw/shiftcard/clock/Mesh;

    move-result-object v26

    .line 82
    move v15, v3

    :goto_2
    iget v11, v1, Ltw/shiftcard/clock/Grid;->rows:I

    const/16 v14, 0x8

    if-lt v15, v11, :cond_1

    .line 90
    new-instance v5, Landroid/widget/ImageView;

    invoke-direct {v5, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v5, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v4, v0, Ltw/shiftcard/clock/Main;->root:Landroid/widget/LinearLayout;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v7, v8, v3, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 91
    invoke-virtual {v0, v3}, Ltw/shiftcard/clock/Main;->box(Z)Landroid/widget/LinearLayout;

    move-result-object v4

    invoke-virtual {v0, v4, v9, v6}, Ltw/shiftcard/clock/Main;->pad(Landroid/view/View;II)V

    invoke-virtual {v0, v2}, Ltw/shiftcard/clock/Main;->box(Z)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 92
    new-instance v6, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda18;

    invoke-direct {v6, v0}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda18;-><init>(Ltw/shiftcard/clock/Main;)V

    const-string v7, "\u8fd4\u56de"

    invoke-virtual {v0, v7, v3, v6}, Ltw/shiftcard/clock/Main;->button(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v0, v5, v6, v3}, Ltw/shiftcard/clock/Main;->part(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 93
    new-instance v6, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda19;

    invoke-direct {v6, v0, v1}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda19;-><init>(Ltw/shiftcard/clock/Main;Ltw/shiftcard/clock/Grid;)V

    const-string v7, "\u5207\u63db\u6b63\u53cd"

    invoke-virtual {v0, v7, v3, v6}, Ltw/shiftcard/clock/Main;->button(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v6

    const/4 v7, 0x6

    invoke-virtual {v0, v5, v6, v7}, Ltw/shiftcard/clock/Main;->part(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 94
    new-instance v6, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda20;

    invoke-direct {v6, v0, v1}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda20;-><init>(Ltw/shiftcard/clock/Main;Ltw/shiftcard/clock/Grid;)V

    const-string v8, "\u5fae\u8abf\u6846\u7dda"

    invoke-virtual {v0, v8, v3, v6}, Ltw/shiftcard/clock/Main;->button(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v0, v5, v6, v7}, Ltw/shiftcard/clock/Main;->part(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 95
    invoke-virtual {v0, v4, v5, v3}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    new-instance v5, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda21;

    invoke-direct {v5, v0, v1}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda21;-><init>(Ltw/shiftcard/clock/Main;Ltw/shiftcard/clock/Grid;)V

    const-string v1, "\u7bc4\u570d\u6b63\u78ba\uff0c\u958b\u59cb\u8fa8\u8b58"

    invoke-virtual {v0, v1, v2, v5}, Ltw/shiftcard/clock/Main;->button(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v4, v1, v14}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    iget-object v1, v0, Ltw/shiftcard/clock/Main;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1, v4, v3}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    return-void

    .line 83
    :cond_1
    mul-int/lit8 v11, v15, 0x48

    add-int v13, v10, v11

    sget-object v11, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget v11, Ltw/shiftcard/clock/Main;->green:I

    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v12, v13

    add-int/lit8 v11, v13, 0x48

    int-to-float v11, v11

    const/16 v16, 0x0

    const/high16 v17, 0x42880000    # 68.0f

    move/from16 v18, v11

    move-object/from16 v11, v25

    move/from16 v19, v12

    move/from16 v12, v16

    move/from16 v20, v13

    move/from16 v13, v19

    move/from16 v27, v14

    move/from16 v14, v17

    move v3, v15

    move/from16 v15, v18

    move-object/from16 v16, v7

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    sget v11, Ltw/shiftcard/clock/Main;->white:I

    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget v12, v0, Ltw/shiftcard/clock/Main;->side:I

    const/16 v22, 0xf

    mul-int/lit8 v12, v12, 0xf

    add-int/2addr v12, v2

    add-int/2addr v12, v3

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    add-int/lit8 v13, v20, 0x2e

    int-to-float v12, v13

    const/high16 v13, 0x42080000    # 34.0f

    move-object/from16 v15, v25

    invoke-virtual {v15, v11, v13, v12, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 84
    const/4 v14, 0x0

    :goto_3
    if-lt v14, v8, :cond_2

    .line 82
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v25, v15

    move v15, v3

    const/4 v3, 0x0

    goto/16 :goto_2

    .line 85
    :cond_2
    const/16 v11, 0x48

    int-to-float v12, v11

    const/high16 v11, 0x42800000    # 64.0f

    div-float v19, v12, v11

    move-object/from16 v16, v26

    move/from16 v17, v3

    move/from16 v18, v14

    move/from16 v20, v24

    move/from16 v21, v23

    invoke-virtual/range {v16 .. v21}, Ltw/shiftcard/clock/Mesh;->cell(IIFFF)[F

    move-result-object v17

    .line 86
    const/4 v13, 0x0

    :goto_4
    if-lt v13, v8, :cond_3

    .line 84
    add-int/lit8 v14, v14, 0x1

    goto :goto_3

    .line 87
    :cond_3
    if-nez v13, :cond_4

    if-eqz v3, :cond_7

    :cond_4
    const/4 v11, 0x2

    if-ne v13, v11, :cond_5

    iget v11, v1, Ltw/shiftcard/clock/Grid;->rows:I

    sub-int/2addr v11, v2

    if-eq v3, v11, :cond_7

    :cond_5
    if-ne v13, v5, :cond_6

    if-eqz v14, :cond_7

    :cond_6
    if-ne v13, v2, :cond_8

    if-eq v14, v5, :cond_7

    goto :goto_5

    :cond_7
    move v11, v2

    goto :goto_6

    :cond_8
    :goto_5
    const/4 v11, 0x0

    .line 88
    :goto_6
    if-eqz v11, :cond_9

    const/high16 v12, 0x40a00000    # 5.0f

    goto :goto_7

    :cond_9
    const/high16 v12, 0x3fc00000    # 1.5f

    :goto_7
    invoke-virtual {v7, v12}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    if-eqz v11, :cond_a

    const v11, -0xff437b

    goto :goto_8

    :cond_a
    const v11, -0x77df5584

    :goto_8
    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 89
    mul-int/lit8 v11, v13, 0x2

    aget v12, v17, v11

    add-int/lit8 v16, v11, 0x1

    aget v16, v17, v16

    add-int/lit8 v18, v11, 0x2

    rem-int/lit8 v18, v18, 0x8

    aget v18, v17, v18

    add-int/2addr v11, v5

    rem-int/lit8 v11, v11, 0x8

    aget v19, v17, v11

    move-object v11, v15

    move/from16 v20, v13

    move/from16 v13, v16

    move/from16 v21, v14

    move/from16 v14, v18

    move-object v5, v15

    move/from16 v15, v19

    move-object/from16 v16, v7

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 86
    add-int/lit8 v13, v20, 0x1

    move-object v15, v5

    move/from16 v14, v21

    const/4 v5, 0x3

    goto :goto_4

    .line 80
    :cond_b
    move-object/from16 v5, v25

    const/16 v22, 0xf

    iget-object v3, v0, Ltw/shiftcard/clock/Main;->names:[Ljava/lang/String;

    aget-object v3, v3, v11

    mul-int/lit8 v12, v11, 0x2

    add-int/2addr v12, v2

    const/16 v13, 0x48

    mul-int/2addr v12, v13

    add-int v14, v18, v12

    int-to-float v12, v14

    const/high16 v14, 0x42280000    # 42.0f

    invoke-virtual {v5, v3, v12, v14, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v11, v11, 0x1

    const/4 v3, 0x0

    const/4 v5, 0x3

    goto/16 :goto_1
.end method

.method problem([Ljava/lang/String;)Z
    .locals 4

    .line 64
    invoke-static {p1}, Ltw/shiftcard/clock/Read;->overlap([Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x0

    aget-object v2, p1, v0

    aget-object v3, p1, v1

    invoke-static {v2, v3}, Ltw/shiftcard/clock/Read;->shift(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_0

    const/4 v2, 0x2

    aget-object v2, p1, v2

    const/4 v3, 0x3

    aget-object p1, p1, v3

    invoke-static {v2, p1}, Ltw/shiftcard/clock/Read;->shift(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_0

    return v0

    :cond_0
    return v1
.end method

.method punches(I)[Ljava/lang/String;
    .locals 1
    invoke-static {p0, p1}, Ltw/shiftcard/clock/Home;->punches(Ltw/shiftcard/clock/Main;I)[Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method retry(I)V
    .locals 6

    .line 355
    iput p1, p0, Ltw/shiftcard/clock/Main;->side:I

    new-instance v0, Ltw/shiftcard/clock/Grid;

    iget-object v1, p0, Ltw/shiftcard/clock/Main;->scans:[Landroid/graphics/Bitmap;

    aget-object v1, v1, p1

    add-int/lit8 v2, p1, 0xf

    invoke-direct {v0, p0, v1, v2}, Ltw/shiftcard/clock/Grid;-><init>(Landroid/content/Context;Landroid/graphics/Bitmap;I)V

    const/4 v1, 0x4

    iput v1, v0, Ltw/shiftcard/clock/Grid;->count:I

    iget-object v2, p0, Ltw/shiftcard/clock/Main;->scans:[Landroid/graphics/Bitmap;

    aget-object p1, v2, p1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float p1, p1

    .line 356
    const/16 v2, 0x8

    new-array v2, v2, [F

    const/4 v3, 0x0

    const/4 v4, 0x0

    aput v4, v2, v3

    const/4 v3, 0x1

    aput v4, v2, v3

    const/4 v3, 0x2

    const/high16 v5, 0x44800000    # 1024.0f

    aput v5, v2, v3

    const/4 v3, 0x3

    aput v4, v2, v3

    aput v5, v2, v1

    const/4 v1, 0x5

    aput p1, v2, v1

    const/4 v1, 0x6

    aput v4, v2, v1

    const/4 v1, 0x7

    aput p1, v2, v1

    iput-object v2, v0, Ltw/shiftcard/clock/Grid;->p:[F

    iput-object v0, p0, Ltw/shiftcard/clock/Main;->grid:Ltw/shiftcard/clock/Grid;

    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->runScan()V

    return-void
.end method

.method runScan()V
    .locals 6

    .line 367
    iget-boolean v0, p0, Ltw/shiftcard/clock/Main;->busy:Z

    if-eqz v0, :cond_0

    return-void

    .line 368
    :cond_0
    iget-object v0, p0, Ltw/shiftcard/clock/Main;->grid:Ltw/shiftcard/clock/Grid;

    iget-object v1, v0, Ltw/shiftcard/clock/Grid;->photo:Landroid/graphics/Bitmap;

    iget-object v2, p0, Ltw/shiftcard/clock/Main;->scans:[Landroid/graphics/Bitmap;

    iget v3, p0, Ltw/shiftcard/clock/Main;->side:I

    aget-object v2, v2, v3

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v1, v2, :cond_1

    move v1, v4

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    iput-boolean v4, p0, Ltw/shiftcard/clock/Main;->busy:Z

    iget-object v2, p0, Ltw/shiftcard/clock/Main;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    new-instance v2, Landroid/widget/ProgressBar;

    invoke-direct {v2, p0}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    iget-object v5, p0, Ltw/shiftcard/clock/Main;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v5, v2, v3}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 369
    const-string v2, "\u6b63\u5728\u672c\u6a5f\u8fa8\u8b58\u6253\u5361\u6642\u9593\u2026"

    sget v3, Ltw/shiftcard/clock/Main;->green:I

    const/16 v5, 0x11

    invoke-virtual {p0, v2, v5, v3, v4}, Ltw/shiftcard/clock/Main;->t(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v3, p0, Ltw/shiftcard/clock/Main;->root:Landroid/widget/LinearLayout;

    const/16 v4, 0xe

    invoke-virtual {p0, v3, v2, v4}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 370
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda40;

    invoke-direct {v3, p0, v1, v0}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda40;-><init>(Ltw/shiftcard/clock/Main;ZLtw/shiftcard/clock/Grid;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 397
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method save()V
    .locals 8

    .line 59
    iget-object v0, p0, Ltw/shiftcard/clock/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 60
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x1f

    if-lt v2, v3, :cond_0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "keep"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Ltw/shiftcard/clock/Main;->keep:[Z

    aget-boolean v4, v4, v2

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "use"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Ltw/shiftcard/clock/Main;->applyPlan:[Z

    aget-boolean v4, v4, v2

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move v3, v1

    :goto_1
    const-string v4, "_"

    const/4 v5, 0x4

    if-lt v3, v5, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "ok"

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v6, p0, Ltw/shiftcard/clock/Main;->checked:[Z

    aget-boolean v6, v6, v2

    invoke-interface {v0, v3, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move v3, v1

    :goto_2
    if-lt v3, v5, :cond_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Ltw/shiftcard/clock/Main;->data:[[Ljava/lang/String;

    aget-object v7, v7, v2

    aget-object v7, v7, v3

    invoke-interface {v0, v6, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_2
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "plan"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Ltw/shiftcard/clock/Main;->plan:[[Ljava/lang/String;

    aget-object v5, v5, v2

    aget-object v5, v5, v3

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1
.end method

.method setName(Ljava/lang/String;)V
    .locals 2

    .line 116
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ltw/shiftcard/clock/Main;->person:Ljava/lang/String;

    iget-object p1, p0, Ltw/shiftcard/clock/Main;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "person"

    iget-object v1, p0, Ltw/shiftcard/clock/Main;->person:Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method settings()V
    .locals 3

    .line 129
    nop

    .line 130
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u8a08\u7b97\u65b9\u5f0f"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u6bcf\u65e5\u4ee5\u65e9\u73ed\uff0b\u665a\u73ed\u986f\u793a\u5de5\u6642\uff0c\u6bcf\u73ed\u5404\u6263 30 \u5206\u9418\u3002\u5be6\u969b\u5206\u9418\u6a21\u5f0f\u6709\u96f6\u661f\u5206\u9418\u6642\u4ee5\u6642:\u5206\u986f\u793a\u3002\n\n\u540c\u65e5\u6709\u5169\u7b46\u6216\u56db\u7b46\u5b8c\u6574\u6642\u9593\u3001\u53ef\u660e\u78ba\u914d\u6210\u65e9\u665a\u73ed\u6642\u81ea\u52d5\u79fb\u683c\u3002\u539f\u59cb\u683c\u4f4d\u53ef\u5728\u7576\u65e5\u5c55\u958b\u9084\u539f\u3002\n\n\u534a\u5c0f\u6642\u6a21\u5f0f\u4e0b\uff0c\u4e0a\u73ed\u53d6\u6700\u8fd1\u7684\u6574\u9ede\u6216\u534a\u9ede\uff0c\u525b\u597d 15 \u5206\u5f80\u5f8c\u53d6\u3002\u65e9\u3001\u665a\u73ed\u4e0b\u73ed\u90fd\u5f80\u524d\u53d6\u6574\u9ede\u6216\u534a\u9ede\uff0c\u4f8b\u5982 22:15 \u7b97 22:00\uff0c22:30 \u4ecd\u7b97 22:30\u3002\n\n\u6709\u6392\u73ed\u6642\u4f9d\u73ed\u5225\u5224\u65b7\u9072\u5230\uff0c\u672a\u6392\u73ed\u53ea\u63d0\u793a\u7591\u4f3c\u9072\u5230\u3002\u665a\u4e0b\u73ed\u4e0d\u5217\u5165\u504f\u5dee\uff1b\u4e0b\u73ed\u6709\u6307\u5b9a\u6392\u73ed\u6642\u624d\u5224\u65b7\u662f\u5426\u65e9\u9000\u8d85\u904e 10 \u5206\u9418\u3002\n\n\u7167\u7247\u548c\u59d3\u540d\u53ea\u5b58\u5728\u672c\u6a5f\u3002\u63db\u4eba\u6216\u63db\u6708\u524d\u8acb\u5148\u8907\u88fd\u660e\u7d30\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda4;-><init>(Ltw/shiftcard/clock/Main;)V

    const-string v2, "\u5be6\u969b\u5206\u9418"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda5;-><init>(Ltw/shiftcard/clock/Main;)V

    const-string v2, "\u534a\u5c0f\u6642"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u8fd4\u56de"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method sheet(I)V
    .locals 6

    .line 125
    iget-object v0, p0, Ltw/shiftcard/clock/Main;->scans:[Landroid/graphics/Bitmap;

    aget-object v0, v0, p1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 126
    :goto_0
    const-string v3, "\u76f8\u7c3f\u532f\u5165"

    const-string v4, "\u62cd\u7167"

    const/4 v5, 0x2

    if-eqz v0, :cond_1

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    aput-object v4, v0, v2

    aput-object v3, v0, v1

    const-string v1, "\u91cd\u65b0\u8fa8\u8b58\u5df2\u5b58\u7167\u7247"

    aput-object v1, v0, v5

    goto :goto_1

    :cond_1
    new-array v0, v5, [Ljava/lang/String;

    aput-object v4, v0, v2

    aput-object v3, v0, v1

    .line 127
    :goto_1
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    if-nez p1, :cond_2

    const-string v2, "\u6b63\u9762  \u00b7  1\u201315 \u65e5"

    goto :goto_2

    :cond_2
    const-string v2, "\u53cd\u9762  \u00b7  16\u201331 \u65e5"

    :goto_2
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0, p1}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda14;-><init>(Ltw/shiftcard/clock/Main;I)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method showGrid(Landroid/graphics/Bitmap;)V
    .locals 8

    .line 327
    iget-object v0, p0, Ltw/shiftcard/clock/Main;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ltw/shiftcard/clock/Main;->box(Z)Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x9

    const/16 v3, 0xe

    invoke-virtual {p0, v1, v3, v2}, Ltw/shiftcard/clock/Main;->pad(Landroid/view/View;II)V

    .line 328
    iget v2, p0, Ltw/shiftcard/clock/Main;->side:I

    if-nez v2, :cond_0

    const-string v2, "\u6b63\u9762   \u00b7   \u7b2c 1 \u81f3 15 \u65e5"

    goto :goto_0

    :cond_0
    const-string v2, "\u53cd\u9762   \u00b7   \u7b2c 16 \u81f3 31 \u65e5"

    :goto_0
    const/16 v4, 0x13

    sget v5, Ltw/shiftcard/clock/Main;->ink:I

    const/4 v6, 0x1

    invoke-virtual {p0, v2, v4, v5, v6}, Ltw/shiftcard/clock/Main;->t(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p0, v1, v2, v0}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 329
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u5148\u8f49\u6b63\uff0c\u4f9d\u5e8f\u9ede\u5de6\u4e0a\u3001\u53f3\u4e0a\u3001\u53f3\u4e0b\u3001\u5de6\u4e0b\u3002\u53ea\u6846\u4e0a\u5348\u53ca\u4e0b\u5348\u7684\u56db\u6b04\uff0c\u5f9e"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, Ltw/shiftcard/clock/Main;->side:I

    if-nez v4, :cond_1

    const-string v4, " 1 \u65e5\u4e0a\u7de3\u5230 15 \u65e5"

    goto :goto_1

    :cond_1
    const-string v4, " 16 \u65e5\u4e0a\u7de3\u5230 31 \u65e5"

    :goto_1
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\u4e0b\u7de3\uff0c\u6392\u9664\u65e5\u671f\u3001\u7a7a\u767d\u6a19\u984c\u5217\u8207\u52a0\u73ed\u6b04\u3002"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget v4, Ltw/shiftcard/clock/Main;->gray:I

    invoke-virtual {p0, v2, v3, v4, v0}, Ltw/shiftcard/clock/Main;->t(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    const/4 v3, 0x5

    invoke-virtual {p0, v1, v2, v3}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    iget-object v2, p0, Ltw/shiftcard/clock/Main;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v2, v1, v0}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 330
    new-instance v1, Ltw/shiftcard/clock/Grid;

    iget v2, p0, Ltw/shiftcard/clock/Main;->side:I

    add-int/lit8 v2, v2, 0xf

    invoke-direct {v1, p0, p1, v2}, Ltw/shiftcard/clock/Grid;-><init>(Landroid/content/Context;Landroid/graphics/Bitmap;I)V

    iput-object v1, p0, Ltw/shiftcard/clock/Main;->grid:Ltw/shiftcard/clock/Grid;

    iget-object v1, p0, Ltw/shiftcard/clock/Main;->root:Landroid/widget/LinearLayout;

    iget-object v2, p0, Ltw/shiftcard/clock/Main;->grid:Ltw/shiftcard/clock/Grid;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v0, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 331
    invoke-virtual {p0, v0}, Ltw/shiftcard/clock/Main;->box(Z)Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0xc

    const/16 v4, 0xa

    invoke-virtual {p0, v1, v2, v4}, Ltw/shiftcard/clock/Main;->pad(Landroid/view/View;II)V

    const/16 v2, 0xd

    sget v4, Ltw/shiftcard/clock/Main;->gray:I

    const-string v5, "\u6309\u4f4f\u53ef\u653e\u5927\u5b9a\u4f4d\uff0c\u62d6\u66f3\u89d2\u9ede\u8b93\u683c\u7dda\u5c0d\u9f4a\u6bcf\u4e00\u5217\u3002"

    invoke-virtual {p0, v5, v2, v4, v0}, Ltw/shiftcard/clock/Main;->t(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p0, v1, v2, v0}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 332
    invoke-virtual {p0, v6}, Ltw/shiftcard/clock/Main;->box(Z)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 333
    new-instance v4, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda52;

    invoke-direct {v4, p0}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda52;-><init>(Ltw/shiftcard/clock/Main;)V

    const-string v5, "\u53d6\u6d88"

    invoke-virtual {p0, v5, v0, v4}, Ltw/shiftcard/clock/Main;->button(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {p0, v2, v4, v0}, Ltw/shiftcard/clock/Main;->part(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 334
    new-instance v4, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda53;

    invoke-direct {v4, p0, p1}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda53;-><init>(Ltw/shiftcard/clock/Main;Landroid/graphics/Bitmap;)V

    const-string p1, "\u5de6\u8f49"

    invoke-virtual {p0, p1, v0, v4}, Ltw/shiftcard/clock/Main;->button(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p0, v2, p1, v3}, Ltw/shiftcard/clock/Main;->part(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 335
    new-instance p1, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda54;

    invoke-direct {p1, p0}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda54;-><init>(Ltw/shiftcard/clock/Main;)V

    const-string v4, "\u653e\u5927"

    invoke-virtual {p0, v4, v0, p1}, Ltw/shiftcard/clock/Main;->button(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p1

    .line 336
    invoke-virtual {p0, v2, p1, v3}, Ltw/shiftcard/clock/Main;->part(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 337
    new-instance v4, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda55;

    invoke-direct {v4, p0, p1}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda55;-><init>(Ltw/shiftcard/clock/Main;Landroid/widget/TextView;)V

    const-string p1, "\u91cd\u9078"

    invoke-virtual {p0, p1, v0, v4}, Ltw/shiftcard/clock/Main;->button(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p0, v2, p1, v3}, Ltw/shiftcard/clock/Main;->part(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 338
    new-instance p1, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda56;

    invoke-direct {p1, p0}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda56;-><init>(Ltw/shiftcard/clock/Main;)V

    const-string v4, "\u9810\u89bd"

    invoke-virtual {p0, v4, v6, p1}, Ltw/shiftcard/clock/Main;->button(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p1

    .line 342
    invoke-virtual {p0, v2, p1, v3}, Ltw/shiftcard/clock/Main;->part(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    const/16 p1, 0x8

    invoke-virtual {p0, v1, v2, p1}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    iget-object p1, p0, Ltw/shiftcard/clock/Main;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p1, v1, v0}, Ltw/shiftcard/clock/Main;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    return-void
.end method

.method startCard(Ltw/shiftcard/clock/Grid;)V
    .locals 6

    .line 284
    iput-object p1, p0, Ltw/shiftcard/clock/Main;->grid:Ltw/shiftcard/clock/Grid;

    iget-object v0, p0, Ltw/shiftcard/clock/Main;->scans:[Landroid/graphics/Bitmap;

    iget v1, p0, Ltw/shiftcard/clock/Main;->side:I

    aget-object v0, v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    .line 285
    :goto_0
    iget v3, p0, Ltw/shiftcard/clock/Main;->side:I

    mul-int/lit8 v3, v3, 0xf

    :goto_1
    iget v4, p0, Ltw/shiftcard/clock/Main;->side:I

    mul-int/lit8 v4, v4, 0xf

    iget v5, p1, Ltw/shiftcard/clock/Grid;->rows:I

    add-int/2addr v4, v5

    if-lt v3, v4, :cond_2

    .line 286
    if-eqz v0, :cond_1

    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "\u66ff\u63db\u9019\u4e00\u9762\u7684\u6253\u5361\uff1f"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u50c5\u66ff\u63db\u9019\u4e00\u9762\u7684\u6253\u5361\uff0c\u53e6\u4e00\u9762\u6703\u4fdd\u7559\u3002"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda26;

    invoke-direct {v0, p0}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda26;-><init>(Ltw/shiftcard/clock/Main;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda27;

    invoke-direct {v0, p0}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda27;-><init>(Ltw/shiftcard/clock/Main;)V

    const-string v1, "\u53d6\u6d88"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda28;

    invoke-direct {v0, p0}, Ltw/shiftcard/clock/Main$$ExternalSyntheticLambda28;-><init>(Ltw/shiftcard/clock/Main;)V

    const-string v1, "\u66ff\u63db"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_2

    .line 287
    :cond_1
    invoke-virtual {p0}, Ltw/shiftcard/clock/Main;->runScan()V

    :goto_2
    return-void

    .line 285
    :cond_2
    iget-object v4, p0, Ltw/shiftcard/clock/Main;->data:[[Ljava/lang/String;

    aget-object v4, v4, v3

    invoke-virtual {p0, v4}, Ltw/shiftcard/clock/Main;->empty([Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    iget-object v4, p0, Ltw/shiftcard/clock/Main;->checked:[Z

    aget-boolean v4, v4, v3

    if-nez v4, :cond_3

    move v4, v1

    goto :goto_3

    :cond_3
    move v4, v2

    :goto_3
    or-int/2addr v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_1
.end method

.method status(I)Ljava/lang/String;
    .locals 4

    .line 110
    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->used(I)[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ltw/shiftcard/clock/Main;->problem([Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "\u7f3a\u5361\u6216\u7570\u5e38"

    return-object p1

    .line 111
    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Ltw/shiftcard/clock/Main;->lateAt(II)I

    move-result v1

    if-lez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    .line 112
    :goto_0
    invoke-virtual {p0, p1, v0}, Ltw/shiftcard/clock/Main;->lateAt(II)I

    move-result v1

    const-string v2, ""

    if-lez v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v3, p0, Ltw/shiftcard/clock/Main;->plan:[[Ljava/lang/String;

    aget-object v3, v3, p1

    aget-object v3, v3, v0

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v2, "\u7591\u4f3c"

    :cond_2
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "\u9072\u5230 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0, p1, v0}, Ltw/shiftcard/clock/Main;->lateAt(II)I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u5206"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 113
    :cond_3
    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->flagged(I)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p1, "\u504f\u5dee > 10 \u5206"

    return-object p1

    .line 114
    :cond_4
    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->corrected(I)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Ltw/shiftcard/clock/Main;->checked:[Z

    aget-boolean p1, v0, p1

    if-eqz p1, :cond_5

    const-string p1, "\u5df2\u6838\u5c0d\u932f\u683c"

    goto :goto_1

    :cond_5
    const-string p1, "\u5df2\u81ea\u52d5\u79fb\u683c"

    :goto_1
    return-object p1

    .line 115
    :cond_6
    iget-object v0, p0, Ltw/shiftcard/clock/Main;->checked:[Z

    aget-boolean v0, v0, p1

    if-eqz v0, :cond_7

    const-string v2, "\u5df2\u6838\u5c0d"

    goto :goto_2

    :cond_7
    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->used(I)[Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ltw/shiftcard/clock/Main;->empty([Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_8

    goto :goto_2

    :cond_8
    const-string v2, "\u5f85\u6838\u5c0d"

    :goto_2
    return-object v2
.end method

.method t(Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .locals 1

    .line 24
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    if-eqz p4, :cond_0

    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_0
    return-object v0
.end method

.method tell(Ljava/lang/String;)V
    .locals 1

    .line 29
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method used(I)[Ljava/lang/String;
    .locals 1
    invoke-static {p0, p1}, Ltw/shiftcard/clock/Home;->used(Ltw/shiftcard/clock/Main;I)[Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
