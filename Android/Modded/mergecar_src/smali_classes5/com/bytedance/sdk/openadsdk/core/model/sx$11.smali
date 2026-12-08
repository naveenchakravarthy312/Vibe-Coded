.class Lcom/bytedance/sdk/openadsdk/core/model/sx$11;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnScrollChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/model/sx;->at()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/model/sx;)V
    .locals 0

    .line 484
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$11;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollChange(Landroid/view/View;IIII)V
    .locals 0

    .line 487
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$11;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vs(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/uq/twf;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 488
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx$11;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/sx;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vs(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/uq/twf;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/bytedance/sdk/openadsdk/uq/twf;->ahm(I)V

    :cond_0
    return-void
.end method
