.class public final Lcom/inmobi/media/zc;
.super Landroidx/browser/customtabs/CustomTabsCallback;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final synthetic a:Lcom/inmobi/media/ad;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/ad;)V
    .locals 0

    iput-object p1, p0, Lcom/inmobi/media/zc;->a:Lcom/inmobi/media/ad;

    .line 1
    invoke-direct {p0}, Landroidx/browser/customtabs/CustomTabsCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onActivityLayout(IIIIILandroid/os/Bundle;)V
    .locals 6

    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-super/range {p0 .. p6}, Landroidx/browser/customtabs/CustomTabsCallback;->onActivityLayout(IIIIILandroid/os/Bundle;)V

    move v1, p1

    move-object p1, p0

    .line 2
    new-instance p6, Ljava/lang/StringBuilder;

    const-string v0, "onActivityLayout "

    invoke-direct {p6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p6

    const-string v0, " "

    invoke-virtual {p6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 3
    iget-object p6, p1, Lcom/inmobi/media/zc;->a:Lcom/inmobi/media/ad;

    .line 4
    iget-object v0, p6, Lcom/inmobi/media/ad;->c:Lcom/inmobi/media/m8;

    if-eqz v0, :cond_0

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    .line 5
    invoke-virtual/range {v0 .. v5}, Lcom/inmobi/media/m8;->a(IIIII)V

    :cond_0
    return-void
.end method

.method public final onNavigationEvent(ILandroid/os/Bundle;)V
    .locals 10

    .line 1
    invoke-super {p0, p1, p2}, Landroidx/browser/customtabs/CustomTabsCallback;->onNavigationEvent(ILandroid/os/Bundle;)V

    .line 2
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "onNavigationEvent "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 3
    iget-object p2, p0, Lcom/inmobi/media/zc;->a:Lcom/inmobi/media/ad;

    .line 4
    iget-object p2, p2, Lcom/inmobi/media/ad;->c:Lcom/inmobi/media/m8;

    if-eqz p2, :cond_14

    .line 5
    iget-object v0, p2, Lcom/inmobi/media/m8;->i:Lcom/inmobi/media/bd;

    const/4 v1, 0x6

    const/4 v2, 0x4

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq p1, v3, :cond_9

    const/4 v5, 0x2

    const-string v6, "onCCTPageLoadedSuccessfully"

    if-eq p1, v5, :cond_6

    const/4 v5, 0x3

    if-eq p1, v5, :cond_5

    if-eq p1, v1, :cond_0

    goto/16 :goto_1

    .line 6
    :cond_0
    iget-object v5, v0, Lcom/inmobi/media/bd;->c:Ljava/lang/Boolean;

    if-nez v5, :cond_a

    .line 7
    iget v5, v0, Lcom/inmobi/media/bd;->d:I

    if-ne v5, v2, :cond_1

    .line 8
    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v5, v0, Lcom/inmobi/media/bd;->c:Ljava/lang/Boolean;

    goto :goto_0

    .line 10
    :cond_1
    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v5, v0, Lcom/inmobi/media/bd;->c:Ljava/lang/Boolean;

    .line 13
    :goto_0
    iget-object v5, v0, Lcom/inmobi/media/bd;->c:Ljava/lang/Boolean;

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    .line 21
    iget-object v7, v0, Lcom/inmobi/media/bd;->e:Ljava/lang/ref/WeakReference;

    if-eqz v5, :cond_4

    .line 22
    invoke-virtual {v7}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/inmobi/media/m60;

    if-eqz v5, :cond_2

    .line 23
    sget-object v7, Lcom/inmobi/media/up;->i:Lcom/inmobi/media/up;

    .line 24
    iget-object v8, v0, Lcom/inmobi/media/bd;->a:Lcom/inmobi/media/gq;

    const/16 v9, 0x1f43

    .line 25
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 26
    iget-object v5, v5, Lcom/inmobi/media/m60;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v5}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v5

    invoke-virtual {v5, v7, v8, v9}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 27
    :cond_2
    iget-object v5, v0, Lcom/inmobi/media/bd;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {v5}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/inmobi/media/m60;

    if-eqz v5, :cond_a

    .line 28
    iget-object v7, v5, Lcom/inmobi/media/m60;->a:Lcom/inmobi/media/b70;

    .line 29
    iget-object v7, v7, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v7, :cond_3

    .line 30
    sget-object v8, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    .line 31
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v7, Lcom/inmobi/media/bm;

    invoke-virtual {v7, v8, v6}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    :cond_3
    iget-object v5, v5, Lcom/inmobi/media/m60;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v5}, Lcom/inmobi/media/b70;->F()V

    goto/16 :goto_1

    .line 33
    :cond_4
    invoke-virtual {v7}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/inmobi/media/m60;

    if-eqz v5, :cond_a

    .line 34
    sget-object v6, Lcom/inmobi/media/up;->j:Lcom/inmobi/media/up;

    .line 35
    iget-object v7, v0, Lcom/inmobi/media/bd;->a:Lcom/inmobi/media/gq;

    const/16 v8, 0x1f45

    .line 36
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 37
    iget-object v5, v5, Lcom/inmobi/media/m60;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v5}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v5

    invoke-virtual {v5, v6, v7, v8}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    goto/16 :goto_1

    .line 38
    :cond_5
    iget-object v5, v0, Lcom/inmobi/media/bd;->c:Ljava/lang/Boolean;

    if-nez v5, :cond_a

    .line 39
    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v5, v0, Lcom/inmobi/media/bd;->c:Ljava/lang/Boolean;

    .line 40
    iget-object v5, v0, Lcom/inmobi/media/bd;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {v5}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/inmobi/media/m60;

    if-eqz v5, :cond_a

    .line 41
    sget-object v6, Lcom/inmobi/media/up;->j:Lcom/inmobi/media/up;

    .line 42
    iget-object v7, v0, Lcom/inmobi/media/bd;->a:Lcom/inmobi/media/gq;

    const/16 v8, 0x1f44

    .line 43
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 44
    iget-object v5, v5, Lcom/inmobi/media/m60;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v5}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v5

    invoke-virtual {v5, v6, v7, v8}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    goto :goto_1

    .line 45
    :cond_6
    iget-object v5, v0, Lcom/inmobi/media/bd;->c:Ljava/lang/Boolean;

    if-nez v5, :cond_a

    .line 46
    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v5, v0, Lcom/inmobi/media/bd;->c:Ljava/lang/Boolean;

    .line 47
    iget-object v5, v0, Lcom/inmobi/media/bd;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {v5}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/inmobi/media/m60;

    if-eqz v5, :cond_7

    .line 48
    sget-object v7, Lcom/inmobi/media/up;->i:Lcom/inmobi/media/up;

    .line 49
    iget-object v8, v0, Lcom/inmobi/media/bd;->a:Lcom/inmobi/media/gq;

    .line 50
    iget-object v5, v5, Lcom/inmobi/media/m60;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v5}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v5

    invoke-virtual {v5, v7, v8, v4}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 51
    :cond_7
    iget-object v5, v0, Lcom/inmobi/media/bd;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {v5}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/inmobi/media/m60;

    if-eqz v5, :cond_a

    .line 52
    iget-object v7, v5, Lcom/inmobi/media/m60;->a:Lcom/inmobi/media/b70;

    .line 53
    iget-object v7, v7, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v7, :cond_8

    .line 54
    sget-object v8, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    .line 55
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v7, Lcom/inmobi/media/bm;

    invoke-virtual {v7, v8, v6}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    :cond_8
    iget-object v5, v5, Lcom/inmobi/media/m60;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v5}, Lcom/inmobi/media/b70;->F()V

    goto :goto_1

    .line 57
    :cond_9
    iget-boolean v5, v0, Lcom/inmobi/media/bd;->b:Z

    if-nez v5, :cond_a

    .line 58
    iput-boolean v3, v0, Lcom/inmobi/media/bd;->b:Z

    .line 59
    iget-object v5, v0, Lcom/inmobi/media/bd;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {v5}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/inmobi/media/m60;

    if-eqz v5, :cond_a

    .line 60
    sget-object v6, Lcom/inmobi/media/up;->h:Lcom/inmobi/media/up;

    .line 61
    iget-object v7, v0, Lcom/inmobi/media/bd;->a:Lcom/inmobi/media/gq;

    .line 62
    iget-object v5, v5, Lcom/inmobi/media/m60;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v5}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v5

    invoke-virtual {v5, v6, v7, v4}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 63
    :cond_a
    :goto_1
    iput p1, v0, Lcom/inmobi/media/bd;->d:I

    const-string v0, "event"

    const-string v5, "IN_NATIVE_BROWSER"

    const-string v6, "browser"

    if-eq p1, v3, :cond_13

    if-eq p1, v2, :cond_12

    const/4 v2, 0x5

    if-eq p1, v2, :cond_f

    if-eq p1, v1, :cond_b

    goto/16 :goto_2

    .line 64
    :cond_b
    iget-object p1, p2, Lcom/inmobi/media/m8;->k:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/m60;

    if-eqz p1, :cond_c

    sget-object v1, Lcom/inmobi/media/b70;->i1:Lcom/inmobi/media/h60;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 65
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 66
    invoke-virtual {v1, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 67
    const-string v2, "onHidden"

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 68
    invoke-virtual {p1, v1}, Lcom/inmobi/media/m60;->a(Lorg/json/JSONObject;)V

    .line 69
    :cond_c
    iget-object p1, p2, Lcom/inmobi/media/m8;->k:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/m60;

    if-eqz p1, :cond_e

    .line 70
    iget-object v0, p1, Lcom/inmobi/media/m60;->a:Lcom/inmobi/media/b70;

    .line 71
    iget-object v0, v0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_d

    .line 72
    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    .line 73
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "onCCTScreenDismissed"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    :cond_d
    iget-object p1, p1, Lcom/inmobi/media/m60;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p1}, Lcom/inmobi/media/b70;->X()V

    .line 75
    :cond_e
    invoke-virtual {p2}, Lcom/inmobi/media/m8;->b()V

    return-void

    .line 76
    :cond_f
    iget-object p1, p2, Lcom/inmobi/media/m8;->k:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/m60;

    if-eqz p1, :cond_10

    sget-object v1, Lcom/inmobi/media/b70;->i1:Lcom/inmobi/media/h60;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 77
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 78
    invoke-virtual {v1, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 79
    const-string v2, "onVisible"

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 80
    invoke-virtual {p1, v1}, Lcom/inmobi/media/m60;->a(Lorg/json/JSONObject;)V

    .line 81
    :cond_10
    iget-object p1, p2, Lcom/inmobi/media/m8;->k:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/m60;

    if-eqz p1, :cond_14

    .line 82
    iget-object p2, p1, Lcom/inmobi/media/m60;->a:Lcom/inmobi/media/b70;

    .line 83
    iget-object p2, p2, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p2, :cond_11

    .line 84
    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    .line 85
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p2, Lcom/inmobi/media/bm;

    const-string v1, "onCCTScreenDisplayed"

    invoke-virtual {p2, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    :cond_11
    iget-object p2, p1, Lcom/inmobi/media/m60;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p2}, Lcom/inmobi/media/b70;->getListener()Lcom/inmobi/media/d70;

    move-result-object p2

    iget-object v0, p1, Lcom/inmobi/media/m60;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p2, v0}, Lcom/inmobi/media/d70;->f(Lcom/inmobi/media/b70;)V

    .line 87
    iget-object p1, p1, Lcom/inmobi/media/m60;->a:Lcom/inmobi/media/b70;

    .line 88
    invoke-virtual {p1, v4, v4, v4}, Lcom/inmobi/media/b70;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 89
    :cond_12
    iget-object p1, p2, Lcom/inmobi/media/m8;->k:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/m60;

    if-eqz p1, :cond_14

    sget-object p2, Lcom/inmobi/media/b70;->i1:Lcom/inmobi/media/h60;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 90
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 91
    invoke-virtual {p2, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 92
    const-string v1, "onNavigatingAway"

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 93
    invoke-virtual {p1, p2}, Lcom/inmobi/media/m60;->a(Lorg/json/JSONObject;)V

    return-void

    .line 94
    :cond_13
    iget-object p1, p2, Lcom/inmobi/media/m8;->k:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/m60;

    if-eqz p1, :cond_14

    sget-object p2, Lcom/inmobi/media/b70;->i1:Lcom/inmobi/media/h60;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 95
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 96
    invoke-virtual {p2, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 97
    const-string v1, "onPageStart"

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 98
    invoke-virtual {p1, p2}, Lcom/inmobi/media/m60;->a(Lorg/json/JSONObject;)V

    :cond_14
    :goto_2
    return-void
.end method
