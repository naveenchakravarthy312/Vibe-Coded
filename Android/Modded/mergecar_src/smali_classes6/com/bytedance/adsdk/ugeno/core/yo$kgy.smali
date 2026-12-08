.class public Lcom/bytedance/adsdk/ugeno/core/yo$kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/adsdk/ugeno/core/yo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "kgy"
.end annotation


# instance fields
.field private ahm:Ljava/lang/String;

.field private ct:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/adsdk/ugeno/core/yo$kgy;",
            ">;"
        }
    .end annotation
.end field

.field private fi:Ljava/lang/String;

.field private gf:Z

.field private kgy:Ljava/lang/String;

.field private noq:Lcom/bytedance/adsdk/ugeno/core/yo$kgy;

.field private nu:Z

.field private ra:Z

.field private rz:Lorg/json/JSONObject;

.field private uq:Lorg/json/JSONObject;

.field private yo:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 429
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/adsdk/ugeno/core/yo$kgy;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 429
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->kgy:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic ahm(Lcom/bytedance/adsdk/ugeno/core/yo$kgy;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 0

    .line 429
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->uq:Lorg/json/JSONObject;

    return-object p1
.end method

.method static synthetic kgy(Lcom/bytedance/adsdk/ugeno/core/yo$kgy;Lcom/bytedance/adsdk/ugeno/core/yo$kgy;)Lcom/bytedance/adsdk/ugeno/core/yo$kgy;
    .locals 0

    .line 429
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->noq:Lcom/bytedance/adsdk/ugeno/core/yo$kgy;

    return-object p1
.end method

.method static synthetic kgy(Lcom/bytedance/adsdk/ugeno/core/yo$kgy;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 429
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->ahm:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic kgy(Lcom/bytedance/adsdk/ugeno/core/yo$kgy;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 0

    .line 429
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->rz:Lorg/json/JSONObject;

    return-object p1
.end method

.method static synthetic kgy(Lcom/bytedance/adsdk/ugeno/core/yo$kgy;Z)Z
    .locals 0

    .line 429
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->gf:Z

    return p1
.end method

.method static synthetic rz(Lcom/bytedance/adsdk/ugeno/core/yo$kgy;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 429
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->yo:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic rz(Lcom/bytedance/adsdk/ugeno/core/yo$kgy;)Lorg/json/JSONObject;
    .locals 0

    .line 429
    iget-object p0, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->rz:Lorg/json/JSONObject;

    return-object p0
.end method

.method static synthetic uq(Lcom/bytedance/adsdk/ugeno/core/yo$kgy;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 429
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->fi:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public ahm()Ljava/lang/String;
    .locals 1

    .line 464
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->yo:Ljava/lang/String;

    return-object v0
.end method

.method public ahm(Lcom/bytedance/adsdk/ugeno/core/yo$kgy;)V
    .locals 1

    .line 535
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->ct:Ljava/util/LinkedList;

    if-nez v0, :cond_0

    .line 536
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->ct:Ljava/util/LinkedList;

    .line 538
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->ct:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    return-void
.end method

.method public ahm(Z)V
    .locals 0

    .line 500
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->nu:Z

    return-void
.end method

.method public ct()Lorg/json/JSONObject;
    .locals 1

    .line 504
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->rz:Lorg/json/JSONObject;

    return-object v0
.end method

.method public kgy()Ljava/lang/String;
    .locals 1

    .line 452
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->kgy:Ljava/lang/String;

    return-object v0
.end method

.method public kgy(ILcom/bytedance/adsdk/ugeno/core/yo$kgy;)V
    .locals 1

    .line 542
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->ct:Ljava/util/LinkedList;

    if-nez v0, :cond_0

    .line 543
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->ct:Ljava/util/LinkedList;

    .line 545
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->ct:Ljava/util/LinkedList;

    invoke-virtual {v0, p1, p2}, Ljava/util/LinkedList;->add(ILjava/lang/Object;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/adsdk/ugeno/core/yo$kgy;)V
    .locals 1

    .line 528
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->ct:Ljava/util/LinkedList;

    if-nez v0, :cond_0

    .line 529
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->ct:Ljava/util/LinkedList;

    .line 531
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->ct:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 0

    .line 484
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->ahm:Ljava/lang/String;

    return-void
.end method

.method public kgy(Z)V
    .locals 0

    .line 492
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->ra:Z

    return-void
.end method

.method public noq()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ugeno/core/yo$kgy;",
            ">;"
        }
    .end annotation

    .line 520
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->ct:Ljava/util/LinkedList;

    return-object v0
.end method

.method public rz()Z
    .locals 1

    .line 476
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->gf:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 568
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UGNode{id=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->kgy:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', name=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->ahm:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public uq()Ljava/lang/String;
    .locals 1

    .line 480
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->ahm:Ljava/lang/String;

    return-object v0
.end method

.method public yo()Lorg/json/JSONObject;
    .locals 1

    .line 563
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/core/yo$kgy;->uq:Lorg/json/JSONObject;

    return-object v0
.end method
