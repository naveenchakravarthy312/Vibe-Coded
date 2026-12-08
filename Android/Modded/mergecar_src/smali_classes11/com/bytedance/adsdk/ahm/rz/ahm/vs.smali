.class public Lcom/bytedance/adsdk/ahm/rz/ahm/vs;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/ahm/rz/ahm/rz;


# instance fields
.field private final ahm:Landroid/graphics/Path$FillType;

.field private final ct:Lcom/bytedance/adsdk/ahm/rz/kgy/uq;

.field private final kgy:Z

.field private final noq:Z

.field private final rz:Ljava/lang/String;

.field private final uq:Lcom/bytedance/adsdk/ahm/rz/kgy/kgy;


# direct methods
.method public constructor <init>(Ljava/lang/String;ZLandroid/graphics/Path$FillType;Lcom/bytedance/adsdk/ahm/rz/kgy/kgy;Lcom/bytedance/adsdk/ahm/rz/kgy/uq;Z)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/vs;->rz:Ljava/lang/String;

    .line 26
    iput-boolean p2, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/vs;->kgy:Z

    .line 27
    iput-object p3, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/vs;->ahm:Landroid/graphics/Path$FillType;

    .line 28
    iput-object p4, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/vs;->uq:Lcom/bytedance/adsdk/ahm/rz/kgy/kgy;

    .line 29
    iput-object p5, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/vs;->ct:Lcom/bytedance/adsdk/ahm/rz/kgy/uq;

    .line 30
    iput-boolean p6, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/vs;->noq:Z

    return-void
.end method


# virtual methods
.method public ahm()Lcom/bytedance/adsdk/ahm/rz/kgy/kgy;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/vs;->uq:Lcom/bytedance/adsdk/ahm/rz/kgy/kgy;

    return-object v0
.end method

.method public ct()Z
    .locals 1

    .line 50
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/vs;->noq:Z

    return v0
.end method

.method public kgy(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/yo;Lcom/bytedance/adsdk/ahm/rz/rz/kgy;)Lcom/bytedance/adsdk/ahm/kgy/kgy/rz;
    .locals 0

    .line 54
    new-instance p2, Lcom/bytedance/adsdk/ahm/kgy/kgy/yo;

    invoke-direct {p2, p1, p3, p0}, Lcom/bytedance/adsdk/ahm/kgy/kgy/yo;-><init>(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/rz/rz/kgy;Lcom/bytedance/adsdk/ahm/rz/ahm/vs;)V

    return-object p2
.end method

.method public kgy()Ljava/lang/String;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/vs;->rz:Ljava/lang/String;

    return-object v0
.end method

.method public rz()Lcom/bytedance/adsdk/ahm/rz/kgy/uq;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/vs;->ct:Lcom/bytedance/adsdk/ahm/rz/kgy/uq;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ShapeFill{color=, fillEnabled="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/vs;->kgy:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public uq()Landroid/graphics/Path$FillType;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/vs;->ahm:Landroid/graphics/Path$FillType;

    return-object v0
.end method
