.class public Lcom/bytedance/sdk/openadsdk/common/at;
.super Lcom/bytedance/sdk/openadsdk/core/ct/rz;
.source "SourceFile"


# instance fields
.field protected ahm:Z

.field private ct:Ljava/lang/Runnable;

.field private fi:I

.field protected kgy:Lcom/bytedance/sdk/openadsdk/common/nu;

.field private noq:Ljava/lang/Runnable;

.field private rz:I

.field private uq:J

.field private yo:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 38
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;-><init>(Landroid/content/Context;)V

    const-wide/16 v0, 0xa

    .line 31
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/common/at;->uq:J

    const/4 p1, 0x1

    .line 34
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/common/at;->ahm:Z

    const/4 v0, 0x0

    .line 35
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/common/at;->yo:Z

    .line 199
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/common/at;->fi:I

    .line 39
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/common/at;->rz()V

    return-void
.end method

.method private ahm(I)V
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/at;->kgy:Lcom/bytedance/sdk/openadsdk/common/nu;

    if-eqz v0, :cond_0

    .line 161
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/common/nu;->kgy(I)V

    :cond_0
    const/16 v0, 0x64

    if-ne p1, v0, :cond_1

    .line 163
    iget-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/common/at;->ahm:Z

    if-eqz p1, :cond_1

    .line 164
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/common/at;->ahm()V

    :cond_1
    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/common/at;)I
    .locals 0

    .line 28
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/common/at;->rz:I

    return p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/common/at;I)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/common/at;->ahm(I)V

    return-void
.end method

.method private rz()V
    .locals 1

    .line 42
    const-string v0, "#2E2E2E"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/common/at;->setBackgroundColor(I)V

    const/16 v0, 0x8

    .line 43
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/common/at;->setVisibility(I)V

    return-void
.end method

.method private rz(I)V
    .locals 1

    .line 207
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/common/at;->fi:I

    if-eq v0, p1, :cond_0

    .line 208
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/common/at;->fi:I

    :cond_0
    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 2

    const/4 v0, 0x0

    .line 169
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/common/at;->rz:I

    .line 170
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/at;->kgy:Lcom/bytedance/sdk/openadsdk/common/nu;

    if-eqz v0, :cond_0

    .line 171
    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/common/nu;->kgy:Landroid/view/View;

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/common/at;->removeView(Landroid/view/View;)V

    .line 172
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/at;->kgy:Lcom/bytedance/sdk/openadsdk/common/nu;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/common/nu;->uq()V

    :cond_0
    const/16 v0, 0x8

    .line 174
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/common/at;->setVisibility(I)V

    const/4 v0, 0x0

    .line 175
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/at;->kgy:Lcom/bytedance/sdk/openadsdk/common/nu;

    .line 176
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/at;->ct:Ljava/lang/Runnable;

    if-eqz v1, :cond_1

    .line 177
    invoke-virtual {p0, v1}, Lcom/bytedance/sdk/openadsdk/common/at;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 179
    :cond_1
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/at;->noq:Ljava/lang/Runnable;

    if-eqz v1, :cond_2

    .line 180
    invoke-virtual {p0, v1}, Lcom/bytedance/sdk/openadsdk/common/at;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 182
    :cond_2
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/at;->noq:Ljava/lang/Runnable;

    .line 183
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/at;->ct:Ljava/lang/Runnable;

    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "me"    # Landroid/view/MotionEvent;

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p0, p1}, Lcom/safedk/android/analytics/brandsafety/DetectTouchUtils;->viewOnTouch(Ljava/lang/String;Landroid/view/View;Landroid/view/MotionEvent;)V

    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public getLoadingStyle()Lcom/bytedance/sdk/openadsdk/common/nu;
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/at;->kgy:Lcom/bytedance/sdk/openadsdk/common/nu;

    return-object v0
.end method

