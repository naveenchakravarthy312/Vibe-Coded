.class Lcom/bytedance/sdk/openadsdk/at/kgy/lqi$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;->kgy(Ljava/lang/String;Lorg/json/JSONObject;Lcom/bytedance/sdk/component/kgy/ct;)Lorg/json/JSONObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/at/kgy/lqi$2;->kgy:Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 71
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/at/kgy/lqi$2;->kgy:Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;->kgy(Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;)Lcom/bytedance/sdk/component/ra/fi;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 72
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/at/kgy/lqi$2;->kgy:Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;->kgy(Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;)Lcom/bytedance/sdk/component/ra/fi;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->setVisibility(I)V

    :cond_0
    return-void
.end method
