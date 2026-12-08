.class Lcom/bytedance/sdk/openadsdk/component/yo$6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/component/noq$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/yo;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;ZLcom/bytedance/sdk/openadsdk/core/model/kgy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field final synthetic kgy:Z

.field final synthetic rz:Lcom/bytedance/sdk/openadsdk/core/model/kgy;

.field final synthetic uq:Lcom/bytedance/sdk/openadsdk/component/yo;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/yo;ZLcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V
    .locals 0

    .line 365
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/yo$6;->uq:Lcom/bytedance/sdk/openadsdk/component/yo;

    iput-boolean p2, p0, Lcom/bytedance/sdk/openadsdk/component/yo$6;->kgy:Z

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/yo$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/component/yo$6;->rz:Lcom/bytedance/sdk/openadsdk/core/model/kgy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy()V
    .locals 6

    .line 381
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/yo$6;->kgy:Z

    if-eqz v0, :cond_0

    .line 382
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/yo$6;->uq:Lcom/bytedance/sdk/openadsdk/component/yo;

    const/4 v1, 0x5

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy(Lcom/bytedance/sdk/openadsdk/component/yo;I)I

    .line 383
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/yo$6;->uq:Lcom/bytedance/sdk/openadsdk/component/yo;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/ct/rz;

    const/16 v2, 0x64

    const/16 v3, 0x2713

    .line 384
    invoke-static {v3}, Lcom/bytedance/sdk/openadsdk/core/gf;->kgy(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    invoke-direct {v1, v5, v2, v3, v4}, Lcom/bytedance/sdk/openadsdk/component/ct/rz;-><init>(IIILjava/lang/String;)V

    .line 383
    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy(Lcom/bytedance/sdk/openadsdk/component/yo;Lcom/bytedance/sdk/openadsdk/component/ct/rz;)V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/sx/kgy/ahm;)V
    .locals 4

    .line 369
    iget-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/yo$6;->kgy:Z

    if-eqz p1, :cond_0

    .line 370
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/yo$6;->uq:Lcom/bytedance/sdk/openadsdk/component/yo;

    const/4 v0, 0x4

    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy(Lcom/bytedance/sdk/openadsdk/component/yo;I)I

    .line 372
    new-instance p1, Lcom/bytedance/sdk/openadsdk/component/ct/rz;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/yo$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/yo$6;->rz:Lcom/bytedance/sdk/openadsdk/core/model/kgy;

    const/4 v2, 0x1

    const/16 v3, 0x64

    invoke-direct {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/component/ct/rz;-><init>(IILcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V

    .line 373
    invoke-virtual {p1, v2}, Lcom/bytedance/sdk/openadsdk/component/ct/rz;->kgy(Z)V

    .line 374
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/yo$6;->uq:Lcom/bytedance/sdk/openadsdk/component/yo;

    invoke-static {v0, p1}, Lcom/bytedance/sdk/openadsdk/component/yo;->kgy(Lcom/bytedance/sdk/openadsdk/component/yo;Lcom/bytedance/sdk/openadsdk/component/ct/rz;)V

    :cond_0
    return-void
.end method
