.class Lcom/bytedance/sdk/openadsdk/core/uxe$9;
.super Lcom/bytedance/sdk/openadsdk/core/gm;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lorg/json/JSONObject;Lcom/bytedance/sdk/openadsdk/twf/uq;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/uxe;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/twf/uq;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/uxe;Lcom/bytedance/sdk/openadsdk/twf/uq;)V
    .locals 0

    .line 1969
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/uxe$9;->ahm:Lcom/bytedance/sdk/openadsdk/core/uxe;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/uxe$9;->kgy:Lcom/bytedance/sdk/openadsdk/twf/uq;

    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gm;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(ILjava/lang/String;)V
    .locals 1

    .line 1972
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/uxe$9;->kgy:Lcom/bytedance/sdk/openadsdk/twf/uq;

    const/4 p2, 0x0

    const/4 v0, 0x0

    invoke-interface {p1, p2, v0}, Lcom/bytedance/sdk/openadsdk/twf/uq;->kgy(ZLcom/bytedance/sdk/openadsdk/core/model/kgy;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/model/kgy;Lcom/bytedance/sdk/openadsdk/core/model/rz;)V
    .locals 2

    .line 1977
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/uxe$9;->ahm:Lcom/bytedance/sdk/openadsdk/core/uxe;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/uxe$9;->kgy:Lcom/bytedance/sdk/openadsdk/twf/uq;

    invoke-static {v0, p1, p2, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/core/uxe;Lcom/bytedance/sdk/openadsdk/core/model/kgy;Lcom/bytedance/sdk/openadsdk/core/model/rz;Lcom/bytedance/sdk/openadsdk/twf/uq;)V

    return-void
.end method
