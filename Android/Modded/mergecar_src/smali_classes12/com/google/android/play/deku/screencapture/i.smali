.class public final Lcom/google/android/play/deku/screencapture/i;
.super Landroid/app/Presentation;


# instance fields
.field private final a:Landroid/view/SurfaceControl;

.field private final b:Lcom/google/android/play/deku/screencapture/b;

.field private c:Landroid/view/ViewTreeObserver$OnDrawListener;

.field private d:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/Display;Landroid/view/SurfaceControl;Lcom/google/android/play/deku/screencapture/b;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Landroid/app/Presentation;-><init>(Landroid/content/Context;Landroid/view/Display;)V

    .line 2
    .line 3
    .line 4
    iput-object p3, p0, Lcom/google/android/play/deku/screencapture/i;->a:Landroid/view/SurfaceControl;

    .line 5
    .line 6
    iput-object p4, p0, Lcom/google/android/play/deku/screencapture/i;->b:Lcom/google/android/play/deku/screencapture/b;

    .line 7
    .line 8
    return-void
.end method

.method public static synthetic a(Lcom/google/android/play/deku/screencapture/i;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/google/android/play/deku/screencapture/i;->d:Landroid/view/View;

    .line 2
    .line 3
    invoke-static {v0}, Lcom/google/android/play/deku/screencapture/i$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/View;)Landroid/view/AttachedSurfaceControl;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-string v1, "SurfaceControlPreso"

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    const-string p0, "AttachedSurfaceControl is null because the view is not attached to a window."

    .line 12
    .line 13
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :cond_0
    :try_start_0
    iget-object v2, p0, Lcom/google/android/play/deku/screencapture/i;->a:Landroid/view/SurfaceControl;

    .line 18
    .line 19
    invoke-static {v0, v2}, Lcom/google/android/play/deku/screencapture/i$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/AttachedSurfaceControl;Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 20
    .line 21
    .line 22
    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 23
    if-nez v0, :cond_1

    .line 24
    .line 25
    :try_start_1
    const-string p0, "Failed to build reparent transaction"

    .line 26
    .line 27
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :cond_1
    iget-object p0, p0, Lcom/google/android/play/deku/screencapture/i;->b:Lcom/google/android/play/deku/screencapture/b;

    .line 32
    .line 33
    iget v3, p0, Lcom/google/android/play/deku/screencapture/b;->a:F

    .line 34
    .line 35
    iget p0, p0, Lcom/google/android/play/deku/screencapture/b;->b:F

    .line 36
    .line 37
    invoke-static {v0, v2, v3, p0}, Lcom/google/android/play/deku/screencapture/i$$ExternalSyntheticApiModelOutline2;->m(Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControl;FF)Landroid/view/SurfaceControl$Transaction;

    .line 38
    .line 39
    .line 40
    invoke-static {v0}, Lcom/google/android/play/deku/screencapture/f$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/SurfaceControl$Transaction;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 41
    .line 42
    .line 43
    :try_start_2
    invoke-static {v0}, Lcom/google/android/play/deku/screencapture/f$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/view/SurfaceControl$Transaction;)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    .line 44
    .line 45
    .line 46
    return-void

    .line 47
    :catchall_0
    move-exception p0

    .line 48
    if-eqz v0, :cond_2

    .line 49
    .line 50
    :try_start_3
    invoke-static {v0}, Lcom/google/android/play/deku/screencapture/f$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/view/SurfaceControl$Transaction;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 51
    .line 52
    .line 53
    goto :goto_0

    .line 54
    :catchall_1
    move-exception v0

    .line 55
    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 56
    .line 57
    .line 58
    :cond_2
    :goto_0
    throw p0
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0

    .line 59
    :catch_0
    move-exception p0

    .line 60
    const-string v0, "Failed to reparent surface control"

    .line 61
    .line 62
    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 63
    .line 64
    .line 65
    return-void
.end method


