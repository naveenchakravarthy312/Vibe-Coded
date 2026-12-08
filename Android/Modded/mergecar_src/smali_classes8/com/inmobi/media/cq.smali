.class public final Lcom/inmobi/media/cq;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final synthetic j:I


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lcom/inmobi/media/dq;

.field public final c:Lcom/inmobi/media/m60;

.field public final d:Lcom/inmobi/media/tp;

.field public final e:Lcom/inmobi/media/f50;

.field public final f:Lcom/inmobi/media/hq;

.field public final g:Lcom/inmobi/media/am;

.field public final h:Ljava/lang/ref/WeakReference;

.field public i:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/inmobi/media/dq;Lcom/inmobi/media/m60;Lcom/inmobi/media/tp;Lcom/inmobi/media/f50;Lcom/inmobi/media/hq;Lcom/inmobi/media/am;Ljava/lang/ref/WeakReference;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Lcom/inmobi/media/cq;->a:Landroid/content/Context;

    .line 4
    iput-object p2, p0, Lcom/inmobi/media/cq;->b:Lcom/inmobi/media/dq;

    .line 5
    iput-object p3, p0, Lcom/inmobi/media/cq;->c:Lcom/inmobi/media/m60;

    .line 6
    iput-object p4, p0, Lcom/inmobi/media/cq;->d:Lcom/inmobi/media/tp;

    .line 7
    iput-object p5, p0, Lcom/inmobi/media/cq;->e:Lcom/inmobi/media/f50;

    .line 8
    iput-object p6, p0, Lcom/inmobi/media/cq;->f:Lcom/inmobi/media/hq;

    .line 9
    iput-object p7, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    .line 10
    iput-object p8, p0, Lcom/inmobi/media/cq;->h:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lcom/inmobi/media/dq;Lcom/inmobi/media/vu;Lcom/inmobi/media/f50;Lcom/inmobi/media/hq;Lcom/inmobi/media/am;I)V
    .locals 9

    and-int/lit8 v0, p7, 0x8

    if-eqz v0, :cond_0

    const/4 p3, 0x0

    :cond_0
    move-object v4, p3

    const/4 v3, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    .line 1
    invoke-direct/range {v0 .. v8}, Lcom/inmobi/media/cq;-><init>(Landroid/content/Context;Lcom/inmobi/media/dq;Lcom/inmobi/media/m60;Lcom/inmobi/media/tp;Lcom/inmobi/media/f50;Lcom/inmobi/media/hq;Lcom/inmobi/media/am;Ljava/lang/ref/WeakReference;)V

    return-void
.end method

.method public static synthetic a(Lcom/inmobi/media/cq;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;I)Lcom/inmobi/media/bq;
    .locals 6

    and-int/lit8 v0, p5, 0x8

    if-eqz v0, :cond_0

    const/4 p4, 0x0

    :cond_0
    move-object v4, p4

    and-int/lit8 p4, p5, 0x10

    if-eqz p4, :cond_1

    const/4 p4, 0x0

    goto :goto_0

    :cond_1
    const/4 p4, 0x1

    :goto_0
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v5, p4

    .line 873
    invoke-virtual/range {v0 .. v5}, Lcom/inmobi/media/cq;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;Z)Lcom/inmobi/media/bq;

    move-result-object p0

    return-object p0
.end method

