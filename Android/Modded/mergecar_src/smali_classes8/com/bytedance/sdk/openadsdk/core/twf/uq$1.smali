.class Lcom/bytedance/sdk/openadsdk/core/twf/uq$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/twf/uq;->kgy(Lcom/bytedance/sdk/openadsdk/core/twf/noq;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:I

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

.field final synthetic rz:Lcom/bytedance/sdk/openadsdk/core/twf/uq;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/twf/uq;Lcom/bytedance/sdk/openadsdk/core/twf/noq;I)V
    .locals 0

    .line 298
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/twf/uq$1;->rz:Lcom/bytedance/sdk/openadsdk/core/twf/uq;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/twf/uq$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    iput p3, p0, Lcom/bytedance/sdk/openadsdk/core/twf/uq$1;->ahm:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 301
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/twf/uq$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    if-eqz v0, :cond_0

    .line 302
    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/twf/uq$1;->ahm:I

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/twf/noq;->kgy(I)V

    :cond_0
    return-void
.end method
