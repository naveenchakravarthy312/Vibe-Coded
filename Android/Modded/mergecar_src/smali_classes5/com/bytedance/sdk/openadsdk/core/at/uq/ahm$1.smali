.class Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->kgy()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(ILjava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->ahm(Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;)Lcom/bytedance/sdk/openadsdk/core/at/yo/ahm;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/core/at/yo/ahm;->kgy(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public kgy(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 2

    .line 84
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v0, p1, v1}, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    .line 85
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->ahm(Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;)Lcom/bytedance/sdk/openadsdk/core/at/yo/ahm;

    move-result-object p1

    invoke-interface {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/at/yo/ahm;->ahm(Ljava/lang/String;)V

    return-void
.end method
