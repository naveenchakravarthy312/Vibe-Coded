.class Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy;->sx()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy;)V
    .locals 0

    .line 253
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 256
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    if-eqz v0, :cond_0

    .line 257
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy;

    iget-boolean v0, v0, Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy;->twf:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "resumeVideo: execResumePlay"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    .line 258
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;->ra()V

    :cond_0
    return-void
.end method
