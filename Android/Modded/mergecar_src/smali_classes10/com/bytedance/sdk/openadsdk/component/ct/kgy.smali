.class public Lcom/bytedance/sdk/openadsdk/component/ct/kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field private kgy:I

.field private final rz:Lcom/bytedance/sdk/openadsdk/core/model/kgy;


# direct methods
.method public constructor <init>(ILcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/ct/kgy;->kgy:I

    .line 13
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/ct/kgy;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 14
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/ct/kgy;->rz:Lcom/bytedance/sdk/openadsdk/core/model/kgy;

    return-void
.end method


# virtual methods
.method public ahm()Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/ct/kgy;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object v0
.end method

.method public kgy()I
    .locals 1

    .line 18
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/ct/kgy;->kgy:I

    return v0
.end method

.method public rz()Lcom/bytedance/sdk/openadsdk/core/model/kgy;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/ct/kgy;->rz:Lcom/bytedance/sdk/openadsdk/core/model/kgy;

    return-object v0
.end method
