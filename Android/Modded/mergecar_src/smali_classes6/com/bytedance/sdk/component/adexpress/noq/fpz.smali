.class public Lcom/bytedance/sdk/component/adexpress/noq/fpz;
.super Landroid/widget/LinearLayout;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/component/adexpress/noq/fpz$kgy;
    }
.end annotation


# instance fields
.field private ahm:Lcom/bytedance/sdk/component/utils/lqi;

.field private ct:Landroid/widget/LinearLayout;

.field private kgy:Landroid/widget/TextView;

.field private noq:Lcom/bytedance/adsdk/ahm/noq;

.field private rz:Landroid/widget/TextView;

.field private uq:Lcom/bytedance/sdk/component/adexpress/noq/fpz$kgy;

.field private yo:Lcom/bytedance/sdk/component/adexpress/dynamic/uq/ra;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;Lcom/bytedance/sdk/component/adexpress/dynamic/uq/ra;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 27
    iput-object p3, p0, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->yo:Lcom/bytedance/sdk/component/adexpress/dynamic/uq/ra;

    .line 28
    invoke-direct {p0, p1, p2}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->kgy(Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/component/adexpress/noq/fpz;)Lcom/bytedance/adsdk/ahm/noq;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->noq:Lcom/bytedance/adsdk/ahm/noq;

    return-object p0
.end method

.method private kgy(Landroid/content/Context;Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x0

    .line 32
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->setClipChildren(Z)V

    .line 33
    invoke-virtual {p0, p2}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->addView(Landroid/view/View;)V

    const p1, 0x7d06ffe2

    .line 34
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->ct:Landroid/widget/LinearLayout;

    const p1, 0x7d06ffdf

    .line 35
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->kgy:Landroid/widget/TextView;

    const p1, 0x7d06ffde

    .line 36
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->rz:Landroid/widget/TextView;

    const p1, 0x7d06ffd2

    .line 37
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/bytedance/adsdk/ahm/noq;

    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->noq:Lcom/bytedance/adsdk/ahm/noq;

    .line 38
    const-string p2, "lottie_json/twist_multi_angle.json"

    invoke-virtual {p1, p2}, Lcom/bytedance/adsdk/ahm/noq;->setAnimation(Ljava/lang/String;)V

    .line 39
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->noq:Lcom/bytedance/adsdk/ahm/noq;

    const-string p2, "images/"

    invoke-virtual {p1, p2}, Lcom/bytedance/adsdk/ahm/noq;->setImageAssetsFolder(Ljava/lang/String;)V

    .line 40
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->noq:Lcom/bytedance/adsdk/ahm/noq;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/bytedance/adsdk/ahm/noq;->kgy(Z)V

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "me"    # Landroid/view/MotionEvent;

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p0, p1}, Lcom/safedk/android/analytics/brandsafety/DetectTouchUtils;->viewOnTouch(Ljava/lang/String;Landroid/view/View;Landroid/view/MotionEvent;)V

    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public getTopTextView()Landroid/widget/TextView;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->kgy:Landroid/widget/TextView;

    return-object v0
.end method

.method public getWriggleLayout()Landroid/widget/LinearLayout;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->ct:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method public getWriggleProgressIv()Landroid/view/View;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->noq:Lcom/bytedance/adsdk/ahm/noq;

    return-object v0
.end method

.method public kgy()V
    .locals 3

    .line 68
    new-instance v0, Lcom/bytedance/sdk/component/adexpress/noq/fpz$1;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/component/adexpress/noq/fpz$1;-><init>(Lcom/bytedance/sdk/component/adexpress/noq/fpz;)V

    const-wide/16 v1, 0x1f4

    invoke-virtual {p0, v0, v1, v2}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 81
    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V

    .line 82
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 83
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->ahm:Lcom/bytedance/sdk/component/utils/lqi;

    if-nez v0, :cond_0

    .line 84
    new-instance v0, Lcom/bytedance/sdk/component/utils/lqi;

    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/bytedance/sdk/component/utils/lqi;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->ahm:Lcom/bytedance/sdk/component/utils/lqi;

    .line 87
    :cond_0
    new-instance v0, Lcom/bytedance/sdk/component/adexpress/noq/fpz$2;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/component/adexpress/noq/fpz$2;-><init>(Lcom/bytedance/sdk/component/adexpress/noq/fpz;)V

    .line 97
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->yo:Lcom/bytedance/sdk/component/adexpress/dynamic/uq/ra;

    if-eqz v0, :cond_1

    .line 98
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/dynamic/uq/ra;->rz()I

    .line 99
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->yo:Lcom/bytedance/sdk/component/adexpress/dynamic/uq/ra;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/dynamic/uq/ra;->ct()I

    .line 100
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->yo:Lcom/bytedance/sdk/component/adexpress/dynamic/uq/ra;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/dynamic/uq/ra;->noq()Lorg/json/JSONObject;

    .line 101
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->yo:Lcom/bytedance/sdk/component/adexpress/dynamic/uq/ra;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/dynamic/uq/ra;->fi()Lorg/json/JSONObject;

    :cond_1
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 5

    .line 109
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    .line 114
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->noq:Lcom/bytedance/adsdk/ahm/noq;

    if-eqz v0, :cond_0

    .line 115
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq;->ct()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v0

    .line 117
    const-string v1, "VOAJkBe9as+FTvFPgxyXIVXqIoI="

    const/16 v2, 0x75

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTDE40VpTBL/CiGEPJ+zoRN0kk="

    const-string v4, "bPwkkgSwbOCVQ9NYrR+pJVr6JJoNimDClw=="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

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

    invoke-virtual {p0, v0, v0}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->setMeasuredDimension(II)V

    return-void

    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p0, p1, p2}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->viewOnMeasure(Ljava/lang/String;Landroid/view/View;II)V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    return-void
.end method

.method public setOnShakeViewListener(Lcom/bytedance/sdk/component/adexpress/noq/fpz$kgy;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->uq:Lcom/bytedance/sdk/component/adexpress/noq/fpz$kgy;

    return-void
.end method

.method public setShakeText(Ljava/lang/String;)V
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->rz:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
