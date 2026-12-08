.class public abstract Lcom/bytedance/adsdk/ugeno/ct/uq/rz;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/adsdk/ugeno/ct/uq/rz$kgy;
    }
.end annotation


# instance fields
.field protected ahm:Lcom/bytedance/adsdk/ugeno/ahm/rz;

.field protected ct:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field protected fi:Ljava/lang/String;

.field protected gf:Ljava/lang/String;

.field protected kgy:Lcom/bytedance/adsdk/ugeno/ct/at;

.field protected noq:Ljava/lang/String;

.field protected ra:Landroid/content/Context;

.field protected rz:Lcom/bytedance/adsdk/ugeno/ct/yo;

.field protected uq:Lcom/bytedance/adsdk/ugeno/ct/yo$kgy;

.field protected yo:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/rz;->ra:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public ct()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/rz;->ct:Ljava/util/Map;

    return-object v0
.end method

.method public fi()Lcom/bytedance/adsdk/ugeno/ct/yo;
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/rz;->rz:Lcom/bytedance/adsdk/ugeno/ct/yo;

    return-object v0
.end method

.method public kgy(Lcom/bytedance/adsdk/ugeno/ahm/rz;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/rz;->ahm:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    return-void
.end method

.method public kgy(Lcom/bytedance/adsdk/ugeno/ct/at;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/rz;->kgy:Lcom/bytedance/adsdk/ugeno/ct/at;

    return-void
.end method

.method public kgy(Lcom/bytedance/adsdk/ugeno/ct/yo;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/rz;->rz:Lcom/bytedance/adsdk/ugeno/ct/yo;

    return-void
.end method

.method public varargs abstract kgy([Ljava/lang/Object;)Z
.end method

.method public noq()Ljava/lang/String;
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/rz;->fi:Ljava/lang/String;

    return-object v0
.end method

.method public rz()V
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/rz;->rz:Lcom/bytedance/adsdk/ugeno/ct/yo;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/ct/yo;->kgy()Lcom/bytedance/adsdk/ugeno/ct/yo$kgy;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/rz;->uq:Lcom/bytedance/adsdk/ugeno/ct/yo$kgy;

    .line 55
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/rz;->rz:Lcom/bytedance/adsdk/ugeno/ct/yo;

    if-nez v0, :cond_0

    goto :goto_0

    .line 58
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/ct/yo;->kgy()Lcom/bytedance/adsdk/ugeno/ct/yo$kgy;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/rz;->uq:Lcom/bytedance/adsdk/ugeno/ct/yo$kgy;

    if-nez v0, :cond_1

    :goto_0
    return-void

    .line 62
    :cond_1
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/ct/yo$kgy;->rz()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/rz;->ct:Ljava/util/Map;

    .line 63
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/rz;->uq:Lcom/bytedance/adsdk/ugeno/ct/yo$kgy;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/ct/yo$kgy;->ahm()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/rz;->noq:Ljava/lang/String;

    .line 64
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/rz;->uq:Lcom/bytedance/adsdk/ugeno/ct/yo$kgy;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/ct/yo$kgy;->kgy()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/rz;->yo:Ljava/lang/String;

    .line 65
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/rz;->uq:Lcom/bytedance/adsdk/ugeno/ct/yo$kgy;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/ct/yo$kgy;->uq()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/rz;->fi:Ljava/lang/String;

    .line 66
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/rz;->uq:Lcom/bytedance/adsdk/ugeno/ct/yo$kgy;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/ct/yo$kgy;->ct()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/rz;->gf:Ljava/lang/String;

    return-void
.end method

.method public uq()Ljava/lang/String;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/rz;->noq:Ljava/lang/String;

    return-object v0
.end method

.method public yo()Ljava/lang/String;
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/rz;->gf:Ljava/lang/String;

    return-object v0
.end method
