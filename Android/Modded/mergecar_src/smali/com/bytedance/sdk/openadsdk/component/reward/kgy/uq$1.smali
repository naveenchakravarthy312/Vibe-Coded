.class Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/common/xh$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->ahm(Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ahm(Landroid/view/View;)V
    .locals 3

    .line 147
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ra:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 148
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    if-eqz p1, :cond_0

    .line 149
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    const-string v1, "feedback"

    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->ahm(Ljava/lang/String;)V

    .line 151
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    iget-boolean p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->uq:Z

    const/4 v1, 0x1

    if-eqz p1, :cond_1

    .line 152
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    if-eqz p1, :cond_6

    .line 154
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->kgy(IZ)V

    return-void

    .line 158
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;

    invoke-virtual {p1, v2}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;)V

    .line 159
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->gf()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 160
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->gm()V

    .line 162
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->rz(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 163
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->wl()Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    move-result-object p1

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object v2

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {p1, v2, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ahm(Lcom/bytedance/sdk/openadsdk/activity/single/fi;I)V

    .line 165
    :cond_3
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 v1, 0x4

    invoke-static {p1, v1}, Lcom/bytedance/sdk/openadsdk/fpz/kgy/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;I)V

    .line 166
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ioy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->kgy(I)V

    .line 167
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ioy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->ct()V

    .line 168
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xts:Lcom/bytedance/sdk/openadsdk/utils/kus;

    if-eqz p1, :cond_4

    .line 169
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xts:Lcom/bytedance/sdk/openadsdk/utils/kus;

    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/utils/kus;->kgy()V

    .line 171
    :cond_4
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 172
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->muf:Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;

    .line 173
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;

    instance-of v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/ahm/yo;

    if-eqz v0, :cond_5

    .line 174
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->ct(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)V

    return-void

    :cond_5
    if-eqz p1, :cond_6

    .line 176
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;->dg()V

    :cond_6
    return-void
.end method

.method public kgy(Landroid/view/View;)V
    .locals 3

    .line 95
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ra:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 96
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    if-eqz p1, :cond_0

    .line 97
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    const-string v0, "feedback"

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->kgy(Ljava/lang/String;)V

    .line 101
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p1

    const-string v0, "landing_page"

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p1

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    .line 103
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gf:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 104
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 105
    const-string v0, "playable"

    goto :goto_0

    .line 106
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wbb()Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    .line 109
    :cond_3
    const-string v0, "endcard"

    goto :goto_0

    .line 112
    :cond_4
    const-string v0, "video_player"

    .line 114
    :cond_5
    :goto_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->ahm(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/common/xh;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/common/xh;->setDislikeSource(Ljava/lang/String;)V

    .line 116
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    iget-boolean p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->uq:Z

    const/16 v0, 0x8

    if-eqz p1, :cond_6

    .line 117
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    if-eqz p1, :cond_b

    .line 118
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->kgy(IZ)V

    return-void

    .line 122
    :cond_6
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;->kus()V

    .line 123
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->noq()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 124
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ay()V

    .line 126
    :cond_7
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->rz(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 127
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->wl()Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    move-result-object p1

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object v1

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    const/4 v2, 0x2

    invoke-virtual {p1, v1, v2}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ahm(Lcom/bytedance/sdk/openadsdk/activity/single/fi;I)V

    .line 129
    :cond_8
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/fpz/kgy/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;I)V

    .line 130
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ioy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->noq()V

    .line 131
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ioy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->fi()V

    .line 132
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xts:Lcom/bytedance/sdk/openadsdk/utils/kus;

    if-eqz p1, :cond_9

    .line 133
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xts:Lcom/bytedance/sdk/openadsdk/utils/kus;

    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/utils/kus;->ahm()V

    .line 135
    :cond_9
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 136
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->muf:Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;

    .line 137
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;

    instance-of v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/ahm/yo;

    if-eqz v0, :cond_a

    .line 138
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->uq(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)V

    return-void

    :cond_a
    if-eqz p1, :cond_b

    .line 140
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;->um()V

    :cond_b
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/FilterWord;)V
    .locals 1

    .line 188
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object v0

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->nu:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/FilterWord;->hasSecondOptions()Z

    move-result p1

    if-nez p1, :cond_1

    .line 189
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->nu:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 190
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-eqz p1, :cond_0

    .line 191
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->wl()Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->rz(Z)V

    .line 193
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;->noq(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/uq;)V

    :cond_1
    return-void
.end method
