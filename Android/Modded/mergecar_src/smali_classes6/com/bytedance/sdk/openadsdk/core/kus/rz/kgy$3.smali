.class Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$kgy;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Z

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$kgy;

.field final synthetic rz:Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$kgy;Z)V
    .locals 0

    .line 486
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$3;->rz:Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$kgy;

    iput-boolean p3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$3;->ahm:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 489
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$kgy;

    if-eqz v0, :cond_0

    .line 490
    iget-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$3;->ahm:Z

    invoke-interface {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$kgy;->kgy(Z)V

    :cond_0
    return-void
.end method
