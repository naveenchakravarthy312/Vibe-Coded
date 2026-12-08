.class Lcom/bytedance/sdk/openadsdk/core/twf/noq$7;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/twf/noq;->kgy(JZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Z

.field final synthetic kgy:J

.field final synthetic rz:Lcom/bytedance/sdk/openadsdk/core/twf/noq;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/twf/noq;JZ)V
    .locals 0

    .line 296
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/twf/noq$7;->rz:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    iput-wide p2, p0, Lcom/bytedance/sdk/openadsdk/core/twf/noq$7;->kgy:J

    iput-boolean p4, p0, Lcom/bytedance/sdk/openadsdk/core/twf/noq$7;->ahm:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 299
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/twf/noq$7;->rz:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    iget-wide v1, p0, Lcom/bytedance/sdk/openadsdk/core/twf/noq$7;->kgy:J

    iget-boolean v3, p0, Lcom/bytedance/sdk/openadsdk/core/twf/noq$7;->ahm:Z

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/core/twf/noq;->ahm(JZ)V

    return-void
.end method
