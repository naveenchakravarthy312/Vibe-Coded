.class public Lcom/bytedance/adsdk/ahm/rz/ahm/um;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/ahm/rz/ahm/rz;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/adsdk/ahm/rz/ahm/um$ahm;,
        Lcom/bytedance/adsdk/ahm/rz/ahm/um$kgy;
    }
.end annotation


# instance fields
.field private final ahm:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

.field private final ct:Lcom/bytedance/adsdk/ahm/rz/kgy/uq;

.field private final fi:Lcom/bytedance/adsdk/ahm/rz/ahm/um$ahm;

.field private final gf:F

.field private final kgy:Ljava/lang/String;

.field private final noq:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

.field private final ra:Z

.field private final rz:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;",
            ">;"
        }
    .end annotation
.end field

.field private final uq:Lcom/bytedance/adsdk/ahm/rz/kgy/kgy;

.field private final yo:Lcom/bytedance/adsdk/ahm/rz/ahm/um$kgy;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;Ljava/util/List;Lcom/bytedance/adsdk/ahm/rz/kgy/kgy;Lcom/bytedance/adsdk/ahm/rz/kgy/uq;Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;Lcom/bytedance/adsdk/ahm/rz/ahm/um$kgy;Lcom/bytedance/adsdk/ahm/rz/ahm/um$ahm;FZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;",
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;",
            ">;",
            "Lcom/bytedance/adsdk/ahm/rz/kgy/kgy;",
            "Lcom/bytedance/adsdk/ahm/rz/kgy/uq;",
            "Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;",
            "Lcom/bytedance/adsdk/ahm/rz/ahm/um$kgy;",
            "Lcom/bytedance/adsdk/ahm/rz/ahm/um$ahm;",
            "FZ)V"
        }
    .end annotation

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->kgy:Ljava/lang/String;

    .line 70
    iput-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->ahm:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    .line 71
    iput-object p3, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->rz:Ljava/util/List;

    .line 72
    iput-object p4, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->uq:Lcom/bytedance/adsdk/ahm/rz/kgy/kgy;

    .line 73
    iput-object p5, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->ct:Lcom/bytedance/adsdk/ahm/rz/kgy/uq;

    .line 74
    iput-object p6, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->noq:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    .line 75
    iput-object p7, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->yo:Lcom/bytedance/adsdk/ahm/rz/ahm/um$kgy;

    .line 76
    iput-object p8, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->fi:Lcom/bytedance/adsdk/ahm/rz/ahm/um$ahm;

    .line 77
    iput p9, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->gf:F

    .line 78
    iput-boolean p10, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->ra:Z

    return-void
.end method


# virtual methods
.method public ahm()Lcom/bytedance/adsdk/ahm/rz/kgy/kgy;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->uq:Lcom/bytedance/adsdk/ahm/rz/kgy/kgy;

    return-object v0
.end method

.method public ct()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;",
            ">;"
        }
    .end annotation

    .line 102
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->rz:Ljava/util/List;

    return-object v0
.end method

.method public fi()Lcom/bytedance/adsdk/ahm/rz/ahm/um$ahm;
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->fi:Lcom/bytedance/adsdk/ahm/rz/ahm/um$ahm;

    return-object v0
.end method

.method public gf()F
    .locals 1

    .line 118
    iget v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->gf:F

    return v0
.end method

.method public kgy(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/yo;Lcom/bytedance/adsdk/ahm/rz/rz/kgy;)Lcom/bytedance/adsdk/ahm/kgy/kgy/rz;
    .locals 0

    .line 82
    new-instance p2, Lcom/bytedance/adsdk/ahm/kgy/kgy/sx;

    invoke-direct {p2, p1, p3, p0}, Lcom/bytedance/adsdk/ahm/kgy/kgy/sx;-><init>(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/rz/rz/kgy;Lcom/bytedance/adsdk/ahm/rz/ahm/um;)V

    return-object p2
.end method

.method public kgy()Ljava/lang/String;
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->kgy:Ljava/lang/String;

    return-object v0
.end method

.method public noq()Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;
    .locals 1

    .line 106
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->ahm:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    return-object v0
.end method

.method public ra()Z
    .locals 1

    .line 122
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->ra:Z

    return v0
.end method

.method public rz()Lcom/bytedance/adsdk/ahm/rz/kgy/uq;
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->ct:Lcom/bytedance/adsdk/ahm/rz/kgy/uq;

    return-object v0
.end method

.method public uq()Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->noq:Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    return-object v0
.end method

.method public yo()Lcom/bytedance/adsdk/ahm/rz/ahm/um$kgy;
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->yo:Lcom/bytedance/adsdk/ahm/rz/ahm/um$kgy;

    return-object v0
.end method
