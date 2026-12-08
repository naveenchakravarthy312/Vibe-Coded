.class public Lcom/bytedance/sdk/openadsdk/at/kgy/rz;
.super Lcom/bytedance/sdk/component/kgy/rz;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bytedance/sdk/component/kgy/rz<",
        "Lorg/json/JSONObject;",
        "Lorg/json/JSONObject;",
        ">;"
    }
.end annotation


# instance fields
.field private final kgy:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/bytedance/sdk/openadsdk/core/uxe;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/openadsdk/core/uxe;)V
    .locals 1

    .line 37
    invoke-direct {p0}, Lcom/bytedance/sdk/component/kgy/rz;-><init>()V

    .line 38
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/at/kgy/rz;->kgy:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/at/kgy/rz;Ljava/lang/Object;)V
    .locals 0

    .line 19
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/at/kgy/rz;->kgy(Ljava/lang/Object;)V

    return-void
.end method

.method public static kgy(Lcom/bytedance/sdk/component/kgy/vs;Lcom/bytedance/sdk/openadsdk/core/uxe;)V
    .locals 1

    .line 29
    new-instance v0, Lcom/bytedance/sdk/openadsdk/at/kgy/rz$1;

    invoke-direct {v0, p1}, Lcom/bytedance/sdk/openadsdk/at/kgy/rz$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/uxe;)V

    const-string p1, "getNetworkData"

    invoke-virtual {p0, p1, v0}, Lcom/bytedance/sdk/component/kgy/vs;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/rz$ahm;)Lcom/bytedance/sdk/component/kgy/vs;

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/at/kgy/rz;Ljava/lang/Object;)V
    .locals 0

    .line 19
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/at/kgy/rz;->kgy(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic kgy(Ljava/lang/Object;Lcom/bytedance/sdk/component/kgy/ct;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 19
    check-cast p1, Lorg/json/JSONObject;

    invoke-virtual {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/at/kgy/rz;->kgy(Lorg/json/JSONObject;Lcom/bytedance/sdk/component/kgy/ct;)V

    return-void
.end method

.method protected kgy(Lorg/json/JSONObject;Lcom/bytedance/sdk/component/kgy/ct;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 55
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/at/kgy/rz;->kgy:Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-nez p2, :cond_0

    .line 58
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/at/kgy/rz;->rz()V

    return-void

    .line 61
    :cond_0
    new-instance v0, Lcom/bytedance/sdk/openadsdk/at/kgy/rz$2;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/at/kgy/rz$2;-><init>(Lcom/bytedance/sdk/openadsdk/at/kgy/rz;)V

    invoke-virtual {p2, p1, v0}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lorg/json/JSONObject;Lcom/bytedance/sdk/openadsdk/twf/uq;)V

    return-void
.end method
