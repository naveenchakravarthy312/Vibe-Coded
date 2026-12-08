.class Lcom/bytedance/sdk/openadsdk/ay/fi$6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/ay/fi;->wl()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/ay/fi;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/ay/fi;)V
    .locals 0

    .line 463
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/ay/fi$6;->kgy:Lcom/bytedance/sdk/openadsdk/ay/fi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 467
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ay/fi$6;->kgy:Lcom/bytedance/sdk/openadsdk/ay/fi;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/ay/fi;->ahm(Lcom/bytedance/sdk/openadsdk/ay/fi;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 468
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ay/fi$6;->kgy:Lcom/bytedance/sdk/openadsdk/ay/fi;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/ay/fi;->kgy(Lcom/bytedance/sdk/openadsdk/ay/fi;Z)Z

    .line 469
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ay/fi$6;->kgy:Lcom/bytedance/sdk/openadsdk/ay/fi;

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/ay/fi;->ahm(Lcom/bytedance/sdk/openadsdk/ay/fi;Z)Z

    .line 470
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ay/fi$6;->kgy:Lcom/bytedance/sdk/openadsdk/ay/fi;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/ay/fi;->uq(Lcom/bytedance/sdk/openadsdk/ay/fi;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/ay/fi$6;->kgy:Lcom/bytedance/sdk/openadsdk/ay/fi;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/ay/fi;->ct(Lcom/bytedance/sdk/openadsdk/ay/fi;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 471
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ay/fi$6;->kgy:Lcom/bytedance/sdk/openadsdk/ay/fi;

    const/4 v1, 0x3

    const-string v2, "JSSDKLoadTimeOut"

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/ay/fi;->kgy(ILjava/lang/String;)V

    :cond_0
    return-void
.end method
