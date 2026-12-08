.class final Lcom/bytedance/sdk/openadsdk/um/rz$2;
.super Lcom/bytedance/sdk/component/gf/kgy/noq;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/um/rz;->kgy(Landroid/os/Looper;)Lcom/bytedance/sdk/component/gf/kgy/noq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>(Landroid/os/Handler;)V
    .locals 0

    .line 240
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/component/gf/kgy/noq;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public kgy()Z
    .locals 3

    .line 244
    const-string v0, "bus_handler_run_dispatch"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/lqi/ct;->kgy(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    return v2

    :cond_0
    return v1
.end method
