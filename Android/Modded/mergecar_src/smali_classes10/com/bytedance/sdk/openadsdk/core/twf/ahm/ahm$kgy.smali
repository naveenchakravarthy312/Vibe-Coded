.class public Lcom/bytedance/sdk/openadsdk/core/twf/ahm/ahm$kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/core/twf/ahm/ahm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "kgy"
.end annotation


# instance fields
.field private final ahm:F

.field private final kgy:Ljava/lang/String;

.field private rz:Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$rz;

.field private uq:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;F)V
    .locals 1

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    sget-object v0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$rz;->kgy:Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$rz;

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/ahm$kgy;->rz:Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$rz;

    const/4 v0, 0x0

    .line 54
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/ahm$kgy;->uq:Z

    .line 57
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/ahm$kgy;->kgy:Ljava/lang/String;

    .line 58
    iput p2, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/ahm$kgy;->ahm:F

    return-void
.end method


# virtual methods
.method public kgy()Lcom/bytedance/sdk/openadsdk/core/twf/ahm/ahm;
    .locals 6

    .line 72
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/ahm;

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/ahm$kgy;->ahm:F

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/ahm$kgy;->kgy:Ljava/lang/String;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/ahm$kgy;->rz:Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$rz;

    iget-boolean v4, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/ahm$kgy;->uq:Z

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/ahm;-><init>(FLjava/lang/String;Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$rz;Ljava/lang/Boolean;Lcom/bytedance/sdk/openadsdk/core/twf/ahm/ahm$1;)V

    return-object v0
.end method
