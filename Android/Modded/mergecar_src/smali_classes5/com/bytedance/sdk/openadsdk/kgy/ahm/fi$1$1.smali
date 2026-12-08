.class Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/rz/yo$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi$1;

.field final synthetic kgy:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi$1;Ljava/lang/String;)V
    .locals 0

    .line 241
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi$1$1;->ahm:Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi$1;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi$1$1;->kgy:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy()V
    .locals 2

    .line 247
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi$1$1;->ahm:Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi$1;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi$1;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;

    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;->kgy()V

    .line 248
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/ra;->ahm()Lcom/bytedance/sdk/openadsdk/core/ra;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi$1$1;->kgy:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ra;->noq(Ljava/lang/String;)V

    .line 249
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi$1$1;->ahm:Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi$1;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi$1;->ahm:Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->fi()Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;->kgy()Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGMediaView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 251
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGMediaView;->close()V

    :cond_0
    return-void
.end method
