.class Lcom/bytedance/sdk/openadsdk/core/rz/ahm$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/rz/ahm;->ct()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/rz/ahm;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/rz/ahm;)V
    .locals 0

    .line 359
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/ahm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Landroid/view/View;I)V
    .locals 0

    .line 362
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/rz/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/rz/ahm;)Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 363
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/rz/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/rz/ahm;)Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;->onAdClicked()V

    :cond_0
    return-void
.end method
