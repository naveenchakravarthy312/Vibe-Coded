.class public Lcom/bytedance/adsdk/ahm/rz/ahm/ct;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/ahm/rz/ahm/rz;


# instance fields
.field private final ahm:Landroid/graphics/Path$FillType;

.field private final ct:Lcom/bytedance/adsdk/ahm/rz/kgy/noq;

.field private final fi:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

.field private final gf:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

.field private final kgy:Lcom/bytedance/adsdk/ahm/rz/ahm/yo;

.field private final noq:Lcom/bytedance/adsdk/ahm/rz/kgy/noq;

.field private final ra:Z

.field private final rz:Lcom/bytedance/adsdk/ahm/rz/kgy/rz;

.field private final uq:Lcom/bytedance/adsdk/ahm/rz/kgy/uq;

.field private final yo:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/bytedance/adsdk/ahm/rz/ahm/yo;Landroid/graphics/Path$FillType;Lcom/bytedance/adsdk/ahm/rz/kgy/rz;Lcom/bytedance/adsdk/ahm/rz/kgy/uq;Lcom/bytedance/adsdk/ahm/rz/kgy/noq;Lcom/bytedance/adsdk/ahm/rz/kgy/noq;Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;Z)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/ct;->kgy:Lcom/bytedance/adsdk/ahm/rz/ahm/yo;

    .line 36
    iput-object p3, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/ct;->ahm:Landroid/graphics/Path$FillType;

    .line 37
    iput-object p4, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/ct;->rz:Lcom/bytedance/adsdk/ahm/rz/kgy/rz;

    .line 38
    iput-object p5, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/ct;->uq:Lcom/bytedance/adsdk/ahm/rz/kgy/uq;

    .line 39
    iput-object p6, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/ct;->ct:Lcom/bytedance/adsdk/ahm/rz/kgy/noq;

    .line 40
    iput-object p7, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/ct;->noq:Lcom/bytedance/adsdk/ahm/rz/kgy/noq;

    .line 41
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/ct;->yo:Ljava/lang/String;

    .line 42
    iput-object p8, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/ct;->fi:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    .line 43
    iput-object p9, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/ct;->gf:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    .line 44
    iput-boolean p10, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/ct;->ra:Z

    return-void
.end method


# virtual methods
.method public ahm()Lcom/bytedance/adsdk/ahm/rz/ahm/yo;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/ct;->kgy:Lcom/bytedance/adsdk/ahm/rz/ahm/yo;

    return-object v0
.end method

.method public ct()Lcom/bytedance/adsdk/ahm/rz/kgy/uq;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/ct;->uq:Lcom/bytedance/adsdk/ahm/rz/kgy/uq;

    return-object v0
.end method

.method public fi()Z
    .locals 1

    .line 76
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/ct;->ra:Z

    return v0
.end method

.method public kgy(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/yo;Lcom/bytedance/adsdk/ahm/rz/rz/kgy;)Lcom/bytedance/adsdk/ahm/kgy/kgy/rz;
    .locals 1

    .line 80
    new-instance v0, Lcom/bytedance/adsdk/ahm/kgy/kgy/fi;

    invoke-direct {v0, p1, p2, p3, p0}, Lcom/bytedance/adsdk/ahm/kgy/kgy/fi;-><init>(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/yo;Lcom/bytedance/adsdk/ahm/rz/rz/kgy;Lcom/bytedance/adsdk/ahm/rz/ahm/ct;)V

    return-object v0
.end method

.method public kgy()Ljava/lang/String;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/ct;->yo:Ljava/lang/String;

    return-object v0
.end method

.method public noq()Lcom/bytedance/adsdk/ahm/rz/kgy/noq;
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/ct;->ct:Lcom/bytedance/adsdk/ahm/rz/kgy/noq;

    return-object v0
.end method

.method public rz()Landroid/graphics/Path$FillType;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/ct;->ahm:Landroid/graphics/Path$FillType;

    return-object v0
.end method

.method public uq()Lcom/bytedance/adsdk/ahm/rz/kgy/rz;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/ct;->rz:Lcom/bytedance/adsdk/ahm/rz/kgy/rz;

    return-object v0
.end method

.method public yo()Lcom/bytedance/adsdk/ahm/rz/kgy/noq;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/ct;->noq:Lcom/bytedance/adsdk/ahm/rz/kgy/noq;

    return-object v0
.end method
