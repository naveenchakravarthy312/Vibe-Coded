.class public Lcom/bytedance/adsdk/ahm/rz/ahm/fpp;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/ahm/rz/ahm/rz;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/adsdk/ahm/rz/ahm/fpp$kgy;
    }
.end annotation


# instance fields
.field private final ahm:Lcom/bytedance/adsdk/ahm/rz/ahm/fpp$kgy;

.field private final ct:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

.field private final kgy:Ljava/lang/String;

.field private final noq:Z

.field private final rz:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

.field private final uq:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/bytedance/adsdk/ahm/rz/ahm/fpp$kgy;Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;Z)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/fpp;->kgy:Ljava/lang/String;

    .line 38
    iput-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/fpp;->ahm:Lcom/bytedance/adsdk/ahm/rz/ahm/fpp$kgy;

    .line 39
    iput-object p3, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/fpp;->rz:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    .line 40
    iput-object p4, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/fpp;->uq:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    .line 41
    iput-object p5, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/fpp;->ct:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    .line 42
    iput-boolean p6, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/fpp;->noq:Z

    return-void
.end method


# virtual methods
.method public ahm()Lcom/bytedance/adsdk/ahm/rz/ahm/fpp$kgy;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/fpp;->ahm:Lcom/bytedance/adsdk/ahm/rz/ahm/fpp$kgy;

    return-object v0
.end method

.method public ct()Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/fpp;->ct:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    return-object v0
.end method

.method public kgy(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/yo;Lcom/bytedance/adsdk/ahm/rz/rz/kgy;)Lcom/bytedance/adsdk/ahm/kgy/kgy/rz;
    .locals 0

    .line 70
    new-instance p1, Lcom/bytedance/adsdk/ahm/kgy/kgy/gm;

    invoke-direct {p1, p3, p0}, Lcom/bytedance/adsdk/ahm/kgy/kgy/gm;-><init>(Lcom/bytedance/adsdk/ahm/rz/rz/kgy;Lcom/bytedance/adsdk/ahm/rz/ahm/fpp;)V

    return-object p1
.end method

.method public kgy()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/fpp;->kgy:Ljava/lang/String;

    return-object v0
.end method

.method public noq()Z
    .locals 1

    .line 66
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/fpp;->noq:Z

    return v0
.end method

.method public rz()Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/fpp;->uq:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 74
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Trim Path: {start: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/fpp;->rz:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", end: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/fpp;->uq:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", offset: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/fpp;->ct:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public uq()Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/fpp;->rz:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    return-object v0
.end method
