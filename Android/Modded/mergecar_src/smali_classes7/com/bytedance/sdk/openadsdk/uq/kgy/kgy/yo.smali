.class public Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/yo;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static volatile kgy:Lcom/bytedance/kgy/uq;


# direct methods
.method public static kgy(Landroid/content/Context;)V
    .locals 5

    .line 28
    new-instance v0, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/yo$1;

    const-string v1, "ads"

    invoke-direct {v0, v1, p0}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/yo$1;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    .line 35
    const-class v1, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/gf;

    new-instance v2, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kgy;

    invoke-direct {v2}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kgy;-><init>()V

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/kgy/rz$ct;->kgy(Ljava/lang/Class;Lcom/bytedance/kgy/ahm;)Lcom/bytedance/kgy/rz$ct;

    .line 37
    const-class v1, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/nu;

    new-instance v2, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/at;

    invoke-direct {v2}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/at;-><init>()V

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/kgy/rz$ct;->kgy(Ljava/lang/Class;Lcom/bytedance/kgy/ahm;)Lcom/bytedance/kgy/rz$ct;

    .line 39
    const-class v1, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;

    new-instance v2, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kus;

    invoke-direct {v2}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kus;-><init>()V

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/kgy/rz$ct;->kgy(Ljava/lang/Class;Lcom/bytedance/kgy/ahm;)Lcom/bytedance/kgy/rz$ct;

    .line 42
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz;->ahm()Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz;

    move-result-object v1

    .line 43
    iget-boolean v2, v1, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz;->ahm:Z

    invoke-virtual {v0, v2}, Lcom/bytedance/kgy/rz$ct;->kgy(Z)Lcom/bytedance/kgy/rz$ct;

    .line 45
    iget-boolean v2, v1, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz;->uq:Z

    invoke-virtual {v0, v2}, Lcom/bytedance/kgy/rz$ct;->rz(Z)Lcom/bytedance/kgy/rz$ct;

    .line 47
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/mw;->at()Lcom/bytedance/sdk/component/gf/ahm/yo;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 49
    invoke-virtual {v2}, Lcom/bytedance/sdk/component/gf/ahm/yo;->kgy()I

    move-result v3

    const/4 v4, 0x2

    div-int/2addr v3, v4

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/bytedance/kgy/rz$ct;->kgy(I)Lcom/bytedance/kgy/rz$ct;

    .line 52
    :cond_0
    iget-wide v3, v1, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz;->ct:J

    invoke-virtual {v0, v3, v4}, Lcom/bytedance/kgy/rz$ct;->kgy(J)Lcom/bytedance/kgy/rz$ct;

    .line 54
    iget v1, v1, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz;->yo:I

    invoke-virtual {v0, v1}, Lcom/bytedance/kgy/rz$ct;->ahm(I)V

    .line 56
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/noq/ahm;->kgy()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/kgy/rz$ct;->uq(Z)Lcom/bytedance/kgy/rz$ct;

    .line 59
    new-instance v1, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/yo$2;

    invoke-direct {v1, v2}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/yo$2;-><init>(Lcom/bytedance/sdk/component/gf/ahm/yo;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/kgy/rz$ct;->kgy(Lcom/bytedance/kgy/rz$uq;)Lcom/bytedance/kgy/rz$ct;

    .line 71
    new-instance v1, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/yo$3;

    invoke-direct {v1}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/yo$3;-><init>()V

    invoke-virtual {v0, v1}, Lcom/bytedance/kgy/rz$ct;->kgy(Lcom/bytedance/kgy/rz$kgy;)Lcom/bytedance/kgy/rz$ct;

    .line 92
    invoke-static {p0, v0}, Lcom/bytedance/kgy/rz;->kgy(Landroid/content/Context;Lcom/bytedance/kgy/rz$ct;)Lcom/bytedance/kgy/uq;

    move-result-object p0

    sput-object p0, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/yo;->kgy:Lcom/bytedance/kgy/uq;

    return-void
.end method

.method public static kgy(Lcom/bytedance/kgy/kgy;)V
    .locals 1

    if-nez p0, :cond_0

    goto :goto_0

    .line 109
    :cond_0
    sget-object v0, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/yo;->kgy:Lcom/bytedance/kgy/uq;

    if-nez v0, :cond_1

    .line 110
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/uq/kgy/ahm;->kgy(Landroid/content/Context;)V

    .line 111
    sget-object v0, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/yo;->kgy:Lcom/bytedance/kgy/uq;

    if-nez v0, :cond_1

    :goto_0
    return-void

    .line 115
    :cond_1
    sget-object v0, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/yo;->kgy:Lcom/bytedance/kgy/uq;

    invoke-interface {v0, p0}, Lcom/bytedance/kgy/uq;->kgy(Lcom/bytedance/kgy/kgy;)Z

    return-void
.end method

.method public static kgy(Lcom/bytedance/sdk/openadsdk/uq/kgy;)V
    .locals 1

    .line 99
    new-instance v0, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/gf;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/gf;-><init>(Lcom/bytedance/sdk/openadsdk/uq/kgy;)V

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/yo;->kgy(Lcom/bytedance/kgy/kgy;)V

    return-void
.end method

.method public static kgy()Z
    .locals 1

    .line 119
    sget-object v0, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/yo;->kgy:Lcom/bytedance/kgy/uq;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
