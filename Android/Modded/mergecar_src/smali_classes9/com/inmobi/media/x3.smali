.class public final Lcom/inmobi/media/x3;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/r3;

.field public final b:Lcom/inmobi/media/re0;

.field public c:J

.field public d:J

.field public e:J

.field public f:J

.field public g:J

.field public h:J

.field public i:J

.field public j:J

.field public final k:Lcom/inmobi/media/w3;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/r3;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/x3;->a:Lcom/inmobi/media/r3;

    .line 3
    new-instance p1, Lcom/inmobi/media/re0;

    invoke-direct {p1}, Lcom/inmobi/media/re0;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/x3;->b:Lcom/inmobi/media/re0;

    .line 22
    new-instance p1, Lcom/inmobi/media/w3;

    invoke-direct {p1, p0}, Lcom/inmobi/media/w3;-><init>(Lcom/inmobi/media/x3;)V

    iput-object p1, p0, Lcom/inmobi/media/x3;->k:Lcom/inmobi/media/w3;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/x3;->a:Lcom/inmobi/media/r3;

    invoke-virtual {v0}, Lcom/inmobi/media/r3;->s()Lcom/inmobi/media/ads/network/common/model/AdSet;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/common/model/AdSet;->getAds()Ljava/util/LinkedList;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/ads/network/common/model/Ad;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/common/model/Ad;->getTelemetryMetadataBlob()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    return-object v0

    :cond_1
    :goto_0
    const-string v0, ""

    return-object v0
.end method
