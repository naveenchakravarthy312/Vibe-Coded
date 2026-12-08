.class Lcom/bytedance/sdk/openadsdk/core/gf/ioy$1;
.super Lcom/bytedance/sdk/component/gf/ahm/rz;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/core/gf/ioy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/gf/ioy;Ljava/lang/String;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    invoke-direct {p0, p2}, Lcom/bytedance/sdk/component/gf/ahm/rz;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 96
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/ioy;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 99
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->kus()Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->rz()Lorg/json/JSONObject;

    move-result-object v1

    iput-object v1, v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->twf:Lorg/json/JSONObject;

    .line 100
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    iget-object v1, v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->twf:Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->kgy(Lorg/json/JSONObject;)V

    .line 101
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->dg:Lcom/bytedance/sdk/openadsdk/core/gf/fi;

    if-eqz v0, :cond_1

    .line 102
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->dg:Lcom/bytedance/sdk/openadsdk/core/gf/fi;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->twf:Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/fi;->kgy(Lorg/json/JSONObject;)V

    .line 104
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ahm(Lcom/bytedance/sdk/openadsdk/core/gf/ioy;)V

    .line 105
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->rz(Lcom/bytedance/sdk/openadsdk/core/gf/ioy;)I

    move-result v0

    if-nez v0, :cond_2

    .line 106
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->uq(Lcom/bytedance/sdk/openadsdk/core/gf/ioy;)V

    .line 108
    :cond_2
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/kus;->rz()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ct(Lcom/bytedance/sdk/openadsdk/core/gf/ioy;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
