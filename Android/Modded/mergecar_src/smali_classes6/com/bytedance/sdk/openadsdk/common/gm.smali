.class public Lcom/bytedance/sdk/openadsdk/common/gm;
.super Lcom/bytedance/sdk/openadsdk/core/ct/rz;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/common/gm$kgy;
    }
.end annotation


# instance fields
.field private ahm:Landroid/widget/LinearLayout;

.field private kgy:Landroid/content/Context;

.field private rz:Lcom/bytedance/sdk/openadsdk/common/gm$kgy;

.field private uq:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;-><init>(Landroid/content/Context;)V

    .line 44
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy:Landroid/content/Context;

    .line 45
    iput-boolean p2, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->uq:Z

    .line 46
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/common/gm;->ahm()V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/common/gm;)Lcom/bytedance/sdk/openadsdk/common/gm$kgy;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->rz:Lcom/bytedance/sdk/openadsdk/common/gm$kgy;

    return-object p0
.end method

.method private ahm()V
    .locals 9

    .line 50
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/common/gm;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 54
    const-string v0, "#80000000"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/common/gm;->setBackgroundColor(I)V

    .line 55
    new-instance v0, Lcom/bytedance/sdk/openadsdk/common/gm$1;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/common/gm$1;-><init>(Lcom/bytedance/sdk/openadsdk/common/gm;)V

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/common/gm;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 68
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->ahm:Landroid/widget/LinearLayout;

    const/4 v3, 0x1

    .line 69
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 70
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->ahm:Landroid/widget/LinearLayout;

    const/16 v4, 0x50

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 71
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->ahm:Landroid/widget/LinearLayout;

    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {p0, v4}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result v6

    const/high16 v7, 0x42680000    # 58.0f

    invoke-direct {p0, v7}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {v0, v5, v8, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 72
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 73
    invoke-virtual {v0, v8}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 74
    invoke-direct {p0, v4}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v0, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 75
    const-string v5, "#E1E1E1"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 76
    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->ahm:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 77
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x51

    .line 81
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 82
    invoke-direct {p0, v4}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 83
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->ahm:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 85
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy:Landroid/content/Context;

    invoke-direct {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;-><init>(Landroid/content/Context;)V

    const/high16 v2, 0x40c00000    # 6.0f

    .line 86
    invoke-direct {p0, v2}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result v2

    invoke-virtual {v0, v4, v8, v2, v8}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->setPadding(IIII)V

    .line 87
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42300000    # 44.0f

    .line 89
    invoke-direct {p0, v4}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result v5

    invoke-direct {v2, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 87
    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    new-instance v2, Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy:Landroid/content/Context;

    invoke-direct {v2, v5}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;-><init>(Landroid/content/Context;)V

    .line 94
    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy:Landroid/content/Context;

    const-string v6, "tt_more_title"

    invoke-static {v5, v6}, Lcom/bytedance/sdk/component/utils/ay;->ahm(Landroid/content/Context;Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setText(Ljava/lang/CharSequence;)V

    .line 95
    const-string v5, "#000000"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v2, v5}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setTextColor(I)V

    const/4 v5, 0x2

    const/high16 v6, 0x41880000    # 17.0f

    .line 96
    invoke-virtual {v2, v5, v6}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setTextSize(IF)V

    const/16 v5, 0x11

    .line 97
    invoke-virtual {v2, v5}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setGravity(I)V

    .line 98
    invoke-static {v3}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setTypeface(Landroid/graphics/Typeface;)V

    .line 99
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 103
    invoke-virtual {v0, v2, v5}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 105
    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 106
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy:Landroid/content/Context;

    const-string v5, "tt_titlebar_close_drawable"

    invoke-static {v2, v5}, Lcom/bytedance/sdk/component/utils/ay;->uq(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 107
    invoke-direct {p0, v2}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result v6

    invoke-direct {p0, v2}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result v7

    invoke-direct {p0, v2}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result v2

    invoke-virtual {v1, v5, v6, v7, v2}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 108
    new-instance v2, Lcom/bytedance/sdk/openadsdk/common/gm$2;

    invoke-direct {v2, p0}, Lcom/bytedance/sdk/openadsdk/common/gm$2;-><init>(Lcom/bytedance/sdk/openadsdk/common/gm;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 114
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 115
    invoke-direct {p0, v4}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result v5

    .line 116
    invoke-direct {p0, v4}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result v4

    invoke-direct {v2, v5, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const v4, 0x800015

    .line 118
    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 119
    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->ahm:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 122
    const-string v0, "lp_iab_history"

    invoke-static {v0, v3}, Lcom/bytedance/sdk/openadsdk/lqi/ct;->kgy(Ljava/lang/String;Z)Z

    move-result v0

    .line 123
    iget-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->uq:Z

    const/16 v2, 0x8

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 124
    invoke-direct {p0, v2}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(I)Lcom/bytedance/sdk/openadsdk/core/ct/ct;

    move-result-object v0

    .line 125
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy:Landroid/content/Context;

    const-string v3, "tt_more_history"

    invoke-static {v1, v3}, Lcom/bytedance/sdk/component/utils/ay;->ahm(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/bytedance/sdk/openadsdk/common/gm$3;

    invoke-direct {v3, p0}, Lcom/bytedance/sdk/openadsdk/common/gm$3;-><init>(Lcom/bytedance/sdk/openadsdk/common/gm;)V

    const-string v4, "tt_more_history_icon"

    invoke-direct {p0, v0, v1, v4, v3}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(Lcom/bytedance/sdk/openadsdk/core/ct/ct;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 131
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->ahm:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 133
    :cond_0
    invoke-direct {p0, v2}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(I)Lcom/bytedance/sdk/openadsdk/core/ct/ct;

    move-result-object v0

    .line 134
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy:Landroid/content/Context;

    const-string v3, "tt_more_retry"

    invoke-static {v1, v3}, Lcom/bytedance/sdk/component/utils/ay;->ahm(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/bytedance/sdk/openadsdk/common/gm$4;

    invoke-direct {v3, p0}, Lcom/bytedance/sdk/openadsdk/common/gm$4;-><init>(Lcom/bytedance/sdk/openadsdk/common/gm;)V

    const-string v4, "tt_more_retry_icon"

    invoke-direct {p0, v0, v1, v4, v3}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(Lcom/bytedance/sdk/openadsdk/core/ct/ct;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 140
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy:Landroid/content/Context;

    const-string v3, "tt_more_copy_link"

    invoke-static {v1, v3}, Lcom/bytedance/sdk/component/utils/ay;->ahm(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/bytedance/sdk/openadsdk/common/gm$5;

    invoke-direct {v3, p0}, Lcom/bytedance/sdk/openadsdk/common/gm$5;-><init>(Lcom/bytedance/sdk/openadsdk/common/gm;)V

    const-string v4, "tt_more_copy_icon"

    invoke-direct {p0, v0, v1, v4, v3}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(Lcom/bytedance/sdk/openadsdk/core/ct/ct;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 146
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy:Landroid/content/Context;

    const-string v3, "tt_more_open_browser"

    invoke-static {v1, v3}, Lcom/bytedance/sdk/component/utils/ay;->ahm(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/bytedance/sdk/openadsdk/common/gm$6;

    invoke-direct {v3, p0}, Lcom/bytedance/sdk/openadsdk/common/gm$6;-><init>(Lcom/bytedance/sdk/openadsdk/common/gm;)V

    const-string v4, "tt_more_browser_icon"

    invoke-direct {p0, v0, v1, v4, v3}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(Lcom/bytedance/sdk/openadsdk/core/ct/ct;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 152
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->ahm:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 153
    invoke-direct {p0, v2}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(I)Lcom/bytedance/sdk/openadsdk/core/ct/ct;

    move-result-object v0

    .line 154
    iget-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->uq:Z

    if-nez v1, :cond_1

    .line 155
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy:Landroid/content/Context;

    const-string v2, "tt_privacy"

    invoke-static {v1, v2}, Lcom/bytedance/sdk/component/utils/ay;->ahm(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/bytedance/sdk/openadsdk/common/gm$7;

    invoke-direct {v2, p0}, Lcom/bytedance/sdk/openadsdk/common/gm$7;-><init>(Lcom/bytedance/sdk/openadsdk/common/gm;)V

    const-string v3, "tt_more_privacy_icon"

    invoke-direct {p0, v0, v1, v3, v2}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(Lcom/bytedance/sdk/openadsdk/core/ct/ct;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 162
    :cond_1
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy:Landroid/content/Context;

    const-string v2, "tt_more_report"

    invoke-static {v1, v2}, Lcom/bytedance/sdk/component/utils/ay;->ahm(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/bytedance/sdk/openadsdk/common/gm$8;

    invoke-direct {v2, p0}, Lcom/bytedance/sdk/openadsdk/common/gm$8;-><init>(Lcom/bytedance/sdk/openadsdk/common/gm;)V

    const-string v3, "tt_more_report_icon"

    invoke-direct {p0, v0, v1, v3, v2}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(Lcom/bytedance/sdk/openadsdk/core/ct/ct;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 168
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->ahm:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 169
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->ahm:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/common/gm;->addView(Landroid/view/View;)V

    return-void
.end method

.method private kgy(F)I
    .locals 1

    .line 261
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result p1

    return p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/common/gm;)Landroid/widget/LinearLayout;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->ahm:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method private kgy(I)Lcom/bytedance/sdk/openadsdk/core/ct/ct;
    .locals 6

    .line 212
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/ct/ct;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/ct;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 213
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/ct;->setOrientation(I)V

    .line 215
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v2, 0x0

    .line 216
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    int-to-float p1, p1

    .line 217
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 p1, -0x1

    .line 218
    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 219
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/ct;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41000000    # 8.0f

    .line 220
    invoke-direct {p0, v1}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result v5

    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/bytedance/sdk/openadsdk/core/ct/ct;->setPadding(IIII)V

    .line 221
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, p1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 225
    invoke-direct {p0, v1}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result p1

    iput p1, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 226
    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/ct/ct;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private kgy(Lcom/bytedance/sdk/openadsdk/core/ct/ct;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 7

    .line 172
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/ct/ct;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/ct;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 173
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/ct;->setOrientation(I)V

    const/16 v2, 0x10

    .line 174
    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/ct/ct;->setGravity(I)V

    .line 175
    invoke-virtual {v0, p4}, Lcom/bytedance/sdk/openadsdk/core/ct/ct;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 176
    new-instance p4, Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy:Landroid/content/Context;

    invoke-direct {p4, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 177
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy:Landroid/content/Context;

    invoke-static {v2, p3}, Lcom/bytedance/sdk/component/utils/ay;->uq(Landroid/content/Context;Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p4, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 178
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x41a00000    # 20.0f

    .line 179
    invoke-direct {p0, v2}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result v3

    .line 180
    invoke-direct {p0, v2}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result v2

    invoke-direct {p3, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41800000    # 16.0f

    .line 182
    invoke-direct {p0, v2}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-direct {p0, v4}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result v4

    invoke-virtual {p3, v3, v5, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 183
    invoke-virtual {v0, p4, p3}, Lcom/bytedance/sdk/openadsdk/core/ct/ct;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    new-instance p3, Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    iget-object p4, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy:Landroid/content/Context;

    invoke-direct {p3, p4}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;-><init>(Landroid/content/Context;)V

    .line 185
    invoke-virtual {p3, p2}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setText(Ljava/lang/CharSequence;)V

    .line 186
    const-string p2, "#000000"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p3, p2}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setTextColor(I)V

    const/4 p2, 0x2

    .line 187
    invoke-virtual {p3, p2, v2}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setTextSize(IF)V

    const p2, 0x800013

    .line 188
    invoke-virtual {p3, p2}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setGravity(I)V

    .line 189
    invoke-static {v1}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p3, p2}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setTypeface(Landroid/graphics/Typeface;)V

    .line 190
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p4, -0x2

    invoke-direct {p2, p4, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 194
    invoke-virtual {v0, p3, p2}, Lcom/bytedance/sdk/openadsdk/core/ct/ct;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 195
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x42500000    # 52.0f

    .line 197
    invoke-direct {p0, p3}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result p3

    const/4 p4, -0x1

    invoke-direct {p2, p4, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 200
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/ct/ct;->getChildCount()I

    move-result p3

    if-lez p3, :cond_0

    .line 201
    new-instance p3, Landroid/view/View;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy:Landroid/content/Context;

    invoke-direct {p3, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 202
    const-string v1, "#1F000000"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p3, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 203
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    .line 205
    invoke-direct {p0, v2}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(F)I

    move-result v2

    invoke-direct {v1, p4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 207
    invoke-virtual {p1, p3, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/ct;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 209
    :cond_0
    invoke-virtual {p1, v0, p2}, Lcom/bytedance/sdk/openadsdk/core/ct/ct;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "me"    # Landroid/view/MotionEvent;

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p0, p1}, Lcom/safedk/android/analytics/brandsafety/DetectTouchUtils;->viewOnTouch(Ljava/lang/String;Landroid/view/View;Landroid/view/MotionEvent;)V

    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public kgy()V
    .locals 1

    const/16 v0, 0x8

    .line 252
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/common/gm;->setVisibility(I)V

    .line 253
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/common/gm;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 254
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/common/gm;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public kgy(Landroid/view/View;)V
    .locals 3

    .line 230
    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    const v0, 0x1020002

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 231
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    return-void

    .line 234
    :cond_0
    check-cast p1, Landroid/view/ViewGroup;

    .line 236
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_1

    .line 237
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 238
    instance-of v2, v0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_1

    .line 239
    move-object p1, v0

    check-cast p1, Landroid/view/ViewGroup;

    .line 242
    :cond_1
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v0, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 246
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/common/gm;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-nez v2, :cond_2

    .line 247
    invoke-virtual {p1, p0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 249
    :cond_2
    invoke-virtual {p0, v1}, Lcom/bytedance/sdk/openadsdk/common/gm;->setVisibility(I)V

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

    invoke-virtual {p0, v0, v0}, Lcom/bytedance/sdk/openadsdk/common/gm;->setMeasuredDimension(II)V

    return-void

    :cond_0
    invoke-super {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->onMeasure(II)V

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p0, p1, p2}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->viewOnMeasure(Ljava/lang/String;Landroid/view/View;II)V

    return-void
.end method

.method public setOnMenuItemClickListener(Lcom/bytedance/sdk/openadsdk/common/gm$kgy;)V
    .locals 0

    .line 258
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/gm;->rz:Lcom/bytedance/sdk/openadsdk/common/gm$kgy;

    return-void
.end method
