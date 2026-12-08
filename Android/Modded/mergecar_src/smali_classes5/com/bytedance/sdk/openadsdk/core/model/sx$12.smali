.class Lcom/bytedance/sdk/openadsdk/core/model/sx$12;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/model/sx;->at()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/model/sx;)V
    .locals 0

    .line 494
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$12;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/core/model/sx$12;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1, p2}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewTouched(Ljava/lang/String;Landroid/view/View;Landroid/view/MotionEvent;)Z

    invoke-virtual/range {p0 .. p2}, Lcom/bytedance/sdk/openadsdk/core/model/sx$12;->safedk_sx$12_onTouch_ca3332e01237c9fb6678638477a67be6(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v2

    return v2
.end method

.method public safedk_sx$12_onTouch_ca3332e01237c9fb6678638477a67be6(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4
    .param p1, "p0"    # Landroid/view/View;
    .param p2, "p1"    # Landroid/view/MotionEvent;

    .line 497
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$12;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ra()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    .line 498
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_2

    if-eq v0, v1, :cond_1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x3

    .line 504
    invoke-virtual {p2, v0}, Landroid/view/MotionEvent;->setAction(I)V

    goto :goto_0

    .line 507
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    .line 508
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$12;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->dg(Lcom/bytedance/sdk/openadsdk/core/model/sx;)F

    move-result v2

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$12;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {v3}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ct(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Landroid/app/Activity;

    move-result-object v3

    invoke-static {v2, v0, v3}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(FFLandroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 509
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$12;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    const/4 v2, 0x5

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ahm(I)V

    goto :goto_0

    .line 501
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$12;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-static {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/sx;F)F

    .line 514
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$12;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->xh(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v1, :cond_4

    .line 515
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$12;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 516
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$12;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    new-instance v2, Lcom/bytedance/sdk/openadsdk/core/model/sx$12$1;

    invoke-direct {v2, p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx$12$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/sx$12;)V

    invoke-static {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/sx;Ljava/lang/Runnable;)Z

    .line 526
    :cond_4
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$12;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->um(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 527
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$12;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kus:Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    .line 529
    :cond_5
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$12;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->um(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Z

    move-result p1

    if-nez p1, :cond_6

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_6

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$12;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kus:Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;->yo()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 530
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$12;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->fpp(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/component/ra/fi;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/WebView;->performClick()Z

    .line 531
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$12;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {p1, v1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/sx;Z)Z

    .line 533
    :cond_6
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$12;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vs(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/uq/twf;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 534
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$12;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vs(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/uq/twf;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/uq/twf;->kgy(Landroid/view/MotionEvent;)V

    .line 536
    :cond_7
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$12;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->sx(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/common/ct;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 537
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$12;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->sx(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/common/ct;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/common/ct;->kgy(Landroid/view/MotionEvent;)V

    .line 539
    :cond_8
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$12;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gm(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/kus/uq;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 540
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$12;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gm(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/kus/uq;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/kus/uq;->kgy()V

    :cond_9
    const/4 p1, 0x0

    return p1
.end method
