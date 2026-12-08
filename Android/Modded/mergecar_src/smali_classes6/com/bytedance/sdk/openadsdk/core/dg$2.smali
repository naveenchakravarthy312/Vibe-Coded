.class Lcom/bytedance/sdk/openadsdk/core/dg$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/ahm/ahm$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/dg;->kgy(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/dg;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/dg;)V
    .locals 0

    .line 283
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/dg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Landroid/view/View;I)V
    .locals 0

    .line 286
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/dg;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy(Lcom/bytedance/sdk/openadsdk/core/dg;)Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 287
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/dg;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy(Lcom/bytedance/sdk/openadsdk/core/dg;)Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;

    move-result-object p1

    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;->onAdClicked()V

    .line 289
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/dg;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/dg;->ahm(Lcom/bytedance/sdk/openadsdk/core/dg;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object p1

    const/16 p2, 0x9

    invoke-static {p1, p2}, Lcom/bytedance/sdk/openadsdk/fpz/ahm/ct;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;I)V

    .line 291
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/dg;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/dg;->rz(Lcom/bytedance/sdk/openadsdk/core/dg;)Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;->twf()V

    return-void
.end method
