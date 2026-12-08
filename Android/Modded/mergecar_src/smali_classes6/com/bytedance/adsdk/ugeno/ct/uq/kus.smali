.class public Lcom/bytedance/adsdk/ugeno/ct/uq/kus;
.super Lcom/bytedance/adsdk/ugeno/ct/uq/rz;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/ugeno/fi/gf$kgy;


# instance fields
.field private at:Landroid/os/Handler;

.field private nu:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 25
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ugeno/ct/uq/rz;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x1f4

    .line 18
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/kus;->nu:I

    .line 22
    new-instance p1, Lcom/bytedance/adsdk/ugeno/fi/gf;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0, p0}, Lcom/bytedance/adsdk/ugeno/fi/gf;-><init>(Landroid/os/Looper;Lcom/bytedance/adsdk/ugeno/fi/gf$kgy;)V

    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/kus;->at:Landroid/os/Handler;

    return-void
.end method

.method private kgy(Lcom/bytedance/adsdk/ugeno/ahm/rz;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 47
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/16 p2, 0x44d

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 53
    :cond_0
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/kus;->at:Landroid/os/Handler;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeMessages(I)V

    goto :goto_0

    .line 49
    :cond_1
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/kus;->at:Landroid/os/Handler;

    iget v0, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/kus;->nu:I

    int-to-long v0, v0

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :goto_0
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public kgy(Landroid/os/Message;)V
    .locals 5

    .line 62
    iget p1, p1, Landroid/os/Message;->what:I

    const/16 v0, 0x44d

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 64
    :cond_0
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/kus;->kgy:Lcom/bytedance/adsdk/ugeno/ct/at;

    if-eqz p1, :cond_1

    .line 65
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/kus;->kgy:Lcom/bytedance/adsdk/ugeno/ct/at;

    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/kus;->ahm:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    iget-object v2, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/kus;->noq:Ljava/lang/String;

    iget-object v3, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/kus;->rz:Lcom/bytedance/adsdk/ugeno/ct/yo;

    invoke-virtual {v3}, Lcom/bytedance/adsdk/ugeno/ct/yo;->ahm()Ljava/util/List;

    move-result-object v3

    iget-object v4, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/kus;->rz:Lcom/bytedance/adsdk/ugeno/ct/yo;

    invoke-interface {p1, v1, v2, v3, v4}, Lcom/bytedance/adsdk/ugeno/ct/at;->kgy(Lcom/bytedance/adsdk/ugeno/ahm/rz;Ljava/lang/String;Ljava/util/List;Lcom/bytedance/adsdk/ugeno/ct/yo;)V

    .line 67
    :cond_1
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/kus;->at:Landroid/os/Handler;

    if-eqz p1, :cond_2

    .line 68
    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method public varargs kgy([Ljava/lang/Object;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 30
    array-length v1, p1

    if-gtz v1, :cond_0

    goto :goto_1

    .line 34
    :cond_0
    aget-object p1, p1, v0

    check-cast p1, Landroid/view/MotionEvent;

    .line 35
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/kus;->ct:Ljava/util/Map;

    const-string v1, "delay"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/16 v1, 0x1f4

    if-nez v0, :cond_1

    .line 37
    iput v1, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/kus;->nu:I

    goto :goto_0

    .line 39
    :cond_1
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/bytedance/adsdk/ugeno/fi/rz;->kgy(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/kus;->nu:I

    .line 43
    :goto_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ct/uq/kus;->ahm:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    invoke-direct {p0, v0, p1}, Lcom/bytedance/adsdk/ugeno/ct/uq/kus;->kgy(Lcom/bytedance/adsdk/ugeno/ahm/rz;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_2
    :goto_1
    return v0
.end method
