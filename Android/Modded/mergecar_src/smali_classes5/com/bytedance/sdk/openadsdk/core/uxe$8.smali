.class Lcom/bytedance/sdk/openadsdk/core/uxe$8;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/twf/uq;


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

    .line 1919
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/uxe$8;->ahm:Lcom/bytedance/sdk/openadsdk/core/uxe;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/uxe$8;->kgy:Lcom/bytedance/sdk/openadsdk/twf/uq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(ZLcom/bytedance/sdk/openadsdk/core/model/kgy;)V
    .locals 1

    .line 1922
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/uxe$8$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/uxe$8$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/uxe$8;ZLcom/bytedance/sdk/openadsdk/core/model/kgy;)V

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/mw;->kgy(Ljava/lang/Runnable;)V

    return-void
.end method
