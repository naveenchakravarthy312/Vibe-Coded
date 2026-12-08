.class Lcom/bytedance/sdk/openadsdk/core/twf/noq$8;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/twf/noq;->kgy(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

.field final synthetic kgy:Z


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/twf/noq;Z)V
    .locals 0

    .line 322
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/twf/noq$8;->ahm:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    iput-boolean p2, p0, Lcom/bytedance/sdk/openadsdk/core/twf/noq$8;->kgy:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 325
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/twf/noq$8;->ahm:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    iget-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/twf/noq$8;->kgy:Z

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/twf/noq;->kgy(Lcom/bytedance/sdk/openadsdk/core/twf/noq;Z)V

    return-void
.end method
