.class public Lcom/bytedance/sdk/openadsdk/core/ahm/noq;
.super Lcom/bytedance/sdk/openadsdk/core/ahm/rz;
.source "SourceFile"


# instance fields
.field private final ahm:Lcom/bytedance/sdk/openadsdk/core/twf/kgy;

.field private final kgy:Ljava/lang/String;

.field private rz:Lcom/bytedance/sdk/openadsdk/core/ahm/ct;

.field private uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/twf/kgy;Lcom/bytedance/sdk/openadsdk/core/ahm/ct;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/ahm/rz;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/noq;->kgy:Ljava/lang/String;

    .line 32
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/twf/kgy;

    .line 33
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/noq;->rz:Lcom/bytedance/sdk/openadsdk/core/ahm/ct;

    .line 34
    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/noq;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/twf/kgy;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 1

    const/4 v0, 0x0

    .line 27
    invoke-direct {p0, p1, p2, v0, p3}, Lcom/bytedance/sdk/openadsdk/core/ahm/noq;-><init>(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/twf/kgy;Lcom/bytedance/sdk/openadsdk/core/ahm/ct;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    return-void
.end method


# virtual methods
.method protected kgy(Landroid/view/View;FFFFLandroid/util/SparseArray;Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "FFFF",
            "Landroid/util/SparseArray<",
            "Lcom/bytedance/sdk/openadsdk/core/ahm/rz$kgy;",
            ">;Z)V"
        }
    .end annotation

    .line 43
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/noq;->ahm:Lcom/bytedance/sdk/openadsdk/core/twf/kgy;

    if-eqz v0, :cond_0

    .line 44
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/noq;->kgy:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/twf/kgy;->ct(Ljava/lang/String;)V

    :cond_0
    if-eqz p1, :cond_3

    .line 47
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v2, Lcom/bytedance/sdk/openadsdk/utils/xh;->ct:I

    const v3, 0x22000001

    if-ne v0, v2, :cond_1

    .line 48
    const-string v0, "VAST_TITLE"

    invoke-virtual {p1, v3, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    goto :goto_0

    .line 49
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v2, Lcom/bytedance/sdk/openadsdk/utils/xh;->gf:I

    if-ne v0, v2, :cond_2

    .line 50
    const-string v0, "VAST_DESCRIPTION"

    invoke-virtual {p1, v3, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    goto :goto_0

    .line 52
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/noq;->kgy:Ljava/lang/String;

    invoke-virtual {p1, v3, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 55
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/noq;->rz:Lcom/bytedance/sdk/openadsdk/core/ahm/ct;

    if-eqz v0, :cond_4

    .line 57
    iget-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/noq;->lqi:J

    iput-wide v2, v0, Lcom/bytedance/sdk/openadsdk/core/ahm/ct;->lqi:J

    .line 58
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/noq;->rz:Lcom/bytedance/sdk/openadsdk/core/ahm/ct;

    iget-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/noq;->fpz:J

    iput-wide v2, v0, Lcom/bytedance/sdk/openadsdk/core/ahm/ct;->fpz:J

    .line 59
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/noq;->rz:Lcom/bytedance/sdk/openadsdk/core/ahm/ct;

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/noq;->jpc:I

    iput v2, v0, Lcom/bytedance/sdk/openadsdk/core/ahm/ct;->jpc:I

    .line 60
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/noq;->rz:Lcom/bytedance/sdk/openadsdk/core/ahm/ct;

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/noq;->jpc:I

    iput v2, v0, Lcom/bytedance/sdk/openadsdk/core/ahm/ct;->ft:I

    .line 61
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/noq;->rz:Lcom/bytedance/sdk/openadsdk/core/ahm/ct;

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/noq;->jpc:I

    iput v2, v0, Lcom/bytedance/sdk/openadsdk/core/ahm/ct;->wy:I

    .line 63
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/noq;->rz:Lcom/bytedance/sdk/openadsdk/core/ahm/ct;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Lcom/bytedance/sdk/openadsdk/core/ahm/ct;->kgy(Landroid/view/View;FFFFLandroid/util/SparseArray;Z)V

    :cond_4
    return-void
.end method

.method protected kgy(Landroid/view/View;Z)V
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/noq;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ct()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 72
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/noq;->rz:Lcom/bytedance/sdk/openadsdk/core/ahm/ct;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/ahm/ct;->ahm(Landroid/view/View;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 73
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/noq;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ct()Ljava/lang/String;

    move-result-object p2

    sget-object v0, Lcom/bytedance/sdk/openadsdk/uq/ahm$kgy;->ra:Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/ct;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/noq;->rz:Lcom/bytedance/sdk/openadsdk/core/ahm/ct;

    return-void
.end method
