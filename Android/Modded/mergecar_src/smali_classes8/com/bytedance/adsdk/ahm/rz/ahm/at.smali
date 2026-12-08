.class public Lcom/bytedance/adsdk/ahm/rz/ahm/at;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/ahm/rz/ahm/rz;


# instance fields
.field private final ahm:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

.field private final ct:Z

.field private final kgy:Ljava/lang/String;

.field private final rz:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

.field private final uq:Lcom/bytedance/adsdk/ahm/rz/kgy/at;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;Lcom/bytedance/adsdk/ahm/rz/kgy/at;Z)V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/at;->kgy:Ljava/lang/String;

    .line 22
    iput-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/at;->ahm:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    .line 23
    iput-object p3, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/at;->rz:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    .line 24
    iput-object p4, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/at;->uq:Lcom/bytedance/adsdk/ahm/rz/kgy/at;

    .line 25
    iput-boolean p5, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/at;->ct:Z

    return-void
.end method


# virtual methods
.method public ahm()Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/at;->ahm:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    return-object v0
.end method

.method public ct()Z
    .locals 1

    .line 45
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/at;->ct:Z

    return v0
.end method

.method public kgy(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/yo;Lcom/bytedance/adsdk/ahm/rz/rz/kgy;)Lcom/bytedance/adsdk/ahm/kgy/kgy/rz;
    .locals 0

    .line 50
    new-instance p2, Lcom/bytedance/adsdk/ahm/kgy/kgy/dg;

    invoke-direct {p2, p1, p3, p0}, Lcom/bytedance/adsdk/ahm/kgy/kgy/dg;-><init>(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/rz/rz/kgy;Lcom/bytedance/adsdk/ahm/rz/ahm/at;)V

    return-object p2
.end method

.method public kgy()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/at;->kgy:Ljava/lang/String;

    return-object v0
.end method

.method public rz()Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/at;->rz:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    return-object v0
.end method

.method public uq()Lcom/bytedance/adsdk/ahm/rz/kgy/at;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/at;->uq:Lcom/bytedance/adsdk/ahm/rz/kgy/at;

    return-object v0
.end method
