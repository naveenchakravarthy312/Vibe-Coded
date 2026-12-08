.class Lcom/bytedance/sdk/openadsdk/uq/kgy/noq;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/yo/kgy/ct/uq;


# instance fields
.field private final kgy:Lcom/bytedance/sdk/component/fi/ahm;


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/component/fi/ahm;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/uq/kgy/noq;->kgy:Lcom/bytedance/sdk/component/fi/ahm;

    return-void
.end method


# virtual methods
.method public ahm()I
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/kgy/noq;->kgy:Lcom/bytedance/sdk/component/fi/ahm;

    if-eqz v0, :cond_0

    .line 36
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/fi/ahm;->kgy()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method public kgy()Z
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/kgy/noq;->kgy:Lcom/bytedance/sdk/component/fi/ahm;

    if-eqz v0, :cond_0

    .line 20
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/fi/ahm;->noq()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public rz()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/kgy/noq;->kgy:Lcom/bytedance/sdk/component/fi/ahm;

    if-eqz v0, :cond_0

    .line 44
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/fi/ahm;->ahm()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 46
    :cond_0
    const-string v0, ""

    return-object v0
.end method
