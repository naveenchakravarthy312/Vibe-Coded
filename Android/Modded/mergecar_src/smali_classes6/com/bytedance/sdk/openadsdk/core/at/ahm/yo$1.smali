.class Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/adexpress/ahm/yo;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;

.field final synthetic kgy:Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo$1;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo$1;->kgy:Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(ILjava/lang/String;)V
    .locals 2

    .line 87
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo$1;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo$1;->kgy:Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;

    invoke-static {v0, v1, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;->kgy(Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;ILjava/lang/String;)V

    return-void
.end method

.method public kgy(Landroid/view/View;Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V
    .locals 1

    .line 65
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo$1;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;->kgy(Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;)V

    .line 66
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo$1;->kgy:Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;

    invoke-interface {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;->rz()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_1

    .line 69
    :cond_0
    new-instance p1, Lcom/bytedance/adsdk/ugeno/core/xh;

    invoke-direct {p1}, Lcom/bytedance/adsdk/ugeno/core/xh;-><init>()V

    const/4 v0, 0x0

    .line 70
    invoke-virtual {p1, v0}, Lcom/bytedance/adsdk/ugeno/core/xh;->kgy(I)V

    .line 71
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo$1;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;->ahm(Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;)Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;

    move-result-object v0

    instance-of v0, v0, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy/noq;

    if-eqz v0, :cond_1

    .line 72
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo$1;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;->rz(Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;)Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ct()Lcom/bytedance/sdk/component/adexpress/ahm/gf;

    move-result-object p1

    invoke-interface {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/gf;->noq()V

    goto :goto_0

    .line 74
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo$1;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;->rz(Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;)Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;->uxe()Lcom/bytedance/adsdk/ugeno/core/um;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/bytedance/adsdk/ugeno/core/um;->kgy(Lcom/bytedance/adsdk/ugeno/core/xh;)V

    .line 76
    :goto_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo$1;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;->rz(Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;)Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ct()Lcom/bytedance/sdk/component/adexpress/ahm/gf;

    move-result-object p1

    invoke-interface {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/gf;->gf()V

    .line 77
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo$1;->kgy:Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;

    invoke-interface {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;->ahm()Lcom/bytedance/sdk/component/adexpress/ahm/vs;

    move-result-object p1

    if-nez p1, :cond_2

    :goto_1
    return-void

    .line 81
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo$1;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;->ahm(Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;)Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;

    move-result-object v0

    invoke-interface {p1, v0, p2}, Lcom/bytedance/sdk/component/adexpress/ahm/vs;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/uq;Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V

    .line 82
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo$1;->kgy:Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;

    const/4 p2, 0x1

    invoke-interface {p1, p2}, Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;->kgy(Z)V

    return-void
.end method
