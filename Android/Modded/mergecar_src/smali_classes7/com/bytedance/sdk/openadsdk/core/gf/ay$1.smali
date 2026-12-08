.class Lcom/bytedance/sdk/openadsdk/core/gf/ay$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/utils/jpc$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/core/gf/ay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/gf/ay;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/gf/ay;)V
    .locals 0

    .line 153
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/ay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Landroid/content/Context;Landroid/content/Intent;ZI)V
    .locals 0

    .line 156
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/ay;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->vs:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-eqz p1, :cond_0

    .line 157
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/ay;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->vs:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-virtual {p1, p4}, Lcom/bytedance/sdk/openadsdk/core/uxe;->uq(I)V

    :cond_0
    return-void
.end method
