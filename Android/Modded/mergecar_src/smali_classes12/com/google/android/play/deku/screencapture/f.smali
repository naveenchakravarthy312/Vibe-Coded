.class public final Lcom/google/android/play/deku/screencapture/f;
.super Ljava/lang/Object;


# instance fields
.field private final a:Lcom/google/android/play/deku/screencapture/g;

.field private final b:Lcom/google/android/play/deku/screencapture/j;

.field private final c:Ljava/util/Map;

.field private final d:Ljava/lang/Object;

.field private e:Landroid/view/View;

.field private f:Landroid/view/SurfaceControl;

.field private g:Landroid/view/View$OnAttachStateChangeListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 1
    new-instance v0, Lcom/google/android/play/deku/screencapture/g;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/google/android/play/deku/screencapture/g;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Lcom/google/android/play/deku/screencapture/j;

    .line 7
    .line 8
    invoke-direct {v1, p1}, Lcom/google/android/play/deku/screencapture/j;-><init>(Landroid/content/Context;)V

    .line 9
    .line 10
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    new-instance p1, Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;

    .line 15
    .line 16
    invoke-direct {p1}, Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 17
    .line 18
    .line 19
    iput-object p1, p0, Lcom/google/android/play/deku/screencapture/f;->c:Ljava/util/Map;

    .line 20
    .line 21
    new-instance p1, Ljava/lang/Object;

    .line 22
    .line 23
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 24
    .line 25
    .line 26
    iput-object p1, p0, Lcom/google/android/play/deku/screencapture/f;->d:Ljava/lang/Object;

    .line 27
    .line 28
    const/4 p1, 0x0

    .line 29
    iput-object p1, p0, Lcom/google/android/play/deku/screencapture/f;->e:Landroid/view/View;

    .line 30
    .line 31
    iput-object p1, p0, Lcom/google/android/play/deku/screencapture/f;->f:Landroid/view/SurfaceControl;

    .line 32
    .line 33
    iput-object p1, p0, Lcom/google/android/play/deku/screencapture/f;->g:Landroid/view/View$OnAttachStateChangeListener;

    .line 34
    .line 35
    iput-object v0, p0, Lcom/google/android/play/deku/screencapture/f;->a:Lcom/google/android/play/deku/screencapture/g;

    .line 36
    .line 37
    iput-object v1, p0, Lcom/google/android/play/deku/screencapture/f;->b:Lcom/google/android/play/deku/screencapture/j;

    .line 38
    .line 39
    return-void
.end method

