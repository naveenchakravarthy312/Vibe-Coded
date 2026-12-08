.class public final Lcom/inmobi/media/pu;
.super Lcom/inmobi/media/rg;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final o:Lcom/inmobi/media/u3;

.field public final p:Lcom/inmobi/media/y3;

.field public final q:Lcom/inmobi/media/vt;

.field public final r:Lcom/inmobi/media/ot;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/u3;Lcom/inmobi/media/y3;Lcom/inmobi/media/ot;Lcom/inmobi/media/vt;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/inmobi/media/rg;-><init>(Lcom/inmobi/media/u3;Lcom/inmobi/media/y3;Lcom/inmobi/media/ot;Lcom/inmobi/media/vt;)V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/pu;->o:Lcom/inmobi/media/u3;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/pu;->p:Lcom/inmobi/media/y3;

    .line 4
    iput-object p4, p0, Lcom/inmobi/media/pu;->q:Lcom/inmobi/media/vt;

    .line 5
    iput-object p3, p0, Lcom/inmobi/media/pu;->r:Lcom/inmobi/media/ot;

    return-void
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/ads/network/common/model/AdResponse;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/k1;->e:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 2
    const-class v1, Lcom/inmobi/media/ads/network/common/model/AdResponse;

    invoke-static {p1, v1}, Lcom/inmobi/media/to;->a(Ljava/lang/Object;Ljava/lang/Class;)Lorg/json/JSONObject;

    move-result-object v1

    .line 3
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onAdResponseParseSuccess "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AUM-NativeFetchingState"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/pu;->o:Lcom/inmobi/media/u3;

    .line 7
    new-instance v1, Lcom/inmobi/media/nu;

    invoke-direct {v1, p0}, Lcom/inmobi/media/nu;-><init>(Lcom/inmobi/media/pu;)V

    .line 8
    new-instance v2, Lcom/inmobi/media/ou;

    invoke-direct {v2, p0}, Lcom/inmobi/media/ou;-><init>(Lcom/inmobi/media/pu;)V

    .line 9
    invoke-static {v0, p1, v1, v2}, Lcom/inmobi/media/y2;->a(Lcom/inmobi/media/u3;Lcom/inmobi/media/ads/network/common/model/AdResponse;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method
