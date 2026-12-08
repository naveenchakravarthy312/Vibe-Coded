.class Lcom/bytedance/sdk/openadsdk/core/rz/kgy$9;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/kgy/kgy/ahm;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/kgy/kgy/ahm;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;Lcom/bytedance/sdk/openadsdk/kgy/kgy/ahm;)V
    .locals 0

    .line 624
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$9;->ahm:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$9;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/kgy/ahm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 627
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$9;->ahm:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$9;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/kgy/ahm;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->kgy(Lcom/bytedance/sdk/openadsdk/kgy/kgy/ahm;)V

    return-void
.end method
