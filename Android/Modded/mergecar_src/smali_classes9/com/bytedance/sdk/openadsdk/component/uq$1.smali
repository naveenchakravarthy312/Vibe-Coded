.class Lcom/bytedance/sdk/openadsdk/component/uq$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/utils/ahm$ahm;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/uq;->show(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/component/uq;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/uq;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/uq$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/uq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy()V
    .locals 0

    return-void
.end method

.method public kgy(Ljava/lang/Throwable;)V
    .locals 3

    .line 145
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/uq$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/uq;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/uq$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/uq;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/uq;->kgy(Lcom/bytedance/sdk/openadsdk/component/uq;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ct()Ljava/lang/String;

    move-result-object v0

    const-string v1, "activity_start_fail"

    const-string v2, "show_ad_fail"

    invoke-static {p1, v2, v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/ra;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
