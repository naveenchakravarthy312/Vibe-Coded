.class public Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field private ct:Z

.field private fi:I

.field private gf:I

.field private kgy:Ljava/lang/String;

.field private noq:Ljava/lang/String;

.field private rz:Ljava/lang/String;

.field private uq:I

.field private yo:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 21
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;->fi:I

    .line 22
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;->gf:I

    return-void
.end method


# virtual methods
.method public ahm()Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object v0
.end method

.method public ahm(I)V
    .locals 0

    .line 82
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;->yo:I

    return-void
.end method

.method public ahm(Ljava/lang/String;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;->rz:Ljava/lang/String;

    return-void
.end method

.method public ct()Z
    .locals 1

    .line 62
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;->ct:Z

    return v0
.end method

.method public fi()I
    .locals 1

    .line 86
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;->fi:I

    return v0
.end method

.method public gf()I
    .locals 1

    .line 94
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;->gf:I

    return v0
.end method

.method public kgy()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;->kgy:Ljava/lang/String;

    return-object v0
.end method

.method public kgy(I)V
    .locals 0

    .line 58
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;->uq:I

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-void
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;->kgy:Ljava/lang/String;

    return-void
.end method

.method public kgy(Z)V
    .locals 0

    .line 66
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;->ct:Z

    return-void
.end method

.method public noq()Ljava/lang/String;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;->noq:Ljava/lang/String;

    return-object v0
.end method

.method public rz()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;->rz:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 42
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_0

    .line 43
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;->rz:Ljava/lang/String;

    .line 46
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;->rz:Ljava/lang/String;

    return-object v0
.end method

.method public rz(Ljava/lang/String;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;->noq:Ljava/lang/String;

    return-void
.end method

.method public uq()I
    .locals 1

    .line 54
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;->uq:I

    return v0
.end method

.method public yo()I
    .locals 1

    .line 78
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;->yo:I

    return v0
.end method
