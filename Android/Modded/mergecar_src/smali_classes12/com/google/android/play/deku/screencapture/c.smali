.class final Lcom/google/android/play/deku/screencapture/c;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# instance fields
.field final synthetic a:Lcom/google/android/play/deku/screencapture/f;


# direct methods
.method constructor <init>(Lcom/google/android/play/deku/screencapture/f;)V
    .locals 0

    .line 1
    invoke-static {p1}, Lcom/google/android/play/deku/j$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/google/android/play/deku/screencapture/c;->a:Lcom/google/android/play/deku/screencapture/f;

    .line 5
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final onViewAttachedToWindow(Landroid/view/View;)V
    .locals 2

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/screencapture/c;->a:Lcom/google/android/play/deku/screencapture/f;

    .line 2
    .line 3
    invoke-static {p0}, Lcom/google/android/play/deku/screencapture/f;->d(Lcom/google/android/play/deku/screencapture/f;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    monitor-enter v0

    .line 8
    :try_start_0
    invoke-static {p0}, Lcom/google/android/play/deku/screencapture/f;->b(Lcom/google/android/play/deku/screencapture/f;)Landroid/view/View;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    if-eqz v1, :cond_0

    .line 17
    .line 18
    invoke-static {p0}, Lcom/google/android/play/deku/screencapture/f;->e(Lcom/google/android/play/deku/screencapture/f;)Ljava/util/Map;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    if-nez v1, :cond_0

    .line 27
    .line 28
    invoke-static {p0, p1}, Lcom/google/android/play/deku/screencapture/f;->f(Lcom/google/android/play/deku/screencapture/f;Landroid/view/View;)V

    .line 29
    .line 30
    .line 31
    :cond_0
    monitor-exit v0

    .line 32
    return-void

    .line 33
    :catchall_0
    move-exception p0

    .line 34
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 35
    throw p0
.end method

.method public final onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 2

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/screencapture/c;->a:Lcom/google/android/play/deku/screencapture/f;

    .line 2
    .line 3
    invoke-static {p0}, Lcom/google/android/play/deku/screencapture/f;->d(Lcom/google/android/play/deku/screencapture/f;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    monitor-enter p1

    .line 8
    :try_start_0
    invoke-static {p0}, Lcom/google/android/play/deku/screencapture/f;->a(Lcom/google/android/play/deku/screencapture/f;)Landroid/view/SurfaceControl;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    invoke-static {p0}, Lcom/google/android/play/deku/screencapture/f;->c(Lcom/google/android/play/deku/screencapture/f;)Lcom/google/android/play/deku/screencapture/g;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-static {p0}, Lcom/google/android/play/deku/screencapture/f;->a(Lcom/google/android/play/deku/screencapture/f;)Landroid/view/SurfaceControl;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    invoke-virtual {v0, v1}, Lcom/google/android/play/deku/screencapture/g;->d(Landroid/view/SurfaceControl;)V

    .line 23
    .line 24
    .line 25
    invoke-static {p0}, Lcom/google/android/play/deku/screencapture/f;->j(Lcom/google/android/play/deku/screencapture/f;)V

    .line 26
    .line 27
    .line 28
    :cond_0
    monitor-exit p1

    .line 29
    return-void

    .line 30
    :catchall_0
    move-exception p0

    .line 31
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 32
    throw p0
.end method
