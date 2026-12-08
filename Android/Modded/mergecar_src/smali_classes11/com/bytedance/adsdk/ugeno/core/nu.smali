.class public Lcom/bytedance/adsdk/ugeno/core/nu;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private ahm:Lorg/json/JSONObject;

.field private ct:Lcom/bytedance/adsdk/ugeno/ct/dg;

.field private kgy:Landroid/content/Context;

.field private noq:Ljava/lang/String;

.field private rz:Lorg/json/JSONObject;

.field private uq:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private yo:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ahm()Ljava/util/Map;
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

    .line 49
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/core/nu;->uq:Ljava/util/Map;

    return-object v0
.end method

.method public ahm(Lorg/json/JSONObject;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/core/nu;->rz:Lorg/json/JSONObject;

    return-void
.end method

.method public ct()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 89
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/core/nu;->yo:Ljava/util/Set;

    return-object v0
.end method

.method public kgy()Lorg/json/JSONObject;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/core/nu;->rz:Lorg/json/JSONObject;

    return-object v0
.end method

.method public kgy(Landroid/content/Context;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/core/nu;->kgy:Landroid/content/Context;

    return-void
.end method

.method public kgy(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 53
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/core/nu;->uq:Ljava/util/Map;

    return-void
.end method

.method public kgy(Lorg/json/JSONObject;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/core/nu;->ahm:Lorg/json/JSONObject;

    return-void
.end method

.method public rz()Lcom/bytedance/adsdk/ugeno/ct/dg;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/core/nu;->ct:Lcom/bytedance/adsdk/ugeno/ct/dg;

    return-object v0
.end method

.method public uq()Ljava/lang/String;
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/core/nu;->noq:Ljava/lang/String;

    return-object v0
.end method
