.class Lcom/bytedance/kgy/kgy/ahm$2;
.super Landroid/os/HandlerThread;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/kgy/kgy/ahm;-><init>(Landroid/content/Context;Lcom/bytedance/kgy/rz$ct;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/kgy/kgy/ahm;


# direct methods
.method constructor <init>(Lcom/bytedance/kgy/kgy/ahm;Ljava/lang/String;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/bytedance/kgy/kgy/ahm$2;->kgy:Lcom/bytedance/kgy/kgy/ahm;

    invoke-direct {p0, p2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected onLooperPrepared()V
    .locals 4

    .line 71
    iget-object v0, p0, Lcom/bytedance/kgy/kgy/ahm$2;->kgy:Lcom/bytedance/kgy/kgy/ahm;

    new-instance v1, Landroid/os/Handler;

    invoke-virtual {p0}, Lcom/bytedance/kgy/kgy/ahm$2;->getLooper()Landroid/os/Looper;

    move-result-object v2

    iget-object v3, p0, Lcom/bytedance/kgy/kgy/ahm$2;->kgy:Lcom/bytedance/kgy/kgy/ahm;

    invoke-direct {v1, v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    invoke-static {v0, v1}, Lcom/bytedance/kgy/kgy/ahm;->ahm(Lcom/bytedance/kgy/kgy/ahm;Landroid/os/Handler;)Landroid/os/Handler;

    .line 72
    iget-object v0, p0, Lcom/bytedance/kgy/kgy/ahm$2;->kgy:Lcom/bytedance/kgy/kgy/ahm;

    invoke-static {v0}, Lcom/bytedance/kgy/kgy/ahm;->kgy(Lcom/bytedance/kgy/kgy/ahm;)V

    return-void
.end method
