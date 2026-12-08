.class public final Lcom/inmobi/media/a0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/d0;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/d0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/a0;->a:Lcom/inmobi/media/d0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 1
    check-cast p1, Ljava/lang/Throwable;

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/a0;->a:Lcom/inmobi/media/d0;

    .line 3
    iget-object p1, p1, Lcom/inmobi/media/d0;->d:Lcom/inmobi/media/am;

    const-string v0, "AdChoiceViewManager"

    if-eqz p1, :cond_0

    .line 4
    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "invokeOnCancellation Called"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/a0;->a:Lcom/inmobi/media/d0;

    .line 6
    iget-object v1, p1, Lcom/inmobi/media/d0;->d:Lcom/inmobi/media/am;

    if-eqz v1, :cond_1

    .line 7
    check-cast v1, Lcom/inmobi/media/bm;

    const-string v2, "destroy called"

    invoke-virtual {v1, v0, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    :cond_1
    sget-object v0, Lcom/inmobi/media/k00;->a:Lcom/squareup/picasso/Picasso;

    iget-object v0, p1, Lcom/inmobi/media/d0;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/inmobi/media/k00;->b(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object v0

    iget-object p1, p1, Lcom/inmobi/media/d0;->e:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/squareup/picasso/Picasso;->cancelTag(Ljava/lang/Object;)V

    .line 9
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
