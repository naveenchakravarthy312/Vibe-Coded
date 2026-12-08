.class public final Lcom/inmobi/media/ue0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/ie0;

.field public final b:D


# direct methods
.method public constructor <init>(Lcom/inmobi/media/ie0;D)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/ue0;->a:Lcom/inmobi/media/ie0;

    .line 3
    iput-wide p2, p0, Lcom/inmobi/media/ue0;->b:D

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)I
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-wide v0, p0, Lcom/inmobi/media/ue0;->b:D

    iget-object v2, p0, Lcom/inmobi/media/ue0;->a:Lcom/inmobi/media/ie0;

    .line 2
    iget-wide v2, v2, Lcom/inmobi/media/ie0;->g:D

    cmpg-double v0, v0, v2

    if-gez v0, :cond_0

    .line 3
    sget-object v0, Lcom/inmobi/media/ge0;->a:Lcom/inmobi/media/ge0;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Event is not sampled "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    const/4 p1, 0x2

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
