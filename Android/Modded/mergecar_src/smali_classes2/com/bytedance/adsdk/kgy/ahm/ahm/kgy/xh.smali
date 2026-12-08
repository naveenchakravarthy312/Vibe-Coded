.class public abstract Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/xh;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;


# instance fields
.field protected ahm:Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;

.field protected kgy:Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;

.field protected rz:Lcom/bytedance/adsdk/kgy/ahm/uq/rz;


# direct methods
.method protected constructor <init>(Lcom/bytedance/adsdk/kgy/ahm/uq/rz;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/xh;->rz:Lcom/bytedance/adsdk/kgy/ahm/uq/rz;

    return-void
.end method


# virtual methods
.method public ahm()Ljava/lang/String;
    .locals 2

    .line 32
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/xh;->kgy:Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;

    invoke-interface {v1}, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;->ahm()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/xh;->rz:Lcom/bytedance/adsdk/kgy/ahm/uq/rz;

    invoke-virtual {v1}, Lcom/bytedance/adsdk/kgy/ahm/uq/rz;->kgy()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/xh;->ahm:Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;

    invoke-interface {v1}, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;->ahm()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public ahm(Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;)V
    .locals 0

    .line 23
    iput-object p1, p0, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/xh;->ahm:Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;

    return-void
.end method

.method public kgy()Lcom/bytedance/adsdk/kgy/ahm/uq/ct;
    .locals 1

    .line 28
    sget-object v0, Lcom/bytedance/adsdk/kgy/ahm/uq/noq;->kgy:Lcom/bytedance/adsdk/kgy/ahm/uq/noq;

    return-object v0
.end method

.method public kgy(Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;)V
    .locals 0

    .line 19
    iput-object p1, p0, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/xh;->kgy:Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 37
    invoke-virtual {p0}, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/xh;->ahm()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
