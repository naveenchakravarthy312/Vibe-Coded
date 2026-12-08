.class Lcom/bytedance/sdk/openadsdk/activity/single/ahm$kgy;
.super Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/activity/single/ahm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "kgy"
.end annotation


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/openadsdk/activity/single/ahm;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;)V
    .locals 0

    .line 1223
    invoke-direct {p0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/ahm;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;)V

    return-void
.end method


# virtual methods
.method protected kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)I
    .locals 0

    if-eqz p1, :cond_0

    .line 1229
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vr()I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x5

    return p1
.end method
