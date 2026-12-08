.class public Lcom/bytedance/sdk/openadsdk/core/ahm/yo;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/webkit/DownloadListener;


# instance fields
.field private final ahm:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

.field private final kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field private rz:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/yo;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 18
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/yo;->ahm:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    return-void
.end method


# virtual methods
.method public kgy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/yo;->rz:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    return-void
.end method

.method public onDownloadStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 0

    .line 23
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/yo;->ahm:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/yo;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz p1, :cond_0

    .line 24
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ct()Ljava/lang/String;

    move-result-object p2

    sget-object p3, Lcom/bytedance/sdk/openadsdk/uq/ahm$kgy;->noq:Ljava/lang/String;

    invoke-static {p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/yo;->ahm:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/yo;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-interface {p1, p2}, Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 28
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/ahm/yo;->rz:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    if-eqz p1, :cond_1

    .line 29
    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;->qdr()V

    :cond_1
    return-void
.end method