# virtual methods
.method protected final onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 1
    invoke-super {p0, p1}, Landroid/app/Presentation;->onCreate(Landroid/os/Bundle;)V

    .line 2
    .line 3
    .line 4
    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    .line 5
    .line 6
    const/4 v0, -0x1

    .line 7
    invoke-direct {p1, v0, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 8
    .line 9
    .line 10
    new-instance v0, Landroid/widget/RelativeLayout;

    .line 11
    .line 12
    invoke-virtual {p0}, Lcom/google/android/play/deku/screencapture/i;->getContext()Landroid/content/Context;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    invoke-direct {v0, v1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 20
    .line 21
    .line 22
    new-instance v1, Landroid/view/View;

    .line 23
    .line 24
    invoke-virtual {p0}, Lcom/google/android/play/deku/screencapture/i;->getContext()Landroid/content/Context;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 29
    .line 30
    .line 31
    invoke-static {}, Landroid/view/View;->generateViewId()I

    .line 32
    .line 33
    .line 34
    move-result v2

    .line 35
    invoke-virtual {v1, v2}, Landroid/view/View;->setId(I)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v1, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 42
    .line 43
    .line 44
    iput-object v0, p0, Lcom/google/android/play/deku/screencapture/i;->d:Landroid/view/View;

    .line 45
    .line 46
    invoke-virtual {p0, v0}, Lcom/google/android/play/deku/screencapture/i;->setContentView(Landroid/view/View;)V

    .line 47
    .line 48
    .line 49
    return-void
.end method

.method protected final onStart()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroid/app/Presentation;->onStart()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/google/android/play/deku/screencapture/i;->d:Landroid/view/View;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    new-instance v0, Lcom/google/android/play/deku/screencapture/h;

    .line 9
    .line 10
    invoke-direct {v0, p0}, Lcom/google/android/play/deku/screencapture/h;-><init>(Lcom/google/android/play/deku/screencapture/i;)V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Lcom/google/android/play/deku/screencapture/i;->c:Landroid/view/ViewTreeObserver$OnDrawListener;

    .line 14
    .line 15
    iget-object v0, p0, Lcom/google/android/play/deku/screencapture/i;->d:Landroid/view/View;

    .line 16
    .line 17
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    iget-object p0, p0, Lcom/google/android/play/deku/screencapture/i;->c:Landroid/view/ViewTreeObserver$OnDrawListener;

    .line 22
    .line 23
    invoke-static {p0}, Lcom/google/android/play/deku/u;->a(Ljava/lang/Object;)V

    .line 24
    .line 25
    .line 26
    move-object v1, p0

    .line 27
    check-cast v1, Landroid/view/ViewTreeObserver$OnDrawListener;

    .line 28
    .line 29
    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnDrawListener(Landroid/view/ViewTreeObserver$OnDrawListener;)V

    .line 30
    .line 31
    .line 32
    :cond_0
    return-void
.end method

.method protected final onStop()V
    .locals 3

    .line 1
    invoke-super {p0}, Landroid/app/Presentation;->onStop()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/google/android/play/deku/screencapture/i;->d:Landroid/view/View;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    iget-object v1, p0, Lcom/google/android/play/deku/screencapture/i;->c:Landroid/view/ViewTreeObserver$OnDrawListener;

    .line 13
    .line 14
    invoke-static {v1}, Lcom/google/android/play/deku/u;->a(Ljava/lang/Object;)V

    .line 15
    .line 16
    .line 17
    move-object v2, v1

    .line 18
    check-cast v2, Landroid/view/ViewTreeObserver$OnDrawListener;

    .line 19
    .line 20
    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnDrawListener(Landroid/view/ViewTreeObserver$OnDrawListener;)V

    .line 21
    .line 22
    .line 23
    const/4 v0, 0x0

    .line 24
    iput-object v0, p0, Lcom/google/android/play/deku/screencapture/i;->c:Landroid/view/ViewTreeObserver$OnDrawListener;

    .line 25
    .line 26
    :cond_0
    return-void
.end method
