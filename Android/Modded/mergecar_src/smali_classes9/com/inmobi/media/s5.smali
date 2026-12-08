.class public final Lcom/inmobi/media/s5;
.super Landroid/os/Handler;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public a:Z


# direct methods
.method public constructor <init>(Landroid/os/Looper;Z)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 2
    iput-boolean p2, p0, Lcom/inmobi/media/s5;->a:Z

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget p1, p1, Landroid/os/Message;->what:I

    const/16 v0, 0x3e9

    if-ne p1, v0, :cond_0

    iget-boolean v0, p0, Lcom/inmobi/media/s5;->a:Z

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    .line 2
    iput-boolean p1, p0, Lcom/inmobi/media/s5;->a:Z

    .line 3
    invoke-static {p1}, Lcom/inmobi/media/u5;->a(Z)V

    return-void

    :cond_0
    const/16 v0, 0x3ea

    if-ne p1, v0, :cond_1

    .line 4
    iget-boolean p1, p0, Lcom/inmobi/media/s5;->a:Z

    if-nez p1, :cond_1

    const/4 p1, 0x1

    .line 5
    iput-boolean p1, p0, Lcom/inmobi/media/s5;->a:Z

    .line 6
    invoke-static {p1}, Lcom/inmobi/media/u5;->a(Z)V

    :cond_1
    return-void
.end method
