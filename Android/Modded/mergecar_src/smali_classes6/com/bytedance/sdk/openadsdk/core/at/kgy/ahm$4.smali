.class Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm$4;
.super Lcom/bytedance/sdk/component/gf/ahm/rz;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/at/kgy/kgy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/at/kgy/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/at/kgy/kgy;)V
    .locals 0

    .line 240
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm;

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm$4;->kgy:Lcom/bytedance/sdk/openadsdk/core/at/kgy/kgy;

    invoke-direct {p0, p2}, Lcom/bytedance/sdk/component/gf/ahm/rz;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 243
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/at/kgy/rz;->kgy()Lcom/bytedance/sdk/openadsdk/core/at/kgy/rz;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm$4;->kgy:Lcom/bytedance/sdk/openadsdk/core/at/kgy/kgy;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/at/kgy/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/at/kgy/kgy;)V

    return-void
.end method
