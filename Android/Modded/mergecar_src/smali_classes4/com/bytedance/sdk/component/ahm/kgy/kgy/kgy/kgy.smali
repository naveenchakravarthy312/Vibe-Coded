.class public Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/kgy;
.super Lcom/bytedance/sdk/component/ahm/kgy/uq;
.source "SourceFile"


# static fields
.field public static volatile kgy:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ra;


# instance fields
.field private ahm:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/component/ahm/kgy/ahm;",
            ">;"
        }
    .end annotation
.end field

.field private rz:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/component/ahm/kgy/ahm;",
            ">;"
        }
    .end annotation
.end field

.field private uq:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public constructor <init>(Ljava/util/concurrent/ExecutorService;)V
    .locals 1

    .line 17
    invoke-direct {p0}, Lcom/bytedance/sdk/component/ahm/kgy/uq;-><init>()V

    .line 13
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/kgy;->ahm:Ljava/util/List;

    .line 14
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/kgy;->rz:Ljava/util/List;

    .line 18
    iput-object p1, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/kgy;->uq:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public static kgy(Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ra;)V
    .locals 0

    .line 22
    sput-object p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/kgy;->kgy:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ra;

    return-void
.end method


# virtual methods
.method public ahm()Ljava/util/concurrent/ExecutorService;
    .locals 1

    .line 28
    sget-object v0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/kgy;->kgy:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ra;

    if-eqz v0, :cond_0

    .line 29
    sget-object v0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/kgy;->kgy:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ra;

    invoke-interface {v0}, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ra;->kgy()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    return-object v0

    .line 34
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/kgy;->uq:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method public ct()Z
    .locals 1

    .line 38
    sget-object v0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/kgy;->kgy:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ra;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/kgy;->kgy:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ra;

    invoke-interface {v0}, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ra;->kgy()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public kgy()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public kgy(I)V
    .locals 0

    return-void
.end method

.method public rz()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/component/ahm/kgy/ahm;",
            ">;"
        }
    .end annotation

    .line 47
    iget-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/kgy;->ahm:Ljava/util/List;

    return-object v0
.end method

.method public uq()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/component/ahm/kgy/ahm;",
            ">;"
        }
    .end annotation

    .line 52
    iget-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/kgy;->rz:Ljava/util/List;

    return-object v0
.end method
