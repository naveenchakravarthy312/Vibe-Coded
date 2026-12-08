.class final Lcom/google/android/play/deku/j;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/ServiceConnection;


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
    iput-object p1, p0, Lcom/google/android/play/deku/j;->a:Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 5
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final onBindingDied(Landroid/content/ComponentName;)V
    .locals 2

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/j;->a:Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 2
    .line 3
    monitor-enter p0

    .line 4
    :try_start_0
    invoke-static {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$munbind(Lcom/google/android/play/deku/DekuLifecycleManager;)V

    .line 5
    .line 6
    .line 7
    invoke-static {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fgetbindAttempts(Lcom/google/android/play/deku/DekuLifecycleManager;)I

    .line 8
    .line 9
    .line 10
    move-result p1

    .line 11
    const/4 v0, 0x5

    .line 12
    if-lt p1, v0, :cond_0

    .line 13
    .line 14
    const-string p1, "DekuLifecycleManager"

    .line 15
    .line 16
    const-string v0, "Bind attempts exceeded, not rebinding."

    .line 17
    .line 18
    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 19
    .line 20
    .line 21
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 22
    return-void

    .line 23
    :cond_0
    :try_start_2
    invoke-static {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$mbind(Lcom/google/android/play/deku/DekuLifecycleManager;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :catchall_0
    move-exception p1

    .line 28
    :try_start_3
    const-string v0, "DekuLifecycleManager"

    .line 29
    .line 30
    const-string v1, "onBindingDied failed."

    .line 31
    .line 32
    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 33
    .line 34
    .line 35
    :goto_0
    monitor-exit p0

    .line 36
    return-void

    .line 37
    :catchall_1
    move-exception p1

    .line 38
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 39
    throw p1
.end method

.method public final onNullBinding(Landroid/content/ComponentName;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/j;->a:Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 2
    .line 3
    invoke-static {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$munbind(Lcom/google/android/play/deku/DekuLifecycleManager;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 2

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/j;->a:Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 2
    .line 3
    monitor-enter p0

    .line 4
    const/4 p1, 0x1

    .line 5
    :try_start_0
    invoke-static {p0, p1}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fputisBound(Lcom/google/android/play/deku/DekuLifecycleManager;Z)V

    .line 6
    .line 7
    .line 8
    invoke-static {p2}, Lcom/google/android/play/deku/n;->b(Landroid/os/IBinder;)Lcom/google/android/play/deku/o;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    invoke-static {p0, p1}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fputiDekuBrokerService(Lcom/google/android/play/deku/DekuLifecycleManager;Lcom/google/android/play/deku/o;)V

    .line 13
    .line 14
    .line 15
    invoke-static {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fgetiDekuBrokerService(Lcom/google/android/play/deku/DekuLifecycleManager;)Lcom/google/android/play/deku/o;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    if-nez p1, :cond_0

    .line 20
    .line 21
    const-string p1, "DekuLifecycleManager"

    .line 22
    .line 23
    const-string p2, "Null service returned."

    .line 24
    .line 25
    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 26
    .line 27
    .line 28
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 29
    return-void

    .line 30
    :cond_0
    :try_start_2
    invoke-static {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fgetiDekuBrokerService(Lcom/google/android/play/deku/DekuLifecycleManager;)Lcom/google/android/play/deku/o;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    invoke-static {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fgetdekuControllerCallback(Lcom/google/android/play/deku/DekuLifecycleManager;)Lcom/google/android/play/deku/i;

    .line 35
    .line 36
    .line 37
    move-result-object p2

    .line 38
    invoke-static {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fgetapplication(Lcom/google/android/play/deku/DekuLifecycleManager;)Landroid/app/Application;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    invoke-virtual {v0}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    sget-object v1, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    .line 47
    .line 48
    invoke-interface {p1, p2, v0, v1}, Lcom/google/android/play/deku/o;->c(Lcom/google/android/play/deku/q;Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 49
    .line 50
    .line 51
    goto :goto_0

    .line 52
    :catchall_0
    move-exception p1

    .line 53
    :try_start_3
    const-string p2, "DekuLifecycleManager"

    .line 54
    .line 55
    const-string v0, "onServiceConnected failed."

    .line 56
    .line 57
    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 58
    .line 59
    .line 60
    :goto_0
    monitor-exit p0

    .line 61
    return-void

    .line 62
    :catchall_1
    move-exception p1

    .line 63
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 64
    throw p1
.end method

.method public final onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/j;->a:Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 2
    .line 3
    invoke-static {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$mresetConnection(Lcom/google/android/play/deku/DekuLifecycleManager;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
