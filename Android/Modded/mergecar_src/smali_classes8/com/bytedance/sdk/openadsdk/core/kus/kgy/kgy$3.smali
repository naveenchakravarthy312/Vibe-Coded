.class Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy;->kgy(ZLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy;

.field final synthetic kgy:Z


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy;Z)V
    .locals 0

    .line 339
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy$3;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy;

    iput-boolean p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy$3;->kgy:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 342
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy$3;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    iget-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy$3;->kgy:Z

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/twf/noq;->kgy(Z)V

    return-void
.end method
