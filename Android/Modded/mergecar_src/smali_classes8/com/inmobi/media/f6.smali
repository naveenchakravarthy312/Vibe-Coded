.class public final Lcom/inmobi/media/f6;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Landroid/content/Context;

.field public b:Z

.field public c:Ljava/lang/ref/WeakReference;

.field public final d:Landroid/media/AudioAttributes;

.field public e:Landroid/media/AudioFocusRequest;

.field public f:Landroid/media/AudioManager$OnAudioFocusChangeListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lcom/inmobi/media/f6;->a:Landroid/content/Context;

    .line 17
    new-instance p1, Landroid/media/AudioAttributes$Builder;

    invoke-direct {p1}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/4 v0, 0x1

    .line 18
    invoke-virtual {p1, v0}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object p1

    const/4 v0, 0x2

    .line 19
    invoke-virtual {p1, v0}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object p1

    const/4 v0, 0x3

    .line 20
    invoke-virtual {p1, v0}, Landroid/media/AudioAttributes$Builder;->setLegacyStreamType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object p1

    .line 21
    invoke-virtual {p1}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lcom/inmobi/media/f6;->d:Landroid/media/AudioAttributes;

    return-void
.end method

.method public static final a(Lcom/inmobi/media/f6;I)V
    .locals 3

    const/4 v0, -0x2

    const/4 v1, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, -0x1

    const/4 v2, 0x0

    if-eq p1, v0, :cond_2

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 10
    :cond_0
    iget-boolean p1, p0, Lcom/inmobi/media/f6;->b:Z

    if-eqz p1, :cond_1

    .line 11
    iget-object p1, p0, Lcom/inmobi/media/f6;->c:Ljava/lang/ref/WeakReference;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/e6;

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lcom/inmobi/media/e6;->a()V

    .line 13
    :cond_1
    iput-boolean v2, p0, Lcom/inmobi/media/f6;->b:Z

    return-void

    .line 14
    :cond_2
    iput-boolean v2, p0, Lcom/inmobi/media/f6;->b:Z

    .line 15
    iget-object p0, p0, Lcom/inmobi/media/f6;->c:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/inmobi/media/e6;

    if-eqz p0, :cond_4

    invoke-interface {p0}, Lcom/inmobi/media/e6;->b()V

    return-void

    .line 26
    :cond_3
    iput-boolean v1, p0, Lcom/inmobi/media/f6;->b:Z

    .line 27
    iget-object p0, p0, Lcom/inmobi/media/f6;->c:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/inmobi/media/e6;

    if-eqz p0, :cond_4

    invoke-interface {p0}, Lcom/inmobi/media/e6;->b()V

    :cond_4
    :goto_0
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Lcom/inmobi/media/f6;->b:Z

    .line 4
    :try_start_0
    iget-object v0, p0, Lcom/inmobi/media/f6;->a:Landroid/content/Context;

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/media/AudioManager;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/media/AudioManager;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 6
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_1

    .line 7
    iget-object v1, p0, Lcom/inmobi/media/f6;->e:Landroid/media/AudioFocusRequest;

    if-eqz v1, :cond_2

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->abandonAudioFocusRequest(Landroid/media/AudioFocusRequest;)I

    return-void

    .line 9
    :cond_1
    iget-object v1, p0, Lcom/inmobi/media/f6;->f:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    if-eqz v1, :cond_2

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method

.method public final b()Landroid/media/AudioManager$OnAudioFocusChangeListener;
    .locals 1

    .line 1
    new-instance v0, Lcom/inmobi/media/f6$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/inmobi/media/f6$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/f6;)V

    return-object v0
.end method

.method public final c()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/f6;->c:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->clear()V

    :cond_0
    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lcom/inmobi/media/f6;->c:Ljava/lang/ref/WeakReference;

    .line 3
    invoke-virtual {p0}, Lcom/inmobi/media/f6;->a()V

    .line 4
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_1

    .line 5
    iput-object v0, p0, Lcom/inmobi/media/f6;->e:Landroid/media/AudioFocusRequest;

    .line 7
    :cond_1
    iput-object v0, p0, Lcom/inmobi/media/f6;->f:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    return-void
.end method

.method public final d()Z
    .locals 5

    const/4 v0, 0x0

    .line 1
    :try_start_0
    iget-object v1, p0, Lcom/inmobi/media/f6;->a:Landroid/content/Context;

    const-string v2, "audio"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Landroid/media/AudioManager;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/media/AudioManager;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_4

    .line 4
    iget-object v2, p0, Lcom/inmobi/media/f6;->f:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    if-nez v2, :cond_1

    .line 5
    invoke-virtual {p0}, Lcom/inmobi/media/f6;->b()Landroid/media/AudioManager$OnAudioFocusChangeListener;

    move-result-object v2

    iput-object v2, p0, Lcom/inmobi/media/f6;->f:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    .line 8
    :cond_1
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    const/4 v4, 0x2

    if-lt v2, v3, :cond_3

    .line 9
    iget-object v2, p0, Lcom/inmobi/media/f6;->e:Landroid/media/AudioFocusRequest;

    if-nez v2, :cond_2

    .line 10
    new-instance v2, Landroid/media/AudioFocusRequest$Builder;

    invoke-direct {v2, v4}, Landroid/media/AudioFocusRequest$Builder;-><init>(I)V

    .line 11
    iget-object v3, p0, Lcom/inmobi/media/f6;->d:Landroid/media/AudioAttributes;

    invoke-virtual {v2, v3}, Landroid/media/AudioFocusRequest$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/AudioFocusRequest$Builder;

    move-result-object v2

    .line 12
    iget-object v3, p0, Lcom/inmobi/media/f6;->f:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    sget-object v4, Lcom/inmobi/media/pf;->e:Lkotlin/Lazy;

    invoke-interface {v4}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/inmobi/media/hs;

    .line 14
    iget-object v4, v4, Lcom/inmobi/media/hs;->a:Landroid/os/Handler;

    .line 15
    invoke-virtual {v2, v3, v4}, Landroid/media/AudioFocusRequest$Builder;->setOnAudioFocusChangeListener(Landroid/media/AudioManager$OnAudioFocusChangeListener;Landroid/os/Handler;)Landroid/media/AudioFocusRequest$Builder;

    move-result-object v2

    .line 16
    invoke-virtual {v2}, Landroid/media/AudioFocusRequest$Builder;->build()Landroid/media/AudioFocusRequest;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    iput-object v2, p0, Lcom/inmobi/media/f6;->e:Landroid/media/AudioFocusRequest;

    .line 20
    :cond_2
    iget-object v2, p0, Lcom/inmobi/media/f6;->e:Landroid/media/AudioFocusRequest;

    if-eqz v2, :cond_4

    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioFocusRequest;)I

    move-result v1

    goto :goto_1

    .line 23
    :cond_3
    iget-object v2, p0, Lcom/inmobi/media/f6;->f:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    const/4 v3, 0x3

    .line 24
    invoke-virtual {v1, v2, v3, v4}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_4
    move v1, v0

    :goto_1
    const/4 v2, 0x1

    if-ne v1, v2, :cond_5

    return v2

    :catchall_0
    :cond_5
    return v0
.end method
