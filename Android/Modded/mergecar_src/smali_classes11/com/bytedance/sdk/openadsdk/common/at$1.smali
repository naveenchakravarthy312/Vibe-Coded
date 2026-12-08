.class Lcom/bytedance/sdk/openadsdk/common/at$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/common/at;->kgy()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/common/at;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/common/at;)V
    .locals 0

    .line 119
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/at$1;->kgy:Lcom/bytedance/sdk/openadsdk/common/at;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 122
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/at$1;->kgy:Lcom/bytedance/sdk/openadsdk/common/at;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/common/at;->kgy:Lcom/bytedance/sdk/openadsdk/common/nu;

    if-eqz v0, :cond_0

    .line 123
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/at$1;->kgy:Lcom/bytedance/sdk/openadsdk/common/at;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/common/at;->setVisibility(I)V

    :cond_0
    return-void
.end method
