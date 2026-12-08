.class public final synthetic Lcom/google/android/play/deku/g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/google/android/play/deku/DekuLifecycleManager;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Landroid/view/Window;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/play/deku/DekuLifecycleManager;Landroid/app/Activity;Landroid/view/Window;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/google/android/play/deku/g;->a:Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/google/android/play/deku/g;->b:Landroid/app/Activity;

    .line 7
    .line 8
    iput-object p3, p0, Lcom/google/android/play/deku/g;->c:Landroid/view/Window;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/google/android/play/deku/g;->a:Lcom/google/android/play/deku/DekuLifecycleManager;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/google/android/play/deku/g;->b:Landroid/app/Activity;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/google/android/play/deku/g;->c:Landroid/view/Window;

    .line 6
    .line 7
    invoke-static {v0, v1, p0}, Lcom/google/android/play/deku/DekuLifecycleManager;->$r8$lambda$QyPRY_kUktVhzMpEwYHjaM326M8(Lcom/google/android/play/deku/DekuLifecycleManager;Landroid/app/Activity;Landroid/view/Window;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
