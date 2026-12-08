.class public Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static ahm:I = 0x1

.field public static kgy:I = 0x0

.field public static rz:I = 0x2


# instance fields
.field private ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

.field private final uq:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->sdl()Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->uq:Z

    .line 22
    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->noq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p2

    if-eqz p2, :cond_0

    new-instance p2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;

    invoke-direct {p2, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    goto :goto_0

    :cond_0
    new-instance p2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    invoke-direct {p2, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    :goto_0
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    return-void
.end method


# virtual methods
.method public ahm(I)V
    .locals 1

    .line 143
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    if-eqz v0, :cond_0

    .line 144
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->kgy(I)V

    :cond_0
    return-void
.end method

.method public ahm(Z)V
    .locals 1

    .line 207
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    if-eqz v0, :cond_0

    .line 208
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->rz(Z)V

    :cond_0
    return-void
.end method

.method public ahm()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public ct()V
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    if-eqz v0, :cond_0

    .line 124
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->uq()V

    :cond_0
    return-void
.end method

.method public fi()V
    .locals 1

    .line 161
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    if-eqz v0, :cond_0

    .line 162
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->ct()V

    :cond_0
    return-void
.end method

.method public gf()V
    .locals 1

    .line 198
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    if-eqz v0, :cond_0

    .line 199
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->kus()V

    :cond_0
    return-void
.end method

.method public kgy()Lcom/bytedance/sdk/openadsdk/ay/fi;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public kgy(I)V
    .locals 3

    .line 135
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    if-eqz v0, :cond_0

    int-to-long v1, p1

    .line 136
    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->kgy(J)V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/ct;)V
    .locals 1

    .line 149
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    if-eqz v0, :cond_0

    .line 150
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/ct;)V

    :cond_0
    return-void
.end method

.method public kgy(Z)V
    .locals 1

    .line 176
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    if-eqz v0, :cond_0

    .line 177
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->ahm(Z)V

    :cond_0
    return-void
.end method

.method public noq()V
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    if-eqz v0, :cond_0

    .line 130
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->gf()V

    :cond_0
    return-void
.end method

.method public nu()Z
    .locals 1

    .line 222
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    if-eqz v0, :cond_0

    .line 223
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->vs()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public ra()V
    .locals 1

    .line 216
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    if-eqz v0, :cond_0

    .line 217
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->rz()V

    :cond_0
    return-void
.end method

.method public rz()Lcom/bytedance/sdk/openadsdk/twf/ct;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public rz(I)V
    .locals 1

    .line 170
    sget v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->rz:I

    if-eq p1, v0, :cond_0

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    if-eqz p1, :cond_0

    .line 171
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->noq()V

    :cond_0
    return-void
.end method

.method public uq()Z
    .locals 1

    .line 116
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    if-eqz v0, :cond_0

    .line 117
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->ra()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public uq(I)Z
    .locals 1

    .line 182
    sget v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->ahm:I

    if-ne p1, v0, :cond_0

    .line 183
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    if-eqz p1, :cond_0

    .line 184
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->twf()Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public yo()V
    .locals 1

    .line 155
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->ct:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    if-eqz v0, :cond_0

    .line 156
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->kgy()V

    :cond_0
    return-void
.end method
