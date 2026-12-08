.class Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/noq$5;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/noq;->kgy()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/noq;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/noq;)V
    .locals 0

    .line 459
    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/noq$5;->kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/noq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 462
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/noq$5;->kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/noq;

    iget-object v0, v0, Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/noq;->fpp:Lcom/bytedance/sdk/component/adexpress/dynamic/rz/gf;

    if-eqz v0, :cond_0

    .line 463
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/noq$5;->kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/noq;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/noq;->kgy(Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/noq;Z)Z

    .line 464
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/noq$5;->kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/noq;

    iget-object v0, v0, Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/noq;->fpp:Lcom/bytedance/sdk/component/adexpress/dynamic/rz/gf;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/gf;->uq()V

    .line 465
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/noq$5;->kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/noq;

    iget-object v0, v0, Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/noq;->fpp:Lcom/bytedance/sdk/component/adexpress/dynamic/rz/gf;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/gf;->setVisibility(I)V

    .line 466
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/noq$5;->kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/noq;

    iget-object v1, v0, Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/noq;->fpp:Lcom/bytedance/sdk/component/adexpress/dynamic/rz/gf;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/noq;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method
