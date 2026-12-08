.class public Lcom/bytedance/sdk/openadsdk/core/kgy/kgy;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/ay$kgy;


# instance fields
.field private final ahm:Lcom/bytedance/sdk/openadsdk/AdSlot;

.field private final kgy:Lcom/bytedance/sdk/openadsdk/core/ay$kgy;

.field private final rz:Z


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/openadsdk/core/ay$kgy;Lcom/bytedance/sdk/openadsdk/AdSlot;Z)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kgy/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/ay$kgy;

    .line 29
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kgy/kgy;->ahm:Lcom/bytedance/sdk/openadsdk/AdSlot;

    .line 30
    iput-boolean p3, p0, Lcom/bytedance/sdk/openadsdk/core/kgy/kgy;->rz:Z

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/kgy/kgy;)Lcom/bytedance/sdk/openadsdk/AdSlot;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kgy/kgy;->ahm:Lcom/bytedance/sdk/openadsdk/AdSlot;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/kgy/kgy;)Lcom/bytedance/sdk/openadsdk/core/ay$kgy;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kgy/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/ay$kgy;

    return-object p0
.end method


# virtual methods
.method public kgy(ILjava/lang/String;)V
    .locals 2

    .line 35
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kgy/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/ay$kgy;

    if-eqz v0, :cond_2

    .line 37
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/mw;->noq()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kgy/kgy;->ahm:Lcom/bytedance/sdk/openadsdk/AdSlot;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/AdSlot;->getDurationSlotType()I

    move-result v0

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 40
    :cond_0
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/kgy/kgy$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/kgy/kgy$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/kgy/kgy;ILjava/lang/String;)V

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/mw;->kgy(Ljava/lang/Runnable;)V

    goto :goto_1

    .line 38
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kgy/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/ay$kgy;

    invoke-interface {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/ay$kgy;->kgy(ILjava/lang/String;)V

    .line 49
    :goto_1
    iget-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kgy/kgy;->rz:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kgy/kgy;->ahm:Lcom/bytedance/sdk/openadsdk/AdSlot;

    if-eqz p1, :cond_2

    .line 50
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/kgy/kgy$2;

    invoke-direct {p1, p0}, Lcom/bytedance/sdk/openadsdk/core/kgy/kgy$2;-><init>(Lcom/bytedance/sdk/openadsdk/core/kgy/kgy;)V

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/um/rz;->rz(Lcom/bytedance/sdk/openadsdk/um/uq;)V

    :cond_2
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/model/kgy;Lcom/bytedance/sdk/openadsdk/core/model/rz;)V
    .locals 2

    .line 68
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kgy/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/ay$kgy;

    if-eqz v0, :cond_2

    .line 69
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/mw;->noq()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kgy/kgy;->ahm:Lcom/bytedance/sdk/openadsdk/AdSlot;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/AdSlot;->getDurationSlotType()I

    move-result v0

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 72
    :cond_0
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/kgy/kgy$3;

    invoke-direct {v0, p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/kgy/kgy$3;-><init>(Lcom/bytedance/sdk/openadsdk/core/kgy/kgy;Lcom/bytedance/sdk/openadsdk/core/model/kgy;Lcom/bytedance/sdk/openadsdk/core/model/rz;)V

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/mw;->kgy(Ljava/lang/Runnable;)V

    goto :goto_1

    .line 70
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kgy/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/ay$kgy;

    invoke-interface {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/ay$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/kgy;Lcom/bytedance/sdk/openadsdk/core/model/rz;)V

    .line 80
    :goto_1
    iget-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kgy/kgy;->rz:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kgy/kgy;->ahm:Lcom/bytedance/sdk/openadsdk/AdSlot;

    if-eqz p1, :cond_2

    .line 81
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/kgy/kgy$4;

    invoke-direct {p1, p0}, Lcom/bytedance/sdk/openadsdk/core/kgy/kgy$4;-><init>(Lcom/bytedance/sdk/openadsdk/core/kgy/kgy;)V

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/um/rz;->ahm(Lcom/bytedance/sdk/openadsdk/um/uq;)V

    :cond_2
    return-void
.end method
