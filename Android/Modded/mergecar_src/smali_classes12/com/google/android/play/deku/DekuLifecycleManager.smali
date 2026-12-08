.class public Lcom/google/android/play/deku/DekuLifecycleManager;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;
.implements Landroid/hardware/display/DisplayManager$DisplayListener;


# static fields
.field public static final AUTHORITY_SUFFIX:Ljava/lang/String; = ".gpdeku.contentprovider0"

.field private static final EXPERIMENT_INFO_URI:I = 0x1

.field private static final MAX_BIND_ATTEMPTS:I = 0x5

.field public static final PATH_EXPERIMENT_DATA:Ljava/lang/String; = "sidekickexperimentdata"

.field private static final TAG:Ljava/lang/String; = "DekuLifecycleManager"

.field private static final URI_MATCHER:Landroid/content/UriMatcher;

.field private static final WINDOW_SIZE_CHANGE_DEBOUNCE_MS:J = 0xc8L


# instance fields
.field private activity:Landroid/app/Activity;

.field private activityInForeground:Z

.field private final application:Landroid/app/Application;

.field private bindAttempts:I

.field private connected:Z

.field private currentDensityDpi:I

.field private currentResumedActivity:Landroid/app/Activity;

.field private currentWindowBounds:Landroid/graphics/Rect;

.field private final dekuConnection:Landroid/content/ServiceConnection;

.field private final dekuControllerCallback:Lcom/google/android/play/deku/i;

.field private dekuPlayVersion:I

.field private final displayManager:Landroid/hardware/display/DisplayManager;

.field private gameStateManager:Lcom/google/android/play/deku/l;

.field private iDekuBrokerService:Lcom/google/android/play/deku/o;

.field private iDekuControllerService:Lcom/google/android/play/deku/s;

.field private isBound:Z

.field private lastResumedActivityName:Ljava/lang/String;

.field private final layoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

.field private mainThreadHandler:Landroid/os/Handler;

.field private screenCaptureManager:Lcom/google/android/play/deku/screencapture/f;

.field private final sidekickExperimentInfoManager:Lcom/google/android/play/deku/k;

.field private final windowBoundsChangedRunnable:Ljava/lang/Runnable;

.field private windowToken:Landroid/os/IBinder;


