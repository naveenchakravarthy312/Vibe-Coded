.class public final Lcom/inmobi/media/qv;
.super Lcom/inmobi/media/rq;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final f:Lcom/inmobi/media/e0;

.field public final g:Lcom/inmobi/media/y3;

.field public final h:Lcom/inmobi/media/vt;

.field public final i:Lcom/inmobi/media/ot;

.field public final j:Lcom/inmobi/media/tt;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/e0;Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;Lcom/inmobi/media/y3;Lcom/inmobi/media/vt;Lcom/inmobi/media/ot;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0, p1, p3, p4, p5}, Lcom/inmobi/media/rq;-><init>(Lcom/inmobi/media/e0;Lcom/inmobi/media/y3;Lcom/inmobi/media/vt;Lcom/inmobi/media/ot;)V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/qv;->f:Lcom/inmobi/media/e0;

    .line 4
    iput-object p3, p0, Lcom/inmobi/media/qv;->g:Lcom/inmobi/media/y3;

    .line 5
    iput-object p4, p0, Lcom/inmobi/media/qv;->h:Lcom/inmobi/media/vt;

    .line 6
    iput-object p5, p0, Lcom/inmobi/media/qv;->i:Lcom/inmobi/media/ot;

    .line 9
    new-instance p3, Lcom/inmobi/media/tt;

    .line 10
    new-instance p4, Lcom/inmobi/media/st;

    invoke-direct {p4, p1, p2, p5}, Lcom/inmobi/media/st;-><init>(Lcom/inmobi/media/e0;Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;Lcom/inmobi/media/ot;)V

    .line 11
    invoke-direct {p3, p4}, Lcom/inmobi/media/tt;-><init>(Lcom/inmobi/media/st;)V

    iput-object p3, p0, Lcom/inmobi/media/qv;->j:Lcom/inmobi/media/tt;

    return-void
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/qw;)V
    .locals 10

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 4
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onLoadSuccess - ad loaded successfully "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AUM-NativeLoadingState"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    new-instance v3, Lcom/inmobi/media/dv;

    .line 7
    iget-object v5, p0, Lcom/inmobi/media/qv;->f:Lcom/inmobi/media/e0;

    .line 8
    iget-object v6, p0, Lcom/inmobi/media/qv;->j:Lcom/inmobi/media/tt;

    .line 9
    iget-object v7, p0, Lcom/inmobi/media/qv;->g:Lcom/inmobi/media/y3;

    .line 10
    iget-object v8, p0, Lcom/inmobi/media/qv;->h:Lcom/inmobi/media/vt;

    .line 11
    iget-object v9, p0, Lcom/inmobi/media/qv;->i:Lcom/inmobi/media/ot;

    move-object v4, p1

    .line 12
    invoke-direct/range {v3 .. v9}, Lcom/inmobi/media/dv;-><init>(Lcom/inmobi/media/qw;Lcom/inmobi/media/e0;Lcom/inmobi/media/tt;Lcom/inmobi/media/y3;Lcom/inmobi/media/vt;Lcom/inmobi/media/ot;)V

    .line 20
    iget-object p1, p0, Lcom/inmobi/media/qv;->i:Lcom/inmobi/media/ot;

    invoke-virtual {p1, v3, p0}, Lcom/inmobi/media/r90;->a(Lcom/inmobi/media/o90;Lcom/inmobi/media/o90;)V

    return-void
.end method
