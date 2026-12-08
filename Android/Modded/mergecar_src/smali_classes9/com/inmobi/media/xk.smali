.class public final Lcom/inmobi/media/xk;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/zz;


# instance fields
.field public final a:Ljava/lang/ref/WeakReference;

.field public b:Lcom/inmobi/media/j0;

.field public c:Lcom/inmobi/media/th;

.field public d:Landroid/widget/RelativeLayout;

.field public e:Lcom/inmobi/media/pe;

.field public f:Lcom/inmobi/media/wz;

.field public g:F

.field public h:Lcom/inmobi/media/am;

.field public final i:Lcom/inmobi/media/wk;

.field public final j:Lcom/inmobi/media/vk;


# direct methods
.method public constructor <init>(Lcom/inmobi/ads/rendering/InMobiAdActivity;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/inmobi/media/xk;->a:Ljava/lang/ref/WeakReference;

    .line 15
    invoke-static {}, Lcom/inmobi/media/ie;->g()B

    move-result p1

    invoke-static {p1}, Lcom/inmobi/media/xz;->a(B)Lcom/inmobi/media/wz;

    move-result-object p1

    iput-object p1, p0, Lcom/inmobi/media/xk;->f:Lcom/inmobi/media/wz;

    const/high16 p1, 0x3f800000    # 1.0f

    .line 20
    iput p1, p0, Lcom/inmobi/media/xk;->g:F

    .line 23
    new-instance p1, Lcom/inmobi/media/wk;

    invoke-direct {p1, p0}, Lcom/inmobi/media/wk;-><init>(Lcom/inmobi/media/xk;)V

    iput-object p1, p0, Lcom/inmobi/media/xk;->i:Lcom/inmobi/media/wk;

    .line 42
    new-instance p1, Lcom/inmobi/media/vk;

    invoke-direct {p1, p0}, Lcom/inmobi/media/vk;-><init>(Lcom/inmobi/media/xk;)V

    iput-object p1, p0, Lcom/inmobi/media/xk;->j:Lcom/inmobi/media/vk;

    return-void
.end method

.method public static final a(Lcom/inmobi/media/pe;)V
    .locals 0

    .line 214
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/ViewParent;->requestLayout()V

    return-void
.end method

.method public static final a(Lcom/inmobi/media/xk;)V
    .locals 3

    const/high16 v0, 0x3f800000    # 1.0f

    .line 207
    iput v0, p0, Lcom/inmobi/media/xk;->g:F

    .line 208
    iget-object v1, p0, Lcom/inmobi/media/xk;->c:Lcom/inmobi/media/th;

    if-eqz v1, :cond_0

    .line 209
    iput v0, v1, Lcom/inmobi/media/th;->c:F

    .line 210
    invoke-virtual {v1}, Lcom/inmobi/media/th;->c()V

    .line 212
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/xk;->e:Lcom/inmobi/media/pe;

    if-eqz v0, :cond_1

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 213
    :cond_1
    invoke-virtual {p0}, Lcom/inmobi/media/xk;->d()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 4

    .line 133
    iget-object v0, p0, Lcom/inmobi/media/xk;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const v1, 0x1020002

    .line 139
    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    const v2, 0xffef

    if-eqz v1, :cond_1

    .line 141
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/RelativeLayout;

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_2

    :goto_1
    return-void

    .line 147
    :cond_2
    new-instance v3, Landroid/widget/RelativeLayout;

    invoke-direct {v3, v0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 148
    invoke-virtual {v3, v2}, Landroid/view/View;->setId(I)V

    const/4 v0, 0x0

    .line 149
    invoke-virtual {v3, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 150
    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 153
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v0, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 154
    invoke-virtual {v1, v3, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public final a(II)V
    .locals 4

    .line 215
    iget-object v0, p0, Lcom/inmobi/media/xk;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-nez v0, :cond_0

    goto :goto_1

    .line 216
    :cond_0
    iget-object v1, p0, Lcom/inmobi/media/xk;->f:Lcom/inmobi/media/wz;

    invoke-static {v1}, Lcom/inmobi/media/xz;->b(Lcom/inmobi/media/wz;)Z

    move-result v1

    .line 217
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setEmbeddedBrowserWidthHeight {width:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", height:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "} Landscape:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 218
    iget-object v1, p0, Lcom/inmobi/media/xk;->f:Lcom/inmobi/media/wz;

    invoke-static {v1}, Lcom/inmobi/media/xz;->b(Lcom/inmobi/media/wz;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 219
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, p1, p2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 p1, 0xb

    .line 220
    invoke-virtual {v1, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    goto :goto_0

    .line 222
    :cond_1
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, p1, p2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 p1, 0xc

    .line 223
    invoke-virtual {v1, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    :goto_0
    const p1, 0x1020002

    .line 226
    invoke-virtual {v0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    const p2, 0xffef

    .line 228
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    .line 229
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const p2, 0xffee

    .line 230
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout;

    .line 231
    iget-object v0, p0, Lcom/inmobi/media/xk;->e:Lcom/inmobi/media/pe;

    if-eqz p2, :cond_2

    if-eqz v0, :cond_3

    .line 232
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_2
    if-eqz v0, :cond_3

    .line 235
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public final a(Landroid/content/Intent;Landroid/util/SparseArray;)V
    .locals 6

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    const-string v0, "com.inmobi.ads.rendering.InMobiAdActivity.EXTRA_AD_CONTAINER_INDEX"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_21

    const/4 v1, -0x1

    .line 2
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 3
    invoke-virtual {p2, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/inmobi/media/j0;

    if-nez p2, :cond_1

    .line 5
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Failed to find ad container with key: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 6
    iget-object p1, p0, Lcom/inmobi/media/xk;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    .line 7
    instance-of p2, p1, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    if-nez p2, :cond_0

    goto/16 :goto_8

    .line 11
    :cond_0
    check-cast p1, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    .line 12
    invoke-virtual {p1}, Lcom/inmobi/ads/rendering/InMobiAdActivity;->b()V

    return-void

    .line 13
    :cond_1
    const-string v0, "com.inmobi.ads.rendering.InMobiAdActivity.EXTRA_AD_CONTAINER_TYPE"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_4

    .line 18
    check-cast p2, Lcom/inmobi/media/b70;

    invoke-virtual {p2}, Lcom/inmobi/media/b70;->getFullScreenEventsListener()Lcom/inmobi/media/i0;

    move-result-object p1

    if-eqz p1, :cond_2

    check-cast p1, Lcom/inmobi/media/u60;

    invoke-virtual {p1}, Lcom/inmobi/media/u60;->a()V

    .line 19
    :cond_2
    iget-object p1, p0, Lcom/inmobi/media/xk;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    .line 20
    instance-of p2, p1, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    if-nez p2, :cond_3

    goto/16 :goto_8

    .line 24
    :cond_3
    check-cast p1, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    .line 25
    invoke-virtual {p1}, Lcom/inmobi/ads/rendering/InMobiAdActivity;->b()V

    return-void

    .line 26
    :cond_4
    const-string v2, "com.inmobi.ads.rendering.InMobiAdActivity.EXTRA_AD_ACTIVITY_IS_FULL_SCREEN"

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    const/4 v2, 0x0

    if-eqz p1, :cond_10

    .line 31
    iget-object p1, p0, Lcom/inmobi/media/xk;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    instance-of p1, p1, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    if-eqz p1, :cond_10

    iget-object p1, p0, Lcom/inmobi/media/xk;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    .line 32
    iget-boolean p1, p1, Lcom/inmobi/ads/rendering/InMobiAdActivity;->g:Z

    if-nez p1, :cond_10

    .line 33
    iget-object p1, p0, Lcom/inmobi/media/xk;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    const/4 v3, 0x1

    .line 34
    iput-boolean v3, p1, Lcom/inmobi/ads/rendering/InMobiAdActivity;->g:Z

    .line 35
    instance-of p1, p2, Lcom/inmobi/media/b70;

    if-nez p1, :cond_5

    move p1, v1

    goto :goto_0

    .line 38
    :cond_5
    move-object p1, p2

    check-cast p1, Lcom/inmobi/media/b70;

    .line 39
    iget-boolean p1, p1, Lcom/inmobi/media/b70;->Z0:Z

    :goto_0
    if-eqz p1, :cond_f

    .line 40
    iget-object p1, p0, Lcom/inmobi/media/xk;->h:Lcom/inmobi/media/am;

    if-eqz p1, :cond_6

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v4, "InMobiActivityViewHandler"

    const-string v5, "showInImmersiveMode"

    invoke-virtual {p1, v4, v5}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    :cond_6
    iget-object p1, p0, Lcom/inmobi/media/xk;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    instance-of v4, p1, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    if-eqz v4, :cond_7

    check-cast p1, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    goto :goto_1

    :cond_7
    move-object p1, v2

    :goto_1
    if-nez p1, :cond_8

    goto/16 :goto_3

    .line 42
    :cond_8
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-nez p1, :cond_9

    goto/16 :goto_3

    .line 43
    :cond_9
    sget-object v4, Lcom/inmobi/media/ud;->a:Lcom/inmobi/media/ud;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/inmobi/media/ud;->t()Z

    move-result v4

    if-eqz v4, :cond_a

    .line 44
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    const/4 v4, 0x3

    .line 45
    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 46
    invoke-virtual {p1, v3}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 47
    invoke-static {p1, v1}, Landroidx/core/view/WindowCompat;->setDecorFitsSystemWindows(Landroid/view/Window;Z)V

    goto :goto_2

    .line 48
    :cond_a
    invoke-static {}, Lcom/inmobi/media/ud;->r()Z

    move-result v4

    if-eqz v4, :cond_b

    .line 49
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v4

    .line 50
    iput v3, v4, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 51
    invoke-virtual {p1, v4}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 52
    invoke-static {p1, v1}, Landroidx/core/view/WindowCompat;->setDecorFitsSystemWindows(Landroid/view/Window;Z)V

    .line 53
    :cond_b
    :goto_2
    invoke-static {}, Lcom/inmobi/media/ud;->t()Z

    move-result v1

    if-eqz v1, :cond_e

    .line 54
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-static {p1, v1}, Landroidx/core/view/WindowCompat;->getInsetsController(Landroid/view/Window;Landroid/view/View;)Landroidx/core/view/WindowInsetsControllerCompat;

    move-result-object p1

    if-eqz p1, :cond_c

    const/4 v1, 0x2

    .line 55
    invoke-virtual {p1, v1}, Landroidx/core/view/WindowInsetsControllerCompat;->setSystemBarsBehavior(I)V

    :cond_c
    if-eqz p1, :cond_d

    .line 59
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->systemBars()I

    move-result v1

    invoke-virtual {p1, v1}, Landroidx/core/view/WindowInsetsControllerCompat;->hide(I)V

    :cond_d
    if-eqz p1, :cond_10

    .line 60
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->displayCutout()I

    move-result v1

    invoke-virtual {p1, v1}, Landroidx/core/view/WindowInsetsControllerCompat;->hide(I)V

    goto :goto_3

    .line 61
    :cond_e
    invoke-static {}, Lcom/inmobi/media/ud;->w()Z

    move-result v1

    if-eqz v1, :cond_10

    .line 64
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const/16 v1, 0x1606

    invoke-virtual {p1, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    goto :goto_3

    .line 65
    :cond_f
    iget-object p1, p0, Lcom/inmobi/media/xk;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    if-eqz p1, :cond_10

    .line 66
    :try_start_0
    invoke-virtual {p1, v3}, Landroid/app/Activity;->requestWindowFeature(I)Z

    .line 67
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v1, 0x400

    invoke-virtual {p1, v1, v1}, Landroid/view/Window;->setFlags(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_10
    :goto_3
    const/16 p1, 0xc8

    if-ne p1, v0, :cond_11

    .line 68
    move-object p1, p2

    check-cast p1, Lcom/inmobi/media/b70;

    invoke-virtual {p1}, Lcom/inmobi/media/b70;->getMarkupType()Ljava/lang/String;

    move-result-object p1

    const-string v1, "html"

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    :cond_11
    const/16 p1, 0xca

    if-ne p1, v0, :cond_12

    .line 69
    move-object p1, p2

    check-cast p1, Lcom/inmobi/media/b70;

    invoke-virtual {p1}, Lcom/inmobi/media/b70;->getMarkupType()Ljava/lang/String;

    move-result-object p1

    const-string v1, "htmlUrl"

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    :cond_12
    const/16 p1, 0xc9

    if-ne p1, v0, :cond_16

    .line 70
    move-object p1, p2

    check-cast p1, Lcom/inmobi/media/b70;

    invoke-virtual {p1}, Lcom/inmobi/media/b70;->getMarkupType()Ljava/lang/String;

    move-result-object p1

    const-string v0, "inmobiJson"

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_16

    .line 71
    :cond_13
    check-cast p2, Lcom/inmobi/media/b70;

    invoke-virtual {p2}, Lcom/inmobi/media/b70;->getFullScreenEventsListener()Lcom/inmobi/media/i0;

    move-result-object p1

    if-eqz p1, :cond_14

    check-cast p1, Lcom/inmobi/media/u60;

    invoke-virtual {p1}, Lcom/inmobi/media/u60;->a()V

    .line 72
    :cond_14
    iget-object p1, p0, Lcom/inmobi/media/xk;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    .line 73
    instance-of p2, p1, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    if-nez p2, :cond_15

    goto/16 :goto_8

    .line 77
    :cond_15
    check-cast p1, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    .line 78
    invoke-virtual {p1}, Lcom/inmobi/ads/rendering/InMobiAdActivity;->b()V

    goto/16 :goto_8

    .line 79
    :cond_16
    :try_start_1
    iput-object p2, p0, Lcom/inmobi/media/xk;->b:Lcom/inmobi/media/j0;

    .line 80
    iget-object p1, p0, Lcom/inmobi/media/xk;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    move-object v0, p2

    check-cast v0, Lcom/inmobi/media/b70;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/b70;->setFullScreenActivityContext(Landroid/app/Activity;)V

    .line 81
    invoke-virtual {p0}, Lcom/inmobi/media/xk;->a()V

    .line 82
    iget-object p1, p0, Lcom/inmobi/media/xk;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    const v0, 0xfffe

    if-nez p1, :cond_17

    goto :goto_4

    .line 88
    :cond_17
    new-instance v1, Landroid/widget/RelativeLayout;

    invoke-direct {v1, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 89
    invoke-virtual {v1, v0}, Landroid/view/View;->setId(I)V

    .line 90
    iput-object v1, p0, Lcom/inmobi/media/xk;->d:Landroid/widget/RelativeLayout;

    .line 91
    :goto_4
    invoke-virtual {p0, p2}, Lcom/inmobi/media/xk;->a(Lcom/inmobi/media/j0;)V

    .line 92
    iget-object p1, p0, Lcom/inmobi/media/xk;->c:Lcom/inmobi/media/th;

    if-eqz p1, :cond_18

    invoke-virtual {p1}, Lcom/inmobi/media/th;->d()V

    .line 93
    :cond_18
    iget-object p1, p0, Lcom/inmobi/media/xk;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    if-nez p1, :cond_19

    goto :goto_6

    :cond_19
    const v1, 0x1020002

    .line 102
    invoke-virtual {p1, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    if-eqz p1, :cond_1a

    const v1, 0xffef

    .line 104
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    goto :goto_5

    :cond_1a
    move-object p1, v2

    .line 105
    :goto_5
    iget-object v1, p0, Lcom/inmobi/media/xk;->d:Landroid/widget/RelativeLayout;

    if-eqz v1, :cond_1d

    if-nez p1, :cond_1b

    goto :goto_6

    .line 106
    :cond_1b
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_1c

    .line 108
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 109
    :cond_1c
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 110
    iget-object p1, p0, Lcom/inmobi/media/xk;->c:Lcom/inmobi/media/th;

    if-eqz p1, :cond_1d

    invoke-virtual {p1}, Lcom/inmobi/media/th;->c()V

    .line 111
    :cond_1d
    :goto_6
    instance-of p1, p2, Lcom/inmobi/media/b70;

    if-eqz p1, :cond_1e

    .line 112
    move-object p1, p2

    check-cast p1, Lcom/inmobi/media/b70;

    iget-object v0, p0, Lcom/inmobi/media/xk;->j:Lcom/inmobi/media/vk;

    invoke-virtual {p1, v0}, Lcom/inmobi/media/b70;->setEmbeddedBrowserJsCallbacks(Lcom/inmobi/media/re;)V

    .line 113
    :cond_1e
    instance-of p1, p2, Lcom/inmobi/media/b70;

    if-eqz p1, :cond_22

    .line 114
    iget-object p1, p0, Lcom/inmobi/media/xk;->e:Lcom/inmobi/media/pe;

    if-eqz p1, :cond_22

    move-object v0, p2

    check-cast v0, Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getListener()Lcom/inmobi/media/d70;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/inmobi/media/pe;->setUserLeftApplicationListener(Lcom/inmobi/media/kg0;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_8

    :catch_1
    move-exception p1

    .line 115
    check-cast p2, Lcom/inmobi/media/b70;

    invoke-virtual {p2, v2}, Lcom/inmobi/media/b70;->setFullScreenActivityContext(Landroid/app/Activity;)V

    .line 116
    invoke-virtual {p2}, Lcom/inmobi/media/b70;->getFullScreenEventsListener()Lcom/inmobi/media/i0;

    move-result-object p2

    if-eqz p2, :cond_1f

    check-cast p2, Lcom/inmobi/media/u60;

    invoke-virtual {p2}, Lcom/inmobi/media/u60;->a()V

    .line 117
    :cond_1f
    iget-object p2, p0, Lcom/inmobi/media/xk;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/Activity;

    .line 118
    instance-of v0, p2, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    if-nez v0, :cond_20

    goto :goto_7

    .line 122
    :cond_20
    check-cast p2, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    .line 123
    invoke-virtual {p2}, Lcom/inmobi/ads/rendering/InMobiAdActivity;->b()V

    .line 124
    :goto_7
    sget-object p2, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    .line 125
    invoke-static {p1}, Lcom/inmobi/media/wl;->a(Ljava/lang/Exception;)V

    goto :goto_8

    .line 126
    :cond_21
    iget-object p1, p0, Lcom/inmobi/media/xk;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    .line 127
    instance-of p2, p1, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    if-nez p2, :cond_23

    :cond_22
    :goto_8
    return-void

    .line 131
    :cond_23
    check-cast p1, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    .line 132
    invoke-virtual {p1}, Lcom/inmobi/ads/rendering/InMobiAdActivity;->b()V

    return-void
.end method

.method public final a(Lcom/inmobi/media/j0;)V
    .locals 3

    .line 155
    iget-object v0, p0, Lcom/inmobi/media/xk;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-nez v0, :cond_0

    goto :goto_0

    .line 161
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/xk;->d:Landroid/widget/RelativeLayout;

    if-nez v0, :cond_1

    :goto_0
    return-void

    .line 167
    :cond_1
    check-cast p1, Lcom/inmobi/media/b70;

    invoke-virtual {p1}, Lcom/inmobi/media/b70;->getMarkupType()Ljava/lang/String;

    move-result-object v1

    .line 168
    const-string v2, "html"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "htmlUrl"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    .line 173
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "InMobiActivityViewHandler: Unknown Markup type"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 174
    :cond_3
    :goto_1
    new-instance v1, Lcom/inmobi/media/th;

    iget-object v2, p0, Lcom/inmobi/media/xk;->a:Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v2, p1, v0}, Lcom/inmobi/media/th;-><init>(Ljava/lang/ref/WeakReference;Lcom/inmobi/media/b70;Landroid/widget/RelativeLayout;)V

    .line 175
    iput-object v1, p0, Lcom/inmobi/media/xk;->c:Lcom/inmobi/media/th;

    .line 186
    iget-object v0, p0, Lcom/inmobi/media/xk;->f:Lcom/inmobi/media/wz;

    invoke-virtual {v1, v0}, Lcom/inmobi/media/th;->a(Lcom/inmobi/media/wz;)V

    .line 187
    iget v0, p0, Lcom/inmobi/media/xk;->g:F

    .line 188
    iput v0, v1, Lcom/inmobi/media/th;->c:F

    .line 189
    iget-boolean p1, p1, Lcom/inmobi/media/b70;->Z0:Z

    .line 190
    iput-boolean p1, v1, Lcom/inmobi/media/th;->d:Z

    return-void
.end method

.method public final a(Lcom/inmobi/media/wz;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 192
    iget-object v0, p0, Lcom/inmobi/media/xk;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-nez v0, :cond_0

    return-void

    .line 197
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/xk;->c:Lcom/inmobi/media/th;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/inmobi/media/th;->a(Lcom/inmobi/media/wz;)V

    .line 198
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/xk;->f:Lcom/inmobi/media/wz;

    if-eq v0, p1, :cond_4

    invoke-static {v0}, Lcom/inmobi/media/xz;->b(Lcom/inmobi/media/wz;)Z

    move-result v0

    invoke-static {p1}, Lcom/inmobi/media/xz;->b(Lcom/inmobi/media/wz;)Z

    move-result v1

    if-ne v0, v1, :cond_2

    goto :goto_0

    .line 203
    :cond_2
    invoke-virtual {p0, p1}, Lcom/inmobi/media/xk;->b(Lcom/inmobi/media/wz;)V

    .line 204
    iget-object p1, p0, Lcom/inmobi/media/xk;->c:Lcom/inmobi/media/th;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/inmobi/media/th;->c()V

    .line 205
    :cond_3
    invoke-virtual {p0}, Lcom/inmobi/media/xk;->c()V

    return-void

    .line 206
    :cond_4
    :goto_0
    invoke-virtual {p0, p1}, Lcom/inmobi/media/xk;->b(Lcom/inmobi/media/wz;)V

    return-void
.end method

.method public final a(Lorg/json/JSONObject;)V
    .locals 2

    .line 191
    iget-object v0, p0, Lcom/inmobi/media/xk;->b:Lcom/inmobi/media/j0;

    instance-of v1, v0, Lcom/inmobi/media/b70;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/inmobi/media/b70;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/inmobi/media/b70;->c(Lorg/json/JSONObject;)V

    :cond_1
    return-void
.end method

.method public final b()V
    .locals 3

    .line 3
    iget-object v0, p0, Lcom/inmobi/media/xk;->c:Lcom/inmobi/media/th;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/inmobi/media/th;->b()V

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/xk;->d:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 5
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/xk;->e:Lcom/inmobi/media/pe;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 6
    iget-object v2, v0, Lcom/inmobi/media/pe;->c:Lcom/inmobi/media/ue;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/webkit/WebView;->destroy()V

    .line 7
    :cond_2
    iput-object v1, v0, Lcom/inmobi/media/pe;->c:Lcom/inmobi/media/ue;

    .line 8
    iput-object v1, v0, Lcom/inmobi/media/pe;->d:Lcom/inmobi/media/se;

    .line 9
    iput-object v1, v0, Lcom/inmobi/media/pe;->e:Lcom/inmobi/media/kg0;

    .line 10
    iget-object v2, v0, Lcom/inmobi/media/pe;->g:Lcom/inmobi/media/in0;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lcom/inmobi/media/in0;->a()V

    .line 11
    :cond_3
    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 12
    :cond_4
    iget-object v0, p0, Lcom/inmobi/media/xk;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->clear()V

    .line 13
    iput-object v1, p0, Lcom/inmobi/media/xk;->b:Lcom/inmobi/media/j0;

    .line 14
    iput-object v1, p0, Lcom/inmobi/media/xk;->c:Lcom/inmobi/media/th;

    .line 15
    iput-object v1, p0, Lcom/inmobi/media/xk;->d:Landroid/widget/RelativeLayout;

    .line 16
    iput-object v1, p0, Lcom/inmobi/media/xk;->e:Lcom/inmobi/media/pe;

    return-void
.end method

.method public final b(Lcom/inmobi/media/wz;)V
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "New Orientation is: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/xk;->f:Lcom/inmobi/media/wz;

    return-void
.end method

.method public final c()V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/xk;->e:Lcom/inmobi/media/pe;

    if-nez v0, :cond_0

    return-void

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/xk;->b:Lcom/inmobi/media/j0;

    if-eqz v0, :cond_3

    .line 6
    instance-of v1, v0, Lcom/inmobi/media/b70;

    if-nez v1, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    .line 9
    :cond_1
    check-cast v0, Lcom/inmobi/media/b70;

    .line 10
    iget-boolean v0, v0, Lcom/inmobi/media/b70;->Z0:Z

    :goto_0
    if-nez v0, :cond_2

    .line 11
    iget-object v0, p0, Lcom/inmobi/media/xk;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_3

    invoke-static {v0}, Lcom/inmobi/media/ba;->a(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    .line 14
    :cond_2
    invoke-static {}, Lcom/inmobi/media/ie;->h()Lcom/inmobi/media/ke;

    move-result-object v0

    goto :goto_1

    .line 16
    :cond_3
    invoke-static {}, Lcom/inmobi/media/ie;->d()Lcom/inmobi/media/ke;

    move-result-object v0

    .line 17
    :goto_1
    iget v1, v0, Lcom/inmobi/media/ke;->a:I

    int-to-float v1, v1

    .line 18
    iget v2, v0, Lcom/inmobi/media/ke;->c:F

    mul-float/2addr v1, v2

    .line 19
    iget v0, v0, Lcom/inmobi/media/ke;->b:I

    int-to-float v0, v0

    mul-float/2addr v0, v2

    .line 20
    iget-object v2, p0, Lcom/inmobi/media/xk;->f:Lcom/inmobi/media/wz;

    invoke-static {v2}, Lcom/inmobi/media/xz;->b(Lcom/inmobi/media/wz;)Z

    move-result v2

    .line 21
    iget v3, p0, Lcom/inmobi/media/xk;->g:F

    const/4 v4, -0x1

    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz v2, :cond_4

    sub-float/2addr v5, v3

    mul-float/2addr v5, v1

    .line 22
    invoke-static {v5}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v0

    .line 23
    invoke-virtual {p0, v0, v4}, Lcom/inmobi/media/xk;->a(II)V

    return-void

    :cond_4
    sub-float/2addr v5, v3

    mul-float/2addr v5, v0

    .line 30
    invoke-static {v5}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v0

    .line 31
    invoke-virtual {p0, v4, v0}, Lcom/inmobi/media/xk;->a(II)V

    return-void
.end method

.method public final d()V
    .locals 4

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/inmobi/media/xk;->e:Lcom/inmobi/media/pe;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 3
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_0

    check-cast v2, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    if-eqz v2, :cond_1

    .line 4
    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 5
    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_2

    check-cast v2, Landroid/view/ViewGroup;

    goto :goto_1

    :cond_2
    move-object v2, v1

    :goto_1
    if-eqz v2, :cond_3

    new-instance v3, Lcom/inmobi/media/xk$$ExternalSyntheticLambda0;

    invoke-direct {v3, v0}, Lcom/inmobi/media/xk$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/pe;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 9
    :cond_3
    iget-object v0, p0, Lcom/inmobi/media/xk;->e:Lcom/inmobi/media/pe;

    if-eqz v0, :cond_6

    .line 10
    iget-object v2, v0, Lcom/inmobi/media/pe;->c:Lcom/inmobi/media/ue;

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Landroid/webkit/WebView;->destroy()V

    .line 11
    :cond_4
    iput-object v1, v0, Lcom/inmobi/media/pe;->c:Lcom/inmobi/media/ue;

    .line 12
    iput-object v1, v0, Lcom/inmobi/media/pe;->d:Lcom/inmobi/media/se;

    .line 13
    iput-object v1, v0, Lcom/inmobi/media/pe;->e:Lcom/inmobi/media/kg0;

    .line 14
    iget-object v2, v0, Lcom/inmobi/media/pe;->g:Lcom/inmobi/media/in0;

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Lcom/inmobi/media/in0;->a()V

    .line 15
    :cond_5
    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 16
    :cond_6
    iput-object v1, p0, Lcom/inmobi/media/xk;->e:Lcom/inmobi/media/pe;

    .line 17
    sget-object v0, Lcom/inmobi/media/b70;->i1:Lcom/inmobi/media/h60;

    const-string v1, "IN_CUSTOM_EXPAND"

    const-string v2, "onClose"

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 19
    const-string v3, "browser"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 20
    const-string v1, "event"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 21
    invoke-virtual {p0, v0}, Lcom/inmobi/media/xk;->a(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
