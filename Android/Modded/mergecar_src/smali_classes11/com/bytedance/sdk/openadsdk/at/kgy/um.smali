.class public Lcom/bytedance/sdk/openadsdk/at/kgy/um;
.super Lcom/bytedance/sdk/component/kgy/uq;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bytedance/sdk/component/kgy/uq<",
        "Lorg/json/JSONObject;",
        "Lorg/json/JSONObject;",
        ">;"
    }
.end annotation


# instance fields
.field private final kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/openadsdk/core/uxe;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Lcom/bytedance/sdk/component/kgy/uq;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/at/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    return-void
.end method

.method public static kgy(Lcom/bytedance/sdk/component/kgy/vs;Lcom/bytedance/sdk/openadsdk/core/uxe;)V
    .locals 1

    .line 21
    new-instance v0, Lcom/bytedance/sdk/openadsdk/at/kgy/um;

    invoke-direct {v0, p1}, Lcom/bytedance/sdk/openadsdk/at/kgy/um;-><init>(Lcom/bytedance/sdk/openadsdk/core/uxe;)V

    const-string p1, "sendAdLog"

    invoke-virtual {p0, p1, v0}, Lcom/bytedance/sdk/component/kgy/vs;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/uq;)Lcom/bytedance/sdk/component/kgy/vs;

    return-void
.end method


# virtual methods
.method public bridge synthetic kgy(Ljava/lang/String;Ljava/lang/Object;Lcom/bytedance/sdk/component/kgy/ct;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 12
    check-cast p2, Lorg/json/JSONObject;

    invoke-virtual {p0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/at/kgy/um;->kgy(Ljava/lang/String;Lorg/json/JSONObject;Lcom/bytedance/sdk/component/kgy/ct;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public kgy(Ljava/lang/String;Lorg/json/JSONObject;Lcom/bytedance/sdk/component/kgy/ct;)Lorg/json/JSONObject;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 26
    const-string p1, "SendAdLogMethod, params is:"

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    .line 27
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/at/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-eqz p1, :cond_0

    .line 28
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ct()Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object p1

    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/at/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-virtual {p3}, Lcom/bytedance/sdk/openadsdk/core/uxe;->noq()I

    move-result p3

    invoke-static {p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/uq/xh;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lorg/json/JSONObject;I)V

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method
