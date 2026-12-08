.class public Lcom/bytedance/sdk/openadsdk/core/model/rz;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public ahm:I

.field public ct:Lcom/bytedance/sdk/openadsdk/AdSlot;

.field public kgy:Ljava/lang/String;

.field public noq:Ljava/lang/String;

.field public rz:I

.field public uq:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public yo:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 42
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/rz;->rz:I

    return-void
.end method

.method public static kgy(Lcom/bytedance/sdk/openadsdk/core/model/rz;)V
    .locals 2

    if-eqz p0, :cond_2

    .line 99
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/rz;->uq()Lcom/bytedance/sdk/openadsdk/AdSlot;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 102
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/rz;->ahm()I

    move-result v0

    if-gez v0, :cond_2

    const/4 v1, -0x8

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 106
    :cond_1
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/model/rz$1;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/model/rz$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/rz;)V

    const-string p0, "rd_client_custom_error"

    const/4 v1, 0x0

    invoke-static {p0, v1, v0}, Lcom/bytedance/sdk/openadsdk/dg/uq;->kgy(Ljava/lang/String;ZLcom/bytedance/sdk/openadsdk/dg/ahm;)V

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public ahm()I
    .locals 1

    .line 59
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/rz;->ahm:I

    return v0
.end method

.method public ahm(I)V
    .locals 0

    .line 71
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/rz;->rz:I

    return-void
.end method

.method public ahm(Ljava/lang/String;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/rz;->noq:Ljava/lang/String;

    return-void
.end method

.method public ct()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 83
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/rz;->uq:Ljava/util/ArrayList;

    return-object v0
.end method

.method public kgy()Ljava/lang/String;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/rz;->kgy:Ljava/lang/String;

    return-object v0
.end method

.method public kgy(I)V
    .locals 0

    .line 63
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/rz;->ahm:I

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/AdSlot;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/rz;->ct:Lcom/bytedance/sdk/openadsdk/AdSlot;

    return-void
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/rz;->kgy:Ljava/lang/String;

    return-void
.end method

.method public kgy(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 87
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/rz;->uq:Ljava/util/ArrayList;

    return-void
.end method

.method public rz()I
    .locals 1

    .line 67
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/rz;->rz:I

    return v0
.end method

.method public rz(I)V
    .locals 0

    .line 95
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/rz;->yo:I

    return-void
.end method

.method public uq()Lcom/bytedance/sdk/openadsdk/AdSlot;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/rz;->ct:Lcom/bytedance/sdk/openadsdk/AdSlot;

    return-object v0
.end method
