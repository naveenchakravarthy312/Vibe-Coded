.class public final Lcom/inmobi/media/q60;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/tp;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/b70;

.field public final synthetic b:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/b70;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/inmobi/media/q60;->a:Lcom/inmobi/media/b70;

    iput-object p2, p0, Lcom/inmobi/media/q60;->b:Landroid/content/Context;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/q60;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getListener()Lcom/inmobi/media/d70;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/d70;->a()V

    return-void
.end method

.method public final a(Landroid/content/Intent;)V
    .locals 3

    .line 3
    iget-object v0, p0, Lcom/inmobi/media/q60;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getCreativeId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "creativeId"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 4
    iget-object v0, p0, Lcom/inmobi/media/q60;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getImpressionId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "impressionId"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 5
    iget-object v0, p0, Lcom/inmobi/media/q60;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getPlacementId()J

    move-result-wide v0

    const-string v2, "placementId"

    invoke-virtual {p1, v2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 6
    iget-object v0, p0, Lcom/inmobi/media/q60;->a:Lcom/inmobi/media/b70;

    .line 7
    iget-boolean v0, v0, Lcom/inmobi/media/b70;->Z0:Z

    .line 8
    const-string v1, "isImmersive"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 10
    sget-object v0, Lcom/inmobi/ads/rendering/InMobiAdActivity;->t:Landroid/util/SparseArray;

    iget-object v0, p0, Lcom/inmobi/media/q60;->a:Lcom/inmobi/media/b70;

    .line 11
    sput-object v0, Lcom/inmobi/ads/rendering/InMobiAdActivity;->u:Lcom/inmobi/media/b70;

    .line 12
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getPlacementType()B

    move-result v0

    if-nez v0, :cond_1

    .line 13
    sget-object v0, Lcom/inmobi/media/k80;->a:Lkotlin/text/Regex;

    iget-object v0, p0, Lcom/inmobi/media/q60;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getBannerHolderActivity()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/q60;->b:Landroid/content/Context;

    :goto_0
    invoke-static {v0, p1}, Lcom/inmobi/media/k80;->a(Landroid/content/Context;Landroid/content/Intent;)V

    return-void

    .line 15
    :cond_1
    const-string v0, "supportBrowserLoader"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 16
    sget-object v0, Lcom/inmobi/media/k80;->a:Lkotlin/text/Regex;

    iget-object v0, p0, Lcom/inmobi/media/q60;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getContainerContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/inmobi/media/k80;->a(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/q60;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0, p1, p2, p3}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/util/Map;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    iget-object v0, p0, Lcom/inmobi/media/q60;->a:Lcom/inmobi/media/b70;

    .line 18
    iget-boolean v1, v0, Lcom/inmobi/media/b70;->e:Z

    if-nez v1, :cond_0

    .line 19
    invoke-virtual {v0, p1, p2}, Lcom/inmobi/media/b70;->b(Ljava/lang/String;Ljava/util/Map;)V

    :cond_0
    return-void
.end method

.method public final b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/q60;->a:Lcom/inmobi/media/b70;

    .line 2
    invoke-virtual {v0, p1, p2, p3}, Lcom/inmobi/media/b70;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