.method public kgy()V
    .locals 5

    .line 119
    new-instance v0, Lcom/bytedance/sdk/openadsdk/common/at$1;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/common/at$1;-><init>(Lcom/bytedance/sdk/openadsdk/common/at;)V

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/common/at;->post(Ljava/lang/Runnable;)Z

    .line 127
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/at;->ct:Ljava/lang/Runnable;

    if-nez v0, :cond_0

    .line 128
    new-instance v0, Lcom/bytedance/sdk/openadsdk/common/at$2;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/common/at$2;-><init>(Lcom/bytedance/sdk/openadsdk/common/at;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/at;->ct:Ljava/lang/Runnable;

    .line 135
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/at;->ct:Ljava/lang/Runnable;

    iget-wide v1, p0, Lcom/bytedance/sdk/openadsdk/common/at;->uq:J

    const-wide/16 v3, 0x3e8

    mul-long/2addr v1, v3

    invoke-virtual {p0, v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/common/at;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public kgy(I)V
    .locals 2

    const/16 v0, 0x64

    if-eq p1, v0, :cond_0

    .line 139
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/common/at;->rz:I

    sub-int v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/4 v1, 0x7

    if-ge v0, v1, :cond_0

    return-void

    .line 142
    :cond_0
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/common/at;->rz:I

    .line 143
    invoke-static {}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/ahm/kgy;->kgy()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 144
    iget p1, p0, Lcom/bytedance/sdk/openadsdk/common/at;->rz:I

    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/common/at;->ahm(I)V

    return-void

    .line 146
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/at;->noq:Ljava/lang/Runnable;

    if-nez p1, :cond_2

    .line 147
    new-instance p1, Lcom/bytedance/sdk/openadsdk/common/at$3;

    invoke-direct {p1, p0}, Lcom/bytedance/sdk/openadsdk/common/at$3;-><init>(Lcom/bytedance/sdk/openadsdk/common/at;)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/at;->noq:Ljava/lang/Runnable;

    .line 154
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/at;->noq:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/common/at;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 9

    if-eqz p1, :cond_0

    .line 53
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->fpz()Lcom/bytedance/sdk/openadsdk/core/model/gm;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 55
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/gm;->kgy()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/common/at;->uq:J

    .line 58
    :cond_0
    new-instance v0, Lcom/bytedance/sdk/openadsdk/common/nu;

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/common/at;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/bytedance/sdk/openadsdk/common/nu;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/at;->kgy:Lcom/bytedance/sdk/openadsdk/common/nu;

    .line 59
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/common/nu;->kgy()Landroid/view/View;

    move-result-object v0

    .line 60
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    .line 61
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 63
    :cond_1
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x11

    .line 64
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 65
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p1, :cond_a

    .line 67
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->fv()Z

    move-result v1

    .line 69
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/common/at;->kgy:Lcom/bytedance/sdk/openadsdk/common/nu;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/common/nu;->ahm()Lcom/bytedance/sdk/openadsdk/core/widget/um;

    move-result-object v2

    const/16 v3, 0x8

    if-eqz v2, :cond_6

    .line 71
    iget-boolean v4, p0, Lcom/bytedance/sdk/openadsdk/common/at;->yo:Z

    if-nez v4, :cond_5

    if-eqz v1, :cond_2

    goto :goto_1

    .line 76
    :cond_2
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->pm()Lcom/bytedance/sdk/openadsdk/core/model/um;

    move-result-object v4

    if-eqz v4, :cond_3

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->pm()Lcom/bytedance/sdk/openadsdk/core/model/um;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/core/model/um;->kgy()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 77
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->pm()Lcom/bytedance/sdk/openadsdk/core/model/um;

    move-result-object v4

    goto :goto_0

    :cond_3
    const/4 v4, 0x0

    :goto_0
    if-eqz v4, :cond_4

    .line 80
    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/core/model/um;->kgy()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_4

    .line 82
    :try_start_0
    invoke-static {v4}, Lcom/bytedance/sdk/openadsdk/ra/uq;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/um;)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v5

    const/4 v6, 0x1

    invoke-interface {v5, v6}, Lcom/bytedance/sdk/component/noq/ra;->rz(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v5

    new-instance v6, Lcom/bytedance/sdk/openadsdk/ra/ahm;

    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/core/model/um;->kgy()Ljava/lang/String;

    move-result-object v4

    new-instance v7, Lcom/bytedance/sdk/openadsdk/utils/uf;

    invoke-direct {v7, v2}, Lcom/bytedance/sdk/openadsdk/utils/uf;-><init>(Landroid/widget/ImageView;)V

    invoke-direct {v6, p1, v4, v7}, Lcom/bytedance/sdk/openadsdk/ra/ahm;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bytedance/sdk/component/noq/dg;)V

    invoke-interface {v5, v6}, Lcom/bytedance/sdk/component/noq/ra;->kgy(Lcom/bytedance/sdk/component/noq/dg;)Lcom/bytedance/sdk/component/noq/gf;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v4

    .line 83
    const-string v5, "UuAkgSKyYMqBXthPuhilPw=="

    const/16 v6, 0x53

    const-string v7, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erSVU4A=="

    const-string v8, "d+8jkQqybveBTdJxgxCkIVXpAZQas3zT"

    invoke-static {v4, v7, v8, v5, v6}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 87
    :cond_4
    invoke-virtual {v2, v3}, Lcom/bytedance/sdk/openadsdk/core/widget/um;->setVisibility(I)V

    goto :goto_2

    .line 73
    :cond_5
    :goto_1
    invoke-virtual {v2, v3}, Lcom/bytedance/sdk/openadsdk/core/widget/um;->setVisibility(I)V

    .line 93
    :cond_6
    :goto_2
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/common/at;->kgy:Lcom/bytedance/sdk/openadsdk/common/nu;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/common/nu;->rz()Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    move-result-object v2

    if-eqz v2, :cond_a

    .line 95
    iget-boolean v4, p0, Lcom/bytedance/sdk/openadsdk/common/at;->yo:Z

    if-nez v4, :cond_9

    if-eqz v1, :cond_7

    goto :goto_3

    .line 99
    :cond_7
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ti()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8

    .line 100
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ti()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 102
    :cond_8
    invoke-virtual {v2, v3}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setVisibility(I)V

    goto :goto_4

    .line 97
    :cond_9
    :goto_3
    const-string p1, "Loading"

    invoke-virtual {v2, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setText(Ljava/lang/CharSequence;)V

    .line 108
    :cond_a
    :goto_4
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/common/at;->addView(Landroid/view/View;)V

    .line 111
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/common/at;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/common/at;->rz(I)V

    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 202
    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 203
    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/common/at;->rz(I)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 188
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->onDetachedFromWindow()V

    .line 190
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/at;->ct:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 191
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/common/at;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    .line 192
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/at;->ct:Ljava/lang/Runnable;

    :cond_0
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

    invoke-virtual {p0, v0, v0}, Lcom/bytedance/sdk/openadsdk/common/at;->setMeasuredDimension(II)V

    return-void

    :cond_0
    invoke-super {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->onMeasure(II)V

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p0, p1, p2}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->viewOnMeasure(Ljava/lang/String;Landroid/view/View;II)V

    return-void
.end method

.method public setOnlyLoading(Z)V
    .locals 0

    .line 47
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/common/at;->yo:Z

    return-void
.end method
