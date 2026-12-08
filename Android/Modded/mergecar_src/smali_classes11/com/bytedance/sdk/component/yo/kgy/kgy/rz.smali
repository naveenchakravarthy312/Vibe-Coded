.class public Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/yo/kgy/kgy/uq;


# instance fields
.field private ahm:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/kgy;

.field private at:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

.field private ct:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/noq;

.field private fi:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

.field private gf:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

.field private kgy:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/uq;

.field private noq:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ct;

.field private nu:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

.field private ra:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

.field private rz:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ahm;

.field private uq:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/yo;

.field private yo:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/yo;->noq()Lcom/bytedance/sdk/component/yo/kgy/yo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/yo/kgy/yo;->ct()Landroid/content/Context;

    move-result-object v0

    .line 42
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->kgy()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 43
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/yo;->noq()Lcom/bytedance/sdk/component/yo/kgy/yo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/component/yo/kgy/yo;->nu()Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->yo:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    .line 44
    new-instance v1, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/uq;

    iget-object v2, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->yo:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    invoke-direct {v1, v0, v2}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/uq;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;)V

    iput-object v1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->kgy:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/uq;

    .line 47
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->ct()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 48
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/yo;->noq()Lcom/bytedance/sdk/component/yo/kgy/yo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/component/yo/kgy/yo;->gf()Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 49
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/yo;->noq()Lcom/bytedance/sdk/component/yo/kgy/yo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/component/yo/kgy/yo;->gf()Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->gf:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    goto :goto_0

    .line 51
    :cond_1
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/yo;->noq()Lcom/bytedance/sdk/component/yo/kgy/yo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/component/yo/kgy/yo;->at()Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->gf:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    .line 53
    :goto_0
    new-instance v1, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ahm;

    iget-object v2, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->gf:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    invoke-direct {v1, v0, v2}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ahm;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;)V

    iput-object v1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->rz:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ahm;

    .line 56
    :cond_2
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->ahm()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 57
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/yo;->noq()Lcom/bytedance/sdk/component/yo/kgy/yo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/component/yo/kgy/yo;->at()Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->fi:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    .line 58
    new-instance v1, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/kgy;

    iget-object v2, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->fi:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    invoke-direct {v1, v0, v2}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/kgy;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;)V

    iput-object v1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->ahm:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/kgy;

    .line 62
    :cond_3
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->rz()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 63
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/yo;->noq()Lcom/bytedance/sdk/component/yo/kgy/yo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/component/yo/kgy/yo;->at()Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->ra:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    .line 64
    new-instance v1, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/yo;

    iget-object v2, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->ra:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    invoke-direct {v1, v0, v2}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/yo;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;)V

    iput-object v1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->uq:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/yo;

    .line 67
    :cond_4
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->uq()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 68
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/yo;->noq()Lcom/bytedance/sdk/component/yo/kgy/yo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/component/yo/kgy/yo;->twf()Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->nu:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    .line 69
    new-instance v1, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/noq;

    iget-object v2, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->nu:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    invoke-direct {v1, v0, v2}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/noq;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;)V

    iput-object v1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->ct:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/noq;

    .line 73
    :cond_5
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->noq()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 74
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/yo;->noq()Lcom/bytedance/sdk/component/yo/kgy/yo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/component/yo/kgy/yo;->kus()Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->at:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    .line 75
    new-instance v1, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ct;

    iget-object v2, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->at:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    invoke-direct {v1, v0, v2}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ct;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;)V

    iput-object v1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->noq:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ct;

    :cond_6
    return-void
.end method

