.class public Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "kgy"
.end annotation


# instance fields
.field private ahm:Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$rz;

.field private final kgy:Ljava/lang/String;

.field private rz:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 337
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 334
    sget-object v0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$rz;->kgy:Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$rz;

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$kgy;->ahm:Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$rz;

    const/4 v0, 0x0

    .line 335
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$kgy;->rz:Z

    .line 338
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$kgy;->kgy:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public kgy(Z)Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$kgy;
    .locals 0

    .line 347
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$kgy;->rz:Z

    return-object p0
.end method

.method public kgy()Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;
    .locals 4

    .line 352
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$kgy;->kgy:Ljava/lang/String;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$kgy;->ahm:Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$rz;

    iget-boolean v3, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$kgy;->rz:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;-><init>(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$rz;Ljava/lang/Boolean;)V

    return-object v0
.end method
