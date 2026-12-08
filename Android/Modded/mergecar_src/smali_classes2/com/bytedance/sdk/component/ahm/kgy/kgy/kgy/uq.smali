.class public Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/uq;
.super Lcom/bytedance/sdk/component/ahm/kgy/nu;
.source "SourceFile"


# instance fields
.field public gf:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/noq;

.field public ra:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/kgy;


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;)V
    .locals 1

    .line 18
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/component/ahm/kgy/nu;-><init>(Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;)V

    .line 19
    new-instance p1, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/noq;

    invoke-direct {p1}, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/noq;-><init>()V

    iput-object p1, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/uq;->gf:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/noq;

    .line 20
    new-instance p1, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/kgy;

    iget-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/uq;->gf:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/noq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/noq;->ahm()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/kgy;-><init>(Ljava/util/concurrent/ExecutorService;)V

    iput-object p1, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/uq;->ra:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/kgy;

    return-void
.end method


# virtual methods
.method public ahm()Lcom/bytedance/sdk/component/ahm/kgy/uq;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/uq;->gf:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/noq;

    return-object v0
.end method

.method public kgy(Lcom/bytedance/sdk/component/ahm/kgy/at;)Lcom/bytedance/sdk/component/ahm/kgy/ahm;
    .locals 2

    .line 35
    invoke-virtual {p1, p0}, Lcom/bytedance/sdk/component/ahm/kgy/at;->kgy(Lcom/bytedance/sdk/component/ahm/kgy/nu;)V

    if-eqz p1, :cond_2

    .line 36
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ahm/kgy/at;->uq()Lcom/bytedance/sdk/component/ahm/kgy/yo;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ahm/kgy/at;->uq()Lcom/bytedance/sdk/component/ahm/kgy/yo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ahm/kgy/yo;->kgy()Ljava/net/URL;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 37
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ahm/kgy/at;->uq()Lcom/bytedance/sdk/component/ahm/kgy/yo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ahm/kgy/yo;->kgy()Ljava/net/URL;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 41
    :cond_0
    sget-object v0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/kgy;->kgy:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ra;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/kgy;->kgy:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ra;

    invoke-interface {v0}, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ra;->ahm()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/uq;->ra:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/kgy;

    .line 42
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/kgy;->ct()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "setting"

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ahm/kgy/at;->fi()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 43
    new-instance v0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm;

    iget-object v1, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/uq;->ra:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/kgy;

    invoke-direct {v0, p1, v1}, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm;-><init>(Lcom/bytedance/sdk/component/ahm/kgy/at;Lcom/bytedance/sdk/component/ahm/kgy/uq;)V

    .line 44
    iget-object p1, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/uq;->ra:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/kgy;->rz()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 46
    :cond_1
    new-instance v0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm;

    iget-object v1, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/uq;->gf:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/noq;

    invoke-direct {v0, p1, v1}, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm;-><init>(Lcom/bytedance/sdk/component/ahm/kgy/at;Lcom/bytedance/sdk/component/ahm/kgy/uq;)V

    .line 47
    iget-object p1, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/uq;->gf:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/noq;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/noq;->rz()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method
