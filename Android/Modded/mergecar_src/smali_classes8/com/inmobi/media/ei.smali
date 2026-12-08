.class public final Lcom/inmobi/media/ei;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/rz;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/qi;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/qi;)V
    .locals 0

    iput-object p1, p0, Lcom/inmobi/media/ei;->a:Lcom/inmobi/media/qi;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(IIII)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/ei;->a:Lcom/inmobi/media/qi;

    new-instance v1, Lcom/inmobi/media/jj0;

    invoke-direct {v1, p1, p2, p3, p4}, Lcom/inmobi/media/jj0;-><init>(IIII)V

    .line 2
    iput-object v1, v0, Lcom/inmobi/media/qi;->u:Lcom/inmobi/media/jj0;

    .line 3
    new-instance p1, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;

    invoke-direct {p1}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;-><init>()V

    .line 4
    iget-object p2, v0, Lcom/inmobi/media/qi;->u:Lcom/inmobi/media/jj0;

    .line 5
    iget p2, p2, Lcom/inmobi/media/jj0;->a:I

    .line 6
    invoke-static {p2}, Lcom/inmobi/media/ba;->a(I)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->setX(I)V

    .line 7
    iget-object p2, v0, Lcom/inmobi/media/qi;->u:Lcom/inmobi/media/jj0;

    .line 8
    iget p2, p2, Lcom/inmobi/media/jj0;->b:I

    .line 9
    invoke-static {p2}, Lcom/inmobi/media/ba;->a(I)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->setY(I)V

    .line 10
    iget-object p2, v0, Lcom/inmobi/media/qi;->u:Lcom/inmobi/media/jj0;

    .line 11
    iget p2, p2, Lcom/inmobi/media/jj0;->c:I

    .line 12
    invoke-static {p2}, Lcom/inmobi/media/ba;->a(I)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->setWidth(I)V

    .line 13
    iget-object p2, v0, Lcom/inmobi/media/qi;->u:Lcom/inmobi/media/jj0;

    .line 14
    iget p2, p2, Lcom/inmobi/media/jj0;->d:I

    .line 15
    invoke-static {p2}, Lcom/inmobi/media/ba;->a(I)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;->setHeight(I)V

    .line 17
    new-instance p2, Lcom/inmobi/media/bj;

    invoke-direct {p2, p1}, Lcom/inmobi/media/bj;-><init>(Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;)V

    invoke-virtual {v0, p2}, Lcom/inmobi/media/qi;->a(Lcom/inmobi/media/bi0;)V

    .line 18
    invoke-virtual {v0}, Lcom/inmobi/media/qi;->a()V

    return-void
.end method
