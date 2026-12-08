.class Lcom/bytedance/sdk/openadsdk/core/gf/ra$2$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/MessageQueue$IdleHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/gf/ra$2;->ahm(Landroid/os/MessageQueue;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Landroid/os/MessageQueue;

.field final synthetic kgy:I

.field final synthetic rz:Lcom/bytedance/sdk/openadsdk/core/gf/ra$2;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/gf/ra$2;ILandroid/os/MessageQueue;)V
    .locals 0

    .line 195
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ra$2$4;->rz:Lcom/bytedance/sdk/openadsdk/core/gf/ra$2;

    iput p2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ra$2$4;->kgy:I

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ra$2$4;->ahm:Landroid/os/MessageQueue;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public queueIdle()Z
    .locals 4

    .line 198
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/rz;

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ra$2$4;->kgy:I

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ra$2$4;->ahm:Landroid/os/MessageQueue;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v2}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/rz;-><init>(IZLandroid/os/MessageQueue;)V

    .line 199
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/rz;->ahm()V

    return v3
.end method
