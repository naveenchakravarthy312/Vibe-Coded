.class Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/adexpress/ahm/rz;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;->ahm()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Landroid/view/ViewGroup;I)Z
    .locals 0

    .line 64
    new-instance p1, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/kgy;

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;

    iget-object p2, p2, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;->ra:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/kgy;-><init>(Landroid/content/Context;)V

    .line 65
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;

    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;->kgy(Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;)Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/kgy;->setExtraFuncationHelper(Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;)V

    .line 66
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;

    iget-object p2, p2, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;->ra:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um;)V

    const/4 p1, 0x1

    return p1
.end method
