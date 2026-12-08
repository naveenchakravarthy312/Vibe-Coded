.class public Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/adexpress/dynamic/rz/yo;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/bytedance/sdk/component/adexpress/dynamic/rz/yo<",
        "Lcom/bytedance/sdk/component/adexpress/noq/fpz;",
        ">;"
    }
.end annotation


# instance fields
.field private ahm:Landroid/content/Context;

.field private ct:Ljava/lang/String;

.field private kgy:Lcom/bytedance/sdk/component/adexpress/noq/fpz;

.field private noq:Lcom/bytedance/sdk/component/adexpress/dynamic/uq/ra;

.field private rz:Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/ct;

.field private uq:Lcom/bytedance/sdk/component/adexpress/dynamic/uq/yo;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/ct;Lcom/bytedance/sdk/component/adexpress/dynamic/uq/yo;Ljava/lang/String;Lcom/bytedance/sdk/component/adexpress/dynamic/uq/ra;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->ahm:Landroid/content/Context;

    .line 34
    iput-object p2, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->rz:Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/ct;

    .line 35
    iput-object p3, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->uq:Lcom/bytedance/sdk/component/adexpress/dynamic/uq/yo;

    .line 36
    iput-object p4, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->ct:Ljava/lang/String;

    .line 37
    iput-object p5, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->noq:Lcom/bytedance/sdk/component/adexpress/dynamic/uq/ra;

    .line 38
    invoke-direct {p0}, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->ct()V

    return-void
.end method

.method private ct()V
    .locals 7

    .line 42
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->uq:Lcom/bytedance/sdk/component/adexpress/dynamic/uq/yo;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/dynamic/uq/yo;->jc()I

    move-result v0

    .line 43
    iget-object v1, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->rz:Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/ct;

    invoke-virtual {v1}, Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/ct;->getDynamicClickListener()Lcom/bytedance/sdk/component/adexpress/dynamic/noq/kgy;

    move-result-object v1

    .line 45
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 46
    const-string v3, "convertActionType"

    const/4 v4, 0x2

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 48
    const-string v3, "UuAkgTW1bNA="

    const/16 v4, 0x30

    const-string v5, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTDE40VpTBL/CiGEPJt3o5L2lSPX6kmT+s/lACo"

    const-string v6, "bPwkkgSwbOCVQ9NYpR+0LUnvLoE="

    invoke-static {v2, v5, v6, v3, v4}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 51
    :goto_0
    const-string v2, "18"

    iget-object v3, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->ct:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 52
    new-instance v2, Lcom/bytedance/sdk/component/adexpress/noq/fpz;

    iget-object v3, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->ahm:Landroid/content/Context;

    invoke-static {v3}, Lcom/bytedance/sdk/component/adexpress/rz/kgy;->gf(Landroid/content/Context;)Landroid/view/View;

    move-result-object v4

    iget-object v5, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->noq:Lcom/bytedance/sdk/component/adexpress/dynamic/uq/ra;

    invoke-direct {v2, v3, v4, v5}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;-><init>(Landroid/content/Context;Landroid/view/View;Lcom/bytedance/sdk/component/adexpress/dynamic/uq/ra;)V

    iput-object v2, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/fpz;

    .line 54
    invoke-virtual {v2}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->getWriggleLayout()Landroid/widget/LinearLayout;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 55
    iget-object v2, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/fpz;

    invoke-virtual {v2}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->getWriggleLayout()Landroid/widget/LinearLayout;

    move-result-object v2

    move-object v3, v1

    check-cast v3, Landroid/view/View$OnClickListener;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 57
    :cond_0
    iget-object v2, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/fpz;

    invoke-virtual {v2}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->getTopTextView()Landroid/widget/TextView;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 58
    iget-object v2, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->uq:Lcom/bytedance/sdk/component/adexpress/dynamic/uq/yo;

    invoke-virtual {v2}, Lcom/bytedance/sdk/component/adexpress/dynamic/uq/yo;->yx()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 59
    iget-object v2, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/fpz;

    invoke-virtual {v2}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->getTopTextView()Landroid/widget/TextView;

    move-result-object v2

    iget-object v3, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->ahm:Landroid/content/Context;

    const-string v4, "tt_splash_wriggle_top_text_style_17"

    invoke-static {v3, v4}, Lcom/bytedance/sdk/component/utils/ay;->ahm(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(I)V

    goto :goto_1

    .line 61
    :cond_1
    iget-object v2, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/fpz;

    invoke-virtual {v2}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->getTopTextView()Landroid/widget/TextView;

    move-result-object v2

    iget-object v3, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->uq:Lcom/bytedance/sdk/component/adexpress/dynamic/uq/yo;

    invoke-virtual {v3}, Lcom/bytedance/sdk/component/adexpress/dynamic/uq/yo;->yx()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 65
    :cond_2
    new-instance v2, Lcom/bytedance/sdk/component/adexpress/noq/fpz;

    iget-object v3, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->ahm:Landroid/content/Context;

    invoke-static {v3}, Lcom/bytedance/sdk/component/adexpress/rz/kgy;->gf(Landroid/content/Context;)Landroid/view/View;

    move-result-object v4

    iget-object v5, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->noq:Lcom/bytedance/sdk/component/adexpress/dynamic/uq/ra;

    invoke-direct {v2, v3, v4, v5}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;-><init>(Landroid/content/Context;Landroid/view/View;Lcom/bytedance/sdk/component/adexpress/dynamic/uq/ra;)V

    iput-object v2, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/fpz;

    .line 67
    :cond_3
    :goto_1
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0x51

    .line 69
    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 70
    iget-object v3, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/fpz;

    iget-object v4, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->ahm:Landroid/content/Context;

    int-to-float v0, v0

    invoke-static {v4, v0}, Lcom/bytedance/sdk/component/adexpress/uq/yo;->kgy(Landroid/content/Context;F)F

    move-result v0

    float-to-int v0, v0

    neg-int v0, v0

    int-to-float v0, v0

    invoke-virtual {v3, v0}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->setTranslationY(F)V

    .line 71
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/fpz;

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 72
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/fpz;

    iget-object v2, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->uq:Lcom/bytedance/sdk/component/adexpress/dynamic/uq/yo;

    invoke-virtual {v2}, Lcom/bytedance/sdk/component/adexpress/dynamic/uq/yo;->pxt()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->setShakeText(Ljava/lang/String;)V

    .line 73
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/fpz;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->setClipChildren(Z)V

    .line 74
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/fpz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->getWriggleProgressIv()Landroid/view/View;

    move-result-object v0

    .line 76
    iget-object v2, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/fpz;

    new-instance v3, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp$1;-><init>(Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;Landroid/view/View;Lcom/bytedance/sdk/component/adexpress/dynamic/noq/kgy;)V

    invoke-virtual {v2, v3}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->setOnShakeViewListener(Lcom/bytedance/sdk/component/adexpress/noq/fpz$kgy;)V

    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/fpz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->clearAnimation()V

    return-void
.end method

.method public kgy()V
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/fpz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/noq/fpz;->kgy()V

    return-void
.end method

.method public synthetic rz()Landroid/view/ViewGroup;
    .locals 1

    .line 23
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->uq()Lcom/bytedance/sdk/component/adexpress/noq/fpz;

    move-result-object v0

    return-object v0
.end method

.method public uq()Lcom/bytedance/sdk/component/adexpress/noq/fpz;
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/fpp;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/fpz;

    return-object v0
.end method
