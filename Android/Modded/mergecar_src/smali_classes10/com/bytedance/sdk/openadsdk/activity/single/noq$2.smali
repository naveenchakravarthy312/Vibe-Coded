.class Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/component/reward/top/ahm;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/activity/single/noq;->b_()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

.field final synthetic kgy:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/activity/single/noq;Landroid/view/View;)V
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->kgy:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ahm(Landroid/view/View;)V
    .locals 0

    .line 178
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->f_()V

    return-void
.end method

.method public kgy(Landroid/view/View;)V
    .locals 2

    .line 134
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->twf:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-nez p1, :cond_0

    .line 138
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->dta()V

    return-void

    .line 141
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ikw()V

    .line 142
    new-instance p1, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;

    invoke-direct {p1}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;-><init>()V

    .line 143
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->twf()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->ahm(J)V

    .line 144
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->jpc()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->uq(J)V

    .line 145
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->xh()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->rz(J)V

    const/4 v0, 0x3

    .line 146
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->rz(I)V

    .line 147
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->fpz()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->uq(I)V

    .line 148
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ahm()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->kgy(J)V

    .line 150
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->fi()Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm/kgy;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct()Lcom/bytedance/sdk/openadsdk/uq/yo;

    move-result-object v1

    invoke-static {v0, p1, v1}, Lcom/bytedance/sdk/openadsdk/uq/ct/kgy/kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm/kgy;Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;Lcom/bytedance/sdk/openadsdk/uq/yo;)V

    .line 151
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->noq:I

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/ft;->rz(I)V

    .line 152
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    const-string v0, "skip"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->kgy(Ljava/lang/String;Z)V

    .line 153
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ikw:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/twf;

    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/twf;->uq(Z)V

    .line 155
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-boolean p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->rz:Z

    if-eqz p1, :cond_1

    .line 156
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    const/4 v0, 0x1

    const/4 v1, 0x4

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->kgy(ZI)V

    goto :goto_0

    .line 159
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->dta()V

    .line 161
    :goto_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wuj()Lcom/bytedance/sdk/openadsdk/core/model/uq;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    if-eqz p1, :cond_2

    .line 162
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wuj()Lcom/bytedance/sdk/openadsdk/core/model/uq;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/uq;->kgy()Lcom/bytedance/sdk/openadsdk/core/twf/uq;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 164
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->twf()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/twf/uq;->noq(J)V

    .line 165
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->twf()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/twf/uq;->ct(J)V

    .line 168
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 v0, 0x5

    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/fpz/ahm/ct;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;I)V

    return-void
.end method

.method public kgy(Landroid/view/View;Ljava/lang/String;)V
    .locals 0

    .line 173
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->kgy(Ljava/lang/String;)V

    return-void
.end method

.method public rz(Landroid/view/View;)V
    .locals 0

    .line 183
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->kgy:Landroid/view/View;

    if-eqz p1, :cond_0

    .line 184
    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    :cond_0
    return-void
.end method

.method public uq(Landroid/view/View;)V
    .locals 1

    .line 190
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq$2;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    iget-object v0, p1, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/activity/single/noq;->ahm(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    return-void
.end method
