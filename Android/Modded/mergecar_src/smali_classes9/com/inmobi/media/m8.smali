.class public final Lcom/inmobi/media/m8;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Lcom/inmobi/media/i8;

.field public final c:Lcom/inmobi/media/gq;

.field public final d:Ljava/lang/String;

.field public final e:Lcom/inmobi/media/ad;

.field public final f:Landroid/content/Context;

.field public final g:Ljava/lang/ref/WeakReference;

.field public final h:Landroid/app/Application;

.field public final i:Lcom/inmobi/media/bd;

.field public j:Z

.field public final k:Ljava/lang/ref/WeakReference;

.field public final l:Ljava/lang/ref/WeakReference;

.field public m:Z

.field public n:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/inmobi/media/i8;Landroid/content/Context;Lcom/inmobi/media/m60;Lcom/inmobi/media/f50;Lcom/inmobi/media/gq;Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/m8;->a:Ljava/lang/String;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/m8;->b:Lcom/inmobi/media/i8;

    .line 7
    iput-object p6, p0, Lcom/inmobi/media/m8;->c:Lcom/inmobi/media/gq;

    .line 8
    iput-object p7, p0, Lcom/inmobi/media/m8;->d:Ljava/lang/String;

    .line 25
    new-instance p1, Lcom/inmobi/media/ad;

    invoke-direct {p1}, Lcom/inmobi/media/ad;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/m8;->e:Lcom/inmobi/media/ad;

    .line 26
    invoke-virtual {p3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p2, p0, Lcom/inmobi/media/m8;->f:Landroid/content/Context;

    .line 27
    instance-of p2, p3, Landroid/app/Activity;

    const/4 p7, 0x0

    if-eqz p2, :cond_0

    move-object v0, p3

    check-cast v0, Landroid/app/Activity;

    goto :goto_0

    :cond_0
    move-object v0, p7

    :goto_0
    if-eqz v0, :cond_1

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    move-object v1, p7

    :goto_1
    iput-object v1, p0, Lcom/inmobi/media/m8;->g:Ljava/lang/ref/WeakReference;

    if-eqz p2, :cond_2

    .line 28
    check-cast p3, Landroid/app/Activity;

    goto :goto_2

    :cond_2
    move-object p3, p7

    :goto_2
    if-eqz p3, :cond_3

    invoke-virtual {p3}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object p7

    :cond_3
    iput-object p7, p0, Lcom/inmobi/media/m8;->h:Landroid/app/Application;

    .line 31
    new-instance p2, Lcom/inmobi/media/bd;

    invoke-direct {p2, p4, p6}, Lcom/inmobi/media/bd;-><init>(Lcom/inmobi/media/m60;Lcom/inmobi/media/gq;)V

    iput-object p2, p0, Lcom/inmobi/media/m8;->i:Lcom/inmobi/media/bd;

    .line 35
    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/inmobi/media/m8;->k:Ljava/lang/ref/WeakReference;

    .line 36
    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p5}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/inmobi/media/m8;->l:Ljava/lang/ref/WeakReference;

    .line 37
    iput-object p0, p1, Lcom/inmobi/media/ad;->c:Lcom/inmobi/media/m8;

    if-eqz p7, :cond_4

    .line 38
    invoke-virtual {p7, p0}, Landroid/app/Application;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    :cond_4
    if-eqz p7, :cond_5

    .line 39
    invoke-virtual {p7, p0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    :cond_5
    return-void
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/i8;)Landroidx/browser/customtabs/CustomTabsIntent$Builder;
    .locals 8

    .line 82
    new-instance v0, Landroidx/browser/customtabs/CustomTabsIntent$Builder;

    iget-object v1, p0, Lcom/inmobi/media/m8;->e:Lcom/inmobi/media/ad;

    .line 83
    iget-object v2, v1, Lcom/inmobi/media/ad;->d:Landroidx/browser/customtabs/CustomTabsSession;

    if-nez v2, :cond_1

    .line 84
    iget-object v2, v1, Lcom/inmobi/media/ad;->a:Landroidx/browser/customtabs/CustomTabsClient;

    if-eqz v2, :cond_0

    new-instance v3, Lcom/inmobi/media/zc;

    invoke-direct {v3, v1}, Lcom/inmobi/media/zc;-><init>(Lcom/inmobi/media/ad;)V

    invoke-virtual {v2, v3}, Landroidx/browser/customtabs/CustomTabsClient;->newSession(Landroidx/browser/customtabs/CustomTabsCallback;)Landroidx/browser/customtabs/CustomTabsSession;

    move-result-object v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 104
    :goto_0
    iput-object v2, v1, Lcom/inmobi/media/ad;->d:Landroidx/browser/customtabs/CustomTabsSession;

    .line 105
    :cond_1
    invoke-direct {v0, v2}, Landroidx/browser/customtabs/CustomTabsIntent$Builder;-><init>(Landroidx/browser/customtabs/CustomTabsSession;)V

    const/4 v1, 0x2

    .line 106
    invoke-virtual {v0, v1}, Landroidx/browser/customtabs/CustomTabsIntent$Builder;->setCloseButtonPosition(I)Landroidx/browser/customtabs/CustomTabsIntent$Builder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    .line 109
    :try_start_0
    invoke-virtual {v0, v1}, Landroidx/browser/customtabs/CustomTabsIntent$Builder;->setShareState(I)Landroidx/browser/customtabs/CustomTabsIntent$Builder;

    .line 110
    invoke-virtual {v0, v2}, Landroidx/browser/customtabs/CustomTabsIntent$Builder;->setShowTitle(Z)Landroidx/browser/customtabs/CustomTabsIntent$Builder;

    .line 111
    invoke-virtual {v0, v2}, Landroidx/browser/customtabs/CustomTabsIntent$Builder;->setDownloadButtonEnabled(Z)Landroidx/browser/customtabs/CustomTabsIntent$Builder;

    .line 112
    invoke-virtual {v0, v2}, Landroidx/browser/customtabs/CustomTabsIntent$Builder;->setBookmarksButtonEnabled(Z)Landroidx/browser/customtabs/CustomTabsIntent$Builder;

    move-result-object v3

    .line 113
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    .line 116
    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Error while setting custom tab intent properties: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 117
    :goto_1
    iget-boolean v3, p1, Lcom/inmobi/media/i8;->b:Z

    if-eqz v3, :cond_7

    .line 118
    iget-object v3, p0, Lcom/inmobi/media/m8;->f:Landroid/content/Context;

    sget v4, Lcom/inmobi/ads/R$drawable;->im_close_transparent:I

    .line 119
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 626
    invoke-static {v3, v4}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 627
    instance-of v4, v3, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v4, :cond_2

    .line 628
    check-cast v3, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v3}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_3

    :cond_2
    const/16 v4, 0x18

    if-eqz v3, :cond_3

    .line 630
    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v5

    goto :goto_2

    :cond_3
    move v5, v4

    :goto_2
    if-eqz v3, :cond_4

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v4

    .line 692
    :cond_4
    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 694
    invoke-static {v5, v4, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 695
    new-instance v5, Landroid/graphics/Canvas;

    invoke-direct {v5, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    if-eqz v3, :cond_5

    .line 696
    invoke-virtual {v5}, Landroid/graphics/Canvas;->getWidth()I

    move-result v6

    invoke-virtual {v5}, Landroid/graphics/Canvas;->getHeight()I

    move-result v7

    invoke-virtual {v3, v2, v2, v6, v7}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_5
    if-eqz v3, :cond_6

    .line 697
    invoke-virtual {v3, v5}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_6
    move-object v2, v4

    .line 698
    :goto_3
    invoke-virtual {v0, v2}, Landroidx/browser/customtabs/CustomTabsIntent$Builder;->setCloseButtonIcon(Landroid/graphics/Bitmap;)Landroidx/browser/customtabs/CustomTabsIntent$Builder;

    .line 701
    :cond_7
    invoke-static {}, Lcom/inmobi/media/ie;->h()Lcom/inmobi/media/ke;

    move-result-object v2

    .line 702
    invoke-static {}, Lcom/inmobi/media/ie;->g()B

    move-result v3

    invoke-static {v3}, Lcom/inmobi/media/xz;->a(B)Lcom/inmobi/media/wz;

    move-result-object v3

    .line 703
    sget-object v4, Lcom/inmobi/media/wz;->b:Lcom/inmobi/media/wz;

    if-eq v3, v4, :cond_9

    sget-object v4, Lcom/inmobi/media/wz;->d:Lcom/inmobi/media/wz;

    if-ne v3, v4, :cond_8

    goto :goto_4

    .line 704
    :cond_8
    iget v3, v2, Lcom/inmobi/media/ke;->b:I

    int-to-float v3, v3

    .line 705
    iget p1, p1, Lcom/inmobi/media/i8;->a:F

    mul-float/2addr v3, p1

    float-to-int p1, v3

    int-to-float p1, p1

    .line 706
    iget v2, v2, Lcom/inmobi/media/ke;->c:F

    mul-float/2addr p1, v2

    float-to-int p1, p1

    .line 707
    invoke-virtual {v0, p1, v1}, Landroidx/browser/customtabs/CustomTabsIntent$Builder;->setInitialActivityHeightPx(II)Landroidx/browser/customtabs/CustomTabsIntent$Builder;

    goto :goto_5

    .line 708
    :cond_9
    :goto_4
    iget v1, v2, Lcom/inmobi/media/ke;->a:I

    int-to-float v1, v1

    .line 709
    iget p1, p1, Lcom/inmobi/media/i8;->a:F

    mul-float/2addr v1, p1

    float-to-int p1, v1

    int-to-float v1, p1

    .line 710
    iget v2, v2, Lcom/inmobi/media/ke;->c:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    .line 711
    invoke-virtual {v0, v1}, Landroidx/browser/customtabs/CustomTabsIntent$Builder;->setInitialActivityWidthPx(I)Landroidx/browser/customtabs/CustomTabsIntent$Builder;

    .line 712
    invoke-virtual {v0, p1}, Landroidx/browser/customtabs/CustomTabsIntent$Builder;->setActivitySideSheetBreakpointDp(I)Landroidx/browser/customtabs/CustomTabsIntent$Builder;

    :goto_5
    const/4 p1, 0x1

    .line 719
    invoke-virtual {v0, p1}, Landroidx/browser/customtabs/CustomTabsIntent$Builder;->setUrlBarHidingEnabled(Z)Landroidx/browser/customtabs/CustomTabsIntent$Builder;

    return-object v0
.end method

.method public final a()Lcom/inmobi/media/f80;
    .locals 4

    .line 1
    new-instance v0, Lcom/inmobi/media/f80;

    .line 2
    new-instance v1, Lcom/inmobi/media/j8;

    invoke-direct {v1, p0}, Lcom/inmobi/media/j8;-><init>(Lcom/inmobi/media/m8;)V

    .line 11
    new-instance v2, Lcom/inmobi/media/k8;

    invoke-direct {v2}, Lcom/inmobi/media/k8;-><init>()V

    .line 17
    new-instance v3, Lcom/inmobi/media/l8;

    invoke-direct {v3, p0}, Lcom/inmobi/media/l8;-><init>(Lcom/inmobi/media/m8;)V

    .line 18
    invoke-direct {v0, v1, v2, v3}, Lcom/inmobi/media/f80;-><init>(Lcom/inmobi/media/j8;Lcom/inmobi/media/k8;Lcom/inmobi/media/l8;)V

    return-object v0
.end method

.method public final a(IIIII)V
    .locals 4

    .line 720
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Custom Tabs layout: left="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", top="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", right="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bottom="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 721
    iget-object v0, p0, Lcom/inmobi/media/m8;->k:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/m60;

    if-eqz v0, :cond_1

    .line 722
    iget-object v1, v0, Lcom/inmobi/media/m60;->a:Lcom/inmobi/media/b70;

    .line 723
    iget-object v1, v1, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v1, :cond_0

    .line 724
    sget-object v2, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    .line 725
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v1, Lcom/inmobi/media/bm;

    const-string v3, "onCCTLayout"

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 726
    :cond_0
    iget-object v0, v0, Lcom/inmobi/media/m60;->a:Lcom/inmobi/media/b70;

    .line 727
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 728
    const-string v2, "event"

    const-string v3, "customTabLayout"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 731
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 732
    invoke-static {p1}, Lcom/inmobi/media/ba;->a(I)I

    move-result p1

    const-string v3, "left"

    invoke-virtual {v2, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 733
    invoke-static {p2}, Lcom/inmobi/media/ba;->a(I)I

    move-result p1

    const-string p2, "top"

    invoke-virtual {v2, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 734
    invoke-static {p3}, Lcom/inmobi/media/ba;->a(I)I

    move-result p1

    const-string p2, "right"

    invoke-virtual {v2, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 735
    invoke-static {p4}, Lcom/inmobi/media/ba;->a(I)I

    move-result p1

    const-string p2, "bottom"

    invoke-virtual {v2, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 736
    const-string p1, "state"

    invoke-virtual {v2, p1, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 737
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 738
    const-string p1, "layout"

    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 739
    invoke-virtual {v0, v1}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;)V

    :cond_1
    return-void
.end method

.method public final a(Landroid/net/Uri;)V
    .locals 8

    .line 19
    invoke-virtual {p0}, Lcom/inmobi/media/m8;->c()Landroid/content/Context;

    move-result-object v1

    .line 20
    iget-object v0, p0, Lcom/inmobi/media/m8;->b:Lcom/inmobi/media/i8;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    instance-of v4, v1, Landroid/app/Activity;

    if-eqz v4, :cond_2

    .line 22
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/inmobi/media/m8;->a(Lcom/inmobi/media/i8;)Landroidx/browser/customtabs/CustomTabsIntent$Builder;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 24
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Error while opening partial tab: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 25
    new-instance v0, Landroidx/browser/customtabs/CustomTabsIntent$Builder;

    iget-object v4, p0, Lcom/inmobi/media/m8;->e:Lcom/inmobi/media/ad;

    .line 26
    iget-object v5, v4, Lcom/inmobi/media/ad;->d:Landroidx/browser/customtabs/CustomTabsSession;

    if-nez v5, :cond_1

    .line 27
    iget-object v5, v4, Lcom/inmobi/media/ad;->a:Landroidx/browser/customtabs/CustomTabsClient;

    if-eqz v5, :cond_0

    new-instance v2, Lcom/inmobi/media/zc;

    invoke-direct {v2, v4}, Lcom/inmobi/media/zc;-><init>(Lcom/inmobi/media/ad;)V

    invoke-virtual {v5, v2}, Landroidx/browser/customtabs/CustomTabsClient;->newSession(Landroidx/browser/customtabs/CustomTabsCallback;)Landroidx/browser/customtabs/CustomTabsSession;

    move-result-object v2

    .line 47
    :cond_0
    iput-object v2, v4, Lcom/inmobi/media/ad;->d:Landroidx/browser/customtabs/CustomTabsSession;

    move-object v5, v2

    .line 48
    :cond_1
    invoke-direct {v0, v5}, Landroidx/browser/customtabs/CustomTabsIntent$Builder;-><init>(Landroidx/browser/customtabs/CustomTabsSession;)V

    .line 49
    invoke-virtual {v0, v3}, Landroidx/browser/customtabs/CustomTabsIntent$Builder;->setUrlBarHidingEnabled(Z)Landroidx/browser/customtabs/CustomTabsIntent$Builder;

    goto :goto_0

    .line 50
    :cond_2
    new-instance v0, Landroidx/browser/customtabs/CustomTabsIntent$Builder;

    iget-object v4, p0, Lcom/inmobi/media/m8;->e:Lcom/inmobi/media/ad;

    .line 51
    iget-object v5, v4, Lcom/inmobi/media/ad;->d:Landroidx/browser/customtabs/CustomTabsSession;

    if-nez v5, :cond_4

    .line 52
    iget-object v5, v4, Lcom/inmobi/media/ad;->a:Landroidx/browser/customtabs/CustomTabsClient;

    if-eqz v5, :cond_3

    new-instance v2, Lcom/inmobi/media/zc;

    invoke-direct {v2, v4}, Lcom/inmobi/media/zc;-><init>(Lcom/inmobi/media/ad;)V

    invoke-virtual {v5, v2}, Landroidx/browser/customtabs/CustomTabsClient;->newSession(Landroidx/browser/customtabs/CustomTabsCallback;)Landroidx/browser/customtabs/CustomTabsSession;

    move-result-object v2

    .line 72
    :cond_3
    iput-object v2, v4, Lcom/inmobi/media/ad;->d:Landroidx/browser/customtabs/CustomTabsSession;

    move-object v5, v2

    .line 73
    :cond_4
    invoke-direct {v0, v5}, Landroidx/browser/customtabs/CustomTabsIntent$Builder;-><init>(Landroidx/browser/customtabs/CustomTabsSession;)V

    .line 74
    invoke-virtual {v0, v3}, Landroidx/browser/customtabs/CustomTabsIntent$Builder;->setUrlBarHidingEnabled(Z)Landroidx/browser/customtabs/CustomTabsIntent$Builder;

    .line 75
    :goto_0
    invoke-virtual {v0}, Landroidx/browser/customtabs/CustomTabsIntent$Builder;->build()Landroidx/browser/customtabs/CustomTabsIntent;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 77
    iget-object v0, p0, Lcom/inmobi/media/m8;->k:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/inmobi/media/m60;

    .line 78
    iget-object v5, p0, Lcom/inmobi/media/m8;->c:Lcom/inmobi/media/gq;

    .line 79
    iget-object v0, p0, Lcom/inmobi/media/m8;->l:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object v6, v0

    check-cast v6, Lcom/inmobi/media/f50;

    .line 80
    iget-object v7, p0, Lcom/inmobi/media/m8;->d:Ljava/lang/String;

    move-object v3, p1

    .line 81
    invoke-static/range {v1 .. v7}, Lcom/inmobi/media/xc;->a(Landroid/content/Context;Landroidx/browser/customtabs/CustomTabsIntent;Landroid/net/Uri;Lcom/inmobi/media/m60;Lcom/inmobi/media/gq;Lcom/inmobi/media/f50;Ljava/lang/String;)V

    return-void
.end method

.method public final b()V
    .locals 4

    .line 1
    iget-boolean v0, p0, Lcom/inmobi/media/m8;->n:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 4
    iput-boolean v0, p0, Lcom/inmobi/media/m8;->n:Z

    .line 5
    iget-object v0, p0, Lcom/inmobi/media/m8;->e:Lcom/inmobi/media/ad;

    iget-object v1, p0, Lcom/inmobi/media/m8;->f:Landroid/content/Context;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 122
    iget-object v2, v0, Lcom/inmobi/media/ad;->b:Lcom/inmobi/media/yc;

    if-eqz v2, :cond_1

    .line 123
    :try_start_0
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 124
    invoke-virtual {v1, v2}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 125
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 126
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 128
    :goto_0
    invoke-static {v1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    .line 130
    invoke-static {v1}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    :cond_1
    const/4 v1, 0x0

    .line 132
    iput-object v1, v0, Lcom/inmobi/media/ad;->a:Landroidx/browser/customtabs/CustomTabsClient;

    .line 133
    iput-object v1, v0, Lcom/inmobi/media/ad;->d:Landroidx/browser/customtabs/CustomTabsSession;

    .line 134
    iput-object v1, v0, Lcom/inmobi/media/ad;->b:Lcom/inmobi/media/yc;

    .line 135
    iput-object v1, v0, Lcom/inmobi/media/ad;->c:Lcom/inmobi/media/m8;

    .line 136
    iget-object v0, p0, Lcom/inmobi/media/m8;->h:Landroid/app/Application;

    if-eqz v0, :cond_2

    invoke-virtual {v0, p0}, Landroid/app/Application;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 137
    :cond_2
    iget-object v0, p0, Lcom/inmobi/media/m8;->g:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->clear()V

    .line 138
    :cond_3
    iget-object v0, p0, Lcom/inmobi/media/m8;->k:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->clear()V

    .line 139
    iget-object v0, p0, Lcom/inmobi/media/m8;->l:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->clear()V

    return-void
.end method

.method public final c()Landroid/content/Context;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/m8;->g:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 2
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_1

    return-object v0

    .line 5
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/m8;->f:Landroid/content/Context;

    return-object v0
.end method

.method public final onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final onActivityDestroyed(Landroid/app/Activity;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/m8;->g:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 2
    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    return-void

    .line 3
    :cond_2
    :goto_1
    invoke-virtual {p0}, Lcom/inmobi/media/m8;->b()V

    return-void
.end method

.method public final onActivityPaused(Landroid/app/Activity;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final onActivityResumed(Landroid/app/Activity;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-boolean v0, p0, Lcom/inmobi/media/m8;->n:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/inmobi/media/m8;->m:Z

    if-eqz v0, :cond_2

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/m8;->g:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 3
    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 4
    :cond_1
    invoke-virtual {p0}, Lcom/inmobi/media/m8;->b()V

    :cond_2
    return-void
.end method

.method public final onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final onActivityStopped(Landroid/app/Activity;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method
