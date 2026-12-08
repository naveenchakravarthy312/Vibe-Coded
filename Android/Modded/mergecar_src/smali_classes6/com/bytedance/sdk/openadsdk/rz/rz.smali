.class public Lcom/bytedance/sdk/openadsdk/rz/rz;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/uf;


# instance fields
.field private final ahm:Landroid/content/Context;

.field private ct:Lcom/bytedance/sdk/openadsdk/core/uf$kgy;

.field public kgy:Lcom/bytedance/sdk/openadsdk/rz/at;

.field private rz:Lcom/bytedance/sdk/openadsdk/rz/uq;

.field private uq:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/openadsdk/FilterWord;",
            ">;",
            "Lcom/bytedance/sdk/openadsdk/core/model/ioy;",
            ")V"
        }
    .end annotation

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/rz;->ahm:Landroid/content/Context;

    .line 37
    invoke-direct {p0, p2, p3, p4}, Lcom/bytedance/sdk/openadsdk/rz/rz;->kgy(Ljava/lang/String;Ljava/util/List;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/rz/rz;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/rz/rz;->uq()V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/rz/rz;)Lcom/bytedance/sdk/openadsdk/rz/uq;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/rz/rz;->rz:Lcom/bytedance/sdk/openadsdk/rz/uq;

    return-object p0
.end method

.method private kgy(Ljava/lang/String;Ljava/util/List;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/openadsdk/FilterWord;",
            ">;",
            "Lcom/bytedance/sdk/openadsdk/core/model/ioy;",
            ")V"
        }
    .end annotation

    .line 41
    new-instance v0, Lcom/bytedance/sdk/openadsdk/rz/uq;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/rz/rz;->ahm:Landroid/content/Context;

    invoke-direct {v0, v1, p1, p2}, Lcom/bytedance/sdk/openadsdk/rz/uq;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/rz;->rz:Lcom/bytedance/sdk/openadsdk/rz/uq;

    .line 42
    new-instance p1, Lcom/bytedance/sdk/openadsdk/rz/at;

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/rz/rz;->ahm:Landroid/content/Context;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/rz;->rz:Lcom/bytedance/sdk/openadsdk/rz/uq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/rz/uq;->getDislikeManager()Lcom/bytedance/sdk/openadsdk/rz/ra;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Lcom/bytedance/sdk/openadsdk/rz/at;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/rz/ra;)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/rz;->kgy:Lcom/bytedance/sdk/openadsdk/rz/at;

    .line 43
    invoke-virtual {p1, p3}, Lcom/bytedance/sdk/openadsdk/rz/at;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 44
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/rz;->kgy:Lcom/bytedance/sdk/openadsdk/rz/at;

    new-instance p2, Lcom/bytedance/sdk/openadsdk/rz/rz$1;

    invoke-direct {p2, p0}, Lcom/bytedance/sdk/openadsdk/rz/rz$1;-><init>(Lcom/bytedance/sdk/openadsdk/rz/rz;)V

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/rz/at;->kgy(Lcom/bytedance/sdk/openadsdk/rz/at$kgy;)V

    .line 82
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/rz;->rz:Lcom/bytedance/sdk/openadsdk/rz/uq;

    new-instance p2, Lcom/bytedance/sdk/openadsdk/rz/rz$2;

    invoke-direct {p2, p0}, Lcom/bytedance/sdk/openadsdk/rz/rz$2;-><init>(Lcom/bytedance/sdk/openadsdk/rz/rz;)V

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/rz/uq;->kgy(Lcom/bytedance/sdk/openadsdk/rz/uq$kgy;)V

    return-void
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/rz/rz;)Lcom/bytedance/sdk/openadsdk/core/uf$kgy;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/rz/rz;->ct:Lcom/bytedance/sdk/openadsdk/core/uf$kgy;

    return-object p0
.end method

.method private uq()V
    .locals 2

    .line 181
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/rz;->ahm:Landroid/content/Context;

    instance-of v1, v0, Landroid/app/Activity;

    if-nez v1, :cond_0

    goto :goto_0

    .line 184
    :cond_0
    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 185
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/rz;->kgy:Lcom/bytedance/sdk/openadsdk/rz/at;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/rz/at;->isShowing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 186
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/rz;->kgy:Lcom/bytedance/sdk/openadsdk/rz/at;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/rz/at;->show()V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 1

    .line 164
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/rz;->rz:Lcom/bytedance/sdk/openadsdk/rz/uq;

    if-eqz v0, :cond_0

    .line 165
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/rz/uq;->destroy()V

    :cond_0
    return-void
.end method

.method public kgy()V
    .locals 2

    .line 147
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/rz;->ahm:Landroid/content/Context;

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 148
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/rz;->rz:Lcom/bytedance/sdk/openadsdk/rz/uq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/rz/uq;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 149
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/rz;->rz:Lcom/bytedance/sdk/openadsdk/rz/uq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/rz/uq;->show()V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/uf$kgy;)V
    .locals 0

    .line 159
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/rz;->ct:Lcom/bytedance/sdk/openadsdk/core/uf$kgy;

    return-void
.end method

.method public kgy(Z)V
    .locals 0

    .line 174
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/rz/rz;->uq:Z

    return-void
.end method

.method public rz()Z
    .locals 1

    .line 170
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/rz/rz;->uq:Z

    return v0
.end method
