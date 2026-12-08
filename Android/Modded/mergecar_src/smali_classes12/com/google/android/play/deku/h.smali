.class public final synthetic Lcom/google/android/play/deku/h;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/google/android/play/deku/i;

.field public final synthetic b:Landroid/os/Bundle;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/play/deku/i;Landroid/os/Bundle;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/google/android/play/deku/h;->a:Lcom/google/android/play/deku/i;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/google/android/play/deku/h;->b:Landroid/os/Bundle;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/google/android/play/deku/h;->a:Lcom/google/android/play/deku/i;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/google/android/play/deku/h;->b:Landroid/os/Bundle;

    .line 4
    .line 5
    :try_start_0
    iget-object v1, v0, Lcom/google/android/play/deku/i;->a:Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 6
    .line 7
    invoke-static {v1}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fgetscreenCaptureManager(Lcom/google/android/play/deku/DekuLifecycleManager;)Lcom/google/android/play/deku/screencapture/f;

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    if-eqz v2, :cond_0

    .line 12
    .line 13
    invoke-static {}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$smisScreenCaptureSupported()Z

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    if-eqz v2, :cond_0

    .line 18
    .line 19
    invoke-static {v1}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fgetscreenCaptureManager(Lcom/google/android/play/deku/DekuLifecycleManager;)Lcom/google/android/play/deku/screencapture/f;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    invoke-virtual {v1, p0}, Lcom/google/android/play/deku/screencapture/f;->g(Landroid/os/Bundle;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 24
    .line 25
    .line 26
    :cond_0
    return-void

    .line 27
    :catchall_0
    move-exception p0

    .line 28
    const-string v1, "DekuLifecycleManager"

    .line 29
    .line 30
    const-string v2, "onConfigureCapture failed."

    .line 31
    .line 32
    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 33
    .line 34
    .line 35
    iget-object v0, v0, Lcom/google/android/play/deku/i;->a:Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 36
    .line 37
    const/16 v1, 0x9

    .line 38
    .line 39
    invoke-virtual {v0, v1, p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->logToServer(ILjava/lang/Throwable;)V

    .line 40
    .line 41
    .line 42
    return-void
.end method
