.class Lcom/bytedance/sdk/openadsdk/core/settings/nu$6$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/ra/uq;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/settings/nu$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/settings/nu$6;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/settings/nu$6;)V
    .locals 0

    .line 1403
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu$6$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/settings/nu$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Z)V
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 1408
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/settings/gf;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu$6$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/settings/nu$6;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/core/settings/nu$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu$6$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/settings/nu$6;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/core/settings/nu$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->kgy(Lcom/bytedance/sdk/openadsdk/core/settings/nu;)Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Lcom/bytedance/sdk/openadsdk/core/settings/ct;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu$6$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/settings/nu$6;

    iget-object v4, v4, Lcom/bytedance/sdk/openadsdk/core/settings/nu$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    invoke-static {v4}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ahm(Lcom/bytedance/sdk/openadsdk/core/settings/nu;)Lcom/bytedance/sdk/openadsdk/core/settings/kgy;

    move-result-object v4

    aput-object v4, v3, v0

    invoke-direct {p1, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/core/settings/gf;-><init>(Lcom/bytedance/sdk/openadsdk/core/settings/gf$kgy;Lcom/bytedance/sdk/openadsdk/core/settings/fi;[Lcom/bytedance/sdk/openadsdk/core/settings/ct;)V

    .line 1409
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/settings/gf;->run()V

    return-void

    .line 1411
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu$6$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/settings/nu$6;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/nu$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->rz(Lcom/bytedance/sdk/openadsdk/core/settings/nu;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method
