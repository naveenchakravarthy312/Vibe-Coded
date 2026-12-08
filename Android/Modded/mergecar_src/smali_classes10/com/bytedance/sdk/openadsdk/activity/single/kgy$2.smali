.class Lcom/bytedance/sdk/openadsdk/activity/single/kgy$2;
.super Landroid/os/CountDownTimer;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->kgy(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/activity/single/kgy;JJ)V
    .locals 0

    .line 301
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$2;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 3

    .line 310
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$2;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->wl()Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$2;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->kgy(I)Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;)V

    return-void
.end method

.method public onTick(J)V
    .locals 1

    .line 304
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy$2;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    invoke-static {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/kgy;J)J

    return-void
.end method
