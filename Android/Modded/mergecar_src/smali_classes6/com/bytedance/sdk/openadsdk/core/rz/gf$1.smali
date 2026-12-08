.class Lcom/bytedance/sdk/openadsdk/core/rz/gf$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/rz/gf;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/dg;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/rz/gf;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/rz/gf;)V
    .locals 0

    .line 154
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/gf$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/gf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Landroid/view/View;I)V
    .locals 0

    .line 157
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/gf$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/gf;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/rz/gf;->kgy(Lcom/bytedance/sdk/openadsdk/core/rz/gf;)Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 158
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/gf$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/gf;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/rz/gf;->kgy(Lcom/bytedance/sdk/openadsdk/core/rz/gf;)Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;->onAdClicked()V

    :cond_0
    return-void
.end method
