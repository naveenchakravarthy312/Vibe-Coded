.class Lcom/bytedance/sdk/openadsdk/um/kgy$6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/um/kgy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/um/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/um/kgy;)V
    .locals 0

    .line 421
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/um/kgy$6;->kgy:Lcom/bytedance/sdk/openadsdk/um/kgy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 424
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/um/kgy$6;->kgy:Lcom/bytedance/sdk/openadsdk/um/kgy;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/um/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/um/kgy;Z)V

    return-void
.end method
