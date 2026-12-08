.class Lcom/bytedance/sdk/openadsdk/common/um$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/common/um;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/common/um;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/common/um;)V
    .locals 0

    .line 518
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/um$1;->kgy:Lcom/bytedance/sdk/openadsdk/common/um;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 v0, 0x2

    .line 522
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/yo/kgy;->kgy(I)V

    .line 523
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/yo/kgy;->kgy()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/um$1;->kgy:Lcom/bytedance/sdk/openadsdk/common/um;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/common/um;->kgy(Lcom/bytedance/sdk/openadsdk/common/um;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/component/yo/kgy;->ra()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
