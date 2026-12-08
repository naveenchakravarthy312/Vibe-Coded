.class Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy()V
    .locals 4

    .line 93
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq;->fi:Z

    .line 94
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq;->kgy(Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq;)V

    .line 95
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq;

    iget-object v1, v0, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq;->gf:Ljava/lang/String;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq;

    iget v2, v2, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq;->ra:I

    const/4 v3, 0x2

    invoke-static {v0, v3, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq;->kgy(Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq;ILjava/lang/String;I)V

    return-void
.end method
