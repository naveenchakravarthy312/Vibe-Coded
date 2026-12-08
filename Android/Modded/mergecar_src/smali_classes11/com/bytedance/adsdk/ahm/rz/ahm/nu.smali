.class public Lcom/bytedance/adsdk/ahm/rz/ahm/nu;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/ahm/rz/ahm/rz;


# instance fields
.field private final ahm:Lcom/bytedance/adsdk/ahm/rz/kgy/twf;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/adsdk/ahm/rz/kgy/twf<",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation
.end field

.field private final ct:Z

.field private final kgy:Ljava/lang/String;

.field private final rz:Lcom/bytedance/adsdk/ahm/rz/kgy/twf;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/adsdk/ahm/rz/kgy/twf<",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation
.end field

.field private final uq:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/bytedance/adsdk/ahm/rz/kgy/twf;Lcom/bytedance/adsdk/ahm/rz/kgy/twf;Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/bytedance/adsdk/ahm/rz/kgy/twf<",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/PointF;",
            ">;",
            "Lcom/bytedance/adsdk/ahm/rz/kgy/twf<",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/PointF;",
            ">;",
            "Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;",
            "Z)V"
        }
    .end annotation

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/nu;->kgy:Ljava/lang/String;

    .line 23
    iput-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/nu;->ahm:Lcom/bytedance/adsdk/ahm/rz/kgy/twf;

    .line 24
    iput-object p3, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/nu;->rz:Lcom/bytedance/adsdk/ahm/rz/kgy/twf;

    .line 25
    iput-object p4, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/nu;->uq:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    .line 26
    iput-boolean p5, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/nu;->ct:Z

    return-void
.end method


# virtual methods
.method public ahm()Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/nu;->uq:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    return-object v0
.end method

.method public ct()Z
    .locals 1

    .line 46
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/nu;->ct:Z

    return v0
.end method

.method public kgy(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/yo;Lcom/bytedance/adsdk/ahm/rz/rz/kgy;)Lcom/bytedance/adsdk/ahm/kgy/kgy/rz;
    .locals 0

    .line 50
    new-instance p2, Lcom/bytedance/adsdk/ahm/kgy/kgy/vs;

    invoke-direct {p2, p1, p3, p0}, Lcom/bytedance/adsdk/ahm/kgy/kgy/vs;-><init>(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/rz/rz/kgy;Lcom/bytedance/adsdk/ahm/rz/ahm/nu;)V

    return-object p2
.end method

.method public kgy()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/nu;->kgy:Ljava/lang/String;

    return-object v0
.end method

.method public rz()Lcom/bytedance/adsdk/ahm/rz/kgy/twf;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/bytedance/adsdk/ahm/rz/kgy/twf<",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation

    .line 38
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/nu;->rz:Lcom/bytedance/adsdk/ahm/rz/kgy/twf;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RectangleShape{position="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/nu;->ahm:Lcom/bytedance/adsdk/ahm/rz/kgy/twf;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/nu;->rz:Lcom/bytedance/adsdk/ahm/rz/kgy/twf;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public uq()Lcom/bytedance/adsdk/ahm/rz/kgy/twf;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/bytedance/adsdk/ahm/rz/kgy/twf<",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/nu;->ahm:Lcom/bytedance/adsdk/ahm/rz/kgy/twf;

    return-object v0
.end method
