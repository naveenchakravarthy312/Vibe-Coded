.class Lcom/bytedance/sdk/openadsdk/component/reward/rz/yo$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/utils/ahm$ahm;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/rz/yo;->sx()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/component/reward/rz/yo;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/yo;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 0

    .line 243
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/yo$3;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/rz/yo;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/yo$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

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

    .line 252
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/yo$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/yo$3;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/rz/yo;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/yo;->noq:Ljava/lang/String;

    const-string v1, "activity_start_fail"

    const-string v2, "show_ad_fail"

    invoke-static {p1, v2, v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/ra;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
