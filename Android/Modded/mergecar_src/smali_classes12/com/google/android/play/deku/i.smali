.class final Lcom/google/android/play/deku/i;
.super Lcom/google/android/play/deku/p;


# instance fields
.field final synthetic a:Lcom/google/android/play/deku/DekuLifecycleManager;


# direct methods
.method synthetic constructor <init>(Lcom/google/android/play/deku/DekuLifecycleManager;)V
    .locals 0

    .line 1
    invoke-static {p1}, Lcom/google/android/play/deku/j$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/google/android/play/deku/i;->a:Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 5
    .line 6
    invoke-direct {p0}, Lcom/google/android/play/deku/p;-><init>()V

    .line 7
    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final b(Landroid/os/Bundle;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/google/android/play/deku/i;->a:Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    invoke-static {v0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fgetmainThreadHandler(Lcom/google/android/play/deku/DekuLifecycleManager;)Landroid/os/Handler;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    new-instance v2, Lcom/google/android/play/deku/h;

    .line 9
    .line 10
    invoke-direct {v2, p0, p1}, Lcom/google/android/play/deku/h;-><init>(Lcom/google/android/play/deku/i;Landroid/os/Bundle;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 14
    .line 15
    .line 16
    monitor-exit v0

    .line 17
    return-void

    .line 18
    :catchall_0
    move-exception p0

    .line 19
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 20
    throw p0
.end method

.method public final c(Lcom/google/android/play/deku/s;Landroid/os/Bundle;)V
    .locals 5

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/i;->a:Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 2
    .line 3
    monitor-enter p0

    .line 4
    :try_start_0
    invoke-static {p0, p1}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fputiDekuControllerService(Lcom/google/android/play/deku/DekuLifecycleManager;Lcom/google/android/play/deku/s;)V

    .line 5
    .line 6
    .line 7
    const/4 p1, 0x1

    .line 8
    invoke-static {p0, p1}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fputconnected(Lcom/google/android/play/deku/DekuLifecycleManager;Z)V

    .line 9
    .line 10
    .line 11
    const/4 v0, -0x1

    .line 12
    if-eqz p2, :cond_0

    .line 13
    .line 14
    invoke-virtual {p2}, Landroid/os/Bundle;->isEmpty()Z

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    if-nez v1, :cond_0

    .line 19
    .line 20
    const-string v1, "dekuPlayVersion"

    .line 21
    .line 22
    invoke-virtual {p2, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    invoke-static {p0, v0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fputdekuPlayVersion(Lcom/google/android/play/deku/DekuLifecycleManager;I)V

    .line 27
    .line 28
    .line 29
    const-string v0, "dekuClientFeatureFlags"

    .line 30
    .line 31
    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    .line 32
    .line 33
    .line 34
    move-result-object p2

    .line 35
    invoke-static {p2}, Lcom/google/android/play/deku/config/DekuFeatureFlags;->setFeatureFlagsBundle(Landroid/os/Bundle;)V

    .line 36
    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_0
    invoke-static {p0, v0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fputdekuPlayVersion(Lcom/google/android/play/deku/DekuLifecycleManager;I)V

    .line 40
    .line 41
    .line 42
    const/4 p2, 0x0

    .line 43
    invoke-static {p2}, Lcom/google/android/play/deku/config/DekuFeatureFlags;->setFeatureFlagsBundle(Landroid/os/Bundle;)V

    .line 44
    .line 45
    .line 46
    :goto_0
    invoke-static {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$msendActivityResumed(Lcom/google/android/play/deku/DekuLifecycleManager;)V

    .line 47
    .line 48
    .line 49
    invoke-static {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$mtryRegisterEnhancedLayoutChangeListener(Lcom/google/android/play/deku/DekuLifecycleManager;)V

    .line 50
    .line 51
    .line 52
    const-string p2, "DekuLifecycleManager"

    .line 53
    .line 54
    const-string v0, "Controller connected (Client version: %d; Play version: %d)"

    .line 55
    .line 56
    const/16 v1, 0x12

    .line 57
    .line 58
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 59
    .line 60
    .line 61
    move-result-object v1

    .line 62
    invoke-static {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fgetdekuPlayVersion(Lcom/google/android/play/deku/DekuLifecycleManager;)I

    .line 63
    .line 64
    .line 65
    move-result v2

    .line 66
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 67
    .line 68
    .line 69
    move-result-object v2

    .line 70
    const/4 v3, 0x2

    .line 71
    new-array v3, v3, [Ljava/lang/Object;

    .line 72
    .line 73
    const/4 v4, 0x0

    .line 74
    aput-object v1, v3, v4

    .line 75
    .line 76
    aput-object v2, v3, p1

    .line 77
    .line 78
    invoke-static {v0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object p1

    .line 82
    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 83
    .line 84
    .line 85
    goto :goto_1

    .line 86
    :catchall_0
    move-exception p1

    .line 87
    :try_start_1
    const-string p2, "DekuLifecycleManager"

    .line 88
    .line 89
    const-string v0, "onConnected failed."

    .line 90
    .line 91
    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 92
    .line 93
    .line 94
    :goto_1
    monitor-exit p0

    .line 95
    return-void

    .line 96
    :catchall_1
    move-exception p1

    .line 97
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 98
    throw p1
.end method

.method public final d(Landroid/os/Bundle;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/google/android/play/deku/i;->a:Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    invoke-static {v0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fgetscreenCaptureManager(Lcom/google/android/play/deku/DekuLifecycleManager;)Lcom/google/android/play/deku/screencapture/f;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    if-eqz v1, :cond_0

    .line 9
    .line 10
    invoke-static {}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$smisScreenCaptureSupported()Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-eqz v1, :cond_0

    .line 15
    .line 16
    invoke-static {v0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fgetscreenCaptureManager(Lcom/google/android/play/deku/DekuLifecycleManager;)Lcom/google/android/play/deku/screencapture/f;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    invoke-virtual {v1, p1}, Lcom/google/android/play/deku/screencapture/f;->h(Landroid/os/Bundle;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 21
    .line 22
    .line 23
    goto :goto_0

    .line 24
    :catchall_0
    move-exception p1

    .line 25
    :try_start_1
    const-string v1, "DekuLifecycleManager"

    .line 26
    .line 27
    const-string v2, "onStopCapture failed."

    .line 28
    .line 29
    invoke-static {v1, v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 30
    .line 31
    .line 32
    iget-object p0, p0, Lcom/google/android/play/deku/i;->a:Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 33
    .line 34
    const/16 v1, 0xa

    .line 35
    .line 36
    invoke-virtual {p0, v1, p1}, Lcom/google/android/play/deku/DekuLifecycleManager;->logToServer(ILjava/lang/Throwable;)V

    .line 37
    .line 38
    .line 39
    :cond_0
    :goto_0
    monitor-exit v0

    .line 40
    return-void

    .line 41
    :catchall_1
    move-exception p0

    .line 42
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 43
    throw p0
.end method

.method public final e(I)V
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "Controller returned error "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    const-string v0, "DekuLifecycleManager"

    .line 16
    .line 17
    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    iget-object p0, p0, Lcom/google/android/play/deku/i;->a:Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 21
    .line 22
    invoke-static {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$munbind(Lcom/google/android/play/deku/DekuLifecycleManager;)V

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public final f(I)V
    .locals 2

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/i;->a:Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 2
    .line 3
    monitor-enter p0

    .line 4
    :try_start_0
    const-string v0, "DekuLifecycleManager"

    .line 5
    .line 6
    const-string v1, "sendPlayTreatmentInfo() received"

    .line 7
    .line 8
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 9
    .line 10
    .line 11
    :try_start_1
    invoke-static {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fgetsidekickExperimentInfoManager(Lcom/google/android/play/deku/DekuLifecycleManager;)Lcom/google/android/play/deku/k;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-virtual {v0, p1}, Lcom/google/android/play/deku/k;->b(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 16
    .line 17
    .line 18
    goto :goto_0

    .line 19
    :catchall_0
    move-exception p1

    .line 20
    :try_start_2
    const-string v0, "DekuLifecycleManager"

    .line 21
    .line 22
    const-string v1, "sendPlayTreatmentInfo failed."

    .line 23
    .line 24
    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 25
    .line 26
    .line 27
    :goto_0
    monitor-exit p0

    .line 28
    return-void

    .line 29
    :catchall_1
    move-exception p1

    .line 30
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 31
    throw p1
.end method

.method public final g(Z)V
    .locals 2

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/i;->a:Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 2
    .line 3
    monitor-enter p0

    .line 4
    :try_start_0
    const-string v0, "DekuLifecycleManager"

    .line 5
    .line 6
    const-string v1, "sendSidekickRenderedInfo() received"

    .line 7
    .line 8
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 9
    .line 10
    .line 11
    :try_start_1
    invoke-static {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fgetsidekickExperimentInfoManager(Lcom/google/android/play/deku/DekuLifecycleManager;)Lcom/google/android/play/deku/k;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-virtual {v0, p1}, Lcom/google/android/play/deku/k;->c(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 16
    .line 17
    .line 18
    goto :goto_0

    .line 19
    :catchall_0
    move-exception p1

    .line 20
    :try_start_2
    const-string v0, "DekuLifecycleManager"

    .line 21
    .line 22
    const-string v1, "sendSidekickRenderedInfo failed."

    .line 23
    .line 24
    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 25
    .line 26
    .line 27
    :goto_0
    monitor-exit p0

    .line 28
    return-void

    .line 29
    :catchall_1
    move-exception p1

    .line 30
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 31
    throw p1
.end method

.method public final h(Lcom/google/android/play/deku/t;Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/google/android/play/deku/i;->a:Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    invoke-static {v0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fgetgameStateManager(Lcom/google/android/play/deku/DekuLifecycleManager;)Lcom/google/android/play/deku/l;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    if-eqz v1, :cond_0

    .line 9
    .line 10
    invoke-static {v0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fgetactivityInForeground(Lcom/google/android/play/deku/DekuLifecycleManager;)Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-eqz v1, :cond_0

    .line 15
    .line 16
    invoke-static {v0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fgetgameStateManager(Lcom/google/android/play/deku/DekuLifecycleManager;)Lcom/google/android/play/deku/l;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    invoke-virtual {v1, p1, p2, p3}, Lcom/google/android/play/deku/l;->c(Lcom/google/android/play/deku/t;Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 21
    .line 22
    .line 23
    goto :goto_0

    .line 24
    :catchall_0
    move-exception p1

    .line 25
    :try_start_1
    iget-object p0, p0, Lcom/google/android/play/deku/i;->a:Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 26
    .line 27
    const/16 p2, 0xd

    .line 28
    .line 29
    invoke-virtual {p0, p2, p1}, Lcom/google/android/play/deku/DekuLifecycleManager;->logToServer(ILjava/lang/Throwable;)V

    .line 30
    .line 31
    .line 32
    :cond_0
    :goto_0
    monitor-exit v0

    .line 33
    return-void

    .line 34
    :catchall_1
    move-exception p0

    .line 35
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 36
    throw p0
.end method

.method public final i(Lcom/google/android/play/deku/t;Ljava/lang/String;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/google/android/play/deku/i;->a:Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    invoke-static {v0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fgetgameStateManager(Lcom/google/android/play/deku/DekuLifecycleManager;)Lcom/google/android/play/deku/l;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    if-eqz v1, :cond_0

    .line 9
    .line 10
    invoke-static {v0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fgetgameStateManager(Lcom/google/android/play/deku/DekuLifecycleManager;)Lcom/google/android/play/deku/l;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-virtual {v1, p1, p2}, Lcom/google/android/play/deku/l;->d(Lcom/google/android/play/deku/t;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 15
    .line 16
    .line 17
    goto :goto_0

    .line 18
    :catchall_0
    move-exception p1

    .line 19
    :try_start_1
    iget-object p0, p0, Lcom/google/android/play/deku/i;->a:Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 20
    .line 21
    const/16 p2, 0xe

    .line 22
    .line 23
    invoke-virtual {p0, p2, p1}, Lcom/google/android/play/deku/DekuLifecycleManager;->logToServer(ILjava/lang/Throwable;)V

    .line 24
    .line 25
    .line 26
    :cond_0
    :goto_0
    monitor-exit v0

    .line 27
    return-void

    .line 28
    :catchall_1
    move-exception p0

    .line 29
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 30
    throw p0
.end method
