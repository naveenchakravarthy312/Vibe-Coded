.class final Lcom/bytedance/sdk/openadsdk/common/kgy$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/component/reward/top/ahm;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/common/kgy;->rz(Lcom/bytedance/sdk/openadsdk/common/kus;)Lcom/bytedance/sdk/openadsdk/component/reward/top/ahm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/common/dg;

.field final synthetic ct:Lcom/bytedance/sdk/openadsdk/common/kgy$ahm;

.field final synthetic kgy:Ljava/lang/String;

.field final synthetic noq:Lcom/bytedance/sdk/openadsdk/common/kus;

.field final synthetic rz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

.field final synthetic uq:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/common/dg;Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;ZLcom/bytedance/sdk/openadsdk/common/kgy$ahm;Lcom/bytedance/sdk/openadsdk/common/kus;)V
    .locals 0

    .line 155
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->kgy:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->ahm:Lcom/bytedance/sdk/openadsdk/common/dg;

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->rz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iput-boolean p4, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->uq:Z

    iput-object p5, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->ct:Lcom/bytedance/sdk/openadsdk/common/kgy$ahm;

    iput-object p6, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->noq:Lcom/bytedance/sdk/openadsdk/common/kus;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ahm(Landroid/view/View;)V
    .locals 1

    .line 184
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->rz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    if-eqz p1, :cond_1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->wy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->rz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xkh:Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;

    if-nez p1, :cond_0

    goto :goto_0

    .line 187
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->rz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->wy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->rz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xkh:Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public kgy(Landroid/view/View;)V
    .locals 3

    .line 160
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->ahm:Lcom/bytedance/sdk/openadsdk/common/dg;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->rz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->kgy:Ljava/lang/String;

    invoke-static {p1, v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/common/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/common/dg;Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;ZLjava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 165
    :cond_0
    iget-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->uq:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->rz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->kgy:Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->ct:Lcom/bytedance/sdk/openadsdk/common/kgy$ahm;

    invoke-static {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/common/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/common/kgy$ahm;)Z

    move-result p1

    if-eqz p1, :cond_1

    :goto_0
    return-void

    .line 169
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->rz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/common/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    .line 171
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->rz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->ct:Lcom/bytedance/sdk/openadsdk/common/kgy$ahm;

    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/common/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;Lcom/bytedance/sdk/openadsdk/common/kgy$ahm;)V

    return-void
.end method

.method public kgy(Landroid/view/View;Ljava/lang/String;)V
    .locals 1

    .line 176
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->rz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    if-nez p1, :cond_0

    return-void

    .line 179
    :cond_0
    iget-object v0, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xkh:Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;

    invoke-static {p1, v0, p2}, Lcom/bytedance/sdk/openadsdk/common/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;Ljava/lang/String;)V

    return-void
.end method

.method public rz(Landroid/view/View;)V
    .locals 0

    .line 192
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->rz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    if-eqz p1, :cond_1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->muf:Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;

    if-nez p1, :cond_0

    goto :goto_0

    .line 195
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->rz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->muf:Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;->ra()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 197
    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    :cond_1
    :goto_0
    return-void
.end method

.method public uq(Landroid/view/View;)V
    .locals 2

    .line 203
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->noq:Lcom/bytedance/sdk/openadsdk/common/kus;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/common/kus;->kgy()Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->noq:Lcom/bytedance/sdk/openadsdk/common/kus;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/common/kus;->yo()Lcom/bytedance/sdk/openadsdk/common/kgy$kgy;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 206
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->noq:Lcom/bytedance/sdk/openadsdk/common/kus;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/common/kus;->yo()Lcom/bytedance/sdk/openadsdk/common/kgy$kgy;

    move-result-object v0

    .line 207
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/kgy$3;->noq:Lcom/bytedance/sdk/openadsdk/common/kus;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/common/kus;->kgy()Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Lcom/bytedance/sdk/openadsdk/common/kgy$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;Landroid/view/View;)V

    :cond_1
    :goto_0
    return-void
.end method
