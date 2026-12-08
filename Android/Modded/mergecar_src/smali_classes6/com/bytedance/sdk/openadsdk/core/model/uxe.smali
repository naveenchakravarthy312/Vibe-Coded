.class public Lcom/bytedance/sdk/openadsdk/core/model/uxe;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private ahm:I

.field private kgy:I

.field private rz:I

.field private uq:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ahm()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uxe;->uq:Ljava/lang/String;

    return-object v0
.end method

.method public ahm(I)V
    .locals 0

    .line 26
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/uxe;->ahm:I

    return-void
.end method

.method public kgy()I
    .locals 1

    .line 30
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uxe;->rz:I

    return v0
.end method

.method public kgy(I)V
    .locals 0

    .line 18
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/uxe;->kgy:I

    return-void
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/uxe;->uq:Ljava/lang/String;

    return-void
.end method

.method public rz(I)V
    .locals 0

    .line 34
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/uxe;->rz:I

    return-void
.end method
