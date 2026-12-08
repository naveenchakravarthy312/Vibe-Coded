.class public Lcom/bytedance/adsdk/ahm/rz/ahm/gf;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/ahm/rz/ahm/rz;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/adsdk/ahm/rz/ahm/gf$kgy;
    }
.end annotation


# instance fields
.field private final ahm:Lcom/bytedance/adsdk/ahm/rz/ahm/gf$kgy;

.field private final kgy:Ljava/lang/String;

.field private final rz:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/bytedance/adsdk/ahm/rz/ahm/gf$kgy;Z)V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/gf;->kgy:Ljava/lang/String;

    .line 49
    iput-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/gf;->ahm:Lcom/bytedance/adsdk/ahm/rz/ahm/gf$kgy;

    .line 50
    iput-boolean p3, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/gf;->rz:Z

    return-void
.end method


# virtual methods
.method public ahm()Lcom/bytedance/adsdk/ahm/rz/ahm/gf$kgy;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/gf;->ahm:Lcom/bytedance/adsdk/ahm/rz/ahm/gf$kgy;

    return-object v0
.end method

.method public kgy(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/yo;Lcom/bytedance/adsdk/ahm/rz/rz/kgy;)Lcom/bytedance/adsdk/ahm/kgy/kgy/rz;
    .locals 0

    .line 71
    new-instance p1, Lcom/bytedance/adsdk/ahm/kgy/kgy/at;

    invoke-direct {p1, p0}, Lcom/bytedance/adsdk/ahm/kgy/kgy/at;-><init>(Lcom/bytedance/adsdk/ahm/rz/ahm/gf;)V

    return-object p1
.end method

.method public kgy()Ljava/lang/String;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/gf;->kgy:Ljava/lang/String;

    return-object v0
.end method

.method public rz()Z
    .locals 1

    .line 62
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/gf;->rz:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MergePaths{mode="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/gf;->ahm:Lcom/bytedance/adsdk/ahm/rz/ahm/gf$kgy;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
