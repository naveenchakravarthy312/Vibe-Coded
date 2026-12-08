.class Lcom/bytedance/sdk/openadsdk/kgy/ahm/ct$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/kgy/ahm/ct;->onError(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Ljava/lang/String;

.field final synthetic kgy:I

.field final synthetic rz:Lcom/bytedance/sdk/openadsdk/kgy/ahm/ct;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/kgy/ahm/ct;ILjava/lang/String;)V
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/ct$1;->rz:Lcom/bytedance/sdk/openadsdk/kgy/ahm/ct;

    iput p2, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/ct$1;->kgy:I

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/ct$1;->ahm:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 28
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/ct$1;->rz:Lcom/bytedance/sdk/openadsdk/kgy/ahm/ct;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/ct;->kgy(Lcom/bytedance/sdk/openadsdk/kgy/ahm/ct;)Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAdLoadListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 29
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/ct$1;->rz:Lcom/bytedance/sdk/openadsdk/kgy/ahm/ct;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/ct;->kgy(Lcom/bytedance/sdk/openadsdk/kgy/ahm/ct;)Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAdLoadListener;

    move-result-object v0

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/ct$1;->kgy:I

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/ct$1;->ahm:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAdLoadListener;->onError(ILjava/lang/String;)V

    :cond_0
    return-void
.end method
