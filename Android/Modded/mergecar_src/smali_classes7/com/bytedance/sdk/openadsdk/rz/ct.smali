.class public Lcom/bytedance/sdk/openadsdk/rz/ct;
.super Lcom/bytedance/sdk/openadsdk/core/ct/ct;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/bytedance/sdk/openadsdk/rz/ra$rz;


# static fields
.field public static ahm:Lcom/bytedance/sdk/openadsdk/FilterWord;

.field public static kgy:Lcom/bytedance/sdk/openadsdk/FilterWord;

.field public static rz:Lcom/bytedance/sdk/openadsdk/FilterWord;


# instance fields
.field private ct:Lcom/bytedance/sdk/openadsdk/FilterWord;

.field private noq:Landroid/graphics/drawable/StateListDrawable;

.field private final uq:Lcom/bytedance/sdk/openadsdk/rz/ra;

.field private final yo:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 30
    new-instance v0, Lcom/bytedance/sdk/openadsdk/FilterWord;

    const-string v1, "100:1"

    const-string v2, "GOOD"

    invoke-direct {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/FilterWord;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/bytedance/sdk/openadsdk/rz/ct;->kgy:Lcom/bytedance/sdk/openadsdk/FilterWord;

    .line 31
    new-instance v0, Lcom/bytedance/sdk/openadsdk/FilterWord;

    const-string v1, "100:2"

    const-string v2, "NOT_BAD"

    invoke-direct {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/FilterWord;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/bytedance/sdk/openadsdk/rz/ct;->ahm:Lcom/bytedance/sdk/openadsdk/FilterWord;

    .line 32
    new-instance v0, Lcom/bytedance/sdk/openadsdk/FilterWord;

    const-string v1, "100:3"

    const-string v2, "BAD"

    invoke-direct {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/FilterWord;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/bytedance/sdk/openadsdk/rz/ct;->rz:Lcom/bytedance/sdk/openadsdk/FilterWord;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILcom/bytedance/sdk/openadsdk/rz/ra;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/ct;-><init>(Landroid/content/Context;)V

    .line 42
    iput p2, p0, Lcom/bytedance/sdk/openadsdk/rz/ct;->yo:I

    .line 43
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/rz/ct;->uq:Lcom/bytedance/sdk/openadsdk/rz/ra;

    if-eqz p3, :cond_0

    .line 45
    invoke-virtual {p3, p0}, Lcom/bytedance/sdk/openadsdk/rz/ra;->kgy(Lcom/bytedance/sdk/openadsdk/rz/ra$rz;)V

    .line 47
    :cond_0
    invoke-direct {p0, p2}, Lcom/bytedance/sdk/openadsdk/rz/ct;->kgy(I)V

    .line 48
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/rz/ct;->kgy()V

    .line 49
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/rz/ct;->ahm()V

    return-void
.end method

.method private ahm()V
    .locals 8

    .line 93
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/rz/ct;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;-><init>(Landroid/content/Context;)V

    .line 94
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/rz/ct;->uq:Lcom/bytedance/sdk/openadsdk/rz/ra;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/rz/ra;->gf()Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x28

    goto :goto_0

    :cond_0
    const/16 v1, 0x1e

    :goto_0
    int-to-float v1, v1

    .line 95
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setTextSize(F)V

    .line 96
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v3, 0x1

    .line 97
    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 98
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/rz/ct;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/rz/ct;->uq:Lcom/bytedance/sdk/openadsdk/rz/ra;

    invoke-virtual {v5}, Lcom/bytedance/sdk/openadsdk/rz/ra;->gf()Z

    move-result v5

    if-eqz v5, :cond_1

    const/high16 v5, 0x41000000    # 8.0f

    goto :goto_1

    :cond_1
    const/high16 v5, 0x40800000    # 4.0f

    :goto_1
    invoke-static {v4, v5}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v4

    .line 99
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/rz/ct;->getContext()Landroid/content/Context;

    move-result-object v5

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v5, v6}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v5

    const/4 v7, 0x0

    invoke-virtual {v1, v7, v5, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 100
    invoke-virtual {p0, v0, v1}, Lcom/bytedance/sdk/openadsdk/rz/ct;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 103
    new-instance v1, Lcom/bytedance/sdk/openadsdk/rz/kgy;

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/rz/ct;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4}, Lcom/bytedance/sdk/openadsdk/rz/kgy;-><init>(Landroid/content/Context;)V

    .line 104
    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/rz/ct;->uq:Lcom/bytedance/sdk/openadsdk/rz/ra;

    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/rz/ra;->gf()Z

    move-result v4

    const/16 v5, 0x11

    if-eqz v4, :cond_2

    move v4, v5

    goto :goto_2

    :cond_2
    const/16 v4, 0xc

    :goto_2
    int-to-float v4, v4

    .line 105
    invoke-virtual {v1, v4}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setTextSize(F)V

    const/high16 v4, -0x1000000

    .line 106
    invoke-virtual {v1, v4}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setTextColor(I)V

    .line 107
    invoke-virtual {v1, v3}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setMaxLines(I)V

    .line 108
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setSingleLine()V

    .line 109
    invoke-virtual {v1, v5}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setGravity(I)V

    .line 110
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 111
    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 112
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/rz/ct;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v6}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v4, v7, v7, v7, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 113
    invoke-virtual {p0, v1, v4}, Lcom/bytedance/sdk/openadsdk/rz/ct;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    iget v2, p0, Lcom/bytedance/sdk/openadsdk/rz/ct;->yo:I

    if-eq v2, v3, :cond_5

    const/4 v3, 0x2

    if-eq v2, v3, :cond_4

    const/4 v3, 0x3

    if-eq v2, v3, :cond_3

    return-void

    .line 124
    :cond_3
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/rz/ct;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "tt_bad"

    invoke-static {v2, v3}, Lcom/bytedance/sdk/component/utils/ay;->kgy(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setText(Ljava/lang/CharSequence;)V

    .line 125
    const-string v1, "\ud83d\ude21"

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 120
    :cond_4
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/rz/ct;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "tt_not_bad"

    invoke-static {v2, v3}, Lcom/bytedance/sdk/component/utils/ay;->kgy(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setText(Ljava/lang/CharSequence;)V

    .line 121
    const-string v1, "\ud83d\ude10"

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 116
    :cond_5
    const-string v2, "\ud83d\ude0d"

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setText(Ljava/lang/CharSequence;)V

    .line 117
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/rz/ct;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "tt_good"

    invoke-static {v0, v2}, Lcom/bytedance/sdk/component/utils/ay;->kgy(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private kgy()V
    .locals 6

    .line 67
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ct;->noq:Landroid/graphics/drawable/StateListDrawable;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 68
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 69
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/rz/ct;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v2, v3}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 70
    const-string v2, "#F8F8F8"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 72
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 73
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/rz/ct;->getContext()Landroid/content/Context;

    move-result-object v4

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v4, v5}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v4

    const-string v5, "#FE2C55"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 74
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/rz/ct;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v3}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 75
    const-string v3, "#12FE2C55"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 78
    new-instance v3, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    iput-object v3, p0, Lcom/bytedance/sdk/openadsdk/rz/ct;->noq:Landroid/graphics/drawable/StateListDrawable;

    const v4, 0x10100a1

    .line 79
    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 80
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/rz/ct;->noq:Landroid/graphics/drawable/StateListDrawable;

    new-array v3, v1, [I

    invoke-virtual {v2, v3, v0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 83
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ct;->noq:Landroid/graphics/drawable/StateListDrawable;

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/rz/ct;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 84
    invoke-virtual {p0, v1}, Lcom/bytedance/sdk/openadsdk/rz/ct;->setSelected(Z)V

    const/4 v0, 0x1

    .line 85
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/rz/ct;->setOrientation(I)V

    .line 86
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 87
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 88
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/rz/ct;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    invoke-virtual {p0, p0}, Lcom/bytedance/sdk/openadsdk/rz/ct;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private kgy(I)V
    .locals 1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    return-void

    .line 61
    :cond_0
    sget-object p1, Lcom/bytedance/sdk/openadsdk/rz/ct;->rz:Lcom/bytedance/sdk/openadsdk/FilterWord;

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/ct;->ct:Lcom/bytedance/sdk/openadsdk/FilterWord;

    return-void

    .line 58
    :cond_1
    sget-object p1, Lcom/bytedance/sdk/openadsdk/rz/ct;->ahm:Lcom/bytedance/sdk/openadsdk/FilterWord;

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/ct;->ct:Lcom/bytedance/sdk/openadsdk/FilterWord;

    return-void

    .line 55
    :cond_2
    sget-object p1, Lcom/bytedance/sdk/openadsdk/rz/ct;->kgy:Lcom/bytedance/sdk/openadsdk/FilterWord;

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/ct;->ct:Lcom/bytedance/sdk/openadsdk/FilterWord;

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "me"    # Landroid/view/MotionEvent;

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p0, p1}, Lcom/safedk/android/analytics/brandsafety/DetectTouchUtils;->viewOnTouch(Ljava/lang/String;Landroid/view/View;Landroid/view/MotionEvent;)V

    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/ct;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/FilterWord;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 141
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ct;->ct:Lcom/bytedance/sdk/openadsdk/FilterWord;

    if-nez v0, :cond_0

    goto :goto_0

    .line 144
    :cond_0
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/FilterWord;->equals(Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/rz/ct;->setSelected(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/rz/ct;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/rz/ct;->safedk_ct_onClick_eada29dfade96b6f6072f89f7fed1098(Landroid/view/View;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    const-string v0, "com.bytedance.sdk"

    const/4 v0, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Lcom/bytedance/sdk/openadsdk/rz/ct;->setMeasuredDimension(II)V

    return-void

    :cond_0
    invoke-super {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/ct/ct;->onMeasure(II)V

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p0, p1, p2}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->viewOnMeasure(Ljava/lang/String;Landroid/view/View;II)V

    return-void
.end method

.method public safedk_ct_onClick_eada29dfade96b6f6072f89f7fed1098(Landroid/view/View;)V
    .locals 1
    .param p1, "p0"    # Landroid/view/View;

    .line 132
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/rz/ct;->isSelected()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 133
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/ct;->uq:Lcom/bytedance/sdk/openadsdk/rz/ra;

    sget-object v0, Lcom/bytedance/sdk/openadsdk/rz/ra;->kgy:Lcom/bytedance/sdk/openadsdk/FilterWord;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/rz/ra;->kgy(Lcom/bytedance/sdk/openadsdk/FilterWord;)V

    return-void

    .line 135
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/ct;->uq:Lcom/bytedance/sdk/openadsdk/rz/ra;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ct;->ct:Lcom/bytedance/sdk/openadsdk/FilterWord;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/rz/ra;->kgy(Lcom/bytedance/sdk/openadsdk/FilterWord;)V

    return-void
.end method
