.class Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/ahm$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/ahm;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/ahm;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 0

    .line 169
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/ahm$2;->ahm:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/ahm;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 172
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/ahm$2;->ahm:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/ahm;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/ahm;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    return-void
.end method
