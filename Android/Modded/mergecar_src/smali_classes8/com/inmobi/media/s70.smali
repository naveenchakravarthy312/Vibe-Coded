.class public abstract Lcom/inmobi/media/s70;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final a:Lkotlin/Lazy;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/inmobi/media/s70$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/inmobi/media/s70$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    return-void
.end method

.method public static final a()Lcom/inmobi/media/gn0;
    .locals 2

    .line 1
    new-instance v0, Lcom/inmobi/media/gn0;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1, v1}, Lcom/inmobi/media/gn0;-><init>(IIII)V

    return-object v0
.end method

.method public static final a(Landroid/view/WindowInsets;)Lcom/inmobi/media/gn0;
    .locals 9

    .line 2
    invoke-static {p0}, Lcom/inmobi/media/s70;->e(Landroid/view/WindowInsets;)Lcom/inmobi/media/gn0;

    move-result-object v0

    .line 3
    invoke-static {p0}, Lcom/inmobi/media/s70;->c(Landroid/view/WindowInsets;)Lcom/inmobi/media/gn0;

    move-result-object v1

    .line 4
    invoke-static {p0}, Lcom/inmobi/media/s70;->d(Landroid/view/WindowInsets;)Lcom/inmobi/media/gn0;

    move-result-object p0

    .line 5
    sget-object v2, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    invoke-interface {v2}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/media/gn0;

    .line 6
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    iget v3, v0, Lcom/inmobi/media/gn0;->a:I

    iget v4, v1, Lcom/inmobi/media/gn0;->a:I

    iget v5, p0, Lcom/inmobi/media/gn0;->a:I

    iget v6, v2, Lcom/inmobi/media/gn0;->a:I

    .line 8
    filled-new-array {v4, v5, v6}, [I

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/comparisons/ComparisonsKt;->maxOf(I[I)I

    move-result v3

    .line 9
    iget v4, v0, Lcom/inmobi/media/gn0;->c:I

    iget v5, v1, Lcom/inmobi/media/gn0;->c:I

    iget v6, p0, Lcom/inmobi/media/gn0;->c:I

    iget v7, v2, Lcom/inmobi/media/gn0;->c:I

    .line 10
    filled-new-array {v5, v6, v7}, [I

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/comparisons/ComparisonsKt;->maxOf(I[I)I

    move-result v4

    .line 11
    iget v5, v0, Lcom/inmobi/media/gn0;->b:I

    iget v6, v1, Lcom/inmobi/media/gn0;->b:I

    iget v7, p0, Lcom/inmobi/media/gn0;->b:I

    iget v8, v2, Lcom/inmobi/media/gn0;->b:I

    .line 12
    filled-new-array {v6, v7, v8}, [I

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/comparisons/ComparisonsKt;->maxOf(I[I)I

    move-result v5

    .line 13
    iget v0, v0, Lcom/inmobi/media/gn0;->d:I

    iget v1, v1, Lcom/inmobi/media/gn0;->d:I

    iget p0, p0, Lcom/inmobi/media/gn0;->d:I

    iget v2, v2, Lcom/inmobi/media/gn0;->d:I

    .line 14
    filled-new-array {v1, p0, v2}, [I

    move-result-object p0

    invoke-static {v0, p0}, Lkotlin/comparisons/ComparisonsKt;->maxOf(I[I)I

    move-result p0

    .line 15
    new-instance v0, Lcom/inmobi/media/gn0;

    invoke-direct {v0, v3, v5, v4, p0}, Lcom/inmobi/media/gn0;-><init>(IIII)V

    return-object v0
.end method

.method public static final a(Ljava/lang/String;I)Lorg/json/JSONObject;
    .locals 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 17
    const-string v1, "id"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 18
    const-string p0, "errorCode"

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    return-object v0
.end method

.method public static final a(Landroid/view/Window;)V
    .locals 1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    sget-object v0, Lcom/inmobi/media/ud;->a:Lcom/inmobi/media/ud;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/inmobi/media/ud;->t()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 20
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {p0, v0}, Landroidx/core/view/WindowCompat;->getInsetsController(Landroid/view/Window;Landroid/view/View;)Landroidx/core/view/WindowInsetsControllerCompat;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 v0, 0x2

    .line 21
    invoke-virtual {p0, v0}, Landroidx/core/view/WindowInsetsControllerCompat;->setSystemBarsBehavior(I)V

    :cond_0
    if-eqz p0, :cond_1

    .line 25
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->systemBars()I

    move-result v0

    invoke-virtual {p0, v0}, Landroidx/core/view/WindowInsetsControllerCompat;->hide(I)V

    :cond_1
    if-eqz p0, :cond_3

    .line 26
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->displayCutout()I

    move-result v0

    invoke-virtual {p0, v0}, Landroidx/core/view/WindowInsetsControllerCompat;->hide(I)V

    return-void

    .line 27
    :cond_2
    invoke-static {}, Lcom/inmobi/media/ud;->w()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 28
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    const/16 v0, 0x1606

    invoke-virtual {p0, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    :cond_3
    return-void
.end method

.method public static final a(Landroid/view/Window;I)V
    .locals 1

    .line 29
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 30
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 31
    invoke-virtual {p0, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    const/4 p1, 0x0

    .line 32
    invoke-static {p0, p1}, Landroidx/core/view/WindowCompat;->setDecorFitsSystemWindows(Landroid/view/Window;Z)V

    return-void
.end method

.method public static final b(Landroid/view/WindowInsets;)Lcom/inmobi/media/gn0;
    .locals 9

    .line 1
    invoke-static {p0}, Lcom/inmobi/media/s70;->e(Landroid/view/WindowInsets;)Lcom/inmobi/media/gn0;

    move-result-object v0

    .line 2
    invoke-static {p0}, Lcom/inmobi/media/s70;->c(Landroid/view/WindowInsets;)Lcom/inmobi/media/gn0;

    move-result-object v1

    .line 3
    invoke-static {p0}, Lcom/inmobi/media/s70;->d(Landroid/view/WindowInsets;)Lcom/inmobi/media/gn0;

    move-result-object v2

    .line 4
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->navigationBars()I

    move-result v3

    .line 5
    invoke-virtual {p0, v3}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    iget v3, p0, Landroid/graphics/Insets;->left:I

    .line 10
    iget v4, p0, Landroid/graphics/Insets;->top:I

    .line 11
    iget v5, p0, Landroid/graphics/Insets;->right:I

    .line 12
    iget p0, p0, Landroid/graphics/Insets;->bottom:I

    .line 13
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    iget v6, v0, Lcom/inmobi/media/gn0;->a:I

    iget v7, v1, Lcom/inmobi/media/gn0;->a:I

    iget v8, v2, Lcom/inmobi/media/gn0;->a:I

    .line 15
    filled-new-array {v7, v8, v3}, [I

    move-result-object v3

    invoke-static {v6, v3}, Lkotlin/comparisons/ComparisonsKt;->maxOf(I[I)I

    move-result v3

    .line 16
    iget v6, v0, Lcom/inmobi/media/gn0;->c:I

    iget v7, v1, Lcom/inmobi/media/gn0;->c:I

    iget v8, v2, Lcom/inmobi/media/gn0;->c:I

    .line 17
    filled-new-array {v7, v8, v5}, [I

    move-result-object v5

    invoke-static {v6, v5}, Lkotlin/comparisons/ComparisonsKt;->maxOf(I[I)I

    move-result v5

    .line 18
    iget v6, v0, Lcom/inmobi/media/gn0;->b:I

    iget v7, v1, Lcom/inmobi/media/gn0;->b:I

    iget v8, v2, Lcom/inmobi/media/gn0;->b:I

    .line 19
    filled-new-array {v7, v8, v4}, [I

    move-result-object v4

    invoke-static {v6, v4}, Lkotlin/comparisons/ComparisonsKt;->maxOf(I[I)I

    move-result v4

    .line 20
    iget v0, v0, Lcom/inmobi/media/gn0;->d:I

    iget v1, v1, Lcom/inmobi/media/gn0;->d:I

    iget v2, v2, Lcom/inmobi/media/gn0;->d:I

    .line 21
    filled-new-array {v1, v2, p0}, [I

    move-result-object p0

    invoke-static {v0, p0}, Lkotlin/comparisons/ComparisonsKt;->maxOf(I[I)I

    move-result p0

    .line 22
    new-instance v0, Lcom/inmobi/media/gn0;

    invoke-direct {v0, v3, v4, v5, p0}, Lcom/inmobi/media/gn0;-><init>(IIII)V

    return-object v0
.end method

.method public static final b(Landroid/view/Window;)V
    .locals 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    sget-object v0, Lcom/inmobi/media/ud;->a:Lcom/inmobi/media/ud;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/inmobi/media/ud;->r()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 24
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/4 v1, 0x0

    .line 25
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 26
    invoke-virtual {p0, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    const/4 v0, 0x1

    .line 27
    invoke-static {p0, v0}, Landroidx/core/view/WindowCompat;->setDecorFitsSystemWindows(Landroid/view/Window;Z)V

    :cond_0
    return-void
.end method

.method public static final c(Landroid/view/WindowInsets;)Lcom/inmobi/media/gn0;
    .locals 5

    .line 1
    sget-object v0, Lcom/inmobi/media/ud;->a:Lcom/inmobi/media/ud;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/inmobi/media/ud;->t()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->displayCutout()I

    move-result v0

    .line 4
    invoke-virtual {p0, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    new-instance v0, Lcom/inmobi/media/gn0;

    .line 8
    iget v1, p0, Landroid/graphics/Insets;->left:I

    .line 9
    iget v2, p0, Landroid/graphics/Insets;->top:I

    .line 10
    iget v3, p0, Landroid/graphics/Insets;->right:I

    .line 11
    iget p0, p0, Landroid/graphics/Insets;->bottom:I

    .line 12
    invoke-direct {v0, v1, v2, v3, p0}, Lcom/inmobi/media/gn0;-><init>(IIII)V

    return-object v0

    .line 19
    :cond_0
    invoke-static {}, Lcom/inmobi/media/ud;->r()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 20
    new-instance v0, Lcom/inmobi/media/gn0;

    .line 21
    invoke-virtual {p0}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v1

    goto :goto_0

    :cond_1
    move v1, v2

    .line 22
    :goto_0
    invoke-virtual {p0}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    move-result v3

    goto :goto_1

    :cond_2
    move v3, v2

    .line 23
    :goto_1
    invoke-virtual {p0}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v4

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v4

    goto :goto_2

    :cond_3
    move v4, v2

    .line 24
    :goto_2
    invoke-virtual {p0}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetBottom()I

    move-result v2

    .line 25
    :cond_4
    invoke-direct {v0, v1, v3, v4, v2}, Lcom/inmobi/media/gn0;-><init>(IIII)V

    return-object v0

    .line 26
    :cond_5
    sget-object p0, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/inmobi/media/gn0;

    return-object p0
.end method

.method public static final c(Landroid/view/Window;)V
    .locals 1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 27
    sget-object v0, Lcom/inmobi/media/ud;->a:Lcom/inmobi/media/ud;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/inmobi/media/ud;->t()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 28
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {p0, v0}, Landroidx/core/view/WindowCompat;->getInsetsController(Landroid/view/Window;Landroid/view/View;)Landroidx/core/view/WindowInsetsControllerCompat;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 29
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->systemBars()I

    move-result v0

    invoke-virtual {p0, v0}, Landroidx/core/view/WindowInsetsControllerCompat;->show(I)V

    :cond_0
    if-eqz p0, :cond_2

    .line 30
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->displayCutout()I

    move-result v0

    invoke-virtual {p0, v0}, Landroidx/core/view/WindowInsetsControllerCompat;->show(I)V

    return-void

    .line 31
    :cond_1
    invoke-static {}, Lcom/inmobi/media/ud;->w()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 32
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    :cond_2
    return-void
.end method

.method public static final d(Landroid/view/WindowInsets;)Lcom/inmobi/media/gn0;
    .locals 10

    .line 1
    sget-object v0, Lcom/inmobi/media/ud;->a:Lcom/inmobi/media/ud;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/inmobi/media/ud;->u()Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x3

    .line 2
    invoke-virtual {p0, v0}, Landroid/view/WindowInsets;->getRoundedCorner(I)Landroid/view/RoundedCorner;

    move-result-object v0

    const/4 v1, 0x0

    .line 3
    invoke-virtual {p0, v1}, Landroid/view/WindowInsets;->getRoundedCorner(I)Landroid/view/RoundedCorner;

    move-result-object v2

    const/4 v3, 0x1

    .line 4
    invoke-virtual {p0, v3}, Landroid/view/WindowInsets;->getRoundedCorner(I)Landroid/view/RoundedCorner;

    move-result-object v3

    const/4 v4, 0x2

    .line 5
    invoke-virtual {p0, v4}, Landroid/view/WindowInsets;->getRoundedCorner(I)Landroid/view/RoundedCorner;

    move-result-object p0

    const-wide v4, 0x4046800000000000L    # 45.0

    if-eqz v0, :cond_0

    .line 9
    invoke-virtual {v0}, Landroid/view/RoundedCorner;->getRadius()I

    move-result v0

    int-to-double v6, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    mul-double/2addr v8, v6

    double-to-int v0, v8

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v2, :cond_1

    .line 10
    invoke-virtual {v2}, Landroid/view/RoundedCorner;->getRadius()I

    move-result v2

    int-to-double v6, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    mul-double/2addr v8, v6

    double-to-int v2, v8

    goto :goto_1

    :cond_1
    move v2, v1

    :goto_1
    if-eqz v3, :cond_2

    .line 11
    invoke-virtual {v3}, Landroid/view/RoundedCorner;->getRadius()I

    move-result v3

    int-to-double v6, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    mul-double/2addr v8, v6

    double-to-int v3, v8

    goto :goto_2

    :cond_2
    move v3, v1

    :goto_2
    if-eqz p0, :cond_3

    .line 13
    invoke-virtual {p0}, Landroid/view/RoundedCorner;->getRadius()I

    move-result p0

    int-to-double v6, p0

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    mul-double/2addr v4, v6

    double-to-int v1, v4

    .line 15
    :cond_3
    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 16
    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 17
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 18
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 20
    new-instance v1, Lcom/inmobi/media/gn0;

    invoke-direct {v1, p0, v2, v4, v0}, Lcom/inmobi/media/gn0;-><init>(IIII)V

    return-object v1

    .line 21
    :cond_4
    sget-object p0, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/inmobi/media/gn0;

    return-object p0
.end method

.method public static final e(Landroid/view/WindowInsets;)Lcom/inmobi/media/gn0;
    .locals 4

    .line 1
    sget-object v0, Lcom/inmobi/media/ud;->a:Lcom/inmobi/media/ud;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/inmobi/media/ud;->t()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->systemGestures()I

    move-result v0

    .line 4
    invoke-virtual {p0, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    new-instance v0, Lcom/inmobi/media/gn0;

    .line 8
    iget v1, p0, Landroid/graphics/Insets;->left:I

    .line 9
    iget v2, p0, Landroid/graphics/Insets;->top:I

    .line 10
    iget v3, p0, Landroid/graphics/Insets;->right:I

    .line 11
    iget p0, p0, Landroid/graphics/Insets;->bottom:I

    .line 12
    invoke-direct {v0, v1, v2, v3, p0}, Lcom/inmobi/media/gn0;-><init>(IIII)V

    return-object v0

    .line 19
    :cond_0
    invoke-static {}, Lcom/inmobi/media/ud;->s()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 20
    new-instance v0, Lcom/inmobi/media/gn0;

    .line 21
    invoke-virtual {p0}, Landroid/view/WindowInsets;->getSystemGestureInsets()Landroid/graphics/Insets;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Insets;->left:I

    .line 22
    invoke-virtual {p0}, Landroid/view/WindowInsets;->getSystemGestureInsets()Landroid/graphics/Insets;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Insets;->top:I

    .line 23
    invoke-virtual {p0}, Landroid/view/WindowInsets;->getSystemGestureInsets()Landroid/graphics/Insets;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Insets;->right:I

    .line 24
    invoke-virtual {p0}, Landroid/view/WindowInsets;->getSystemGestureInsets()Landroid/graphics/Insets;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Insets;->bottom:I

    .line 25
    invoke-direct {v0, v1, v2, v3, p0}, Lcom/inmobi/media/gn0;-><init>(IIII)V

    return-object v0

    .line 26
    :cond_1
    sget-object p0, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/inmobi/media/gn0;

    return-object p0
.end method
