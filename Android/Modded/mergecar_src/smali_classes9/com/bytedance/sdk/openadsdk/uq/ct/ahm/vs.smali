.class public Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;
    }
.end annotation


# instance fields
.field private ahm:Ljava/lang/String;

.field private ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field private kgy:J

.field private rz:I

.field private uq:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;


# direct methods
.method public constructor <init>(JLjava/lang/String;ILcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs;->kgy:J

    .line 21
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs;->ahm:Ljava/lang/String;

    .line 22
    iput p4, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs;->rz:I

    .line 23
    iput-object p5, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs;->uq:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    .line 24
    iput-object p6, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-void
.end method


# virtual methods
.method public ahm()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs;->ahm:Ljava/lang/String;

    return-object v0
.end method

.method public ct()Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object v0
.end method

.method public kgy()J
    .locals 2

    .line 28
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs;->kgy:J

    return-wide v0
.end method

.method public rz()I
    .locals 1

    .line 44
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs;->rz:I

    return v0
.end method

.method public uq()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs;->uq:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    return-object v0
.end method
