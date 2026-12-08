.class Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/ct$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/ct;->yo()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/ct;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/ct;)V
    .locals 0

    .line 525
    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/ct$1;->kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/ct;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 528
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/ct$1;->kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/ct;

    iget-object v0, v0, Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/ct;->xh:Lcom/bytedance/sdk/component/adexpress/dynamic/animation/kgy/ahm;

    if-eqz v0, :cond_0

    .line 529
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/ct$1;->kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/ct;

    iget-object v0, v0, Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/ct;->xh:Lcom/bytedance/sdk/component/adexpress/dynamic/animation/kgy/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/dynamic/animation/kgy/ahm;->kgy()V

    :cond_0
    return-void
.end method
