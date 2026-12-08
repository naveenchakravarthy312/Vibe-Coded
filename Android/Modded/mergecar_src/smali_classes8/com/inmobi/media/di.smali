.class public final Lcom/inmobi/media/di;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# instance fields
.field public final synthetic a:Landroid/view/View;

.field public final synthetic b:Lcom/inmobi/media/qi;


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/inmobi/media/qi;)V
    .locals 0

    iput-object p1, p0, Lcom/inmobi/media/di;->a:Landroid/view/View;

    iput-object p2, p0, Lcom/inmobi/media/di;->b:Lcom/inmobi/media/qi;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onViewAttachedToWindow(Landroid/view/View;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/di;->a:Landroid/view/View;

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 314
    iget-object p1, p0, Lcom/inmobi/media/di;->b:Lcom/inmobi/media/qi;

    .line 315
    iget-object p1, p1, Lcom/inmobi/media/qi;->b:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    .line 316
    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "HtmlMediaPlayer"

    const-string v1, "inflate: MediaPlayerLayout is attached to window"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 317
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/di;->b:Lcom/inmobi/media/qi;

    sget-object v0, Lcom/inmobi/media/tj;->a:Lcom/inmobi/media/tj;

    .line 318
    invoke-virtual {p1, v0}, Lcom/inmobi/media/qi;->a(Lcom/inmobi/media/bi0;)V

    return-void
.end method

.method public final onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method