.method private kgy(Ljava/util/List;Ljava/util/List;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 332
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p2, :cond_1

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 334
    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 337
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 338
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;

    if-eqz v1, :cond_0

    .line 340
    invoke-interface {v1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->rz()Ljava/lang/String;

    move-result-object v1

    .line 344
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-interface {p2, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 345
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    .line 349
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    :cond_1
    if-eqz p1, :cond_2

    .line 352
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    const/4 p1, 0x1

    return p1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public ahm(Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;I)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;",
            "I)",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;",
            ">;"
        }
    .end annotation

    .line 199
    invoke-interface {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->uq()B

    move-result v0

    const/4 v1, 0x0

    const-string v2, "_id"

    const/4 v3, 0x1

    if-nez v0, :cond_2

    .line 200
    invoke-interface {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->ct()B

    move-result v0

    if-ne v0, v3, :cond_2

    .line 201
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->kgy()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 202
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->yo:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;->ahm()I

    move-result p1

    if-le p1, p2, :cond_1

    .line 203
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->yo:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;->ahm()I

    move-result p1

    sub-int/2addr p1, p2

    .line 204
    iget-object p2, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->kgy:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/uq;

    invoke-virtual {p2, p1, v2}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/uq;->kgy(ILjava/lang/String;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 205
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-eqz p2, :cond_0

    .line 206
    sget-object p2, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;->uq:Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;

    invoke-virtual {p2}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;->ft()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p2

    invoke-static {p2, v3}, Lcom/bytedance/sdk/component/yo/kgy/rz/ahm;->kgy(Ljava/util/concurrent/atomic/AtomicLong;I)V

    :cond_0
    return-object p1

    :cond_1
    return-object v1

    .line 213
    :cond_2
    invoke-interface {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->uq()B

    move-result v0

    const/4 v4, 0x3

    const/4 v5, 0x2

    if-ne v0, v4, :cond_3

    .line 214
    invoke-interface {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->ct()B

    move-result v0

    if-ne v0, v5, :cond_3

    .line 215
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->ct()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 216
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->gf:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;->ahm()I

    move-result p1

    if-le p1, p2, :cond_a

    .line 217
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->gf:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;->ahm()I

    move-result p1

    sub-int/2addr p1, p2

    .line 218
    iget-object p2, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->rz:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ahm;

    invoke-virtual {p2, p1, v2}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ahm;->kgy(ILjava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 222
    :cond_3
    invoke-interface {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->uq()B

    move-result v0

    if-nez v0, :cond_5

    .line 223
    invoke-interface {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->ct()B

    move-result v0

    if-ne v0, v5, :cond_5

    .line 224
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->ahm()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 225
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->fi:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;->ahm()I

    move-result p1

    if-le p1, p2, :cond_a

    .line 226
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->fi:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;->ahm()I

    move-result p1

    sub-int/2addr p1, p2

    .line 227
    iget-object p2, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->ahm:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/kgy;

    invoke-virtual {p2, p1, v2}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/kgy;->kgy(ILjava/lang/String;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 228
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-eqz p2, :cond_4

    .line 229
    sget-object p2, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;->uq:Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;

    invoke-virtual {p2}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;->wy()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p2

    invoke-static {p2, v3}, Lcom/bytedance/sdk/component/yo/kgy/rz/ahm;->kgy(Ljava/util/concurrent/atomic/AtomicLong;I)V

    :cond_4
    return-object p1

    .line 233
    :cond_5
    invoke-interface {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->uq()B

    move-result v0

    if-ne v0, v3, :cond_7

    .line 234
    invoke-interface {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->ct()B

    move-result v0

    if-ne v0, v5, :cond_7

    .line 235
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->rz()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 236
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->ra:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;->ahm()I

    move-result p1

    if-le p1, p2, :cond_a

    .line 237
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->ra:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;->ahm()I

    move-result p1

    sub-int/2addr p1, p2

    .line 238
    iget-object p2, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->uq:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/yo;

    invoke-virtual {p2, p1, v2}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/yo;->kgy(ILjava/lang/String;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 239
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-eqz p2, :cond_6

    .line 240
    sget-object p2, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;->uq:Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;

    invoke-virtual {p2}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;->uf()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p2

    invoke-static {p2, v3}, Lcom/bytedance/sdk/component/yo/kgy/rz/ahm;->kgy(Ljava/util/concurrent/atomic/AtomicLong;I)V

    :cond_6
    return-object p1

    .line 244
    :cond_7
    invoke-interface {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->uq()B

    move-result v0

    if-ne v0, v3, :cond_9

    .line 245
    invoke-interface {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->ct()B

    move-result v0

    if-ne v0, v4, :cond_9

    .line 246
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->uq()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 247
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->nu:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;->ahm()I

    move-result p1

    if-le p1, p2, :cond_a

    .line 248
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->nu:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;->ahm()I

    move-result p1

    sub-int/2addr p1, p2

    .line 249
    iget-object p2, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->ct:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/noq;

    invoke-virtual {p2, p1, v2}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/noq;->kgy(ILjava/lang/String;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 250
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-eqz p2, :cond_8

    .line 251
    sget-object p2, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;->uq:Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;

    invoke-virtual {p2}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;->vg()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p2

    invoke-static {p2, v3}, Lcom/bytedance/sdk/component/yo/kgy/rz/ahm;->kgy(Ljava/util/concurrent/atomic/AtomicLong;I)V

    :cond_8
    return-object p1

    .line 255
    :cond_9
    invoke-interface {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->uq()B

    move-result v0

    if-ne v0, v5, :cond_a

    .line 256
    invoke-interface {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->ct()B

    move-result p1

    if-ne p1, v4, :cond_a

    .line 257
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->noq()Z

    move-result p1

    if-eqz p1, :cond_a

    .line 258
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->at:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;->ahm()I

    move-result p1

    if-le p1, p2, :cond_a

    .line 259
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->at:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;->ahm()I

    move-result p1

    sub-int/2addr p1, p2

    .line 260
    iget-object p2, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->noq:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ct;

    invoke-virtual {p2, p1, v2}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ct;->kgy(ILjava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_a
    return-object v1
.end method

.method public kgy(IILjava/util/List;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;",
            ">;"
        }
    .end annotation

    .line 271
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->kgy()Z

    move-result p1

    const/4 p2, 0x1

    const-string v0, "_id"

    if-eqz p1, :cond_0

    .line 272
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->kgy:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/uq;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/uq;->kgy(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 273
    invoke-direct {p0, p1, p3}, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->kgy(Ljava/util/List;Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 274
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 275
    sget-object p3, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;->uq:Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;

    invoke-virtual {p3}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;->ioy()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p3

    invoke-static {p3, p2}, Lcom/bytedance/sdk/component/yo/kgy/rz/ahm;->kgy(Ljava/util/concurrent/atomic/AtomicLong;I)V

    return-object p1

    .line 280
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->ct()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 281
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->rz:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ahm;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ahm;->kgy(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 282
    invoke-direct {p0, p1, p3}, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->kgy(Ljava/util/List;Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 283
    invoke-interface {p1}, Ljava/util/List;->size()I

    return-object p1

    .line 288
    :cond_1
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->ahm()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 289
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->ahm:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/kgy;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/kgy;->kgy(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 291
    invoke-direct {p0, p1, p3}, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->kgy(Ljava/util/List;Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 292
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 293
    sget-object p3, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;->uq:Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;

    invoke-virtual {p3}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;->lqi()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p3

    invoke-static {p3, p2}, Lcom/bytedance/sdk/component/yo/kgy/rz/ahm;->kgy(Ljava/util/concurrent/atomic/AtomicLong;I)V

    return-object p1

    .line 298
    :cond_2
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->rz()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 299
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->uq:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/yo;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/yo;->ahm(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 300
    invoke-direct {p0, p1, p3}, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->kgy(Ljava/util/List;Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 301
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 302
    sget-object p3, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;->uq:Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;

    invoke-virtual {p3}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;->fpz()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p3

    invoke-static {p3, p2}, Lcom/bytedance/sdk/component/yo/kgy/rz/ahm;->kgy(Ljava/util/concurrent/atomic/AtomicLong;I)V

    return-object p1

    .line 307
    :cond_3
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->uq()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 308
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->ct:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/noq;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/noq;->ahm(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 309
    invoke-direct {p0, p1, p3}, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->kgy(Ljava/util/List;Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 310
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 311
    sget-object p3, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;->uq:Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;

    invoke-virtual {p3}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;->jpc()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p3

    invoke-static {p3, p2}, Lcom/bytedance/sdk/component/yo/kgy/rz/ahm;->kgy(Ljava/util/concurrent/atomic/AtomicLong;I)V

    return-object p1

    .line 315
    :cond_4
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->noq()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 316
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->noq:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ct;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ct;->ahm(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 317
    invoke-direct {p0, p1, p3}, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->kgy(Ljava/util/List;Ljava/util/List;)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 318
    invoke-interface {p1}, Ljava/util/List;->size()I

    return-object p1

    :cond_5
    const/4 p1, 0x0

    return-object p1
.end method

.method public kgy(IJ)V
    .locals 1

    .line 434
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->kgy:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/uq;

    if-eqz v0, :cond_0

    .line 435
    invoke-virtual {v0, p1, p2, p3}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/uq;->kgy(IJ)V

    .line 437
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->rz:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ahm;

    if-eqz v0, :cond_1

    .line 438
    invoke-virtual {v0, p1, p2, p3}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ahm;->kgy(IJ)V

    .line 440
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->ahm:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/kgy;

    if-eqz v0, :cond_2

    .line 441
    invoke-virtual {v0, p1, p2, p3}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/kgy;->kgy(IJ)V

    .line 443
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->uq:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/yo;

    if-eqz v0, :cond_3

    .line 444
    invoke-virtual {v0, p1, p2, p3}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/yo;->kgy(IJ)V

    .line 446
    :cond_3
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->ct:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/noq;

    if-eqz v0, :cond_4

    .line 447
    invoke-virtual {v0, p1, p2, p3}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/noq;->kgy(IJ)V

    .line 449
    :cond_4
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->noq:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ct;

    if-eqz v0, :cond_5

    .line 450
    invoke-virtual {v0, p1, p2, p3}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ct;->kgy(IJ)V

    :cond_5
    return-void
.end method

.method public kgy(ILjava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;",
            ">;)V"
        }
    .end annotation

    if-eqz p2, :cond_f

    .line 127
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x0

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_f

    .line 128
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;

    const/16 v2, 0xc8

    const/4 v3, -0x1

    const/4 v4, 0x1

    if-eq p1, v2, :cond_0

    if-ne p1, v3, :cond_1

    :cond_0
    move v0, v4

    :cond_1
    if-eqz v0, :cond_2

    .line 132
    sget-object v2, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;->uq:Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;

    invoke-virtual {v2}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;->pft()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v5

    invoke-static {v2, v5}, Lcom/bytedance/sdk/component/yo/kgy/rz/ahm;->kgy(Ljava/util/concurrent/atomic/AtomicLong;I)V

    :cond_2
    if-ne p1, v3, :cond_3

    .line 136
    sget-object p1, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;->uq:Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;->qdr()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {p1, v2}, Lcom/bytedance/sdk/component/yo/kgy/rz/ahm;->kgy(Ljava/util/concurrent/atomic/AtomicLong;I)V

    .line 139
    :cond_3
    invoke-interface {v1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->uq()B

    move-result p1

    if-nez p1, :cond_5

    invoke-interface {v1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->ct()B

    move-result p1

    if-ne p1, v4, :cond_5

    .line 140
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->kgy()Z

    move-result p1

    if-eqz p1, :cond_f

    if-eqz v0, :cond_4

    .line 142
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->kgy:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/uq;

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/uq;->ahm(Ljava/util/List;)V

    return-void

    .line 144
    :cond_4
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->kgy:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/uq;

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/uq;->rz(Ljava/util/List;)V

    return-void

    .line 147
    :cond_5
    invoke-interface {v1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->uq()B

    move-result p1

    const/4 v2, 0x3

    const/4 v3, 0x2

    if-ne p1, v2, :cond_7

    invoke-interface {v1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->ct()B

    move-result p1

    if-ne p1, v3, :cond_7

    .line 148
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->ct()Z

    move-result p1

    if-eqz p1, :cond_f

    if-eqz v0, :cond_6

    .line 150
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->rz:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ahm;

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ahm;->ahm(Ljava/util/List;)V

    return-void

    .line 152
    :cond_6
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->rz:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ahm;

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ahm;->rz(Ljava/util/List;)V

    return-void

    .line 155
    :cond_7
    invoke-interface {v1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->uq()B

    move-result p1

    if-nez p1, :cond_9

    invoke-interface {v1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->ct()B

    move-result p1

    if-ne p1, v3, :cond_9

    .line 156
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->ahm()Z

    move-result p1

    if-eqz p1, :cond_f

    if-eqz v0, :cond_8

    .line 158
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->ahm:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/kgy;

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/kgy;->ahm(Ljava/util/List;)V

    return-void

    .line 160
    :cond_8
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->ahm:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/kgy;

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/kgy;->rz(Ljava/util/List;)V

    return-void

    .line 163
    :cond_9
    invoke-interface {v1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->uq()B

    move-result p1

    if-ne p1, v4, :cond_b

    invoke-interface {v1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->ct()B

    move-result p1

    if-ne p1, v3, :cond_b

    .line 164
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->rz()Z

    move-result p1

    if-eqz p1, :cond_f

    if-eqz v0, :cond_a

    .line 166
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->uq:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/yo;

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/yo;->ahm(Ljava/util/List;)V

    return-void

    .line 168
    :cond_a
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->uq:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/yo;

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/yo;->rz(Ljava/util/List;)V

    return-void

    .line 171
    :cond_b
    invoke-interface {v1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->uq()B

    move-result p1

    if-ne p1, v4, :cond_d

    invoke-interface {v1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->ct()B

    move-result p1

    if-ne p1, v2, :cond_d

    .line 172
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->uq()Z

    move-result p1

    if-eqz p1, :cond_f

    if-eqz v0, :cond_c

    .line 174
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->ct:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/noq;

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/noq;->ahm(Ljava/util/List;)V

    return-void

    .line 176
    :cond_c
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->ct:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/noq;

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/noq;->rz(Ljava/util/List;)V

    return-void

    .line 179
    :cond_d
    invoke-interface {v1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->uq()B

    move-result p1

    if-ne p1, v3, :cond_f

    invoke-interface {v1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->ct()B

    move-result p1

    if-ne p1, v2, :cond_f

    .line 180
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->noq()Z

    move-result p1

    if-eqz p1, :cond_f

    if-eqz v0, :cond_e

    .line 182
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->noq:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ct;

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ct;->ahm(Ljava/util/List;)V

    return-void

    .line 184
    :cond_e
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->noq:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ct;

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ct;->rz(Ljava/util/List;)V

    :cond_f
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;I)V
    .locals 3

    if-nez p1, :cond_0

    goto/16 :goto_0

    :cond_0
    const/4 p2, 0x1

    .line 87
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->ahm(J)V

    .line 88
    invoke-interface {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->uq()B

    move-result v0

    if-nez v0, :cond_1

    invoke-interface {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->ct()B

    move-result v0

    if-ne v0, p2, :cond_1

    .line 89
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->kgy()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 90
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->kgy:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/uq;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/uq;->kgy(Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;)V

    return-void

    .line 92
    :cond_1
    invoke-interface {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->uq()B

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x2

    if-ne v0, v1, :cond_2

    invoke-interface {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->ct()B

    move-result v0

    if-ne v0, v2, :cond_2

    .line 93
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->ct()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 94
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->rz:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ahm;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ahm;->kgy(Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;)V

    return-void

    .line 96
    :cond_2
    invoke-interface {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->uq()B

    move-result v0

    if-nez v0, :cond_3

    invoke-interface {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->ct()B

    move-result v0

    if-ne v0, v2, :cond_3

    .line 97
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->ahm()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 98
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->ahm:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/kgy;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/kgy;->kgy(Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;)V

    return-void

    .line 100
    :cond_3
    invoke-interface {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->uq()B

    move-result v0

    if-ne v0, p2, :cond_4

    invoke-interface {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->ct()B

    move-result v0

    if-ne v0, v2, :cond_4

    .line 101
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->rz()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 102
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->uq:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/yo;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/yo;->kgy(Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;)V

    return-void

    .line 104
    :cond_4
    invoke-interface {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->uq()B

    move-result v0

    if-ne v0, p2, :cond_5

    invoke-interface {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->ct()B

    move-result v0

    if-ne v0, v1, :cond_5

    .line 105
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->uq()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 106
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->ct:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/noq;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/noq;->kgy(Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;)V

    return-void

    .line 108
    :cond_5
    invoke-interface {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->uq()B

    move-result v0

    if-ne v0, v2, :cond_6

    invoke-interface {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->ct()B

    move-result v0

    if-ne v0, v1, :cond_6

    .line 109
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->noq()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 110
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->noq:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ct;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ct;->kgy(Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_6
    :goto_0
    return-void

    .line 115
    :catchall_0
    sget-object p1, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;->uq:Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;->uxe()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/bytedance/sdk/component/yo/kgy/rz/ahm;->kgy(Ljava/util/concurrent/atomic/AtomicLong;I)V

    return-void
.end method

.method public kgy(IZ)Z
    .locals 1

    .line 358
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->kgy()Z

    move-result p2

    const/4 v0, 0x1

    if-eqz p2, :cond_0

    .line 359
    iget-object p2, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->kgy:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/uq;

    if-eqz p2, :cond_0

    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/uq;->kgy(I)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 360
    sget-object p1, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;->uq:Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;->kus()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/bytedance/sdk/component/yo/kgy/rz/ahm;->kgy(Ljava/util/concurrent/atomic/AtomicLong;I)V

    return v0

    .line 364
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->ct()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 365
    iget-object p2, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->rz:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ahm;

    if-eqz p2, :cond_1

    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ahm;->kgy(I)Z

    move-result p2

    if-eqz p2, :cond_1

    return v0

    .line 370
    :cond_1
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->ahm()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 371
    iget-object p2, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->ahm:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/kgy;

    if-eqz p2, :cond_2

    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/kgy;->kgy(I)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 372
    sget-object p1, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;->uq:Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;->vs()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/bytedance/sdk/component/yo/kgy/rz/ahm;->kgy(Ljava/util/concurrent/atomic/AtomicLong;I)V

    return v0

    .line 377
    :cond_2
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->rz()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 378
    iget-object p2, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->uq:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/yo;

    if-eqz p2, :cond_3

    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/yo;->kgy(I)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 379
    sget-object p1, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;->uq:Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;->dg()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/bytedance/sdk/component/yo/kgy/rz/ahm;->kgy(Ljava/util/concurrent/atomic/AtomicLong;I)V

    return v0

    .line 384
    :cond_3
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->uq()Z

    move-result p2

    if-eqz p2, :cond_4

    .line 385
    iget-object p2, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->ct:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/noq;

    if-eqz p2, :cond_4

    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/noq;->kgy(I)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 386
    sget-object p1, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;->uq:Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy/kgy;->xh()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/bytedance/sdk/component/yo/kgy/rz/ahm;->kgy(Ljava/util/concurrent/atomic/AtomicLong;I)V

    return v0

    .line 390
    :cond_4
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/ahm/kgy;->noq()Z

    move-result p2

    if-eqz p2, :cond_5

    .line 391
    iget-object p2, p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/rz;->noq:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ct;

    if-eqz p2, :cond_5

    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy/ct;->kgy(I)Z

    move-result p1

    if-eqz p1, :cond_5

    return v0

    :cond_5
    const/4 p1, 0x0

    return p1
.end method
