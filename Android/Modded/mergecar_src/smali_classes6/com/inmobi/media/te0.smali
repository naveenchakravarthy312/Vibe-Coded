.class public final Lcom/inmobi/media/te0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/ie0;

.field public final b:Lcom/inmobi/media/e80;

.field public final c:Lcom/inmobi/media/ue0;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/ie0;Ljava/util/List;)V
    .locals 3

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/te0;->a:Lcom/inmobi/media/ie0;

    .line 8
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    .line 10
    new-instance v2, Lcom/inmobi/media/e80;

    invoke-direct {v2, p1, v0, v1, p2}, Lcom/inmobi/media/e80;-><init>(Lcom/inmobi/media/ie0;DLjava/util/List;)V

    iput-object v2, p0, Lcom/inmobi/media/te0;->b:Lcom/inmobi/media/e80;

    .line 12
    new-instance p2, Lcom/inmobi/media/ue0;

    invoke-direct {p2, p1, v0, v1}, Lcom/inmobi/media/ue0;-><init>(Lcom/inmobi/media/ie0;D)V

    iput-object p2, p0, Lcom/inmobi/media/te0;->c:Lcom/inmobi/media/ue0;

    return-void
.end method
