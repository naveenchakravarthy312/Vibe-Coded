.class public final Lcom/inmobi/media/oi;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/ua0;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/qi;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/qi;)V
    .locals 0

    iput-object p1, p0, Lcom/inmobi/media/oi;->a:Lcom/inmobi/media/qi;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/oi;->a:Lcom/inmobi/media/qi;

    invoke-virtual {v0}, Lcom/inmobi/media/qi;->c()V

    return-void
.end method

.method public final b()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/oi;->a:Lcom/inmobi/media/qi;

    .line 2
    iget-object v1, v0, Lcom/inmobi/media/qi;->o:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/qi;->z:Lcom/inmobi/media/rj;

    .line 4
    iget-boolean v1, v0, Lcom/inmobi/media/rj;->g:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 5
    :cond_0
    iget-object v1, v0, Lcom/inmobi/media/rj;->e:Landroid/view/Surface;

    if-eqz v1, :cond_1

    const/4 v2, 0x1

    .line 6
    iput-boolean v2, v0, Lcom/inmobi/media/rj;->g:Z

    .line 7
    iget-object v0, v0, Lcom/inmobi/media/rj;->b:Landroidx/media3/common/Player;

    invoke-interface {v0, v1}, Landroidx/media3/common/Player;->setVideoSurface(Landroid/view/Surface;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final c()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/oi;->a:Lcom/inmobi/media/qi;

    invoke-virtual {v0}, Lcom/inmobi/media/qi;->d()V

    return-void
.end method
