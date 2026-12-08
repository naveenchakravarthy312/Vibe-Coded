.class Lcom/bytedance/sdk/openadsdk/core/rz/kgy$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/adexpress/ahm/rz;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Ljava/lang/String;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/gf/um;

.field final synthetic rz:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;Lcom/bytedance/sdk/openadsdk/core/gf/um;Ljava/lang/String;)V
    .locals 0

    .line 277
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$3;->rz:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$3;->ahm:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Landroid/view/ViewGroup;I)Z
    .locals 3

    .line 282
    :try_start_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ioy()V

    .line 283
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$3;->rz:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->ahm(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ug()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 284
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/rz/gf;

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/rz/gf;-><init>(Landroid/content/Context;)V

    .line 286
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$3;->ahm:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/rz/gf;->setClosedListenerKey(Ljava/lang/String;)V

    .line 287
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$3;->rz:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->ahm(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object p2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$3;->rz:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->noq(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    move-result-object v1

    invoke-virtual {p1, p2, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/rz/gf;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/gf/um;Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;)V

    .line 288
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$3;->rz:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/rz/gf;->setAdInteractionListener(Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;)V

    .line 289
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->setVastVideoHelper(Lcom/bytedance/sdk/openadsdk/core/rz/gf;)V

    goto :goto_0

    .line 291
    :cond_0
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/rz/ahm;

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/rz/ahm;-><init>(Landroid/content/Context;)V

    .line 293
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$3;->ahm:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/rz/ahm;->setClosedListenerKey(Ljava/lang/String;)V

    .line 294
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$3;->rz:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->ahm(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object p2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$3;->rz:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->noq(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    move-result-object v1

    invoke-virtual {p1, p2, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/rz/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/gf/um;Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;)V

    .line 295
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$3;->rz:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/rz/ahm;->setAdInteractionListener(Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    const/4 p1, 0x1

    return p1

    :catch_0
    move-exception p1

    .line 297
    const-string p2, "Uv0YhgaeaMSLX8c="

    const/16 v0, 0x129

    const-string v1, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V7CybDbl7wphaxVifAg=="

    const-string v2, "ee8jmwauSNOPR/ZZyEI="

    invoke-static {p1, v1, v2, p2, v0}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 p1, 0x0

    return p1
.end method
