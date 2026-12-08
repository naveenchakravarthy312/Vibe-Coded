.class public final Lcom/inmobi/media/sd0;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAvailable(Landroid/net/Network;)V
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    sget-object v0, Lcom/inmobi/media/td0;->a:Lcom/inmobi/media/td0;

    .line 2
    invoke-super {p0, p1}, Landroid/net/ConnectivityManager$NetworkCallback;->onAvailable(Landroid/net/Network;)V

    .line 3
    sget-object p1, Lcom/inmobi/media/k80;->g:Lkotlin/Lazy;

    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/lt;

    .line 4
    new-instance v0, Lcom/inmobi/media/b8;

    const/4 v1, 0x4

    const-string v2, "available"

    const/16 v3, 0xa

    invoke-direct {v0, v3, v1, v2}, Lcom/inmobi/media/b8;-><init>(IILjava/lang/String;)V

    .line 5
    invoke-virtual {p1, v0}, Lcom/inmobi/media/lt;->b(Lcom/inmobi/media/b8;)V

    return-void
.end method

.method public final onLinkPropertiesChanged(Landroid/net/Network;Landroid/net/LinkProperties;)V
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-super {p0, p1, p2}, Landroid/net/ConnectivityManager$NetworkCallback;->onLinkPropertiesChanged(Landroid/net/Network;Landroid/net/LinkProperties;)V

    .line 6
    :try_start_0
    invoke-static {}, Lcom/inmobi/media/ck;->c()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 9
    :cond_0
    sget-object v0, Lcom/inmobi/media/td0;->a:Lcom/inmobi/media/td0;

    invoke-static {p1, p2}, Lcom/inmobi/media/td0;->a(Landroid/net/Network;Landroid/net/LinkProperties;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 10
    sget-object p1, Lcom/inmobi/media/k80;->g:Lkotlin/Lazy;

    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/lt;

    .line 11
    new-instance p2, Lcom/inmobi/media/b8;

    const/4 v0, 0x6

    const/4 v1, 0x0

    const/16 v2, 0xc

    invoke-direct {p2, v2, v0, v1}, Lcom/inmobi/media/b8;-><init>(IILjava/lang/String;)V

    .line 12
    invoke-virtual {p1, p2}, Lcom/inmobi/media/lt;->b(Lcom/inmobi/media/b8;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    :goto_0
    return-void

    .line 17
    :catch_0
    sget-object p1, Lcom/inmobi/media/td0;->a:Lcom/inmobi/media/td0;

    return-void
.end method

.method public final onLost(Landroid/net/Network;)V
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    sget-object v0, Lcom/inmobi/media/td0;->a:Lcom/inmobi/media/td0;

    .line 2
    invoke-super {p0, p1}, Landroid/net/ConnectivityManager$NetworkCallback;->onLost(Landroid/net/Network;)V

    .line 3
    sget-object p1, Lcom/inmobi/media/k80;->g:Lkotlin/Lazy;

    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/lt;

    .line 4
    new-instance v0, Lcom/inmobi/media/b8;

    const/4 v1, 0x4

    const-string v2, "lost"

    const/16 v3, 0xa

    invoke-direct {v0, v3, v1, v2}, Lcom/inmobi/media/b8;-><init>(IILjava/lang/String;)V

    .line 5
    invoke-virtual {p1, v0}, Lcom/inmobi/media/lt;->b(Lcom/inmobi/media/b8;)V

    return-void
.end method
