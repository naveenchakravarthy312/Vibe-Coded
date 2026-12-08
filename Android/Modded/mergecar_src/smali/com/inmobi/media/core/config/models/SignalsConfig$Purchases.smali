.class public final Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/inmobi/media/core/config/models/SignalsConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Purchases"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u000b\u0008\u0007\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\tR \u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\u000e\"\u0004\u0008\u000f\u0010\u0010R\u001a\u0010\u0011\u001a\u00020\u0012X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014\"\u0004\u0008\u0015\u0010\u0016R\u001a\u0010\u0017\u001a\u00020\u0018X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0019\u0010\u001a\"\u0004\u0008\u001b\u0010\u001cR\u001a\u0010\u001d\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001e\u0010\u0007\"\u0004\u0008\u001f\u0010\tR\u001a\u0010 \u001a\u00020\u0012X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008!\u0010\u0014\"\u0004\u0008\"\u0010\u0016\u00a8\u0006#"
    }
    d2 = {
        "Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;",
        "",
        "<init>",
        "()V",
        "inapp",
        "",
        "getInapp",
        "()Z",
        "setInapp",
        "(Z)V",
        "versionList",
        "",
        "",
        "getVersionList",
        "()Ljava/util/List;",
        "setVersionList",
        "(Ljava/util/List;)V",
        "maxEntries",
        "",
        "getMaxEntries",
        "()I",
        "setMaxEntries",
        "(I)V",
        "signals",
        "Lorg/json/JSONObject;",
        "getSignals",
        "()Lorg/json/JSONObject;",
        "setSignals",
        "(Lorg/json/JSONObject;)V",
        "enableProductData",
        "getEnableProductData",
        "setEnableProductData",
        "fetchTimeout",
        "getFetchTimeout",
        "setFetchTimeout",
        "media_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private enableProductData:Z

.field private fetchTimeout:I

.field private inapp:Z

.field private maxEntries:I

.field private signals:Lorg/json/JSONObject;

.field private versionList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    .line 4
    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "7.0.0"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "7.1.0"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "7.1.1"

    aput-object v3, v1, v2

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;->versionList:Ljava/util/List;

    .line 5
    iput v0, p0, Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;->maxEntries:I

    .line 6
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;->signals:Lorg/json/JSONObject;

    const/16 v0, 0x1e

    .line 11
    iput v0, p0, Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;->fetchTimeout:I

    return-void
.end method


# virtual methods
.method public final getEnableProductData()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;->enableProductData:Z

    return v0
.end method

.method public final getFetchTimeout()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;->fetchTimeout:I

    return v0
.end method

.method public final getInapp()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;->inapp:Z

    return v0
.end method

.method public final getMaxEntries()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;->maxEntries:I

    return v0
.end method

.method public final getSignals()Lorg/json/JSONObject;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;->signals:Lorg/json/JSONObject;

    return-object v0
.end method

.method public final getVersionList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;->versionList:Ljava/util/List;

    return-object v0
.end method

.method public final setEnableProductData(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;->enableProductData:Z

    return-void
.end method

.method public final setFetchTimeout(I)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;->fetchTimeout:I

    return-void
.end method

.method public final setInapp(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;->inapp:Z

    return-void
.end method

.method public final setMaxEntries(I)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;->maxEntries:I

    return-void
.end method

.method public final setSignals(Lorg/json/JSONObject;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;->signals:Lorg/json/JSONObject;

    return-void
.end method

.method public final setVersionList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/core/config/models/SignalsConfig$Purchases;->versionList:Ljava/util/List;

    return-void
.end method
