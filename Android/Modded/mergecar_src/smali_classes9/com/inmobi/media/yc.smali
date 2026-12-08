.class public final Lcom/inmobi/media/yc;
.super Landroidx/browser/customtabs/CustomTabsServiceConnection;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final synthetic a:Lcom/inmobi/media/ad;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/ad;)V
    .locals 0

    iput-object p1, p0, Lcom/inmobi/media/yc;->a:Lcom/inmobi/media/ad;

    .line 1
    invoke-direct {p0}, Landroidx/browser/customtabs/CustomTabsServiceConnection;-><init>()V

    return-void
.end method


# virtual methods
.method public final onBindingDied(Landroid/content/ComponentName;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/yc;->a:Lcom/inmobi/media/ad;

    const/4 v0, 0x0

    .line 2
    iput-object v0, p1, Lcom/inmobi/media/ad;->a:Landroidx/browser/customtabs/CustomTabsClient;

    .line 3
    iget-object p1, p1, Lcom/inmobi/media/ad;->c:Lcom/inmobi/media/m8;

    if-eqz p1, :cond_0

    .line 4
    iget-boolean v0, p1, Lcom/inmobi/media/m8;->m:Z

    if-eqz v0, :cond_0

    .line 5
    invoke-virtual {p1}, Lcom/inmobi/media/m8;->b()V

    :cond_0
    return-void
.end method

.method public final onCustomTabsServiceConnected(Landroid/content/ComponentName;Landroidx/browser/customtabs/CustomTabsClient;)V
    .locals 5

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/yc;->a:Lcom/inmobi/media/ad;

    .line 2
    iput-object p2, p1, Lcom/inmobi/media/ad;->a:Landroidx/browser/customtabs/CustomTabsClient;

    .line 3
    iget-object p1, p1, Lcom/inmobi/media/ad;->c:Lcom/inmobi/media/m8;

    if-eqz p1, :cond_9

    .line 4
    iget-boolean p2, p1, Lcom/inmobi/media/m8;->n:Z

    if-nez p2, :cond_9

    iget-boolean p2, p1, Lcom/inmobi/media/m8;->m:Z

    if-eqz p2, :cond_0

    goto/16 :goto_4

    :cond_0
    const/4 p2, 0x0

    .line 9
    :try_start_0
    iget-object v0, p1, Lcom/inmobi/media/m8;->e:Lcom/inmobi/media/ad;

    .line 10
    iget-object v1, v0, Lcom/inmobi/media/ad;->d:Landroidx/browser/customtabs/CustomTabsSession;

    if-nez v1, :cond_2

    .line 11
    iget-object v1, v0, Lcom/inmobi/media/ad;->a:Landroidx/browser/customtabs/CustomTabsClient;

    if-eqz v1, :cond_1

    new-instance v2, Lcom/inmobi/media/zc;

    invoke-direct {v2, v0}, Lcom/inmobi/media/zc;-><init>(Lcom/inmobi/media/ad;)V

    invoke-virtual {v1, v2}, Landroidx/browser/customtabs/CustomTabsClient;->newSession(Landroidx/browser/customtabs/CustomTabsCallback;)Landroidx/browser/customtabs/CustomTabsSession;

    move-result-object v1

    goto :goto_0

    :cond_1
    move-object v1, p2

    .line 31
    :goto_0
    iput-object v1, v0, Lcom/inmobi/media/ad;->d:Landroidx/browser/customtabs/CustomTabsSession;

    :cond_2
    if-eqz v1, :cond_3

    .line 32
    sget-object v0, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    invoke-virtual {v1, v0}, Landroidx/browser/customtabs/CustomTabsSession;->isEngagementSignalsApiAvailable(Landroid/os/Bundle;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 36
    invoke-virtual {p1}, Lcom/inmobi/media/m8;->a()Lcom/inmobi/media/f80;

    move-result-object v2

    .line 37
    invoke-virtual {v1, v2, v0}, Landroidx/browser/customtabs/CustomTabsSession;->setEngagementSignalsCallback(Landroidx/browser/customtabs/EngagementSignalsCallback;Landroid/os/Bundle;)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catch_0
    :catchall_0
    :cond_3
    const/4 v0, 0x1

    .line 50
    :try_start_1
    iget-object v1, p1, Lcom/inmobi/media/m8;->a:Ljava/lang/String;

    .line 301
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 302
    invoke-virtual {p1, v1}, Lcom/inmobi/media/m8;->a(Landroid/net/Uri;)V

    .line 303
    iput-boolean v0, p1, Lcom/inmobi/media/m8;->m:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_4

    .line 307
    :catchall_1
    :try_start_2
    invoke-virtual {p1}, Lcom/inmobi/media/m8;->c()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p1, Lcom/inmobi/media/m8;->a:Ljava/lang/String;

    iget-object v3, p1, Lcom/inmobi/media/m8;->l:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v3, Lcom/inmobi/media/f50;

    iget-object v4, p1, Lcom/inmobi/media/m8;->d:Ljava/lang/String;

    invoke-static {v1, v2, v3, v4}, Lcom/inmobi/media/t9;->a(Landroid/content/Context;Ljava/lang/String;Lcom/inmobi/media/f50;Ljava/lang/String;)I

    move-result v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    const/16 v1, 0x9

    .line 313
    :goto_1
    iget-object v2, p1, Lcom/inmobi/media/m8;->c:Lcom/inmobi/media/gq;

    if-eqz v2, :cond_4

    .line 314
    const-string v3, "EX_NATIVE"

    iput-object v3, v2, Lcom/inmobi/media/gq;->f:Ljava/lang/String;

    :cond_4
    if-eqz v1, :cond_6

    if-ne v1, v0, :cond_5

    goto :goto_2

    :cond_5
    const/4 v0, 0x0

    .line 315
    :cond_6
    :goto_2
    iget-object v2, p1, Lcom/inmobi/media/m8;->k:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_7

    .line 316
    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/inmobi/media/m60;

    if-eqz p2, :cond_8

    sget-object v0, Lcom/inmobi/media/up;->g:Lcom/inmobi/media/up;

    iget-object v2, p1, Lcom/inmobi/media/m8;->c:Lcom/inmobi/media/gq;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 317
    iget-object p2, p2, Lcom/inmobi/media/m60;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p2}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object p2

    invoke-virtual {p2, v0, v2, v1}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    goto :goto_3

    .line 318
    :cond_7
    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/m60;

    if-eqz v0, :cond_8

    sget-object v1, Lcom/inmobi/media/up;->f:Lcom/inmobi/media/up;

    iget-object v2, p1, Lcom/inmobi/media/m8;->c:Lcom/inmobi/media/gq;

    .line 319
    iget-object v0, v0, Lcom/inmobi/media/m60;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v0

    invoke-virtual {v0, v1, v2, p2}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 320
    :cond_8
    :goto_3
    invoke-virtual {p1}, Lcom/inmobi/media/m8;->b()V

    :cond_9
    :goto_4
    return-void
.end method

.method public final onNullBinding(Landroid/content/ComponentName;)V
    .locals 4

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/yc;->a:Lcom/inmobi/media/ad;

    const/4 v0, 0x0

    .line 2
    iput-object v0, p1, Lcom/inmobi/media/ad;->a:Landroidx/browser/customtabs/CustomTabsClient;

    .line 3
    iget-object p1, p1, Lcom/inmobi/media/ad;->c:Lcom/inmobi/media/m8;

    if-eqz p1, :cond_2

    .line 4
    iget-object v0, p1, Lcom/inmobi/media/m8;->c:Lcom/inmobi/media/gq;

    if-eqz v0, :cond_0

    .line 5
    const-string v1, "IN_NATIVE"

    iput-object v1, v0, Lcom/inmobi/media/gq;->f:Ljava/lang/String;

    .line 6
    :cond_0
    iget-object v0, p1, Lcom/inmobi/media/m8;->k:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/m60;

    if-eqz v0, :cond_1

    .line 7
    sget-object v1, Lcom/inmobi/media/up;->g:Lcom/inmobi/media/up;

    .line 8
    iget-object v2, p1, Lcom/inmobi/media/m8;->c:Lcom/inmobi/media/gq;

    const/16 v3, 0x1f49

    .line 9
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 10
    iget-object v0, v0, Lcom/inmobi/media/m60;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v0

    invoke-virtual {v0, v1, v2, v3}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 11
    :cond_1
    invoke-virtual {p1}, Lcom/inmobi/media/m8;->b()V

    :cond_2
    return-void
.end method

.method public final onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/yc;->a:Lcom/inmobi/media/ad;

    const/4 v0, 0x0

    .line 2
    iput-object v0, p1, Lcom/inmobi/media/ad;->a:Landroidx/browser/customtabs/CustomTabsClient;

    .line 3
    iget-object p1, p1, Lcom/inmobi/media/ad;->c:Lcom/inmobi/media/m8;

    if-eqz p1, :cond_0

    .line 4
    iget-boolean v0, p1, Lcom/inmobi/media/m8;->m:Z

    if-eqz v0, :cond_0

    .line 5
    invoke-virtual {p1}, Lcom/inmobi/media/m8;->b()V

    :cond_0
    return-void
.end method