.method public static final a(Lcom/inmobi/media/cq;Ljava/lang/String;Ljava/util/Map;)Lkotlin/Unit;
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1571
    iget-object p0, p0, Lcom/inmobi/media/cq;->d:Lcom/inmobi/media/tp;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1, p2}, Lcom/inmobi/media/tp;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 1572
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a(Lcom/inmobi/media/cq;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;Ljava/lang/Exception;)V
    .locals 3

    .line 1558
    iget-object v0, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    invoke-virtual {p5}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p5

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error message in processing openExternal: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v1, "cq"

    invoke-virtual {v0, v1, p5}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 1559
    :cond_0
    iget-object p5, p0, Lcom/inmobi/media/cq;->d:Lcom/inmobi/media/tp;

    if-eqz p5, :cond_1

    .line 1560
    :try_start_0
    const-string v0, "UTF-8"

    invoke-static {p2, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1561
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    move-object p2, v0

    .line 1562
    :catch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cannot resolve URI ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ")"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1563
    const-string v0, "openExternal"

    invoke-interface {p5, p1, p2, v0}, Lcom/inmobi/media/tp;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    if-eqz p3, :cond_2

    const/4 p2, 0x0

    .line 1569
    invoke-virtual {p0, p1, p3, p2, p4}, Lcom/inmobi/media/cq;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)V

    :cond_2
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)I
    .locals 8

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p3, :cond_0

    .line 1
    const-string v0, "IN_CUSTOM"

    iput-object v0, p3, Lcom/inmobi/media/gq;->f:Ljava/lang/String;

    .line 2
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, "cq"

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-nez v0, :cond_2

    .line 3
    iget-object p1, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    check-cast p1, Lcom/inmobi/media/bm;

    const-string p2, "processOpenEmbeddedRequest failed due to empty URL"

    invoke-virtual {p1, v1, p2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    :cond_1
    sget-object p1, Lcom/inmobi/media/up;->e:Lcom/inmobi/media/up;

    .line 5
    invoke-virtual {p0, p1, p3, v3}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    return v2

    .line 6
    :cond_2
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    invoke-static {v0}, Lcom/inmobi/media/t9;->a(Landroid/net/Uri;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 8
    new-instance v0, Landroid/content/Intent;

    iget-object v4, p0, Lcom/inmobi/media/cq;->a:Landroid/content/Context;

    const-class v5, Lcom/inmobi/ads/rendering/InMobiInAppBrowserActivity;

    invoke-direct {v0, v4, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 9
    const-string v4, "com.inmobi.ads.rendering.InMobiAdActivity.EXTRA_AD_ACTIVITY_TYPE"

    const/16 v5, 0x64

    invoke-virtual {v0, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 13
    const-string v4, "com.inmobi.ads.rendering.InMobiAdActivity.IN_APP_BROWSER_URL"

    invoke-virtual {v0, v4, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 16
    iget-object v4, p0, Lcom/inmobi/media/cq;->e:Lcom/inmobi/media/f50;

    invoke-interface {v4}, Lcom/inmobi/media/f50;->getViewTouchTimestamp()J

    move-result-wide v4

    .line 17
    const-string v6, "viewTouchTimestamp"

    invoke-virtual {v0, v6, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    if-eqz p3, :cond_3

    .line 23
    invoke-static {p3}, Lcom/inmobi/media/gq;->a(Lcom/inmobi/media/gq;)Lcom/inmobi/media/gq;

    move-result-object v4

    .line 24
    sget-object v5, Lcom/inmobi/media/up;->d:Lcom/inmobi/media/up;

    .line 25
    iput v2, v4, Lcom/inmobi/media/gq;->e:I

    .line 26
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_0

    :cond_3
    move-object v4, v3

    .line 27
    :goto_0
    const-string v5, "lpTelemetryControlInfo"

    invoke-virtual {v0, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    if-eqz p3, :cond_4

    .line 35
    invoke-static {p3}, Lcom/inmobi/media/gq;->a(Lcom/inmobi/media/gq;)Lcom/inmobi/media/gq;

    move-result-object v4

    .line 36
    sget-object v6, Lcom/inmobi/media/up;->d:Lcom/inmobi/media/up;

    .line 37
    iput v2, v4, Lcom/inmobi/media/gq;->e:I

    .line 38
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_1

    :cond_4
    move-object v4, v3

    .line 39
    :goto_1
    invoke-virtual {v0, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 44
    iget-object v2, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz v2, :cond_5

    .line 45
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 46
    sget-object v5, Lcom/inmobi/media/al;->a:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 47
    sget-object v6, Lcom/inmobi/media/al;->a:Ljava/util/HashMap;

    new-instance v7, Ljava/lang/ref/WeakReference;

    invoke-direct {v7, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v6, v5, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    invoke-virtual {v4}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "loggerCacheKey"

    invoke-virtual {v0, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 51
    :cond_5
    :try_start_0
    iget-object v2, p0, Lcom/inmobi/media/cq;->d:Lcom/inmobi/media/tp;

    if-eqz v2, :cond_6

    invoke-interface {v2, v0}, Lcom/inmobi/media/tp;->a(Landroid/content/Intent;)V

    .line 53
    :cond_6
    sget-object v0, Lcom/inmobi/media/up;->f:Lcom/inmobi/media/up;

    .line 54
    invoke-virtual {p0, v0, p3, v3}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 55
    iget-object p3, p0, Lcom/inmobi/media/cq;->d:Lcom/inmobi/media/tp;

    if-eqz p3, :cond_7

    invoke-interface {p3, v3, v3, p1}, Lcom/inmobi/media/tp;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_7
    const/4 p1, 0x1

    return p1

    :catch_0
    move-exception p1

    .line 61
    iget-object p3, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p3, :cond_8

    check-cast p3, Lcom/inmobi/media/bm;

    const-string v0, "processOpenEmbeddedRequest failed to start activity"

    invoke-virtual {p3, v1, v0, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 62
    :cond_8
    sget-object p3, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    .line 63
    invoke-static {p1}, Lcom/inmobi/media/wl;->a(Ljava/lang/Exception;)V

    .line 868
    iget-object p1, p0, Lcom/inmobi/media/cq;->d:Lcom/inmobi/media/tp;

    if-eqz p1, :cond_9

    const-string p3, "Launch failed"

    invoke-interface {p1, v3, p3, p2}, Lcom/inmobi/media/tp;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    const/16 p1, 0x9

    return p1

    .line 872
    :cond_a
    iget-object p2, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p2, :cond_b

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Embedded request unable to handle "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p2, Lcom/inmobi/media/bm;

    invoke-virtual {p2, v1, p1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    const/16 p1, 0xa

    return p1
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 8

    .line 1308
    iget-object v0, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    const-string v1, "cq"

    if-eqz v0, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "inMobiDeepLinkSchemeUrlHandled - url - "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " trackingUrl "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-eqz p2, :cond_c

    .line 1309
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_3

    .line 1314
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/cq;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/inmobi/media/cq;->e:Lcom/inmobi/media/f50;

    iget-object v3, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    invoke-static {p2, v0, v2, v3}, Lcom/inmobi/media/hd;->a(Ljava/lang/String;Landroid/content/Context;Lcom/inmobi/media/f50;Lcom/inmobi/media/am;)Z

    move-result v0

    const-string v2, "InMobiDeepLinkScheme scheme applink/http url handled successfully"

    const/4 v3, 0x0

    const-string v4, "InMobiDeepLinkScheme scheme tracking url handling is invalid "

    const/4 v5, 0x1

    if-eqz v0, :cond_5

    .line 1315
    invoke-static {p3}, Lcom/inmobi/media/ba;->a(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1316
    sget-object p1, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    .line 1317
    invoke-static {p3, v5, p1}, Lcom/inmobi/media/s9;->a(Ljava/lang/String;ZLcom/inmobi/media/am;)V

    goto :goto_0

    .line 1318
    :cond_2
    iget-object p1, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p1, :cond_3

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v1, v4}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 1319
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p1, :cond_4

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    return v3

    .line 1324
    :cond_5
    iget-object v0, p0, Lcom/inmobi/media/cq;->a:Landroid/content/Context;

    .line 1326
    iget-object v6, p0, Lcom/inmobi/media/cq;->e:Lcom/inmobi/media/f50;

    .line 1328
    iget-object v7, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    .line 1329
    invoke-static {v0, p2, v6, p1, v7}, Lcom/inmobi/media/hd;->a(Landroid/content/Context;Ljava/lang/String;Lcom/inmobi/media/f50;Ljava/lang/String;Lcom/inmobi/media/am;)I

    move-result p1

    if-eqz p1, :cond_8

    if-ne p1, v5, :cond_6

    goto :goto_1

    .line 1341
    :cond_6
    iget-object p2, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p2, :cond_7

    check-cast p2, Lcom/inmobi/media/bm;

    const-string p3, "InMobiDeepLinkScheme scheme applink/http url handling failed"

    invoke-virtual {p2, v1, p3}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    return p1

    .line 1342
    :cond_8
    :goto_1
    invoke-static {p3}, Lcom/inmobi/media/ba;->a(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 1343
    sget-object p1, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    .line 1344
    invoke-static {p3, v5, p1}, Lcom/inmobi/media/s9;->a(Ljava/lang/String;ZLcom/inmobi/media/am;)V

    goto :goto_2

    .line 1345
    :cond_9
    iget-object p1, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p1, :cond_a

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v1, v4}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 1346
    :cond_a
    :goto_2
    iget-object p1, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p1, :cond_b

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    return v3

    .line 1347
    :cond_c
    :goto_3
    iget-object p1, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p1, :cond_d

    check-cast p1, Lcom/inmobi/media/bm;

    const-string p2, "InMobiDeepLinkScheme url is Empty or null"

    invoke-virtual {p1, v1, p2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    const/4 p1, 0x2

    return p1
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;Lcom/inmobi/media/i8;)I
    .locals 8

    const/4 v0, 0x1

    const/4 v1, 0x2

    if-eqz p3, :cond_f

    .line 1170
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_2

    .line 1179
    :cond_0
    invoke-static {p3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 1180
    invoke-virtual {v2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x4

    if-eqz v3, :cond_e

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_1

    goto/16 :goto_1

    .line 1191
    :cond_1
    invoke-virtual {v2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    const-string v5, "inmobinativebrowser"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1192
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/inmobi/media/cq;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)Lcom/inmobi/media/bq;

    return v1

    .line 1201
    :cond_2
    invoke-virtual {v2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    const-string v5, "inmobideeplink"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 1203
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/inmobi/media/cq;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)Lcom/inmobi/media/bq;

    move-result-object p1

    .line 1204
    iget p1, p1, Lcom/inmobi/media/bq;->a:I

    if-ne p1, v0, :cond_3

    return v1

    :cond_3
    return v4

    .line 1205
    :cond_4
    iget-object v3, p0, Lcom/inmobi/media/cq;->a:Landroid/content/Context;

    .line 1207
    iget-object v5, p0, Lcom/inmobi/media/cq;->e:Lcom/inmobi/media/f50;

    .line 1209
    iget-object v6, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    .line 1210
    invoke-static {v3, p3, v5, p1, v6}, Lcom/inmobi/media/v5;->a(Landroid/content/Context;Ljava/lang/String;Lcom/inmobi/media/f50;Ljava/lang/String;Lcom/inmobi/media/am;)Z

    move-result v3

    .line 1217
    iget-object v5, p0, Lcom/inmobi/media/cq;->a:Landroid/content/Context;

    iget-object v6, p0, Lcom/inmobi/media/cq;->e:Lcom/inmobi/media/f50;

    iget-object v7, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    invoke-static {p3, v5, v6, v7}, Lcom/inmobi/media/hd;->a(Ljava/lang/String;Landroid/content/Context;Lcom/inmobi/media/f50;Lcom/inmobi/media/am;)Z

    move-result v5

    or-int/2addr v3, v5

    const-string v5, "EX_NATIVE"

    const/4 v6, 0x0

    if-eqz v3, :cond_6

    .line 1218
    invoke-virtual {p0, p1, p2, p3}, Lcom/inmobi/media/cq;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p4, :cond_5

    .line 1219
    iput-object v5, p4, Lcom/inmobi/media/gq;->f:Ljava/lang/String;

    .line 1220
    :cond_5
    sget-object p1, Lcom/inmobi/media/up;->f:Lcom/inmobi/media/up;

    .line 1221
    invoke-virtual {p0, p1, p4, v6}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    return v1

    .line 1222
    :cond_6
    invoke-static {v2}, Lcom/inmobi/media/t9;->a(Landroid/net/Uri;)Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-virtual {p0, p1, p3, p4, p5}, Lcom/inmobi/media/cq;->a(Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;Lcom/inmobi/media/i8;)Z

    move-result p5

    if-eqz p5, :cond_7

    const/4 p1, 0x5

    return p1

    .line 1231
    :cond_7
    invoke-static {v2}, Lcom/inmobi/media/t9;->a(Landroid/net/Uri;)Z

    move-result p5

    if-eqz p5, :cond_8

    const/4 p1, 0x3

    return p1

    .line 1237
    :cond_8
    iget-object p5, p0, Lcom/inmobi/media/cq;->a:Landroid/content/Context;

    .line 1239
    iget-object v2, p0, Lcom/inmobi/media/cq;->e:Lcom/inmobi/media/f50;

    .line 1241
    iget-object v3, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    .line 1242
    invoke-static {p5, p3, v2, p1, v3}, Lcom/inmobi/media/hd;->a(Landroid/content/Context;Ljava/lang/String;Lcom/inmobi/media/f50;Ljava/lang/String;Lcom/inmobi/media/am;)I

    move-result p5

    if-eqz p4, :cond_9

    .line 1243
    iput-object v5, p4, Lcom/inmobi/media/gq;->f:Ljava/lang/String;

    :cond_9
    const-string v2, "cq"

    if-eqz p5, :cond_c

    if-ne p5, v0, :cond_a

    goto :goto_0

    .line 1244
    :cond_a
    iget-object p1, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p1, :cond_b

    check-cast p1, Lcom/inmobi/media/bm;

    const-string p2, "CustomExpand handling failed"

    invoke-virtual {p1, v2, p2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 1246
    :cond_b
    sget-object p1, Lcom/inmobi/media/up;->j:Lcom/inmobi/media/up;

    .line 1247
    invoke-virtual {p0, p1, p4, v6}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    return v4

    .line 1248
    :cond_c
    :goto_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/inmobi/media/cq;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1250
    sget-object p1, Lcom/inmobi/media/up;->f:Lcom/inmobi/media/up;

    .line 1251
    invoke-virtual {p0, p1, p4, v6}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 1252
    iget-object p1, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p1, :cond_d

    check-cast p1, Lcom/inmobi/media/bm;

    const-string p2, "Deeplink url handled successfully"

    invoke-virtual {p1, v2, p2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    return v1

    .line 1253
    :cond_e
    :goto_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/inmobi/media/cq;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1255
    sget-object p1, Lcom/inmobi/media/up;->e:Lcom/inmobi/media/up;

    .line 1257
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 1258
    invoke-virtual {p0, p1, p4, p2}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    return v0

    .line 1259
    :cond_f
    :goto_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/inmobi/media/cq;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1261
    sget-object p1, Lcom/inmobi/media/up;->e:Lcom/inmobi/media/up;

    .line 1263
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 1264
    invoke-virtual {p0, p1, p4, p2}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    return v0
.end method

.method public final a()Landroid/app/Activity;
    .locals 2

    .line 1169
    iget-object v0, p0, Lcom/inmobi/media/cq;->h:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/b70;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getFullScreenActivity()Landroid/app/Activity;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getBannerHolderActivity()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    return-object v0

    :cond_0
    return-object v1

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;Ljava/lang/String;Lcom/inmobi/media/zp;I)Lcom/inmobi/media/bq;
    .locals 6

    .line 1449
    iget-object v0, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    const-string v1, "cq"

    if-eqz v0, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Executing inline installer flow for URL: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 1450
    :cond_0
    invoke-static {p5}, Lcom/inmobi/media/t9;->a(Lcom/inmobi/media/zp;)I

    move-result p5

    const/4 v0, 0x1

    if-eqz p5, :cond_3

    if-ne p5, v0, :cond_1

    goto :goto_0

    .line 1467
    :cond_1
    iget-object p6, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p6, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Inline installer launch failed; executing fallback for URL: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", errorCode: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast p6, Lcom/inmobi/media/bm;

    invoke-virtual {p6, v1, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    move-object p6, p4

    move-object p4, p2

    move-object p2, p6

    move p6, p5

    move-object p5, p3

    move-object p3, p1

    move-object p1, p0

    .line 1468
    invoke-virtual/range {p1 .. p6}, Lcom/inmobi/media/cq;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;I)Lcom/inmobi/media/bq;

    move-result-object p2

    return-object p2

    :cond_3
    :goto_0
    move-object p5, p4

    move-object p4, p2

    move-object p2, p5

    move-object p5, p3

    move-object p3, p1

    move-object p1, p0

    const/4 v2, 0x0

    if-eqz p2, :cond_6

    .line 1469
    iget-object v3, p1, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz v3, :cond_4

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Inline installer launch succeeded for URL: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    check-cast v3, Lcom/inmobi/media/bm;

    invoke-virtual {v3, v1, v4}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    if-eqz p6, :cond_6

    if-eq p6, v0, :cond_5

    .line 1473
    sget-object p6, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    iget-object p6, p1, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    .line 1474
    sget-object v1, Lcom/inmobi/media/h20;->b:Lcom/inmobi/media/h20;

    new-instance v3, Lcom/inmobi/media/l9;

    invoke-direct {v3, p2, v0, p6, v2}, Lcom/inmobi/media/l9;-><init>(Ljava/lang/String;ZLcom/inmobi/media/am;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v3}, Lcom/inmobi/media/k20;->a(Lcom/inmobi/media/h20;Lkotlin/jvm/functions/Function1;)V

    goto :goto_1

    .line 1475
    :cond_5
    sget-object p6, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    iget-object p6, p1, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    .line 1476
    invoke-static {p2, v0, p6}, Lcom/inmobi/media/s9;->a(Ljava/lang/String;ZLcom/inmobi/media/am;)V

    .line 1477
    :cond_6
    :goto_1
    sget-object p6, Lcom/inmobi/media/up;->f:Lcom/inmobi/media/up;

    .line 1478
    invoke-virtual {p0, p6, p5, v2}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 1479
    iget-object p5, p1, Lcom/inmobi/media/cq;->d:Lcom/inmobi/media/tp;

    if-eqz p5, :cond_7

    invoke-interface {p5, p3, p4, p2}, Lcom/inmobi/media/tp;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1480
    :cond_7
    new-instance p2, Lcom/inmobi/media/bq;

    invoke-direct {p2, v0}, Lcom/inmobi/media/bq;-><init>(I)V

    return-object p2
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)Lcom/inmobi/media/bq;
    .locals 7

    .line 1265
    iget-object v0, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    const-string v1, "cq"

    if-eqz v0, :cond_0

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "In processInMobiDeepLinkScheme"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 1266
    :cond_0
    invoke-static {p3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 1267
    const-string v2, "primaryUrl"

    invoke-virtual {v0, v2}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1268
    const-string v3, "primaryTrackingUrl"

    invoke-virtual {v0, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1269
    invoke-virtual {p0, p1, v2, v3}, Lcom/inmobi/media/cq;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    const-string v3, "EX_NATIVE"

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_8

    if-ne v2, v4, :cond_1

    goto :goto_1

    .line 1279
    :cond_1
    const-string v2, "fallbackUrl"

    invoke-virtual {v0, v2}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1280
    const-string v6, "fallbackTrackingUrl"

    invoke-virtual {v0, v6}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1282
    invoke-virtual {p0, p1, v2, v0}, Lcom/inmobi/media/cq;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz p4, :cond_2

    .line 1283
    iput-object v3, p4, Lcom/inmobi/media/gq;->f:Ljava/lang/String;

    :cond_2
    if-eqz v0, :cond_6

    if-ne v0, v4, :cond_3

    goto :goto_0

    .line 1284
    :cond_3
    iget-object p3, p0, Lcom/inmobi/media/cq;->d:Lcom/inmobi/media/tp;

    if-eqz p3, :cond_4

    const-string v2, "Invalid URL"

    invoke-interface {p3, p2, v2, p1}, Lcom/inmobi/media/tp;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1285
    :cond_4
    iget-object p1, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p1, :cond_5

    check-cast p1, Lcom/inmobi/media/bm;

    const-string p2, "InMobiDeepLinkScheme Fallback Url handling failed"

    invoke-virtual {p1, v1, p2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 1287
    :cond_5
    sget-object p1, Lcom/inmobi/media/up;->g:Lcom/inmobi/media/up;

    .line 1289
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 1290
    invoke-virtual {p0, p1, p4, p2}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 1295
    new-instance p1, Lcom/inmobi/media/bq;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 p3, 0x2

    invoke-direct {p1, p3, p2}, Lcom/inmobi/media/bq;-><init>(ILjava/lang/Integer;)V

    return-object p1

    .line 1296
    :cond_6
    :goto_0
    iget-object v0, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz v0, :cond_7

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "InMobiDeepLinkScheme Fallback Url handled successfully"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 1298
    :cond_7
    sget-object v0, Lcom/inmobi/media/up;->f:Lcom/inmobi/media/up;

    .line 1299
    invoke-virtual {p0, v0, p4, v5}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 1300
    invoke-virtual {p0, p1, p2, p3}, Lcom/inmobi/media/cq;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1301
    new-instance p1, Lcom/inmobi/media/bq;

    invoke-direct {p1, v4}, Lcom/inmobi/media/bq;-><init>(I)V

    return-object p1

    .line 1302
    :cond_8
    :goto_1
    iget-object v0, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz v0, :cond_9

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "InMobiDeepLinkScheme Primary Url handled successfully"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    if-eqz p4, :cond_a

    .line 1303
    iput-object v3, p4, Lcom/inmobi/media/gq;->f:Ljava/lang/String;

    .line 1304
    :cond_a
    sget-object v0, Lcom/inmobi/media/up;->f:Lcom/inmobi/media/up;

    .line 1305
    invoke-virtual {p0, v0, p4, v5}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 1306
    invoke-virtual {p0, p1, p2, p3}, Lcom/inmobi/media/cq;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1307
    new-instance p1, Lcom/inmobi/media/bq;

    invoke-direct {p1, v4}, Lcom/inmobi/media/bq;-><init>(I)V

    return-object p1
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;I)Lcom/inmobi/media/bq;
    .locals 6

    .line 1395
    iget-object v0, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Executing inline installer fallback flow for URL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "cq"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 1396
    :cond_0
    invoke-virtual {p0, p5, p4}, Lcom/inmobi/media/cq;->a(ILcom/inmobi/media/gq;)V

    if-eqz p4, :cond_1

    .line 1397
    const-string p5, "EX_NATIVE"

    iput-object p5, p4, Lcom/inmobi/media/gq;->f:Ljava/lang/String;

    :cond_1
    const-string p5, "Launch failed"

    const/4 v0, 0x2

    if-eqz p1, :cond_8

    .line 1398
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    .line 1408
    :cond_2
    iget-object v1, p0, Lcom/inmobi/media/cq;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/inmobi/media/cq;->e:Lcom/inmobi/media/f50;

    iget-object v3, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    invoke-static {v1, p1, v2, p2, v3}, Lcom/inmobi/media/v5;->a(Landroid/content/Context;Ljava/lang/String;Lcom/inmobi/media/f50;Ljava/lang/String;Lcom/inmobi/media/am;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_3

    .line 1409
    sget-object p5, Lcom/inmobi/media/up;->f:Lcom/inmobi/media/up;

    .line 1410
    invoke-virtual {p0, p5, p4, v3}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 1411
    invoke-virtual {p0, p2, p3, p1}, Lcom/inmobi/media/cq;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1412
    new-instance p1, Lcom/inmobi/media/bq;

    invoke-direct {p1, v2}, Lcom/inmobi/media/bq;-><init>(I)V

    return-object p1

    .line 1415
    :cond_3
    iget-object v1, p0, Lcom/inmobi/media/cq;->a:Landroid/content/Context;

    iget-object v4, p0, Lcom/inmobi/media/cq;->e:Lcom/inmobi/media/f50;

    iget-object v5, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    invoke-static {p1, v1, v4, v5}, Lcom/inmobi/media/hd;->a(Ljava/lang/String;Landroid/content/Context;Lcom/inmobi/media/f50;Lcom/inmobi/media/am;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1416
    sget-object p5, Lcom/inmobi/media/up;->f:Lcom/inmobi/media/up;

    .line 1417
    invoke-virtual {p0, p5, p4, v3}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 1418
    invoke-virtual {p0, p2, p3, p1}, Lcom/inmobi/media/cq;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1419
    new-instance p1, Lcom/inmobi/media/bq;

    invoke-direct {p1, v2}, Lcom/inmobi/media/bq;-><init>(I)V

    return-object p1

    .line 1422
    :cond_4
    invoke-virtual {p0, p2, p3, p1, p4}, Lcom/inmobi/media/cq;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)I

    move-result p1

    if-eqz p1, :cond_7

    if-ne p1, v2, :cond_5

    goto :goto_0

    .line 1428
    :cond_5
    sget-object v1, Lcom/inmobi/media/up;->g:Lcom/inmobi/media/up;

    .line 1430
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 1431
    invoke-virtual {p0, v1, p4, v2}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 1436
    iget-object p4, p0, Lcom/inmobi/media/cq;->d:Lcom/inmobi/media/tp;

    if-eqz p4, :cond_6

    invoke-interface {p4, p3, p5, p2}, Lcom/inmobi/media/tp;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1437
    :cond_6
    new-instance p2, Lcom/inmobi/media/bq;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p2, v0, p1}, Lcom/inmobi/media/bq;-><init>(ILjava/lang/Integer;)V

    return-object p2

    .line 1438
    :cond_7
    :goto_0
    new-instance p1, Lcom/inmobi/media/bq;

    invoke-direct {p1, v2}, Lcom/inmobi/media/bq;-><init>(I)V

    return-object p1

    .line 1439
    :cond_8
    :goto_1
    sget-object p1, Lcom/inmobi/media/up;->g:Lcom/inmobi/media/up;

    .line 1441
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 1442
    invoke-virtual {p0, p1, p4, v1}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 1447
    iget-object p1, p0, Lcom/inmobi/media/cq;->d:Lcom/inmobi/media/tp;

    if-eqz p1, :cond_9

    invoke-interface {p1, p3, p5, p2}, Lcom/inmobi/media/tp;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1448
    :cond_9
    new-instance p1, Lcom/inmobi/media/bq;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/bq;-><init>(ILjava/lang/Integer;)V

    return-object p1
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;Z)Lcom/inmobi/media/bq;
    .locals 10

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 874
    iget-object v0, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    const-string v1, "cq"

    if-eqz v0, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "processing URL - "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x1

    const/4 v2, 0x0

    if-eqz p5, :cond_1

    goto :goto_0

    :cond_1
    if-nez p4, :cond_4

    .line 878
    iget-object p4, p0, Lcom/inmobi/media/cq;->b:Lcom/inmobi/media/dq;

    .line 879
    iget-boolean p4, p4, Lcom/inmobi/media/dq;->a:Z

    if-eqz p4, :cond_2

    goto :goto_0

    .line 880
    :cond_2
    iget-object v4, p0, Lcom/inmobi/media/cq;->f:Lcom/inmobi/media/hq;

    if-eqz v4, :cond_3

    .line 881
    new-instance v3, Lcom/inmobi/media/gq;

    .line 883
    invoke-static {p3}, Lcom/inmobi/media/xp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 884
    iget p4, p0, Lcom/inmobi/media/cq;->i:I

    add-int/lit8 v6, p4, 0x1

    iput v6, p0, Lcom/inmobi/media/cq;->i:I

    .line 885
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    .line 886
    invoke-direct/range {v3 .. v8}, Lcom/inmobi/media/gq;-><init>(Lcom/inmobi/media/hq;Ljava/lang/String;IJ)V

    move-object v9, v3

    goto :goto_1

    :cond_3
    :goto_0
    move-object v9, v2

    goto :goto_1

    :cond_4
    move-object v9, p4

    .line 887
    :goto_1
    sget-object p4, Lcom/inmobi/media/up;->d:Lcom/inmobi/media/up;

    .line 888
    invoke-virtual {p0, p4, v9, v2}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    const/4 p4, 0x3

    const/4 v3, 0x2

    if-eqz p3, :cond_27

    .line 889
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_5

    goto/16 :goto_7

    .line 900
    :cond_5
    invoke-static {p3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    .line 901
    invoke-virtual {v4}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_25

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_6

    goto/16 :goto_6

    .line 916
    :cond_6
    iget-object p4, p0, Lcom/inmobi/media/cq;->b:Lcom/inmobi/media/dq;

    .line 917
    iget-object p4, p4, Lcom/inmobi/media/dq;->b:Ljava/lang/String;

    .line 918
    const-string v5, "SKSTORE"

    invoke-static {p4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_8

    if-nez p5, :cond_8

    .line 919
    iget-object p4, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p4, :cond_7

    check-cast p4, Lcom/inmobi/media/bm;

    const-string p5, "inline installer"

    invoke-virtual {p4, v1, p5}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    const/4 v8, 0x0

    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    .line 920
    invoke-virtual/range {v4 .. v9}, Lcom/inmobi/media/cq;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)Lcom/inmobi/media/bq;

    move-result-object p1

    move-object p2, v4

    return-object p1

    :cond_8
    move-object v6, p2

    move-object v7, p3

    move-object p2, p0

    .line 921
    invoke-virtual {v4}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object p3

    const-string p4, "inmobinativebrowser"

    invoke-static {p3, p4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_a

    .line 922
    iget-object p3, p2, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p3, :cond_9

    check-cast p3, Lcom/inmobi/media/bm;

    const-string p4, "inmobi native browser scheme"

    invoke-virtual {p3, v1, p4}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 923
    :cond_9
    invoke-virtual {p0, p1, v6, v7, v9}, Lcom/inmobi/media/cq;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)Lcom/inmobi/media/bq;

    move-result-object p1

    return-object p1

    .line 931
    :cond_a
    invoke-virtual {v4}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object p3

    const-string p4, "inmobideeplink"

    invoke-static {p3, p4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_c

    .line 932
    iget-object p3, p2, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p3, :cond_b

    check-cast p3, Lcom/inmobi/media/bm;

    const-string p4, "inmobi deeplink scheme"

    invoke-virtual {p3, v1, p4}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 933
    :cond_b
    invoke-virtual {p0, p1, v6, v7, v9}, Lcom/inmobi/media/cq;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)Lcom/inmobi/media/bq;

    move-result-object p1

    return-object p1

    .line 944
    :cond_c
    iget-object p3, p2, Lcom/inmobi/media/cq;->a:Landroid/content/Context;

    .line 946
    iget-object p4, p2, Lcom/inmobi/media/cq;->e:Lcom/inmobi/media/f50;

    .line 948
    iget-object p5, p2, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    .line 949
    invoke-static {p3, v7, p4, p1, p5}, Lcom/inmobi/media/v5;->a(Landroid/content/Context;Ljava/lang/String;Lcom/inmobi/media/f50;Ljava/lang/String;Lcom/inmobi/media/am;)Z

    move-result p3

    .line 956
    iget-object p4, p2, Lcom/inmobi/media/cq;->a:Landroid/content/Context;

    iget-object p5, p2, Lcom/inmobi/media/cq;->e:Lcom/inmobi/media/f50;

    iget-object v8, p2, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    invoke-static {v7, p4, p5, v8}, Lcom/inmobi/media/hd;->a(Ljava/lang/String;Landroid/content/Context;Lcom/inmobi/media/f50;Lcom/inmobi/media/am;)Z

    move-result p4

    or-int/2addr p3, p4

    const-string p4, "EX_NATIVE"

    if-eqz p3, :cond_f

    .line 957
    iget-object p3, p2, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p3, :cond_d

    check-cast p3, Lcom/inmobi/media/bm;

    const-string p5, "appstore link"

    invoke-virtual {p3, v1, p5}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 958
    :cond_d
    invoke-virtual {p0, p1, v6, v7}, Lcom/inmobi/media/cq;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v9, :cond_e

    .line 959
    iput-object p4, v9, Lcom/inmobi/media/gq;->f:Ljava/lang/String;

    .line 960
    :cond_e
    sget-object p1, Lcom/inmobi/media/up;->f:Lcom/inmobi/media/up;

    .line 961
    invoke-virtual {p0, p1, v9, v2}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 962
    new-instance p1, Lcom/inmobi/media/bq;

    invoke-direct {p1, v0}, Lcom/inmobi/media/bq;-><init>(I)V

    return-object p1

    .line 965
    :cond_f
    invoke-static {v4}, Lcom/inmobi/media/t9;->a(Landroid/net/Uri;)Z

    move-result p3

    if-eqz p3, :cond_1f

    .line 966
    iget-object p3, p2, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p3, :cond_10

    check-cast p3, Lcom/inmobi/media/bm;

    const-string p5, "http link"

    invoke-virtual {p3, v1, p5}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 967
    :cond_10
    iget-object p3, p2, Lcom/inmobi/media/cq;->b:Lcom/inmobi/media/dq;

    .line 968
    iget-boolean p5, p3, Lcom/inmobi/media/dq;->a:Z

    if-eqz p5, :cond_11

    .line 969
    new-instance p1, Lcom/inmobi/media/bq;

    const/4 p3, 0x0

    invoke-direct {p1, p3}, Lcom/inmobi/media/bq;-><init>(I)V

    return-object p1

    .line 970
    :cond_11
    iget-object p3, p3, Lcom/inmobi/media/dq;->b:Ljava/lang/String;

    .line 971
    invoke-virtual {p3}, Ljava/lang/String;->hashCode()I

    move-result p5

    sparse-switch p5, :sswitch_data_0

    goto/16 :goto_2

    :sswitch_0
    const-string p4, "IN_NATIVE"

    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_18

    goto/16 :goto_2

    :sswitch_1
    const-string p4, "IN_CUSTOM"

    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_12

    goto :goto_2

    .line 983
    :cond_12
    iget-object p3, p2, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p3, :cond_13

    check-cast p3, Lcom/inmobi/media/bm;

    const-string p4, "open internal custom"

    invoke-virtual {p3, v1, p4}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 984
    :cond_13
    iget-object p3, p2, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p3, :cond_14

    check-cast p3, Lcom/inmobi/media/bm;

    const-string p4, "In processOpenInternalCustomRequest"

    invoke-virtual {p3, v1, p4}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 985
    :cond_14
    invoke-virtual {p0, v7, p1, v9}, Lcom/inmobi/media/cq;->a(Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)I

    move-result p1

    if-eqz p1, :cond_15

    if-ne p1, v0, :cond_1b

    .line 986
    :cond_15
    iget-object p3, p2, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p3, :cond_1b

    check-cast p3, Lcom/inmobi/media/bm;

    const-string p4, "Internal Custom handled successfully"

    invoke-virtual {p3, v1, p4}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 987
    :sswitch_2
    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_16

    goto :goto_2

    :sswitch_3
    invoke-virtual {p3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_16

    goto :goto_2

    .line 989
    :cond_16
    iget-object p3, p2, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p3, :cond_17

    check-cast p3, Lcom/inmobi/media/bm;

    const-string p4, "open external native"

    invoke-virtual {p3, v1, p4}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 990
    :cond_17
    invoke-virtual {p0, p1, v6, v7, v9}, Lcom/inmobi/media/cq;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)I

    move-result p1

    goto :goto_3

    .line 991
    :sswitch_4
    const-string p4, "DEFAULT"

    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_18

    goto :goto_2

    .line 1021
    :cond_18
    iget-object p3, p2, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p3, :cond_19

    check-cast p3, Lcom/inmobi/media/bm;

    const-string p4, "default - internal native"

    invoke-virtual {p3, v1, p4}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 1022
    :cond_19
    invoke-virtual {p0, p1, v6, v7, v9}, Lcom/inmobi/media/cq;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)I

    move-result p1

    goto :goto_3

    .line 1019
    :goto_2
    iget-object p3, p2, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p3, :cond_1a

    check-cast p3, Lcom/inmobi/media/bm;

    const-string p4, "invalid scheme - open internal native"

    invoke-virtual {p3, v1, p4}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 1020
    :cond_1a
    invoke-virtual {p0, p1, v6, v7, v9}, Lcom/inmobi/media/cq;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)I

    move-result p1

    :cond_1b
    :goto_3
    if-eqz p1, :cond_1e

    if-ne p1, v0, :cond_1c

    goto :goto_4

    :cond_1c
    if-eqz v9, :cond_1d

    .line 1043
    iget-object p3, p2, Lcom/inmobi/media/cq;->b:Lcom/inmobi/media/dq;

    .line 1044
    iget-object p3, p3, Lcom/inmobi/media/dq;->b:Ljava/lang/String;

    .line 1045
    iput-object p3, v9, Lcom/inmobi/media/gq;->f:Ljava/lang/String;

    .line 1046
    :cond_1d
    sget-object p3, Lcom/inmobi/media/up;->g:Lcom/inmobi/media/up;

    .line 1048
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    .line 1049
    invoke-virtual {p0, p3, v9, p4}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 1054
    new-instance p3, Lcom/inmobi/media/bq;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p3, v3, p1}, Lcom/inmobi/media/bq;-><init>(ILjava/lang/Integer;)V

    return-object p3

    .line 1055
    :cond_1e
    :goto_4
    new-instance p1, Lcom/inmobi/media/bq;

    invoke-direct {p1, v0}, Lcom/inmobi/media/bq;-><init>(I)V

    return-object p1

    .line 1056
    :cond_1f
    iget-object p3, p2, Lcom/inmobi/media/cq;->a:Landroid/content/Context;

    .line 1058
    iget-object p5, p2, Lcom/inmobi/media/cq;->e:Lcom/inmobi/media/f50;

    .line 1060
    iget-object v4, p2, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    .line 1061
    invoke-static {p3, v7, p5, p1, v4}, Lcom/inmobi/media/hd;->a(Landroid/content/Context;Ljava/lang/String;Lcom/inmobi/media/f50;Ljava/lang/String;Lcom/inmobi/media/am;)I

    move-result p3

    if-eqz v9, :cond_20

    .line 1062
    iput-object p4, v9, Lcom/inmobi/media/gq;->f:Ljava/lang/String;

    :cond_20
    if-eqz p3, :cond_23

    if-ne p3, v0, :cond_21

    goto :goto_5

    .line 1063
    :cond_21
    iget-object p4, p2, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p4, :cond_22

    check-cast p4, Lcom/inmobi/media/bm;

    const-string p5, "In processOpenRequest else"

    invoke-virtual {p4, v1, p5}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 1064
    :cond_22
    invoke-virtual {p0, p1, v6, v7}, Lcom/inmobi/media/cq;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1066
    sget-object p1, Lcom/inmobi/media/up;->g:Lcom/inmobi/media/up;

    .line 1068
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    .line 1069
    invoke-virtual {p0, p1, v9, p4}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 1074
    new-instance p1, Lcom/inmobi/media/bq;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-direct {p1, v3, p3}, Lcom/inmobi/media/bq;-><init>(ILjava/lang/Integer;)V

    return-object p1

    .line 1075
    :cond_23
    :goto_5
    sget-object p3, Lcom/inmobi/media/up;->f:Lcom/inmobi/media/up;

    .line 1076
    invoke-virtual {p0, p3, v9, v2}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 1077
    invoke-virtual {p0, p1, v6, v7}, Lcom/inmobi/media/cq;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1078
    iget-object p1, p2, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p1, :cond_24

    check-cast p1, Lcom/inmobi/media/bm;

    const-string p3, "Deeplink url handled successfully"

    invoke-virtual {p1, v1, p3}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 1079
    :cond_24
    new-instance p1, Lcom/inmobi/media/bq;

    invoke-direct {p1, v0}, Lcom/inmobi/media/bq;-><init>(I)V

    return-object p1

    :cond_25
    :goto_6
    move-object v6, p2

    move-object v7, p3

    move-object p2, p0

    .line 1080
    iget-object p3, p2, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p3, :cond_26

    check-cast p3, Lcom/inmobi/media/bm;

    const-string p5, "url scheme is empty"

    invoke-virtual {p3, v1, p5}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 1082
    :cond_26
    sget-object p3, Lcom/inmobi/media/up;->e:Lcom/inmobi/media/up;

    const/4 p5, 0x4

    .line 1084
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1085
    invoke-virtual {p0, p3, v9, v0}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 1090
    invoke-virtual {p0, p1, v6, v7}, Lcom/inmobi/media/cq;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1091
    new-instance p1, Lcom/inmobi/media/bq;

    .line 1093
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    .line 1094
    invoke-direct {p1, p4, p3}, Lcom/inmobi/media/bq;-><init>(ILjava/lang/Integer;)V

    return-object p1

    :cond_27
    :goto_7
    move-object v6, p2

    move-object v7, p3

    move-object p2, p0

    .line 1095
    iget-object p3, p2, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p3, :cond_28

    check-cast p3, Lcom/inmobi/media/bm;

    const-string p5, "url is empty"

    invoke-virtual {p3, v1, p5}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 1097
    :cond_28
    sget-object p3, Lcom/inmobi/media/up;->e:Lcom/inmobi/media/up;

    .line 1099
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p5

    .line 1100
    invoke-virtual {p0, p3, v9, p5}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 1105
    invoke-virtual {p0, p1, v6, v7}, Lcom/inmobi/media/cq;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1106
    new-instance p1, Lcom/inmobi/media/bq;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-direct {p1, p4, p3}, Lcom/inmobi/media/bq;-><init>(ILjava/lang/Integer;)V

    return-object p1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x79209ddf -> :sswitch_4
        -0x54a65297 -> :sswitch_3
        -0x29e166dd -> :sswitch_2
        0x6b8cfcb -> :sswitch_1
        0x18649471 -> :sswitch_0
    .end sparse-switch
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)Lcom/inmobi/media/bq;
    .locals 10

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1348
    iget-object v0, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "inline installer called with clickThroughUrl: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", inlineInstallUrl: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "cq"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-eqz p5, :cond_1

    .line 1349
    const-string v0, "SKSTORE"

    iput-object v0, p5, Lcom/inmobi/media/gq;->f:Ljava/lang/String;

    .line 1350
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/cq;->b:Lcom/inmobi/media/dq;

    .line 1351
    iget-object v0, v0, Lcom/inmobi/media/dq;->e:Lcom/inmobi/media/ads/network/common/model/InlineParams;

    const/4 v1, 0x2

    if-nez v0, :cond_2

    .line 1352
    new-instance p4, Lcom/inmobi/media/yp;

    const/16 v2, 0x21fc

    invoke-direct {p4, v2}, Lcom/inmobi/media/yp;-><init>(I)V

    goto :goto_3

    .line 1353
    :cond_2
    invoke-virtual {p0}, Lcom/inmobi/media/cq;->a()Landroid/app/Activity;

    move-result-object v2

    .line 1355
    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/common/model/InlineParams;->getTargetBundleId()Ljava/lang/String;

    move-result-object v3

    .line 1356
    invoke-static {p4}, Lcom/inmobi/media/ba;->a(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/common/model/InlineParams;->getUrl()Ljava/lang/String;

    move-result-object p4

    :goto_0
    if-eqz v3, :cond_8

    .line 1358
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_4

    goto :goto_2

    :cond_4
    if-nez v2, :cond_5

    .line 1359
    new-instance p4, Lcom/inmobi/media/yp;

    const/16 v2, 0x2200

    invoke-direct {p4, v2}, Lcom/inmobi/media/yp;-><init>(I)V

    goto :goto_3

    :cond_5
    if-eqz p4, :cond_7

    .line 1360
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_6

    goto :goto_1

    .line 1362
    :cond_6
    invoke-static {p4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p4

    .line 1363
    invoke-virtual {p4}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object p4

    .line 1364
    const-string v4, "id"

    invoke-virtual {p4, v4, v3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p4

    .line 1365
    invoke-virtual {p4}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p4

    .line 1366
    invoke-virtual {p4}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1367
    new-instance v3, Lcom/inmobi/media/zp;

    invoke-direct {v3, v2, p4}, Lcom/inmobi/media/zp;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    move-object p4, v3

    goto :goto_3

    .line 1368
    :cond_7
    :goto_1
    new-instance p4, Lcom/inmobi/media/yp;

    invoke-direct {p4, v1}, Lcom/inmobi/media/yp;-><init>(I)V

    goto :goto_3

    .line 1369
    :cond_8
    :goto_2
    new-instance p4, Lcom/inmobi/media/yp;

    const/16 v2, 0x21fe

    invoke-direct {p4, v2}, Lcom/inmobi/media/yp;-><init>(I)V

    .line 1370
    :goto_3
    instance-of v2, p4, Lcom/inmobi/media/zp;

    if-eqz v2, :cond_a

    .line 1375
    move-object v8, p4

    check-cast v8, Lcom/inmobi/media/zp;

    if-eqz v0, :cond_9

    .line 1376
    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/common/model/InlineParams;->getPingMode()I

    move-result v1

    :cond_9
    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v7, p3

    move-object v6, p5

    move v9, v1

    .line 1377
    invoke-virtual/range {v3 .. v9}, Lcom/inmobi/media/cq;->a(Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;Ljava/lang/String;Lcom/inmobi/media/zp;I)Lcom/inmobi/media/bq;

    move-result-object p1

    return-object p1

    :cond_a
    move-object v2, p1

    move-object v3, p2

    move-object v1, p3

    move-object v4, p5

    .line 1386
    instance-of p1, p4, Lcom/inmobi/media/yp;

    if-eqz p1, :cond_b

    .line 1391
    check-cast p4, Lcom/inmobi/media/yp;

    .line 1392
    iget v5, p4, Lcom/inmobi/media/yp;->a:I

    move-object v0, p0

    .line 1393
    invoke-virtual/range {v0 .. v5}, Lcom/inmobi/media/cq;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;I)Lcom/inmobi/media/bq;

    move-result-object p1

    return-object p1

    .line 1394
    :cond_b
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1
.end method

.method public final a(ILcom/inmobi/media/gq;)V
    .locals 4

    .line 1481
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    if-eqz p2, :cond_0

    .line 1482
    iget-object v0, p2, Lcom/inmobi/media/gq;->a:Lcom/inmobi/media/hq;

    if-nez v0, :cond_1

    .line 1483
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/cq;->f:Lcom/inmobi/media/hq;

    .line 1485
    :cond_1
    const-string v1, "errorCode"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v1, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    const/4 v1, 0x1

    new-array v1, v1, [Lkotlin/Pair;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 1486
    invoke-static {v1}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object p1

    if-eqz v0, :cond_2

    .line 1490
    const-string v1, "plType"

    .line 1491
    iget-object v2, v0, Lcom/inmobi/media/hq;->c:Ljava/lang/String;

    .line 1492
    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1493
    const-string v1, "impressionId"

    .line 1494
    iget-object v2, v0, Lcom/inmobi/media/hq;->b:Ljava/lang/String;

    .line 1495
    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1496
    const-string v1, "plId"

    .line 1497
    iget-wide v2, v0, Lcom/inmobi/media/hq;->a:J

    .line 1498
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1499
    const-string v1, "adType"

    .line 1500
    iget-object v2, v0, Lcom/inmobi/media/hq;->d:Ljava/lang/String;

    .line 1501
    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1502
    const-string v1, "markupType"

    .line 1503
    iget-object v2, v0, Lcom/inmobi/media/hq;->e:Ljava/lang/String;

    .line 1504
    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1505
    const-string v1, "creativeType"

    .line 1506
    iget-object v2, v0, Lcom/inmobi/media/hq;->f:Ljava/lang/String;

    .line 1507
    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1508
    const-string v1, "metadataBlob"

    .line 1509
    iget-object v2, v0, Lcom/inmobi/media/hq;->g:Ljava/lang/String;

    .line 1510
    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1511
    const-string v1, "isRewarded"

    .line 1512
    iget-boolean v0, v0, Lcom/inmobi/media/hq;->h:Z

    .line 1513
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    if-eqz p2, :cond_4

    .line 1516
    const-string v0, "trigger"

    .line 1517
    iget-object v1, p2, Lcom/inmobi/media/gq;->f:Ljava/lang/String;

    if-nez v1, :cond_3

    iget-object v1, p2, Lcom/inmobi/media/gq;->a:Lcom/inmobi/media/hq;

    .line 1518
    iget-object v1, v1, Lcom/inmobi/media/hq;->i:Ljava/lang/String;

    .line 1519
    :cond_3
    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1520
    const-string v0, "urlType"

    .line 1521
    iget-object v1, p2, Lcom/inmobi/media/gq;->b:Ljava/lang/String;

    .line 1522
    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1523
    iget-wide v0, p2, Lcom/inmobi/media/gq;->d:J

    const-wide/16 v2, 0x0

    cmp-long p2, v0, v2

    if-eqz p2, :cond_4

    .line 1524
    const-string p2, "latency"

    sget-object v2, Lcom/inmobi/media/sg0;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 1525
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v2, v0

    .line 1526
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1529
    :cond_4
    const-string p2, "networkType"

    invoke-static {}, Lcom/inmobi/media/ud;->g()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1530
    const-string p2, "InlineInstallFailed"

    invoke-static {p2, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 1531
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1532
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 1556
    :goto_0
    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 1557
    iget-object p2, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p2, :cond_5

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to submit inline install failed telemetry: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p2, Lcom/inmobi/media/bm;

    const-string v0, "cq"

    invoke-virtual {p2, v0, p1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method public final a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V
    .locals 1

    .line 1570
    new-instance v0, Lcom/inmobi/media/cq$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/inmobi/media/cq$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/cq;)V

    invoke-static {p1, p2, p3, v0}, Lcom/inmobi/media/xp;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;Lkotlin/jvm/functions/Function2;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;Lcom/inmobi/media/i8;)Z
    .locals 13

    const-string v1, "cq"

    const-string v0, "Partial tabs not supported: packageName - "

    const/4 v2, 0x0

    .line 1107
    :try_start_0
    iget-object v3, p0, Lcom/inmobi/media/cq;->b:Lcom/inmobi/media/dq;

    .line 1108
    iget-boolean v3, v3, Lcom/inmobi/media/dq;->d:Z

    if-eqz v3, :cond_6

    if-eqz p4, :cond_6

    .line 1109
    invoke-virtual {p0}, Lcom/inmobi/media/cq;->a()Landroid/app/Activity;

    move-result-object v3

    if-eqz v3, :cond_0

    :goto_0
    move-object v7, v3

    goto :goto_1

    :cond_0
    iget-object v3, p0, Lcom/inmobi/media/cq;->a:Landroid/content/Context;

    goto :goto_0

    .line 1110
    :goto_1
    invoke-static {v7}, Lcom/inmobi/media/cd;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v3, :cond_5

    .line 1111
    :try_start_1
    invoke-static {}, Lcom/inmobi/media/ie;->g()B

    move-result v4

    invoke-static {v4}, Lcom/inmobi/media/xz;->a(B)Lcom/inmobi/media/wz;

    move-result-object v4

    invoke-static {v4}, Lcom/inmobi/media/xz;->b(Lcom/inmobi/media/wz;)Z

    move-result v4

    const/4 v12, 0x1

    if-eqz v4, :cond_1

    .line 1112
    const-class v4, Landroidx/browser/customtabs/CustomTabsIntent$Builder;

    .line 1113
    const-string v5, "setInitialActivityWidthPx"

    .line 1114
    new-array v6, v12, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v6, v2

    .line 1115
    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    goto :goto_2

    .line 1120
    :cond_1
    const-class v4, Landroidx/browser/customtabs/CustomTabsIntent$Builder;

    .line 1121
    const-string v5, "setInitialActivityHeightPx"

    .line 1122
    new-array v6, v12, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v6, v2

    .line 1123
    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Error; {:try_start_1 .. :try_end_1} :catch_0

    .line 1124
    :goto_2
    :try_start_2
    new-instance v4, Lcom/inmobi/media/m8;

    .line 1128
    iget-object v8, p0, Lcom/inmobi/media/cq;->c:Lcom/inmobi/media/m60;

    .line 1129
    iget-object v9, p0, Lcom/inmobi/media/cq;->e:Lcom/inmobi/media/f50;

    move-object v11, p1

    move-object v5, p2

    move-object/from16 v10, p3

    move-object/from16 v6, p4

    .line 1130
    invoke-direct/range {v4 .. v11}, Lcom/inmobi/media/m8;-><init>(Ljava/lang/String;Lcom/inmobi/media/i8;Landroid/content/Context;Lcom/inmobi/media/m60;Lcom/inmobi/media/f50;Lcom/inmobi/media/gq;Ljava/lang/String;)V

    .line 1131
    iget-object p1, v4, Lcom/inmobi/media/m8;->e:Lcom/inmobi/media/ad;

    iget-object p2, v4, Lcom/inmobi/media/m8;->f:Landroid/content/Context;

    .line 1132
    iget-object v0, p1, Lcom/inmobi/media/ad;->a:Landroidx/browser/customtabs/CustomTabsClient;

    if-nez v0, :cond_4

    if-nez p2, :cond_2

    goto :goto_3

    .line 1136
    :cond_2
    invoke-static {p2}, Lcom/inmobi/media/cd;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3

    goto :goto_3

    .line 1138
    :cond_3
    new-instance v3, Lcom/inmobi/media/yc;

    invoke-direct {v3, p1}, Lcom/inmobi/media/yc;-><init>(Lcom/inmobi/media/ad;)V

    .line 1162
    iput-object v3, p1, Lcom/inmobi/media/ad;->b:Lcom/inmobi/media/yc;

    .line 1163
    invoke-static {p2, v0, v3}, Landroidx/browser/customtabs/CustomTabsClient;->bindCustomTabsService(Landroid/content/Context;Ljava/lang/String;Landroidx/browser/customtabs/CustomTabsServiceConnection;)Z

    :cond_4
    :goto_3
    return v12

    .line 1164
    :catch_0
    :cond_5
    iget-object p1, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p1, :cond_6

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v1, p2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_4

    :catch_1
    move-exception v0

    move-object p1, v0

    .line 1168
    iget-object p2, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p2, :cond_6

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Error while opening partial tab: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p2, Lcom/inmobi/media/bm;

    invoke-virtual {p2, v1, p1}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    :goto_4
    return v2
.end method

.method public final b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)Lcom/inmobi/media/bq;
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    const-string v1, "cq"

    if-eqz v0, :cond_0

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "In processInMobiNativeBrowserScheme"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-static {p3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 3
    const-string v2, "url"

    invoke-virtual {v0, v2}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "Invalid URL"

    if-eqz v0, :cond_d

    .line 4
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_1

    goto/16 :goto_1

    :cond_1
    if-eqz p4, :cond_2

    .line 5
    const-string v3, "EX_NATIVE"

    iput-object v3, p4, Lcom/inmobi/media/gq;->f:Ljava/lang/String;

    .line 6
    :cond_2
    iget-object v3, p0, Lcom/inmobi/media/cq;->a:Landroid/content/Context;

    iget-object v4, p0, Lcom/inmobi/media/cq;->e:Lcom/inmobi/media/f50;

    iget-object v5, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    invoke-static {p3, v3, v4, v5}, Lcom/inmobi/media/hd;->a(Ljava/lang/String;Landroid/content/Context;Lcom/inmobi/media/f50;Lcom/inmobi/media/am;)Z

    move-result v3

    .line 7
    iget-object v4, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz v4, :cond_3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "openDefaultApplication result = "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " for url = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    check-cast v4, Lcom/inmobi/media/bm;

    invoke-virtual {v4, v1, v5}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    const-string v4, "InmobiNativeBrowser scheme url handled successfully"

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v3, :cond_5

    .line 8
    sget-object v0, Lcom/inmobi/media/up;->f:Lcom/inmobi/media/up;

    .line 9
    invoke-virtual {p0, v0, p4, v5}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 10
    invoke-virtual {p0, p1, p2, p3}, Lcom/inmobi/media/cq;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 11
    iget-object p1, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p1, :cond_4

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v1, v4}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    :cond_4
    new-instance p1, Lcom/inmobi/media/bq;

    invoke-direct {p1, v6}, Lcom/inmobi/media/bq;-><init>(I)V

    return-object p1

    .line 13
    :cond_5
    iget-object v3, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz v3, :cond_6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Trying appLinkOrDeepLinkHandled with urlEndpoint = "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    check-cast v3, Lcom/inmobi/media/bm;

    invoke-virtual {v3, v1, v7}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    :cond_6
    iget-object v3, p0, Lcom/inmobi/media/cq;->a:Landroid/content/Context;

    .line 17
    iget-object v7, p0, Lcom/inmobi/media/cq;->e:Lcom/inmobi/media/f50;

    .line 19
    iget-object v8, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    .line 20
    invoke-static {v3, v0, v7, p1, v8}, Lcom/inmobi/media/hd;->a(Landroid/content/Context;Ljava/lang/String;Lcom/inmobi/media/f50;Ljava/lang/String;Lcom/inmobi/media/am;)I

    move-result v0

    if-eqz v0, :cond_b

    if-ne v0, v6, :cond_7

    goto :goto_0

    .line 30
    :cond_7
    iget-object p3, p0, Lcom/inmobi/media/cq;->d:Lcom/inmobi/media/tp;

    if-eqz p3, :cond_8

    invoke-interface {p3, p2, v2, p1}, Lcom/inmobi/media/tp;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    :cond_8
    iget-object p1, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p1, :cond_9

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "processedResult = "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v1, p2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    :cond_9
    iget-object p1, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p1, :cond_a

    check-cast p1, Lcom/inmobi/media/bm;

    const-string p2, "InmobiNativeBrowser scheme url handling failed"

    invoke-virtual {p1, v1, p2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    :cond_a
    sget-object p1, Lcom/inmobi/media/up;->g:Lcom/inmobi/media/up;

    .line 36
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 37
    invoke-virtual {p0, p1, p4, p2}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 42
    new-instance p1, Lcom/inmobi/media/bq;

    .line 44
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 p3, 0x2

    .line 45
    invoke-direct {p1, p3, p2}, Lcom/inmobi/media/bq;-><init>(ILjava/lang/Integer;)V

    return-object p1

    .line 46
    :cond_b
    :goto_0
    sget-object v0, Lcom/inmobi/media/up;->f:Lcom/inmobi/media/up;

    .line 47
    invoke-virtual {p0, v0, p4, v5}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 48
    invoke-virtual {p0, p1, p2, p3}, Lcom/inmobi/media/cq;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    iget-object p1, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p1, :cond_c

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v1, v4}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    :cond_c
    new-instance p1, Lcom/inmobi/media/bq;

    invoke-direct {p1, v6}, Lcom/inmobi/media/bq;-><init>(I)V

    return-object p1

    .line 51
    :cond_d
    :goto_1
    iget-object p3, p0, Lcom/inmobi/media/cq;->d:Lcom/inmobi/media/tp;

    if-eqz p3, :cond_e

    invoke-interface {p3, p2, v2, p1}, Lcom/inmobi/media/tp;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    :cond_e
    iget-object p1, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p1, :cond_f

    check-cast p1, Lcom/inmobi/media/bm;

    const-string p2, "InMobiNativeBrowserScheme url is Empty or null"

    invoke-virtual {p1, v1, p2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    :cond_f
    sget-object p1, Lcom/inmobi/media/up;->e:Lcom/inmobi/media/up;

    const/16 p2, 0x1f41

    .line 56
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    .line 57
    invoke-virtual {p0, p1, p4, p3}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 62
    new-instance p1, Lcom/inmobi/media/bq;

    .line 64
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 p3, 0x3

    .line 65
    invoke-direct {p1, p3, p2}, Lcom/inmobi/media/bq;-><init>(ILjava/lang/Integer;)V

    return-object p1
.end method

.method public final b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 66
    iget-object v0, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " called with invalid url ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, ")"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v1, "cq"

    invoke-virtual {v0, v1, p3}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    :cond_0
    iget-object p3, p0, Lcom/inmobi/media/cq;->d:Lcom/inmobi/media/tp;

    if-eqz p3, :cond_1

    const-string v0, "Invalid URL"

    invoke-interface {p3, p2, v0, p1}, Lcom/inmobi/media/tp;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)I
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    const-string v1, "cq"

    if-eqz v0, :cond_0

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "In processInternalNativeRequest"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/inmobi/media/cq;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 5
    iget-object p3, p0, Lcom/inmobi/media/cq;->d:Lcom/inmobi/media/tp;

    if-eqz p3, :cond_1

    const-string p4, "Unexpected error"

    const-string v0, "open"

    invoke-interface {p3, p2, p4, v0}, Lcom/inmobi/media/tp;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    :cond_1
    const-string p2, "InMobi"

    const-string p3, "Failed to open URL SDK encountered unexpected error"

    const/4 p4, 0x1

    invoke-static {p4, p2, p3}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 11
    iget-object p2, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p2, :cond_2

    .line 13
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "SDK encountered unexpected error in handling open() request from creative "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 14
    check-cast p2, Lcom/inmobi/media/bm;

    invoke-virtual {p2, v1, p1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const/16 p1, 0x9

    return p1
.end method

.method public final c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 15
    iget-object v0, p0, Lcom/inmobi/media/cq;->d:Lcom/inmobi/media/tp;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/inmobi/media/tp;->a()V

    .line 16
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/cq;->d:Lcom/inmobi/media/tp;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1, p2, p3}, Lcom/inmobi/media/tp;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)I
    .locals 11

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    const-string v8, "cq"

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "processOpenCCTRequest - url - "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v8, v1}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-eqz p4, :cond_1

    .line 2
    const-string v0, "IN_NATIVE"

    iput-object v0, p4, Lcom/inmobi/media/gq;->f:Ljava/lang/String;

    :cond_1
    if-eqz p3, :cond_10

    .line 3
    const-string v0, "http"

    const/4 v1, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static {p3, v0, v9, v1, v10}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p3}, Landroid/webkit/URLUtil;->isValidUrl(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_4

    .line 14
    :cond_2
    invoke-virtual {p0}, Lcom/inmobi/media/cq;->a()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/inmobi/media/cq;->a:Landroid/content/Context;

    :goto_0
    move-object v3, v0

    .line 15
    invoke-static {v3}, Lcom/inmobi/media/cd;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 17
    :try_start_0
    iget-object v1, p0, Lcom/inmobi/media/cq;->b:Lcom/inmobi/media/dq;

    .line 18
    iget-boolean v1, v1, Lcom/inmobi/media/dq;->c:Z

    if-eqz v0, :cond_9

    if-nez v1, :cond_4

    goto :goto_2

    .line 19
    :cond_4
    new-instance v0, Lcom/inmobi/media/m8;

    .line 23
    iget-object v4, p0, Lcom/inmobi/media/cq;->c:Lcom/inmobi/media/m60;

    .line 24
    iget-object v5, p0, Lcom/inmobi/media/cq;->e:Lcom/inmobi/media/f50;

    const/4 v2, 0x0

    move-object v7, p1

    move-object v1, p3

    move-object v6, p4

    .line 25
    invoke-direct/range {v0 .. v7}, Lcom/inmobi/media/m8;-><init>(Ljava/lang/String;Lcom/inmobi/media/i8;Landroid/content/Context;Lcom/inmobi/media/m60;Lcom/inmobi/media/f50;Lcom/inmobi/media/gq;Ljava/lang/String;)V

    .line 26
    iget-object v2, v0, Lcom/inmobi/media/m8;->e:Lcom/inmobi/media/ad;

    iget-object v0, v0, Lcom/inmobi/media/m8;->f:Landroid/content/Context;

    .line 27
    iget-object v4, v2, Lcom/inmobi/media/ad;->a:Landroidx/browser/customtabs/CustomTabsClient;

    if-nez v4, :cond_7

    if-nez v0, :cond_5

    goto :goto_1

    .line 31
    :cond_5
    invoke-static {v0}, Lcom/inmobi/media/cd;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_6

    goto :goto_1

    .line 33
    :cond_6
    new-instance v5, Lcom/inmobi/media/yc;

    invoke-direct {v5, v2}, Lcom/inmobi/media/yc;-><init>(Lcom/inmobi/media/ad;)V

    .line 57
    iput-object v5, v2, Lcom/inmobi/media/ad;->b:Lcom/inmobi/media/yc;

    .line 58
    invoke-static {v0, v4, v5}, Landroidx/browser/customtabs/CustomTabsClient;->bindCustomTabsService(Landroid/content/Context;Ljava/lang/String;Landroidx/browser/customtabs/CustomTabsServiceConnection;)Z

    .line 59
    :cond_7
    :goto_1
    iget-object v0, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz v0, :cond_8

    const-string v2, "Default and Internal Native handled successfully"

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v8, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    return v9

    .line 60
    :cond_9
    :goto_2
    iget-object v0, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz v0, :cond_a

    const-string v2, "ChromeCustomTab fallback to Embedded"

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v8, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a
    if-eqz p4, :cond_b

    .line 61
    const-string v0, "IN_CUSTOM"

    .line 62
    iput-object v0, p4, Lcom/inmobi/media/gq;->f:Ljava/lang/String;

    .line 63
    :cond_b
    invoke-virtual {p0, p3, p1, p4}, Lcom/inmobi/media/cq;->a(Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    .line 83
    :catch_0
    :try_start_1
    iget-object v0, p0, Lcom/inmobi/media/cq;->e:Lcom/inmobi/media/f50;

    .line 84
    invoke-static {v3, p3, v0, p1}, Lcom/inmobi/media/t9;->a(Landroid/content/Context;Ljava/lang/String;Lcom/inmobi/media/f50;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_c

    const/4 v2, 0x1

    if-ne v0, v2, :cond_f

    .line 91
    :cond_c
    invoke-virtual/range {p0 .. p3}, Lcom/inmobi/media/cq;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p4, :cond_d

    .line 92
    const-string p1, "EX_NATIVE"

    .line 93
    iput-object p1, p4, Lcom/inmobi/media/gq;->f:Ljava/lang/String;

    .line 94
    :cond_d
    sget-object p1, Lcom/inmobi/media/up;->f:Lcom/inmobi/media/up;

    .line 95
    invoke-virtual {p0, p1, p4, v10}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception v0

    move-object p1, v0

    .line 96
    iget-object p2, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p2, :cond_e

    check-cast p2, Lcom/inmobi/media/bm;

    const-string p3, "Exception occurred while opening External "

    invoke-virtual {p2, v8, p3, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    :cond_e
    const/16 v0, 0x9

    :cond_f
    :goto_3
    return v0

    .line 97
    :cond_10
    :goto_4
    iget-object v0, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz v0, :cond_11

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " called with invalid url ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, ")"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v8, p3}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    :cond_11
    iget-object p3, p0, Lcom/inmobi/media/cq;->d:Lcom/inmobi/media/tp;

    if-eqz p3, :cond_12

    const-string v0, "Invalid URL"

    invoke-interface {p3, p2, v0, p1}, Lcom/inmobi/media/tp;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    :cond_12
    sget-object p1, Lcom/inmobi/media/up;->e:Lcom/inmobi/media/up;

    const/4 p2, 0x3

    .line 102
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    .line 103
    invoke-virtual {p0, p1, p4, p3}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    return p2
.end method

.method public final e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)I
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    const-string v1, "cq"

    if-eqz v0, :cond_0

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "In processOpenExternalNativeRequest"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/cq;->a:Landroid/content/Context;

    .line 5
    iget-object v2, p0, Lcom/inmobi/media/cq;->e:Lcom/inmobi/media/f50;

    .line 7
    iget-object v3, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    .line 8
    invoke-static {v0, p3, v2, p1, v3}, Lcom/inmobi/media/hd;->a(Landroid/content/Context;Ljava/lang/String;Lcom/inmobi/media/f50;Ljava/lang/String;Lcom/inmobi/media/am;)I

    move-result v0

    if-eqz v0, :cond_2

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    goto :goto_0

    .line 25
    :cond_1
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/inmobi/media/cq;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)I

    move-result p1

    return p1

    :cond_2
    :goto_0
    if-eqz p4, :cond_3

    .line 26
    const-string v0, "EX_NATIVE"

    iput-object v0, p4, Lcom/inmobi/media/gq;->f:Ljava/lang/String;

    .line 27
    :cond_3
    sget-object v0, Lcom/inmobi/media/up;->f:Lcom/inmobi/media/up;

    const/4 v2, 0x0

    .line 28
    invoke-virtual {p0, v0, p4, v2}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 29
    invoke-virtual {p0, p1, p2, p3}, Lcom/inmobi/media/cq;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    iget-object p1, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p1, :cond_4

    check-cast p1, Lcom/inmobi/media/bm;

    const-string p2, "External Native handled successfully"

    invoke-virtual {p1, v1, p2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    const/4 p1, 0x0

    return p1
.end method

.method public final f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)V
    .locals 7

    const-string v0, "Cannot resolve URI ("

    const-string v1, "openExternal"

    const/4 v2, 0x1

    .line 1
    :try_start_0
    iget-object v3, p0, Lcom/inmobi/media/cq;->a:Landroid/content/Context;
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_6
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    :try_start_1
    iget-object v4, p0, Lcom/inmobi/media/cq;->e:Lcom/inmobi/media/f50;

    invoke-static {v3, p2, v4, v1}, Lcom/inmobi/media/t9;->a(Landroid/content/Context;Ljava/lang/String;Lcom/inmobi/media/f50;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_1

    if-ne v3, v2, :cond_0

    goto :goto_1

    .line 6
    :cond_0
    sget-object v4, Lcom/inmobi/media/up;->g:Lcom/inmobi/media/up;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0, v4, p4, v3}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 7
    iget-object v3, p0, Lcom/inmobi/media/cq;->d:Lcom/inmobi/media/tp;
    :try_end_1
    .catch Ljava/net/URISyntaxException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Landroid/content/ActivityNotFoundException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    if-eqz v3, :cond_3

    .line 8
    :try_start_2
    const-string v4, "UTF-8"

    invoke-static {p2, v4}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 9
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_2
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/net/URISyntaxException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Landroid/content/ActivityNotFoundException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    goto :goto_0

    :catch_0
    move-object v4, p2

    .line 10
    :goto_0
    :try_start_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ")"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, p1, v0, v1}, Lcom/inmobi/media/tp;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4

    .line 11
    :cond_1
    :goto_1
    sget-object v0, Lcom/inmobi/media/up;->f:Lcom/inmobi/media/up;

    const/4 v3, 0x0

    .line 12
    invoke-virtual {p0, v0, p4, v3}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 13
    invoke-virtual {p0, v1, p1, p2}, Lcom/inmobi/media/cq;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/net/URISyntaxException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Landroid/content/ActivityNotFoundException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    return-void

    :catch_1
    move-exception v0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    goto :goto_2

    :catch_2
    move-exception v0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    goto/16 :goto_3

    :catch_3
    move-exception v0

    move-object p2, v0

    .line 26
    sget-object p3, Lcom/inmobi/media/up;->g:Lcom/inmobi/media/up;

    const/16 v0, 0x9

    .line 28
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 29
    invoke-virtual {p0, p3, p4, v0}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 34
    iget-object p3, p0, Lcom/inmobi/media/cq;->d:Lcom/inmobi/media/tp;

    if-eqz p3, :cond_2

    const-string p4, "Unexpected error"

    invoke-interface {p3, p1, p4, v1}, Lcom/inmobi/media/tp;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    :cond_2
    const-string p1, "Could not open URL SDK encountered an unexpected error"

    const-string p3, "cq"

    invoke-static {v2, p3, p1}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 40
    iget-object p1, p0, Lcom/inmobi/media/cq;->g:Lcom/inmobi/media/am;

    if-eqz p1, :cond_3

    .line 42
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "SDK encountered unexpected error in handling openExternal() request from creative "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 43
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, p3, p2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    :catch_4
    move-exception v0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, v0

    .line 44
    invoke-static/range {v1 .. v6}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/cq;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;Ljava/lang/Exception;)V

    goto :goto_4

    :catch_5
    move-exception v0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v1, p0

    :goto_2
    move-object v6, v0

    .line 45
    invoke-static/range {v1 .. v6}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/cq;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;Ljava/lang/Exception;)V

    goto :goto_4

    :catch_6
    move-exception v0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v1, p0

    :goto_3
    move-object v6, v0

    .line 46
    invoke-static/range {v1 .. v6}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/cq;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;Ljava/lang/Exception;)V

    :cond_3
    :goto_4
    return-void
.end method
