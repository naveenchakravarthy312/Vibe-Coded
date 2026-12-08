.class Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/common/gm$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/common/gm;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;Lcom/bytedance/sdk/openadsdk/common/gm;)V
    .locals 0

    .line 571
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->kgy:Lcom/bytedance/sdk/openadsdk/common/gm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 3

    .line 578
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;)Lcom/bytedance/sdk/component/ra/fi;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 579
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getUrl()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 580
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;->kgy:Lcom/bytedance/sdk/openadsdk/core/ct/noq;

    if-eqz v1, :cond_0

    .line 581
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;->kgy:Lcom/bytedance/sdk/openadsdk/core/ct/noq;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/ct/noq;->setVisibility(I)V

    .line 582
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;->kgy:Lcom/bytedance/sdk/openadsdk/core/ct/noq;

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/ct/noq;->setProgress(I)V

    .line 584
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->fi()V

    .line 585
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getUrl()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 587
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->kgy(Ljava/lang/String;)V

    .line 589
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->kgy:Lcom/bytedance/sdk/openadsdk/common/gm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy()V

    .line 592
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;

    const-string v1, "onSelectRetry"

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;Ljava/lang/String;)V

    return-void
.end method

.method public ct()V
    .locals 3

    .line 630
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;->ahm(Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;)Lcom/bytedance/sdk/openadsdk/common/sx;

    move-result-object v0

    if-nez v0, :cond_0

    .line 631
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/common/sx;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;

    invoke-direct {v1, v2}, Lcom/bytedance/sdk/openadsdk/common/sx;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;Lcom/bytedance/sdk/openadsdk/common/sx;)Lcom/bytedance/sdk/openadsdk/common/sx;

    .line 632
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;->ahm(Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;)Lcom/bytedance/sdk/openadsdk/common/sx;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/common/sx;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 633
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;->ahm(Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;)Lcom/bytedance/sdk/openadsdk/common/sx;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/common/sx;->setCanceledOnTouchOutside(Z)V

    .line 635
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;->ahm(Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;)Lcom/bytedance/sdk/openadsdk/common/sx;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/common/sx;->show()V

    .line 637
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;

    const-string v1, "onSelectReport"

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;Ljava/lang/String;)V

    .line 638
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->kgy:Lcom/bytedance/sdk/openadsdk/common/gm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy()V

    return-void
.end method

.method public kgy()V
    .locals 1

    .line 574
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->kgy:Lcom/bytedance/sdk/openadsdk/common/gm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy()V

    return-void
.end method

.method public noq()V
    .locals 2

    .line 644
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;

    const-string v1, "onSelectPrivacy"

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;Ljava/lang/String;)V

    .line 645
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->kgy:Lcom/bytedance/sdk/openadsdk/common/gm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy()V

    return-void
.end method

.method public rz()V
    .locals 3

    .line 596
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;)Lcom/bytedance/sdk/component/ra/fi;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 597
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;)Lcom/bytedance/sdk/component/ra/fi;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getUrl()Ljava/lang/String;

    move-result-object v0

    .line 598
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 600
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;

    const-string v2, "clipboard"

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    if-eqz v1, :cond_0

    .line 602
    const-string v2, "URL"

    invoke-static {v2, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    .line 603
    invoke-virtual {v1, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 610
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;

    const-string v1, "onSelectCopyLink"

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;Ljava/lang/String;)V

    .line 611
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->kgy:Lcom/bytedance/sdk/openadsdk/common/gm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy()V

    return-void
.end method

.method public uq()V
    .locals 3

    .line 615
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;)Lcom/bytedance/sdk/component/ra/fi;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 616
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 617
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;)Lcom/bytedance/sdk/component/ra/fi;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/component/ra/fi;->getUrl()Ljava/lang/String;

    move-result-object v1

    .line 618
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 619
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 620
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Lcom/bytedance/sdk/component/utils/ahm;->kgy(Landroid/content/Context;Landroid/content/Intent;Lcom/bytedance/sdk/component/utils/ahm$ahm;)V

    .line 623
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;

    const-string v1, "onSelectOpenInBrowser"

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;Ljava/lang/String;)V

    .line 624
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity$13$1;->kgy:Lcom/bytedance/sdk/openadsdk/common/gm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy()V

    :cond_1
    return-void
.end method
