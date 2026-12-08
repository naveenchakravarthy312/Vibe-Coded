.class Lcom/bytedance/sdk/openadsdk/core/model/sx$14;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/uxe$rz;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/model/sx;->twf()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/model/sx;)V
    .locals 0

    .line 606
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$14;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy()V
    .locals 3

    .line 609
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$14;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->fpz(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$14;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->jpc(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 610
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$14;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->jpc(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    const-string v1, "prerender_page_show"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method
