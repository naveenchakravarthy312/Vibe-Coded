.class public final synthetic Lcom/google/android/play/deku/e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/lang/Object;

.field private final synthetic b:I


# direct methods
.method constructor <init>(Lcom/google/android/play/deku/DekuLifecycleManager;I[B)V
    .locals 0

    .line 1
    iput p2, p0, Lcom/google/android/play/deku/e;->b:I

    .line 2
    .line 3
    invoke-static {p1}, Lcom/google/android/play/deku/j$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    iput-object p1, p0, Lcom/google/android/play/deku/e;->a:Ljava/lang/Object;

    .line 7
    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    .line 12
    iput p2, p0, Lcom/google/android/play/deku/e;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/play/deku/e;->a:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 1
    iget v0, p0, Lcom/google/android/play/deku/e;->b:I

    .line 2
    .line 3
    if-eqz v0, :cond_4

    .line 4
    .line 5
    iget-object v1, p0, Lcom/google/android/play/deku/e;->a:Ljava/lang/Object;

    .line 6
    .line 7
    const/4 v2, 0x1

    .line 8
    if-eq v0, v2, :cond_0

    .line 9
    .line 10
    check-cast v1, Lcom/google/android/play/deku/l;

    .line 11
    .line 12
    invoke-static {v1}, Lcom/google/android/play/deku/l;->a(Lcom/google/android/play/deku/l;)V

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :cond_0
    monitor-enter v1

    .line 17
    const/4 v0, -0x1

    .line 18
    const/4 v2, 0x0

    .line 19
    :try_start_0
    move-object v3, v1

    .line 20
    check-cast v3, Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 21
    .line 22
    invoke-static {v3}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$mgetWindowBounds(Lcom/google/android/play/deku/DekuLifecycleManager;)Landroid/graphics/Rect;

    .line 23
    .line 24
    .line 25
    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 26
    :try_start_1
    move-object v4, v1

    .line 27
    check-cast v4, Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 28
    .line 29
    invoke-static {v4}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$mgetDensityDpi(Lcom/google/android/play/deku/DekuLifecycleManager;)I

    .line 30
    .line 31
    .line 32
    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 33
    :try_start_2
    move-object v5, v1

    .line 34
    check-cast v5, Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 35
    .line 36
    invoke-static {v5}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fgetiDekuControllerService(Lcom/google/android/play/deku/DekuLifecycleManager;)Lcom/google/android/play/deku/s;

    .line 37
    .line 38
    .line 39
    move-result-object v5

    .line 40
    if-eqz v5, :cond_2

    .line 41
    .line 42
    if-eqz v3, :cond_2

    .line 43
    .line 44
    if-eq v4, v0, :cond_2

    .line 45
    .line 46
    move-object v0, v1

    .line 47
    check-cast v0, Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 48
    .line 49
    invoke-static {v0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fgetcurrentWindowBounds(Lcom/google/android/play/deku/DekuLifecycleManager;)Landroid/graphics/Rect;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    invoke-static {v3, v0}, Lcom/google/android/play/deku/j$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 54
    .line 55
    .line 56
    move-result v0

    .line 57
    if-eqz v0, :cond_1

    .line 58
    .line 59
    move-object v0, v1

    .line 60
    check-cast v0, Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 61
    .line 62
    invoke-static {v0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fgetcurrentDensityDpi(Lcom/google/android/play/deku/DekuLifecycleManager;)I

    .line 63
    .line 64
    .line 65
    move-result v0

    .line 66
    if-eq v4, v0, :cond_2

    .line 67
    .line 68
    :cond_1
    move-object v0, v1

    .line 69
    check-cast v0, Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 70
    .line 71
    invoke-static {v0, v3}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fputcurrentWindowBounds(Lcom/google/android/play/deku/DekuLifecycleManager;Landroid/graphics/Rect;)V

    .line 72
    .line 73
    .line 74
    move-object v0, v1

    .line 75
    check-cast v0, Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 76
    .line 77
    invoke-static {v0, v4}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fputcurrentDensityDpi(Lcom/google/android/play/deku/DekuLifecycleManager;I)V

    .line 78
    .line 79
    .line 80
    move-object v0, v1

    .line 81
    check-cast v0, Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 82
    .line 83
    invoke-static {v0}, Lcom/google/android/play/deku/DekuLifecycleManager;->-$$Nest$fgetiDekuControllerService(Lcom/google/android/play/deku/DekuLifecycleManager;)Lcom/google/android/play/deku/s;

    .line 84
    .line 85
    .line 86
    move-result-object v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 87
    goto :goto_1

    .line 88
    :catchall_0
    move-exception v0

    .line 89
    goto :goto_0

    .line 90
    :catchall_1
    move-exception v4

    .line 91
    move-object v7, v4

    .line 92
    move v4, v0

    .line 93
    move-object v0, v7

    .line 94
    goto :goto_0

    .line 95
    :catchall_2
    move-exception v3

    .line 96
    move v4, v0

    .line 97
    move-object v0, v3

    .line 98
    move-object v3, v2

    .line 99
    :goto_0
    :try_start_3
    const-string v5, "DekuLifecycleManager"

    .line 100
    .line 101
    const-string v6, "SDK debounced onDisplayChanged failed to read state."

    .line 102
    .line 103
    invoke-static {v5, v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 104
    .line 105
    .line 106
    :cond_2
    :goto_1
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    .line 107
    if-eqz v2, :cond_3

    .line 108
    .line 109
    :try_start_4
    sget-object v0, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    .line 110
    .line 111
    invoke-interface {v2, v3, v4, v0}, Lcom/google/android/play/deku/s;->j(Landroid/graphics/Rect;ILandroid/os/Bundle;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 112
    .line 113
    .line 114
    goto :goto_2

    .line 115
    :catchall_3
    move-exception v0

    .line 116
    const-string v1, "DekuLifecycleManager"

    .line 117
    .line 118
    const-string v2, "SDK debounced onDisplayChanged failed."

    .line 119
    .line 120
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 121
    .line 122
    .line 123
    iget-object p0, p0, Lcom/google/android/play/deku/e;->a:Ljava/lang/Object;

    .line 124
    .line 125
    monitor-enter p0

    .line 126
    :try_start_5
    move-object v1, p0

    .line 127
    check-cast v1, Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 128
    .line 129
    const/16 v2, 0xc

    .line 130
    .line 131
    invoke-virtual {v1, v2, v0}, Lcom/google/android/play/deku/DekuLifecycleManager;->logToServer(ILjava/lang/Throwable;)V

    .line 132
    .line 133
    .line 134
    monitor-exit p0

    .line 135
    goto :goto_2

    .line 136
    :catchall_4
    move-exception v0

    .line 137
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 138
    throw v0

    .line 139
    :cond_3
    :goto_2
    return-void

    .line 140
    :catchall_5
    move-exception p0

    .line 141
    :try_start_6
    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 142
    throw p0

    .line 143
    :cond_4
    iget-object p0, p0, Lcom/google/android/play/deku/e;->a:Ljava/lang/Object;

    .line 144
    .line 145
    check-cast p0, Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 146
    .line 147
    invoke-static {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->$r8$lambda$DxvO8pS3E6MyC9UZtuEz9NNkSAo(Lcom/google/android/play/deku/DekuLifecycleManager;)V

    .line 148
    .line 149
    .line 150
    return-void
.end method