# direct methods
.method public static synthetic $r8$lambda$DxvO8pS3E6MyC9UZtuEz9NNkSAo(Lcom/google/android/play/deku/DekuLifecycleManager;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->lambda$tryRegisterEnhancedLayoutChangeListener$0()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic $r8$lambda$QyPRY_kUktVhzMpEwYHjaM326M8(Lcom/google/android/play/deku/DekuLifecycleManager;Landroid/app/Activity;Landroid/view/Window;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/google/android/play/deku/DekuLifecycleManager;->lambda$onActivityResumed$0(Landroid/app/Activity;Landroid/view/Window;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic $r8$lambda$tsAPGJM-q7ggnT51ZnKyI6kv5rI(Lcom/google/android/play/deku/DekuLifecycleManager;Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p9}, Lcom/google/android/play/deku/DekuLifecycleManager;->lambda$new$0(Landroid/view/View;IIIIIIII)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static bridge synthetic -$$Nest$fgetactivityInForeground(Lcom/google/android/play/deku/DekuLifecycleManager;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->activityInForeground:Z

    .line 2
    .line 3
    return p0
.end method

.method static bridge synthetic -$$Nest$fgetapplication(Lcom/google/android/play/deku/DekuLifecycleManager;)Landroid/app/Application;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->application:Landroid/app/Application;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetbindAttempts(Lcom/google/android/play/deku/DekuLifecycleManager;)I
    .locals 0

    .line 1
    iget p0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->bindAttempts:I

    .line 2
    .line 3
    return p0
.end method

.method static bridge synthetic -$$Nest$fgetcurrentDensityDpi(Lcom/google/android/play/deku/DekuLifecycleManager;)I
    .locals 0

    .line 1
    iget p0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->currentDensityDpi:I

    .line 2
    .line 3
    return p0
.end method

.method static bridge synthetic -$$Nest$fgetcurrentWindowBounds(Lcom/google/android/play/deku/DekuLifecycleManager;)Landroid/graphics/Rect;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->currentWindowBounds:Landroid/graphics/Rect;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdekuControllerCallback(Lcom/google/android/play/deku/DekuLifecycleManager;)Lcom/google/android/play/deku/i;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->dekuControllerCallback:Lcom/google/android/play/deku/i;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdekuPlayVersion(Lcom/google/android/play/deku/DekuLifecycleManager;)I
    .locals 0

    .line 1
    iget p0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->dekuPlayVersion:I

    .line 2
    .line 3
    return p0
.end method

.method static bridge synthetic -$$Nest$fgetgameStateManager(Lcom/google/android/play/deku/DekuLifecycleManager;)Lcom/google/android/play/deku/l;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->gameStateManager:Lcom/google/android/play/deku/l;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetiDekuBrokerService(Lcom/google/android/play/deku/DekuLifecycleManager;)Lcom/google/android/play/deku/o;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->iDekuBrokerService:Lcom/google/android/play/deku/o;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetiDekuControllerService(Lcom/google/android/play/deku/DekuLifecycleManager;)Lcom/google/android/play/deku/s;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->iDekuControllerService:Lcom/google/android/play/deku/s;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmainThreadHandler(Lcom/google/android/play/deku/DekuLifecycleManager;)Landroid/os/Handler;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->mainThreadHandler:Landroid/os/Handler;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetscreenCaptureManager(Lcom/google/android/play/deku/DekuLifecycleManager;)Lcom/google/android/play/deku/screencapture/f;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->screenCaptureManager:Lcom/google/android/play/deku/screencapture/f;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsidekickExperimentInfoManager(Lcom/google/android/play/deku/DekuLifecycleManager;)Lcom/google/android/play/deku/k;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->sidekickExperimentInfoManager:Lcom/google/android/play/deku/k;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputconnected(Lcom/google/android/play/deku/DekuLifecycleManager;Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->connected:Z

    .line 2
    .line 3
    return-void
.end method

.method static bridge synthetic -$$Nest$fputcurrentDensityDpi(Lcom/google/android/play/deku/DekuLifecycleManager;I)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->currentDensityDpi:I

    .line 2
    .line 3
    return-void
.end method

.method static bridge synthetic -$$Nest$fputcurrentWindowBounds(Lcom/google/android/play/deku/DekuLifecycleManager;Landroid/graphics/Rect;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->currentWindowBounds:Landroid/graphics/Rect;

    .line 2
    .line 3
    return-void
.end method

.method static bridge synthetic -$$Nest$fputdekuPlayVersion(Lcom/google/android/play/deku/DekuLifecycleManager;I)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->dekuPlayVersion:I

    .line 2
    .line 3
    return-void
.end method

.method static bridge synthetic -$$Nest$fputiDekuBrokerService(Lcom/google/android/play/deku/DekuLifecycleManager;Lcom/google/android/play/deku/o;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->iDekuBrokerService:Lcom/google/android/play/deku/o;

    .line 2
    .line 3
    return-void
.end method

.method static bridge synthetic -$$Nest$fputiDekuControllerService(Lcom/google/android/play/deku/DekuLifecycleManager;Lcom/google/android/play/deku/s;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->iDekuControllerService:Lcom/google/android/play/deku/s;

    .line 2
    .line 3
    return-void
.end method

.method static bridge synthetic -$$Nest$fputisBound(Lcom/google/android/play/deku/DekuLifecycleManager;Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->isBound:Z

    .line 2
    .line 3
    return-void
.end method

.method static bridge synthetic -$$Nest$mbind(Lcom/google/android/play/deku/DekuLifecycleManager;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->bind()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static bridge synthetic -$$Nest$mgetDensityDpi(Lcom/google/android/play/deku/DekuLifecycleManager;)I
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->getDensityDpi()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method static bridge synthetic -$$Nest$mgetWindowBounds(Lcom/google/android/play/deku/DekuLifecycleManager;)Landroid/graphics/Rect;
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->getWindowBounds()Landroid/graphics/Rect;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method static bridge synthetic -$$Nest$mresetConnection(Lcom/google/android/play/deku/DekuLifecycleManager;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->resetConnection()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static bridge synthetic -$$Nest$msendActivityResumed(Lcom/google/android/play/deku/DekuLifecycleManager;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->sendActivityResumed()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static bridge synthetic -$$Nest$mtryRegisterEnhancedLayoutChangeListener(Lcom/google/android/play/deku/DekuLifecycleManager;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->tryRegisterEnhancedLayoutChangeListener()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static bridge synthetic -$$Nest$munbind(Lcom/google/android/play/deku/DekuLifecycleManager;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->unbind()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static bridge synthetic -$$Nest$smisScreenCaptureSupported()Z
    .locals 1

    .line 1
    invoke-static {}, Lcom/google/android/play/deku/DekuLifecycleManager;->isScreenCaptureSupported()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    return v0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Landroid/content/UriMatcher;

    .line 2
    .line 3
    const/4 v1, -0x1

    .line 4
    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lcom/google/android/play/deku/DekuLifecycleManager;->URI_MATCHER:Landroid/content/UriMatcher;

    .line 8
    .line 9
    return-void
.end method

.method constructor <init>(Landroid/app/Application;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lcom/google/android/play/deku/i;

    .line 5
    .line 6
    invoke-direct {v0, p0}, Lcom/google/android/play/deku/i;-><init>(Lcom/google/android/play/deku/DekuLifecycleManager;)V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->dekuControllerCallback:Lcom/google/android/play/deku/i;

    .line 10
    .line 11
    new-instance v0, Lcom/google/android/play/deku/j;

    .line 12
    .line 13
    invoke-direct {v0, p0}, Lcom/google/android/play/deku/j;-><init>(Lcom/google/android/play/deku/DekuLifecycleManager;)V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->dekuConnection:Landroid/content/ServiceConnection;

    .line 17
    .line 18
    const/4 v0, 0x0

    .line 19
    iput-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->windowToken:Landroid/os/IBinder;

    .line 20
    .line 21
    iput-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->activity:Landroid/app/Activity;

    .line 22
    .line 23
    iput-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->currentResumedActivity:Landroid/app/Activity;

    .line 24
    .line 25
    iput-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->lastResumedActivityName:Ljava/lang/String;

    .line 26
    .line 27
    const/4 v1, 0x0

    .line 28
    iput-boolean v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->activityInForeground:Z

    .line 29
    .line 30
    iput-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->iDekuBrokerService:Lcom/google/android/play/deku/o;

    .line 31
    .line 32
    iput-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->iDekuControllerService:Lcom/google/android/play/deku/s;

    .line 33
    .line 34
    iput-boolean v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->isBound:Z

    .line 35
    .line 36
    iput-boolean v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->connected:Z

    .line 37
    .line 38
    iput v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->bindAttempts:I

    .line 39
    .line 40
    const/4 v1, -0x1

    .line 41
    iput v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->dekuPlayVersion:I

    .line 42
    .line 43
    iput-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->currentWindowBounds:Landroid/graphics/Rect;

    .line 44
    .line 45
    iput v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->currentDensityDpi:I

    .line 46
    .line 47
    iput-object p1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->application:Landroid/app/Application;

    .line 48
    .line 49
    new-instance v1, Landroid/os/Handler;

    .line 50
    .line 51
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 52
    .line 53
    .line 54
    move-result-object v2

    .line 55
    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 56
    .line 57
    .line 58
    iput-object v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->mainThreadHandler:Landroid/os/Handler;

    .line 59
    .line 60
    const-string v1, "display"

    .line 61
    .line 62
    invoke-virtual {p1, v1}, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    check-cast v1, Landroid/hardware/display/DisplayManager;

    .line 67
    .line 68
    iput-object v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->displayManager:Landroid/hardware/display/DisplayManager;

    .line 69
    .line 70
    new-instance v1, Lcom/google/android/play/deku/k;

    .line 71
    .line 72
    invoke-direct {v1, p1}, Lcom/google/android/play/deku/k;-><init>(Landroid/content/Context;)V

    .line 73
    .line 74
    .line 75
    iput-object v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->sidekickExperimentInfoManager:Lcom/google/android/play/deku/k;

    .line 76
    .line 77
    new-instance p1, Lcom/google/android/play/deku/e;

    .line 78
    .line 79
    const/4 v1, 0x1

    .line 80
    invoke-direct {p1, p0, v1, v0}, Lcom/google/android/play/deku/e;-><init>(Lcom/google/android/play/deku/DekuLifecycleManager;I[B)V

    .line 81
    .line 82
    .line 83
    iput-object p1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->windowBoundsChangedRunnable:Ljava/lang/Runnable;

    .line 84
    .line 85
    new-instance p1, Lcom/google/android/play/deku/f;

    .line 86
    .line 87
    invoke-direct {p1, p0}, Lcom/google/android/play/deku/f;-><init>(Lcom/google/android/play/deku/DekuLifecycleManager;)V

    .line 88
    .line 89
    .line 90
    iput-object p1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->layoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

    .line 91
    .line 92
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 93
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Application;

    invoke-direct {p0, p1}, Lcom/google/android/play/deku/DekuLifecycleManager;-><init>(Landroid/app/Application;)V

    return-void
.end method

.method private attachLayoutChangeListenerIfNeeded(Landroid/view/Window;)V
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1e

    .line 4
    .line 5
    if-lt v0, v1, :cond_0

    .line 6
    .line 7
    const-string v0, "enableSdkEnhancedWindowBoundsTracking"

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    invoke-static {v0, v1}, Lcom/google/android/play/deku/config/DekuFeatureFlags;->isFeatureEnabled(Ljava/lang/String;Z)Z

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    if-eqz v0, :cond_0

    .line 15
    .line 16
    :try_start_0
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    iget-object v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->layoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

    .line 21
    .line 22
    invoke-virtual {v0, v1}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    iget-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->layoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

    .line 30
    .line 31
    invoke-virtual {p1, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 32
    .line 33
    .line 34
    invoke-direct {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->getWindowBounds()Landroid/graphics/Rect;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    iput-object p1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->currentWindowBounds:Landroid/graphics/Rect;

    .line 39
    .line 40
    invoke-direct {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->getDensityDpi()I

    .line 41
    .line 42
    .line 43
    move-result p1

    .line 44
    iput p1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->currentDensityDpi:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 45
    .line 46
    return-void

    .line 47
    :catchall_0
    move-exception p0

    .line 48
    const-string p1, "DekuLifecycleManager"

    .line 49
    .line 50
    const-string v0, "Failed to attach layout change listener."

    .line 51
    .line 52
    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 53
    .line 54
    .line 55
    :cond_0
    return-void
.end method

.method private declared-synchronized bind()V
    .locals 4

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->bindAttempts:I

    .line 3
    .line 4
    const/4 v1, 0x1

    .line 5
    add-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->bindAttempts:I

    .line 7
    .line 8
    new-instance v0, Landroid/content/Intent;

    .line 9
    .line 10
    const-string v2, "com.google.android.play.deku.action.BIND_DEKU_BROKER_SERVICE"

    .line 11
    .line 12
    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    const-string v2, "com.android.vending"

    .line 16
    .line 17
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 18
    .line 19
    .line 20
    iget-object v2, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->application:Landroid/app/Application;

    .line 21
    .line 22
    iget-object v3, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->dekuConnection:Landroid/content/ServiceConnection;

    .line 23
    .line 24
    invoke-virtual {v2, v0, v3, v1}, Landroid/app/Application;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 25
    .line 26
    .line 27
    monitor-exit p0

    .line 28
    return-void

    .line 29
    :catchall_0
    move-exception v0

    .line 30
    :try_start_1
    const-string v1, "DekuLifecycleManager"

    .line 31
    .line 32
    const-string v2, "bind failed."

    .line 33
    .line 34
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 35
    .line 36
    .line 37
    monitor-exit p0

    .line 38
    return-void

    .line 39
    :catchall_1
    move-exception v0

    .line 40
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 41
    throw v0
.end method

.method private declared-synchronized getDensityDpi()I
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->activity:Landroid/app/Activity;

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 7
    .line 8
    const/16 v1, 0x1e

    .line 9
    .line 10
    if-lt v0, v1, :cond_0

    .line 11
    .line 12
    iget-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->activity:Landroid/app/Activity;

    .line 13
    .line 14
    invoke-static {v0}, Lcom/google/android/play/deku/DekuLifecycleManager$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/Activity;)Landroid/view/Display;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    if-eqz v0, :cond_0

    .line 19
    .line 20
    iget-object v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->activity:Landroid/app/Activity;

    .line 21
    .line 22
    invoke-virtual {v1, v0}, Landroid/app/Activity;->createDisplayContext(Landroid/view/Display;)Landroid/content/Context;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 35
    .line 36
    monitor-exit p0

    .line 37
    return v0

    .line 38
    :catchall_0
    move-exception v0

    .line 39
    :try_start_1
    const-string v1, "DekuLifecycleManager"

    .line 40
    .line 41
    const-string v2, "getDensityDpi failed."

    .line 42
    .line 43
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 44
    .line 45
    .line 46
    :cond_0
    monitor-exit p0

    .line 47
    const/4 p0, -0x1

    .line 48
    return p0

    .line 49
    :catchall_1
    move-exception v0

    .line 50
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 51
    throw v0
.end method

.method private declared-synchronized getDisplayId()I
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->activity:Landroid/app/Activity;

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    iget-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->activity:Landroid/app/Activity;

    .line 13
    .line 14
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    invoke-virtual {v0}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    .line 27
    .line 28
    .line 29
    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 30
    monitor-exit p0

    .line 31
    return v0

    .line 32
    :catchall_0
    move-exception v0

    .line 33
    :try_start_1
    const-string v1, "DekuLifecycleManager"

    .line 34
    .line 35
    const-string v2, "getDisplayId failed."

    .line 36
    .line 37
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 38
    .line 39
    .line 40
    :cond_0
    monitor-exit p0

    .line 41
    const/4 p0, -0x1

    .line 42
    return p0

    .line 43
    :catchall_1
    move-exception v0

    .line 44
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 45
    throw v0
.end method

.method private declared-synchronized getWindowBounds()Landroid/graphics/Rect;
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->activity:Landroid/app/Activity;

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 7
    .line 8
    const/16 v1, 0x1e

    .line 9
    .line 10
    if-lt v0, v1, :cond_0

    .line 11
    .line 12
    iget-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->activity:Landroid/app/Activity;

    .line 13
    .line 14
    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-static {v0}, Lcom/google/android/play/deku/DekuLifecycleManager$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/WindowManager;)Landroid/view/WindowMetrics;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    invoke-static {v0}, Lcom/google/android/play/deku/DekuLifecycleManager$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/WindowMetrics;)Landroid/graphics/Rect;

    .line 23
    .line 24
    .line 25
    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 26
    monitor-exit p0

    .line 27
    return-object v0

    .line 28
    :catchall_0
    move-exception v0

    .line 29
    :try_start_1
    const-string v1, "DekuLifecycleManager"

    .line 30
    .line 31
    const-string v2, "getWindowBounds failed."

    .line 32
    .line 33
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 34
    .line 35
    .line 36
    :cond_0
    monitor-exit p0

    .line 37
    const/4 p0, 0x0

    .line 38
    return-object p0

    .line 39
    :catchall_1
    move-exception v0

    .line 40
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 41
    throw v0
.end method

.method private static isScreenCaptureSupported()Z
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x21

    .line 4
    .line 5
    if-lt v0, v1, :cond_0

    .line 6
    .line 7
    const/4 v0, 0x1

    .line 8
    return v0

    .line 9
    :cond_0
    const/4 v0, 0x0

    .line 10
    return v0
.end method

.method private synthetic lambda$new$0(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 1
    if-ne p2, p6, :cond_1

    if-ne p3, p7, :cond_1

    if-ne p4, p8, :cond_1

    if-eq p5, p9, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->mainThreadHandler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->windowBoundsChangedRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->mainThreadHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->windowBoundsChangedRunnable:Ljava/lang/Runnable;

    const-wide/16 p2, 0xc8

    invoke-virtual {p1, p0, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private synthetic lambda$onActivityResumed$0(Landroid/app/Activity;Landroid/view/Window;)V
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->currentResumedActivity:Landroid/app/Activity;

    .line 3
    .line 4
    if-ne p1, v0, :cond_2

    .line 5
    .line 6
    iget-boolean v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->activityInForeground:Z

    .line 7
    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    iput-object p1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->activity:Landroid/app/Activity;

    .line 12
    .line 13
    invoke-virtual {p2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    iput-object p1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->windowToken:Landroid/os/IBinder;

    .line 22
    .line 23
    invoke-direct {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->sendActivityResumed()V

    .line 24
    .line 25
    .line 26
    iget-boolean p1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->activityInForeground:Z

    .line 27
    .line 28
    if-eqz p1, :cond_1

    .line 29
    .line 30
    invoke-direct {p0, p2}, Lcom/google/android/play/deku/DekuLifecycleManager;->attachLayoutChangeListenerIfNeeded(Landroid/view/Window;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 31
    .line 32
    .line 33
    :cond_1
    :try_start_1
    invoke-virtual {p2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    .line 38
    .line 39
    .line 40
    move-result-object p1

    .line 41
    iget-object p2, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->screenCaptureManager:Lcom/google/android/play/deku/screencapture/f;

    .line 42
    .line 43
    if-eqz p2, :cond_3

    .line 44
    .line 45
    invoke-static {}, Lcom/google/android/play/deku/DekuLifecycleManager;->isScreenCaptureSupported()Z

    .line 46
    .line 47
    .line 48
    move-result v0

    .line 49
    if-eqz v0, :cond_3

    .line 50
    .line 51
    invoke-virtual {p2, p1}, Lcom/google/android/play/deku/screencapture/f;->i(Landroid/view/View;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 52
    .line 53
    .line 54
    goto :goto_1

    .line 55
    :catchall_0
    move-exception p1

    .line 56
    :try_start_2
    const-string p2, "DekuLifecycleManager"

    .line 57
    .line 58
    const-string v0, "setRootView failed."

    .line 59
    .line 60
    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 61
    .line 62
    .line 63
    const/16 p2, 0xb

    .line 64
    .line 65
    invoke-virtual {p0, p2, p1}, Lcom/google/android/play/deku/DekuLifecycleManager;->logToServer(ILjava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 66
    .line 67
    .line 68
    goto :goto_1

    .line 69
    :cond_2
    :goto_0
    :try_start_3
    monitor-exit p0

    .line 70
    return-void

    .line 71
    :catchall_1
    move-exception p1

    .line 72
    goto :goto_2

    .line 73
    :catchall_2
    move-exception p1

    .line 74
    const-string p2, "DekuLifecycleManager"

    .line 75
    .line 76
    const-string v0, "getDecorView failed."

    .line 77
    .line 78
    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 79
    .line 80
    .line 81
    const/4 p2, 0x1

    .line 82
    invoke-virtual {p0, p2, p1}, Lcom/google/android/play/deku/DekuLifecycleManager;->logToServer(ILjava/lang/Throwable;)V

    .line 83
    .line 84
    .line 85
    :cond_3
    :goto_1
    monitor-exit p0

    .line 86
    return-void

    .line 87
    :goto_2
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 88
    throw p1
.end method

.method private synthetic lambda$tryRegisterEnhancedLayoutChangeListener$0()V
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->activityInForeground:Z

    .line 3
    .line 4
    if-eqz v0, :cond_1

    .line 5
    .line 6
    iget-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->activity:Landroid/app/Activity;

    .line 7
    .line 8
    if-eqz v0, :cond_1

    .line 9
    .line 10
    iget-object v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->currentResumedActivity:Landroid/app/Activity;

    .line 11
    .line 12
    if-eq v1, v0, :cond_0

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_0
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    if-eqz v0, :cond_1

    .line 20
    .line 21
    invoke-direct {p0, v0}, Lcom/google/android/play/deku/DekuLifecycleManager;->attachLayoutChangeListenerIfNeeded(Landroid/view/Window;)V

    .line 22
    .line 23
    .line 24
    :cond_1
    :goto_0
    monitor-exit p0

    .line 25
    return-void

    .line 26
    :catchall_0
    move-exception v0

    .line 27
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 28
    throw v0
.end method

.method private declared-synchronized resetConnection()V
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    const/4 v0, 0x0

    .line 3
    :try_start_0
    iput-boolean v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->isBound:Z

    .line 4
    .line 5
    iput-boolean v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->connected:Z

    .line 6
    .line 7
    const/4 v0, 0x0

    .line 8
    iput-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->iDekuBrokerService:Lcom/google/android/play/deku/o;

    .line 9
    .line 10
    iput-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->iDekuControllerService:Lcom/google/android/play/deku/s;

    .line 11
    .line 12
    invoke-static {v0}, Lcom/google/android/play/deku/config/DekuFeatureFlags;->setFeatureFlagsBundle(Landroid/os/Bundle;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 13
    .line 14
    .line 15
    monitor-exit p0

    .line 16
    return-void

    .line 17
    :catchall_0
    move-exception v0

    .line 18
    :try_start_1
    const-string v1, "DekuLifecycleManager"

    .line 19
    .line 20
    const-string v2, "resetConnection failed."

    .line 21
    .line 22
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 23
    .line 24
    .line 25
    monitor-exit p0

    .line 26
    return-void

    .line 27
    :catchall_1
    move-exception v0

    .line 28
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 29
    throw v0
.end method

.method private declared-synchronized sendActivityResumed()V
    .locals 6

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->connected:Z

    .line 3
    .line 4
    if-eqz v0, :cond_8

    .line 5
    .line 6
    iget-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->iDekuControllerService:Lcom/google/android/play/deku/s;

    .line 7
    .line 8
    if-eqz v0, :cond_8

    .line 9
    .line 10
    iget-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->windowToken:Landroid/os/IBinder;

    .line 11
    .line 12
    if-eqz v0, :cond_8

    .line 13
    .line 14
    iget-boolean v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->activityInForeground:Z

    .line 15
    .line 16
    if-nez v0, :cond_0

    .line 17
    .line 18
    goto :goto_0

    .line 19
    :cond_0
    invoke-direct {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->getWindowBounds()Landroid/graphics/Rect;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    invoke-direct {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->getDensityDpi()I

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    iget v2, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->dekuPlayVersion:I

    .line 28
    .line 29
    const/4 v3, -0x1

    .line 30
    if-lez v2, :cond_4

    .line 31
    .line 32
    new-instance v2, Landroid/os/Bundle;

    .line 33
    .line 34
    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 35
    .line 36
    .line 37
    if-eqz v0, :cond_1

    .line 38
    .line 39
    const-string v4, "windowBounds"

    .line 40
    .line 41
    invoke-virtual {v2, v4, v0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 42
    .line 43
    .line 44
    :cond_1
    if-eq v1, v3, :cond_2

    .line 45
    .line 46
    const-string v0, "densityDpi"

    .line 47
    .line 48
    invoke-virtual {v2, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 49
    .line 50
    .line 51
    :cond_2
    iget-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->iDekuControllerService:Lcom/google/android/play/deku/s;

    .line 52
    .line 53
    if-eqz v0, :cond_8

    .line 54
    .line 55
    iget-object v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->windowToken:Landroid/os/IBinder;

    .line 56
    .line 57
    if-eqz v1, :cond_8

    .line 58
    .line 59
    iget-object v3, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->lastResumedActivityName:Ljava/lang/String;

    .line 60
    .line 61
    if-nez v3, :cond_3

    .line 62
    .line 63
    const-string v3, ""

    .line 64
    .line 65
    :cond_3
    invoke-interface {v0, v3, v1, v2}, Lcom/google/android/play/deku/s;->g(Ljava/lang/String;Landroid/os/IBinder;Landroid/os/Bundle;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    .line 67
    .line 68
    monitor-exit p0

    .line 69
    return-void

    .line 70
    :cond_4
    :try_start_1
    new-instance v2, Landroid/os/Bundle;

    .line 71
    .line 72
    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 73
    .line 74
    .line 75
    iget-object v4, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->lastResumedActivityName:Ljava/lang/String;

    .line 76
    .line 77
    if-eqz v4, :cond_5

    .line 78
    .line 79
    const-string v5, "activityName"

    .line 80
    .line 81
    invoke-virtual {v2, v5, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    :cond_5
    if-eqz v0, :cond_6

    .line 85
    .line 86
    const-string v4, "windowBounds"

    .line 87
    .line 88
    invoke-virtual {v2, v4, v0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 89
    .line 90
    .line 91
    :cond_6
    if-eq v1, v3, :cond_7

    .line 92
    .line 93
    const-string v0, "densityDpi"

    .line 94
    .line 95
    invoke-virtual {v2, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 96
    .line 97
    .line 98
    :cond_7
    iget-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->iDekuControllerService:Lcom/google/android/play/deku/s;

    .line 99
    .line 100
    if-eqz v0, :cond_8

    .line 101
    .line 102
    iget-object v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->windowToken:Landroid/os/IBinder;

    .line 103
    .line 104
    if-eqz v1, :cond_8

    .line 105
    .line 106
    invoke-interface {v0, v1, v2}, Lcom/google/android/play/deku/s;->k(Landroid/os/IBinder;Landroid/os/Bundle;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 107
    .line 108
    .line 109
    monitor-exit p0

    .line 110
    return-void

    .line 111
    :cond_8
    :goto_0
    monitor-exit p0

    .line 112
    return-void

    .line 113
    :catchall_0
    move-exception v0

    .line 114
    :try_start_2
    iget v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->dekuPlayVersion:I

    .line 115
    .line 116
    if-lez v1, :cond_9

    .line 117
    .line 118
    const-string v1, "DekuLifecycleManager"

    .line 119
    .line 120
    const-string v2, "onActivityResumed failed."

    .line 121
    .line 122
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 123
    .line 124
    .line 125
    const/4 v1, 0x3

    .line 126
    invoke-virtual {p0, v1, v0}, Lcom/google/android/play/deku/DekuLifecycleManager;->logToServer(ILjava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 127
    .line 128
    .line 129
    monitor-exit p0

    .line 130
    return-void

    .line 131
    :cond_9
    :try_start_3
    const-string v1, "DekuLifecycleManager"

    .line 132
    .line 133
    const-string v2, "onWindowUpdated failed."

    .line 134
    .line 135
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 136
    .line 137
    .line 138
    const/4 v1, 0x2

    .line 139
    invoke-virtual {p0, v1, v0}, Lcom/google/android/play/deku/DekuLifecycleManager;->logToServer(ILjava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 140
    .line 141
    .line 142
    monitor-exit p0

    .line 143
    return-void

    .line 144
    :catchall_1
    move-exception v0

    .line 145
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 146
    throw v0
.end method

.method private declared-synchronized tryRegisterEnhancedLayoutChangeListener()V
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->activityInForeground:Z

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    iget-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->activity:Landroid/app/Activity;

    .line 7
    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    iget-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->mainThreadHandler:Landroid/os/Handler;

    .line 11
    .line 12
    new-instance v1, Lcom/google/android/play/deku/e;

    .line 13
    .line 14
    const/4 v2, 0x0

    .line 15
    invoke-direct {v1, p0, v2}, Lcom/google/android/play/deku/e;-><init>(Ljava/lang/Object;I)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 19
    .line 20
    .line 21
    monitor-exit p0

    .line 22
    return-void

    .line 23
    :cond_0
    monitor-exit p0

    .line 24
    return-void

    .line 25
    :catchall_0
    move-exception v0

    .line 26
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 27
    throw v0
.end method

.method private declared-synchronized unbind()V
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->isBound:Z

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    invoke-direct {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->resetConnection()V

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->application:Landroid/app/Application;

    .line 10
    .line 11
    iget-object v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->dekuConnection:Landroid/content/ServiceConnection;

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Landroid/app/Application;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 14
    .line 15
    .line 16
    monitor-exit p0

    .line 17
    return-void

    .line 18
    :cond_0
    monitor-exit p0

    .line 19
    return-void

    .line 20
    :catchall_0
    move-exception v0

    .line 21
    :try_start_1
    const-string v1, "DekuLifecycleManager"

    .line 22
    .line 23
    const-string v2, "unbind failed."

    .line 24
    .line 25
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 26
    .line 27
    .line 28
    monitor-exit p0

    .line 29
    return-void

    .line 30
    :catchall_1
    move-exception v0

    .line 31
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 32
    throw v0
.end method


# virtual methods
.method public getActivityInForeground()Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->activityInForeground:Z

    .line 2
    .line 3
    return p0
.end method

.method protected getBinderAttempts()I
    .locals 0

    .line 1
    iget p0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->bindAttempts:I

    .line 2
    .line 3
    return p0
.end method

.method getDekuControllerCallbackForTesting()Lcom/google/android/play/deku/p;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->dekuControllerCallback:Lcom/google/android/play/deku/i;

    .line 2
    .line 3
    return-object p0
.end method

.method public declared-synchronized getExperimentDataCursor(Landroid/net/Uri;[Ljava/lang/String;)Landroid/database/Cursor;
    .locals 4

    .line 1
    const-string v0, "Unsupported URI: "

    .line 2
    .line 3
    monitor-enter p0

    .line 4
    const/4 v1, 0x0

    .line 5
    :try_start_0
    sget-object v2, Lcom/google/android/play/deku/DekuLifecycleManager;->URI_MATCHER:Landroid/content/UriMatcher;

    .line 6
    .line 7
    invoke-virtual {v2, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    const/4 v3, 0x1

    .line 12
    if-eq v2, v3, :cond_0

    .line 13
    .line 14
    const-string p2, "DekuLifecycleManager"

    .line 15
    .line 16
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    new-instance v2, Ljava/lang/StringBuilder;

    .line 21
    .line 22
    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 33
    .line 34
    .line 35
    monitor-exit p0

    .line 36
    return-object v1

    .line 37
    :cond_0
    :try_start_1
    iget-object p1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->sidekickExperimentInfoManager:Lcom/google/android/play/deku/k;

    .line 38
    .line 39
    invoke-virtual {p1, p2}, Lcom/google/android/play/deku/k;->a([Ljava/lang/String;)Landroid/database/Cursor;

    .line 40
    .line 41
    .line 42
    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 43
    monitor-exit p0

    .line 44
    return-object p1

    .line 45
    :catchall_0
    move-exception p1

    .line 46
    :try_start_2
    const-string p2, "DekuLifecycleManager"

    .line 47
    .line 48
    const-string v0, "Failed to query experiment info"

    .line 49
    .line 50
    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 51
    .line 52
    .line 53
    monitor-exit p0

    .line 54
    return-object v1

    .line 55
    :catchall_1
    move-exception p1

    .line 56
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 57
    throw p1
.end method

.method public getLastResumedActivityName()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->lastResumedActivityName:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getWindowToken()Landroid/os/IBinder;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->windowToken:Landroid/os/IBinder;

    .line 2
    .line 3
    return-object p0
.end method

.method public initialize()V
    .locals 3

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->application:Landroid/app/Application;

    .line 2
    .line 3
    invoke-virtual {v0, p0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 4
    .line 5
    .line 6
    invoke-static {}, Lcom/google/android/play/deku/DekuLifecycleManager;->isScreenCaptureSupported()Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    new-instance v0, Lcom/google/android/play/deku/screencapture/f;

    .line 13
    .line 14
    iget-object v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->application:Landroid/app/Application;

    .line 15
    .line 16
    invoke-direct {v0, v1}, Lcom/google/android/play/deku/screencapture/f;-><init>(Landroid/content/Context;)V

    .line 17
    .line 18
    .line 19
    iput-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->screenCaptureManager:Lcom/google/android/play/deku/screencapture/f;

    .line 20
    .line 21
    :cond_0
    new-instance v0, Lcom/google/android/play/deku/l;

    .line 22
    .line 23
    iget-object v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->application:Landroid/app/Application;

    .line 24
    .line 25
    invoke-direct {v0, v1}, Lcom/google/android/play/deku/l;-><init>(Landroid/content/Context;)V

    .line 26
    .line 27
    .line 28
    iput-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->gameStateManager:Lcom/google/android/play/deku/l;

    .line 29
    .line 30
    iget-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->displayManager:Landroid/hardware/display/DisplayManager;

    .line 31
    .line 32
    iget-object v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->mainThreadHandler:Landroid/os/Handler;

    .line 33
    .line 34
    invoke-virtual {v0, p0, v1}, Landroid/hardware/display/DisplayManager;->registerDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;Landroid/os/Handler;)V

    .line 35
    .line 36
    .line 37
    sget-object v0, Lcom/google/android/play/deku/DekuLifecycleManager;->URI_MATCHER:Landroid/content/UriMatcher;

    .line 38
    .line 39
    iget-object p0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->application:Landroid/app/Application;

    .line 40
    .line 41
    invoke-virtual {p0}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    new-instance v1, Ljava/lang/StringBuilder;

    .line 46
    .line 47
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 48
    .line 49
    .line 50
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    const-string p0, ".gpdeku.contentprovider0"

    .line 54
    .line 55
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    const-string v1, "sidekickexperimentdata"

    .line 63
    .line 64
    const/4 v2, 0x1

    .line 65
    invoke-virtual {v0, p0, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    .line 67
    .line 68
    return-void

    .line 69
    :catchall_0
    move-exception p0

    .line 70
    const-string v0, "DekuLifecycleManager"

    .line 71
    .line 72
    const-string v1, "initialize failed."

    .line 73
    .line 74
    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 75
    .line 76
    .line 77
    return-void
.end method

.method protected logToServer(ILjava/lang/Throwable;)V
    .locals 2

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->iDekuControllerService:Lcom/google/android/play/deku/s;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-static {p2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p2

    .line 17
    sget-object v1, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    .line 18
    .line 19
    invoke-interface {p0, p1, v0, p2, v1}, Lcom/google/android/play/deku/s;->c(ILjava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 20
    .line 21
    .line 22
    return-void

    .line 23
    :catchall_0
    move-exception p0

    .line 24
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    const-string p1, "DekuLifecycleManager"

    .line 33
    .line 34
    const-string p2, "Failed to log to server: "

    .line 35
    .line 36
    invoke-virtual {p2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    .line 42
    .line 43
    :cond_0
    return-void
.end method

.method public declared-synchronized onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3
    .line 4
    .line 5
    move-result-object p1

    .line 6
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    iget-object p2, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->iDekuControllerService:Lcom/google/android/play/deku/s;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 11
    .line 12
    if-nez p2, :cond_0

    .line 13
    .line 14
    monitor-exit p0

    .line 15
    return-void

    .line 16
    :cond_0
    :try_start_1
    sget-object v0, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    .line 17
    .line 18
    invoke-interface {p2, p1, v0}, Lcom/google/android/play/deku/s;->d(Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 19
    .line 20
    .line 21
    monitor-exit p0

    .line 22
    return-void

    .line 23
    :catchall_0
    move-exception p1

    .line 24
    :try_start_2
    const-string p2, "DekuLifecycleManager"

    .line 25
    .line 26
    const-string v0, "onActivityCreated failed."

    .line 27
    .line 28
    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 29
    .line 30
    .line 31
    const/4 p2, 0x5

    .line 32
    invoke-virtual {p0, p2, p1}, Lcom/google/android/play/deku/DekuLifecycleManager;->logToServer(ILjava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 33
    .line 34
    .line 35
    monitor-exit p0

    .line 36
    return-void

    .line 37
    :catchall_1
    move-exception p1

    .line 38
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 39
    throw p1
.end method

.method public declared-synchronized onActivityDestroyed(Landroid/app/Activity;)V
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3
    .line 4
    .line 5
    move-result-object p1

    .line 6
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    iget-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->lastResumedActivityName:Ljava/lang/String;

    .line 11
    .line 12
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    if-eqz v0, :cond_0

    .line 17
    .line 18
    const/4 v0, 0x0

    .line 19
    iput-boolean v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->activityInForeground:Z

    .line 20
    .line 21
    :cond_0
    iget-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->iDekuControllerService:Lcom/google/android/play/deku/s;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 22
    .line 23
    if-nez v0, :cond_1

    .line 24
    .line 25
    monitor-exit p0

    .line 26
    return-void

    .line 27
    :cond_1
    :try_start_1
    sget-object v1, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    .line 28
    .line 29
    invoke-interface {v0, p1, v1}, Lcom/google/android/play/deku/s;->e(Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 30
    .line 31
    .line 32
    monitor-exit p0

    .line 33
    return-void

    .line 34
    :catchall_0
    move-exception p1

    .line 35
    :try_start_2
    const-string v0, "DekuLifecycleManager"

    .line 36
    .line 37
    const-string v1, "onActivityDestroyed failed."

    .line 38
    .line 39
    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 40
    .line 41
    .line 42
    const/16 v0, 0x8

    .line 43
    .line 44
    invoke-virtual {p0, v0, p1}, Lcom/google/android/play/deku/DekuLifecycleManager;->logToServer(ILjava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 45
    .line 46
    .line 47
    monitor-exit p0

    .line 48
    return-void

    .line 49
    :catchall_1
    move-exception p1

    .line 50
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 51
    throw p1
.end method

.method public declared-synchronized onActivityPaused(Landroid/app/Activity;)V
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->currentResumedActivity:Landroid/app/Activity;

    .line 3
    .line 4
    if-ne p1, v0, :cond_0

    .line 5
    .line 6
    const/4 v0, 0x0

    .line 7
    iput-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->currentResumedActivity:Landroid/app/Activity;

    .line 8
    .line 9
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    iget-object v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->lastResumedActivityName:Ljava/lang/String;

    .line 18
    .line 19
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    if-eqz v1, :cond_1

    .line 24
    .line 25
    const/4 v1, 0x0

    .line 26
    iput-boolean v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->activityInForeground:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 27
    .line 28
    :cond_1
    :try_start_1
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    if-eqz p1, :cond_2

    .line 33
    .line 34
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    iget-object v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->layoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

    .line 39
    .line 40
    invoke-virtual {p1, v1}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 41
    .line 42
    .line 43
    goto :goto_0

    .line 44
    :catchall_0
    move-exception p1

    .line 45
    :try_start_2
    const-string v1, "DekuLifecycleManager"

    .line 46
    .line 47
    const-string v2, "Failed to remove layout change listener."

    .line 48
    .line 49
    invoke-static {v1, v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 50
    .line 51
    .line 52
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->mainThreadHandler:Landroid/os/Handler;

    .line 53
    .line 54
    iget-object v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->windowBoundsChangedRunnable:Ljava/lang/Runnable;

    .line 55
    .line 56
    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 57
    .line 58
    .line 59
    iget-object p1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->iDekuControllerService:Lcom/google/android/play/deku/s;

    .line 60
    .line 61
    if-nez p1, :cond_3

    .line 62
    .line 63
    goto :goto_1

    .line 64
    :cond_3
    sget-object v1, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    .line 65
    .line 66
    invoke-interface {p1, v0, v1}, Lcom/google/android/play/deku/s;->f(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 67
    .line 68
    .line 69
    iget-object p1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->gameStateManager:Lcom/google/android/play/deku/l;

    .line 70
    .line 71
    if-eqz p1, :cond_4

    .line 72
    .line 73
    invoke-virtual {p1}, Lcom/google/android/play/deku/l;->b()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 74
    .line 75
    .line 76
    monitor-exit p0

    .line 77
    return-void

    .line 78
    :cond_4
    :goto_1
    monitor-exit p0

    .line 79
    return-void

    .line 80
    :catchall_1
    move-exception p1

    .line 81
    :try_start_3
    const-string v0, "DekuLifecycleManager"

    .line 82
    .line 83
    const-string v1, "onActivityPaused failed."

    .line 84
    .line 85
    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 86
    .line 87
    .line 88
    const/4 v0, 0x6

    .line 89
    invoke-virtual {p0, v0, p1}, Lcom/google/android/play/deku/DekuLifecycleManager;->logToServer(ILjava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 90
    .line 91
    .line 92
    monitor-exit p0

    .line 93
    return-void

    .line 94
    :catchall_2
    move-exception p1

    .line 95
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 96
    throw p1
.end method

.method public declared-synchronized onActivityResumed(Landroid/app/Activity;)V
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 3
    .line 4
    .line 5
    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    monitor-exit p0

    .line 9
    return-void

    .line 10
    :cond_0
    :try_start_1
    iput-object p1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->currentResumedActivity:Landroid/app/Activity;

    .line 11
    .line 12
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    iput-object v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->lastResumedActivityName:Ljava/lang/String;

    .line 21
    .line 22
    const/4 v1, 0x1

    .line 23
    iput-boolean v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->activityInForeground:Z

    .line 24
    .line 25
    iget v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->bindAttempts:I

    .line 26
    .line 27
    if-nez v1, :cond_1

    .line 28
    .line 29
    invoke-direct {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->bind()V

    .line 30
    .line 31
    .line 32
    :cond_1
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    new-instance v2, Lcom/google/android/play/deku/g;

    .line 37
    .line 38
    invoke-direct {v2, p0, p1, v0}, Lcom/google/android/play/deku/g;-><init>(Lcom/google/android/play/deku/DekuLifecycleManager;Landroid/app/Activity;Landroid/view/Window;)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {v1, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 42
    .line 43
    .line 44
    monitor-exit p0

    .line 45
    return-void

    .line 46
    :catchall_0
    move-exception p1

    .line 47
    :try_start_2
    const-string v0, "DekuLifecycleManager"

    .line 48
    .line 49
    const-string v1, "onActivityResumed failed."

    .line 50
    .line 51
    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 52
    .line 53
    .line 54
    const/4 v0, 0x3

    .line 55
    invoke-virtual {p0, v0, p1}, Lcom/google/android/play/deku/DekuLifecycleManager;->logToServer(ILjava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 56
    .line 57
    .line 58
    monitor-exit p0

    .line 59
    return-void

    .line 60
    :catchall_1
    move-exception p1

    .line 61
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 62
    throw p1
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    .line 1
    return-void
.end method

.method public declared-synchronized onActivityStarted(Landroid/app/Activity;)V
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3
    .line 4
    .line 5
    move-result-object p1

    .line 6
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    iget-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->iDekuControllerService:Lcom/google/android/play/deku/s;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 11
    .line 12
    if-nez v0, :cond_0

    .line 13
    .line 14
    monitor-exit p0

    .line 15
    return-void

    .line 16
    :cond_0
    :try_start_1
    sget-object v1, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    .line 17
    .line 18
    invoke-interface {v0, p1, v1}, Lcom/google/android/play/deku/s;->h(Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 19
    .line 20
    .line 21
    monitor-exit p0

    .line 22
    return-void

    .line 23
    :catchall_0
    move-exception p1

    .line 24
    :try_start_2
    const-string v0, "DekuLifecycleManager"

    .line 25
    .line 26
    const-string v1, "onActivityStarted failed."

    .line 27
    .line 28
    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 29
    .line 30
    .line 31
    const/4 v0, 0x4

    .line 32
    invoke-virtual {p0, v0, p1}, Lcom/google/android/play/deku/DekuLifecycleManager;->logToServer(ILjava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 33
    .line 34
    .line 35
    monitor-exit p0

    .line 36
    return-void

    .line 37
    :catchall_1
    move-exception p1

    .line 38
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 39
    throw p1
.end method

.method public declared-synchronized onActivityStopped(Landroid/app/Activity;)V
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->activity:Landroid/app/Activity;

    .line 3
    .line 4
    const/4 v1, 0x0

    .line 5
    if-ne v0, p1, :cond_0

    .line 6
    .line 7
    const/4 v0, 0x0

    .line 8
    iput-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->activity:Landroid/app/Activity;

    .line 9
    .line 10
    iget-object v2, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->screenCaptureManager:Lcom/google/android/play/deku/screencapture/f;

    .line 11
    .line 12
    if-eqz v2, :cond_0

    .line 13
    .line 14
    invoke-static {}, Lcom/google/android/play/deku/DekuLifecycleManager;->isScreenCaptureSupported()Z

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    if-eqz v2, :cond_0

    .line 19
    .line 20
    const-string v2, "enableScreenCaptureDetachedViewFix"

    .line 21
    .line 22
    invoke-static {v2, v1}, Lcom/google/android/play/deku/config/DekuFeatureFlags;->isFeatureEnabled(Ljava/lang/String;Z)Z

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    if-eqz v2, :cond_0

    .line 27
    .line 28
    iget-object v2, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->screenCaptureManager:Lcom/google/android/play/deku/screencapture/f;

    .line 29
    .line 30
    invoke-virtual {v2, v0}, Lcom/google/android/play/deku/screencapture/f;->i(Landroid/view/View;)V

    .line 31
    .line 32
    .line 33
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object p1

    .line 41
    iget-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->lastResumedActivityName:Ljava/lang/String;

    .line 42
    .line 43
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    if-eqz v0, :cond_1

    .line 48
    .line 49
    iput-boolean v1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->activityInForeground:Z

    .line 50
    .line 51
    :cond_1
    iget-object v0, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->iDekuControllerService:Lcom/google/android/play/deku/s;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 52
    .line 53
    if-nez v0, :cond_2

    .line 54
    .line 55
    monitor-exit p0

    .line 56
    return-void

    .line 57
    :cond_2
    :try_start_1
    sget-object v1, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    .line 58
    .line 59
    invoke-interface {v0, p1, v1}, Lcom/google/android/play/deku/s;->i(Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 60
    .line 61
    .line 62
    monitor-exit p0

    .line 63
    return-void

    .line 64
    :catchall_0
    move-exception p1

    .line 65
    :try_start_2
    const-string v0, "DekuLifecycleManager"

    .line 66
    .line 67
    const-string v1, "onActivityStopped failed."

    .line 68
    .line 69
    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 70
    .line 71
    .line 72
    const/4 v0, 0x7

    .line 73
    invoke-virtual {p0, v0, p1}, Lcom/google/android/play/deku/DekuLifecycleManager;->logToServer(ILjava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 74
    .line 75
    .line 76
    monitor-exit p0

    .line 77
    return-void

    .line 78
    :catchall_1
    move-exception p1

    .line 79
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 80
    throw p1
.end method

.method public onDisplayAdded(I)V
    .locals 0

    .line 1
    return-void
.end method

.method public declared-synchronized onDisplayChanged(I)V
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    invoke-direct {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->getWindowBounds()Landroid/graphics/Rect;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    invoke-direct {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->getDensityDpi()I

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    iget-object v2, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->iDekuControllerService:Lcom/google/android/play/deku/s;

    .line 11
    .line 12
    if-eqz v2, :cond_1

    .line 13
    .line 14
    if-eqz v0, :cond_1

    .line 15
    .line 16
    const/4 v2, -0x1

    .line 17
    if-eq v1, v2, :cond_1

    .line 18
    .line 19
    invoke-direct {p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->getDisplayId()I

    .line 20
    .line 21
    .line 22
    move-result v2

    .line 23
    if-eq p1, v2, :cond_0

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    iget-object p1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->iDekuControllerService:Lcom/google/android/play/deku/s;

    .line 27
    .line 28
    if-eqz p1, :cond_1

    .line 29
    .line 30
    sget-object v2, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    .line 31
    .line 32
    invoke-interface {p1, v0, v1, v2}, Lcom/google/android/play/deku/s;->j(Landroid/graphics/Rect;ILandroid/os/Bundle;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 33
    .line 34
    .line 35
    monitor-exit p0

    .line 36
    return-void

    .line 37
    :cond_1
    :goto_0
    monitor-exit p0

    .line 38
    return-void

    .line 39
    :catchall_0
    move-exception p1

    .line 40
    :try_start_1
    const-string v0, "DekuLifecycleManager"

    .line 41
    .line 42
    const-string v1, "onDisplayChanged failed."

    .line 43
    .line 44
    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 45
    .line 46
    .line 47
    const/16 v0, 0xc

    .line 48
    .line 49
    invoke-virtual {p0, v0, p1}, Lcom/google/android/play/deku/DekuLifecycleManager;->logToServer(ILjava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 50
    .line 51
    .line 52
    monitor-exit p0

    .line 53
    return-void

    .line 54
    :catchall_1
    move-exception p1

    .line 55
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 56
    throw p1
.end method

.method public onDisplayRemoved(I)V
    .locals 0

    .line 1
    return-void
.end method

.method setGameStateManagerForTesting(Lcom/google/android/play/deku/l;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->gameStateManager:Lcom/google/android/play/deku/l;

    .line 2
    .line 3
    return-void
.end method

.method setScreenCaptureManagerForTesting(Lcom/google/android/play/deku/screencapture/f;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/google/android/play/deku/DekuLifecycleManager;->screenCaptureManager:Lcom/google/android/play/deku/screencapture/f;

    .line 2
    .line 3
    return-void
.end method