.method static bridge synthetic a(Lcom/google/android/play/deku/screencapture/f;)Landroid/view/SurfaceControl;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/screencapture/f;->f:Landroid/view/SurfaceControl;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic b(Lcom/google/android/play/deku/screencapture/f;)Landroid/view/View;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/screencapture/f;->e:Landroid/view/View;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic c(Lcom/google/android/play/deku/screencapture/f;)Lcom/google/android/play/deku/screencapture/g;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/screencapture/f;->a:Lcom/google/android/play/deku/screencapture/g;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic d(Lcom/google/android/play/deku/screencapture/f;)Ljava/lang/Object;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/screencapture/f;->d:Ljava/lang/Object;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic e(Lcom/google/android/play/deku/screencapture/f;)Ljava/util/Map;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/screencapture/f;->c:Ljava/util/Map;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic f(Lcom/google/android/play/deku/screencapture/f;Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/google/android/play/deku/screencapture/f;->k(Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static bridge synthetic j(Lcom/google/android/play/deku/screencapture/f;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lcom/google/android/play/deku/screencapture/f;->f:Landroid/view/SurfaceControl;

    .line 3
    .line 4
    return-void
.end method

.method private final k(Landroid/view/View;)V
    .locals 11

    .line 1
    iget-object v0, p0, Lcom/google/android/play/deku/screencapture/f;->c:Ljava/util/Map;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    goto/16 :goto_2

    .line 10
    .line 11
    :cond_0
    invoke-static {}, Lcom/google/android/play/deku/screencapture/f;->m()Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    const-string v2, "ScreenCaptureManager"

    .line 16
    .line 17
    if-eqz v1, :cond_1

    .line 18
    .line 19
    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    if-nez v1, :cond_1

    .line 24
    .line 25
    const-string p0, "newRootView is not attached to window, skipping update"

    .line 26
    .line 27
    :goto_0
    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :cond_1
    iget-object v1, p0, Lcom/google/android/play/deku/screencapture/f;->a:Lcom/google/android/play/deku/screencapture/g;

    .line 32
    .line 33
    invoke-virtual {v1, p1}, Lcom/google/android/play/deku/screencapture/g;->b(Landroid/view/View;)Landroid/view/SurfaceControl;

    .line 34
    .line 35
    .line 36
    move-result-object v3

    .line 37
    if-nez v3, :cond_2

    .line 38
    .line 39
    const-string p0, "Failed to get SurfaceControl for new root view."

    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_2
    iput-object v3, p0, Lcom/google/android/play/deku/screencapture/f;->f:Landroid/view/SurfaceControl;

    .line 43
    .line 44
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 45
    .line 46
    .line 47
    move-result-object v0

    .line 48
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 53
    .line 54
    .line 55
    move-result v2

    .line 56
    if-eqz v2, :cond_3

    .line 57
    .line 58
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object v2

    .line 62
    check-cast v2, Lcom/google/android/play/deku/screencapture/d;

    .line 63
    .line 64
    iget-object v4, v2, Lcom/google/android/play/deku/screencapture/d;->c:Landroid/view/SurfaceControl;

    .line 65
    .line 66
    invoke-static {v4}, Lcom/google/android/play/deku/screencapture/f$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/SurfaceControl;)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {v1, v3}, Lcom/google/android/play/deku/screencapture/g;->a(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl;

    .line 70
    .line 71
    .line 72
    move-result-object v4

    .line 73
    iput-object v4, v2, Lcom/google/android/play/deku/screencapture/d;->c:Landroid/view/SurfaceControl;

    .line 74
    .line 75
    iget-object v5, v2, Lcom/google/android/play/deku/screencapture/d;->d:Lcom/google/android/play/deku/screencapture/i;

    .line 76
    .line 77
    invoke-virtual {v5}, Lcom/google/android/play/deku/screencapture/i;->dismiss()V

    .line 78
    .line 79
    .line 80
    :try_start_0
    iget-object v5, p0, Lcom/google/android/play/deku/screencapture/f;->b:Lcom/google/android/play/deku/screencapture/j;

    .line 81
    .line 82
    iget-object v6, v2, Lcom/google/android/play/deku/screencapture/d;->b:Landroid/hardware/display/VirtualDisplay;

    .line 83
    .line 84
    new-instance v7, Lcom/google/android/play/deku/screencapture/b;

    .line 85
    .line 86
    iget-object v8, v2, Lcom/google/android/play/deku/screencapture/d;->a:Lcom/google/android/play/deku/screencapture/e;

    .line 87
    .line 88
    iget v9, v8, Lcom/google/android/play/deku/screencapture/e;->a:I

    .line 89
    .line 90
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    .line 91
    .line 92
    .line 93
    move-result v10

    .line 94
    invoke-static {v9, v10}, Lcom/google/android/play/deku/screencapture/f;->l(II)F

    .line 95
    .line 96
    .line 97
    move-result v9

    .line 98
    iget v8, v8, Lcom/google/android/play/deku/screencapture/e;->b:I

    .line 99
    .line 100
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    .line 101
    .line 102
    .line 103
    move-result v10

    .line 104
    invoke-static {v8, v10}, Lcom/google/android/play/deku/screencapture/f;->l(II)F

    .line 105
    .line 106
    .line 107
    move-result v8

    .line 108
    invoke-direct {v7, v9, v8}, Lcom/google/android/play/deku/screencapture/b;-><init>(FF)V

    .line 109
    .line 110
    .line 111
    invoke-virtual {v5, v6, v4, v7}, Lcom/google/android/play/deku/screencapture/j;->b(Landroid/hardware/display/VirtualDisplay;Landroid/view/SurfaceControl;Lcom/google/android/play/deku/screencapture/b;)Lcom/google/android/play/deku/screencapture/i;

    .line 112
    .line 113
    .line 114
    move-result-object v5

    .line 115
    iput-object v5, v2, Lcom/google/android/play/deku/screencapture/d;->d:Lcom/google/android/play/deku/screencapture/i;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 116
    .line 117
    goto :goto_1

    .line 118
    :catch_0
    move-exception p0

    .line 119
    invoke-static {v4}, Lcom/google/android/play/deku/screencapture/f$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/SurfaceControl;)V

    .line 120
    .line 121
    .line 122
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 123
    .line 124
    const-string v0, "Failed to create/show SurfaceControlPresentation"

    .line 125
    .line 126
    invoke-direct {p1, v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 127
    .line 128
    .line 129
    throw p1

    .line 130
    :cond_3
    :goto_2
    return-void
.end method

.method private static final l(II)F
    .locals 1

    .line 1
    const-string v0, "ScreenCaptureManager"

    .line 2
    .line 3
    if-lez p1, :cond_1

    .line 4
    .line 5
    if-le p0, p1, :cond_0

    .line 6
    .line 7
    const-string p0, "Upscaling is not supported. Setting scale factor to 1.0f."

    .line 8
    .line 9
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    const/high16 p0, 0x3f800000    # 1.0f

    .line 13
    .line 14
    return p0

    .line 15
    :cond_0
    int-to-float p1, p1

    .line 16
    int-to-float p0, p0

    .line 17
    div-float/2addr p0, p1

    .line 18
    return p0

    .line 19
    :cond_1
    const-string p0, "Cannot calculate scale factor: parent root view dimension is zero or negative."

    .line 20
    .line 21
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 25
    .line 26
    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    throw p1
.end method

.method private static final m()Z
    .locals 2

    .line 1
    const-string v0, "enableScreenCaptureDetachedViewFix"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-static {v0, v1}, Lcom/google/android/play/deku/config/DekuFeatureFlags;->isFeatureEnabled(Ljava/lang/String;Z)Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    return v0
.end method


# virtual methods
.method public final g(Landroid/os/Bundle;)V
    .locals 12

    .line 1
    const-string v0, "Capture resources created for session: "

    .line 2
    .line 3
    const-string v1, "ScreenCapture_"

    .line 4
    .line 5
    const-string v2, "Capture resources already exist for session: "

    .line 6
    .line 7
    const-string v3, "rootView is null, cannot get SurfaceControl for session: "

    .line 8
    .line 9
    iget-object v4, p0, Lcom/google/android/play/deku/screencapture/f;->d:Ljava/lang/Object;

    .line 10
    .line 11
    const-string v5, "deku_capture_session_id"

    .line 12
    .line 13
    invoke-virtual {p1, v5}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    .line 14
    .line 15
    .line 16
    move-result-wide v5

    .line 17
    monitor-enter v4

    .line 18
    :try_start_0
    iget-object v7, p0, Lcom/google/android/play/deku/screencapture/f;->e:Landroid/view/View;

    .line 19
    .line 20
    if-nez v7, :cond_1

    .line 21
    .line 22
    const-string p0, "ScreenCaptureManager"

    .line 23
    .line 24
    new-instance p1, Ljava/lang/StringBuilder;

    .line 25
    .line 26
    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {p1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    :goto_0
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 37
    .line 38
    .line 39
    :cond_0
    :goto_1
    monitor-exit v4

    .line 40
    return-void

    .line 41
    :cond_1
    iget-object v3, p0, Lcom/google/android/play/deku/screencapture/f;->a:Lcom/google/android/play/deku/screencapture/g;

    .line 42
    .line 43
    invoke-virtual {v3}, Lcom/google/android/play/deku/screencapture/g;->c()V

    .line 44
    .line 45
    .line 46
    iget-object v8, p0, Lcom/google/android/play/deku/screencapture/f;->f:Landroid/view/SurfaceControl;

    .line 47
    .line 48
    if-nez v8, :cond_3

    .line 49
    .line 50
    invoke-static {}, Lcom/google/android/play/deku/screencapture/f;->m()Z

    .line 51
    .line 52
    .line 53
    move-result v8

    .line 54
    if-eqz v8, :cond_2

    .line 55
    .line 56
    invoke-virtual {v7}, Landroid/view/View;->isAttachedToWindow()Z

    .line 57
    .line 58
    .line 59
    move-result v8

    .line 60
    if-nez v8, :cond_2

    .line 61
    .line 62
    const-string p0, "ScreenCaptureManager"

    .line 63
    .line 64
    const-string p1, "rootView is not attached to window, cannot get SurfaceControl"

    .line 65
    .line 66
    goto :goto_0

    .line 67
    :cond_2
    invoke-virtual {v3, v7}, Lcom/google/android/play/deku/screencapture/g;->b(Landroid/view/View;)Landroid/view/SurfaceControl;

    .line 68
    .line 69
    .line 70
    move-result-object v8

    .line 71
    iput-object v8, p0, Lcom/google/android/play/deku/screencapture/f;->f:Landroid/view/SurfaceControl;

    .line 72
    .line 73
    :cond_3
    iget-object v8, p0, Lcom/google/android/play/deku/screencapture/f;->c:Ljava/util/Map;

    .line 74
    .line 75
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 76
    .line 77
    .line 78
    move-result-object v9

    .line 79
    invoke-interface {v8, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 80
    .line 81
    .line 82
    move-result v10

    .line 83
    if-eqz v10, :cond_4

    .line 84
    .line 85
    const-string p0, "ScreenCaptureManager"

    .line 86
    .line 87
    new-instance p1, Ljava/lang/StringBuilder;

    .line 88
    .line 89
    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    invoke-virtual {p1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 93
    .line 94
    .line 95
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object p1

    .line 99
    :goto_2
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    .line 101
    .line 102
    goto :goto_1

    .line 103
    :cond_4
    iget-object v2, p0, Lcom/google/android/play/deku/screencapture/f;->f:Landroid/view/SurfaceControl;

    .line 104
    .line 105
    invoke-virtual {v3, v2}, Lcom/google/android/play/deku/screencapture/g;->a(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl;

    .line 106
    .line 107
    .line 108
    move-result-object v2

    .line 109
    const-string v3, "deku_capture_surface"

    .line 110
    .line 111
    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    .line 112
    .line 113
    .line 114
    move-result-object v3

    .line 115
    check-cast v3, Landroid/view/Surface;

    .line 116
    .line 117
    if-nez v3, :cond_5

    .line 118
    .line 119
    const-string p0, "ScreenCaptureManager"

    .line 120
    .line 121
    const-string p1, "Surface is null, cannot create VirtualDisplay"

    .line 122
    .line 123
    goto :goto_0

    .line 124
    :cond_5
    const-string v10, "deku_capture_surface_width"

    .line 125
    .line 126
    invoke-virtual {p1, v10}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    .line 127
    .line 128
    .line 129
    move-result v10

    .line 130
    const-string v11, "deku_capture_surface_height"

    .line 131
    .line 132
    invoke-virtual {p1, v11}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    .line 133
    .line 134
    .line 135
    move-result p1

    .line 136
    iget-object p0, p0, Lcom/google/android/play/deku/screencapture/f;->b:Lcom/google/android/play/deku/screencapture/j;

    .line 137
    .line 138
    new-instance v11, Ljava/lang/StringBuilder;

    .line 139
    .line 140
    invoke-direct {v11, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 141
    .line 142
    .line 143
    invoke-virtual {v11, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 144
    .line 145
    .line 146
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 147
    .line 148
    .line 149
    move-result-object v1

    .line 150
    invoke-virtual {p0, v1, v3, v10, p1}, Lcom/google/android/play/deku/screencapture/j;->a(Ljava/lang/String;Landroid/view/Surface;II)Landroid/hardware/display/VirtualDisplay;

    .line 151
    .line 152
    .line 153
    move-result-object v1

    .line 154
    new-instance v3, Lcom/google/android/play/deku/screencapture/b;

    .line 155
    .line 156
    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    .line 157
    .line 158
    .line 159
    move-result v11

    .line 160
    invoke-static {v10, v11}, Lcom/google/android/play/deku/screencapture/f;->l(II)F

    .line 161
    .line 162
    .line 163
    move-result v11

    .line 164
    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    .line 165
    .line 166
    .line 167
    move-result v7

    .line 168
    invoke-static {p1, v7}, Lcom/google/android/play/deku/screencapture/f;->l(II)F

    .line 169
    .line 170
    .line 171
    move-result v7

    .line 172
    invoke-direct {v3, v11, v7}, Lcom/google/android/play/deku/screencapture/b;-><init>(FF)V

    .line 173
    .line 174
    .line 175
    invoke-virtual {p0, v1, v2, v3}, Lcom/google/android/play/deku/screencapture/j;->b(Landroid/hardware/display/VirtualDisplay;Landroid/view/SurfaceControl;Lcom/google/android/play/deku/screencapture/b;)Lcom/google/android/play/deku/screencapture/i;

    .line 176
    .line 177
    .line 178
    move-result-object p0

    .line 179
    new-instance v3, Lcom/google/android/play/deku/screencapture/d;

    .line 180
    .line 181
    new-instance v7, Lcom/google/android/play/deku/screencapture/e;

    .line 182
    .line 183
    invoke-direct {v7, v10, p1}, Lcom/google/android/play/deku/screencapture/e;-><init>(II)V

    .line 184
    .line 185
    .line 186
    invoke-direct {v3, v7, v1, v2, p0}, Lcom/google/android/play/deku/screencapture/d;-><init>(Lcom/google/android/play/deku/screencapture/e;Landroid/hardware/display/VirtualDisplay;Landroid/view/SurfaceControl;Lcom/google/android/play/deku/screencapture/i;)V

    .line 187
    .line 188
    .line 189
    invoke-interface {v8, v9, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    .line 191
    .line 192
    const-string p0, "ScreenCaptureManager"

    .line 193
    .line 194
    const/4 p1, 0x3

    .line 195
    invoke-static {p0, p1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    .line 196
    .line 197
    .line 198
    move-result p0

    .line 199
    if-eqz p0, :cond_0

    .line 200
    .line 201
    const-string p0, "ScreenCaptureManager"

    .line 202
    .line 203
    new-instance p1, Ljava/lang/StringBuilder;

    .line 204
    .line 205
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 206
    .line 207
    .line 208
    invoke-virtual {p1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 209
    .line 210
    .line 211
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    move-result-object p1

    .line 215
    goto :goto_2

    .line 216
    :catchall_0
    move-exception p0

    .line 217
    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 218
    throw p0
.end method

.method public final h(Landroid/os/Bundle;)V
    .locals 7

    .line 1
    const-string v0, "Capture resources removed for session: "

    .line 2
    .line 3
    iget-object v1, p0, Lcom/google/android/play/deku/screencapture/f;->d:Ljava/lang/Object;

    .line 4
    .line 5
    const-string v2, "deku_capture_session_id"

    .line 6
    .line 7
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    .line 8
    .line 9
    .line 10
    move-result-wide v2

    .line 11
    monitor-enter v1

    .line 12
    :try_start_0
    iget-object p1, p0, Lcom/google/android/play/deku/screencapture/f;->c:Ljava/util/Map;

    .line 13
    .line 14
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 15
    .line 16
    .line 17
    move-result-object v4

    .line 18
    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v5

    .line 22
    check-cast v5, Lcom/google/android/play/deku/screencapture/d;

    .line 23
    .line 24
    if-eqz v5, :cond_0

    .line 25
    .line 26
    iget-object v6, v5, Lcom/google/android/play/deku/screencapture/d;->c:Landroid/view/SurfaceControl;

    .line 27
    .line 28
    invoke-static {v6}, Lcom/google/android/play/deku/screencapture/f$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/SurfaceControl;)V

    .line 29
    .line 30
    .line 31
    iget-object v6, v5, Lcom/google/android/play/deku/screencapture/d;->b:Landroid/hardware/display/VirtualDisplay;

    .line 32
    .line 33
    invoke-virtual {v6}, Landroid/hardware/display/VirtualDisplay;->release()V

    .line 34
    .line 35
    .line 36
    iget-object v5, v5, Lcom/google/android/play/deku/screencapture/d;->d:Lcom/google/android/play/deku/screencapture/i;

    .line 37
    .line 38
    invoke-virtual {v5}, Lcom/google/android/play/deku/screencapture/i;->dismiss()V

    .line 39
    .line 40
    .line 41
    invoke-interface {p1, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    const-string v4, "ScreenCaptureManager"

    .line 45
    .line 46
    new-instance v5, Ljava/lang/StringBuilder;

    .line 47
    .line 48
    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    .line 60
    .line 61
    :cond_0
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    .line 62
    .line 63
    .line 64
    move-result p1

    .line 65
    if-eqz p1, :cond_1

    .line 66
    .line 67
    iget-object p1, p0, Lcom/google/android/play/deku/screencapture/f;->f:Landroid/view/SurfaceControl;

    .line 68
    .line 69
    if-eqz p1, :cond_1

    .line 70
    .line 71
    iget-object v0, p0, Lcom/google/android/play/deku/screencapture/f;->a:Lcom/google/android/play/deku/screencapture/g;

    .line 72
    .line 73
    invoke-virtual {v0, p1}, Lcom/google/android/play/deku/screencapture/g;->d(Landroid/view/SurfaceControl;)V

    .line 74
    .line 75
    .line 76
    const/4 p1, 0x0

    .line 77
    iput-object p1, p0, Lcom/google/android/play/deku/screencapture/f;->f:Landroid/view/SurfaceControl;

    .line 78
    .line 79
    :cond_1
    monitor-exit v1

    .line 80
    return-void

    .line 81
    :catchall_0
    move-exception p0

    .line 82
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 83
    throw p0
.end method

.method public final i(Landroid/view/View;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/google/android/play/deku/screencapture/f;->d:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    invoke-static {}, Lcom/google/android/play/deku/screencapture/f;->m()Z

    .line 5
    .line 6
    .line 7
    move-result v1

    .line 8
    if-eqz v1, :cond_1

    .line 9
    .line 10
    iget-object v1, p0, Lcom/google/android/play/deku/screencapture/f;->g:Landroid/view/View$OnAttachStateChangeListener;

    .line 11
    .line 12
    if-nez v1, :cond_0

    .line 13
    .line 14
    new-instance v1, Lcom/google/android/play/deku/screencapture/c;

    .line 15
    .line 16
    invoke-direct {v1, p0}, Lcom/google/android/play/deku/screencapture/c;-><init>(Lcom/google/android/play/deku/screencapture/f;)V

    .line 17
    .line 18
    .line 19
    iput-object v1, p0, Lcom/google/android/play/deku/screencapture/f;->g:Landroid/view/View$OnAttachStateChangeListener;

    .line 20
    .line 21
    :cond_0
    iget-object v1, p0, Lcom/google/android/play/deku/screencapture/f;->g:Landroid/view/View$OnAttachStateChangeListener;

    .line 22
    .line 23
    iget-object v2, p0, Lcom/google/android/play/deku/screencapture/f;->e:Landroid/view/View;

    .line 24
    .line 25
    if-eqz v2, :cond_1

    .line 26
    .line 27
    if-eqz v1, :cond_1

    .line 28
    .line 29
    invoke-virtual {v2, v1}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 30
    .line 31
    .line 32
    :cond_1
    iput-object p1, p0, Lcom/google/android/play/deku/screencapture/f;->e:Landroid/view/View;

    .line 33
    .line 34
    if-eqz p1, :cond_3

    .line 35
    .line 36
    invoke-static {}, Lcom/google/android/play/deku/screencapture/f;->m()Z

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    if-eqz v1, :cond_2

    .line 41
    .line 42
    iget-object v1, p0, Lcom/google/android/play/deku/screencapture/f;->g:Landroid/view/View$OnAttachStateChangeListener;

    .line 43
    .line 44
    if-eqz v1, :cond_2

    .line 45
    .line 46
    invoke-virtual {p1, v1}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 47
    .line 48
    .line 49
    :cond_2
    invoke-direct {p0, p1}, Lcom/google/android/play/deku/screencapture/f;->k(Landroid/view/View;)V

    .line 50
    .line 51
    .line 52
    goto :goto_0

    .line 53
    :cond_3
    invoke-static {}, Lcom/google/android/play/deku/screencapture/f;->m()Z

    .line 54
    .line 55
    .line 56
    move-result p1

    .line 57
    if-eqz p1, :cond_4

    .line 58
    .line 59
    iget-object p1, p0, Lcom/google/android/play/deku/screencapture/f;->f:Landroid/view/SurfaceControl;

    .line 60
    .line 61
    if-eqz p1, :cond_4

    .line 62
    .line 63
    iget-object v1, p0, Lcom/google/android/play/deku/screencapture/f;->a:Lcom/google/android/play/deku/screencapture/g;

    .line 64
    .line 65
    invoke-virtual {v1, p1}, Lcom/google/android/play/deku/screencapture/g;->d(Landroid/view/SurfaceControl;)V

    .line 66
    .line 67
    .line 68
    const/4 p1, 0x0

    .line 69
    iput-object p1, p0, Lcom/google/android/play/deku/screencapture/f;->f:Landroid/view/SurfaceControl;

    .line 70
    .line 71
    :cond_4
    :goto_0
    monitor-exit v0

    .line 72
    return-void

    .line 73
    :catchall_0
    move-exception p0

    .line 74
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 75
    throw p0
.end method
