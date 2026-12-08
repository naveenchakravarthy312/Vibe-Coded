.class Lcom/bytedance/sdk/openadsdk/activity/single/fi$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/common/kgy$ahm;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/activity/single/fi;->ioy()Lcom/bytedance/sdk/openadsdk/common/kgy$ahm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/activity/single/fi;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/activity/single/fi;)V
    .locals 0

    .line 170
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi$3;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy()V
    .locals 1

    .line 183
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi$3;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->dta()V

    return-void
.end method

.method public kgy(ZI)V
    .locals 2

    .line 174
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/fi$3;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    if-eqz v1, :cond_0

    .line 175
    check-cast v0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->kgy(ZI)V

    return-void

    .line 176
    :cond_0
    instance-of p1, v0, Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    if-eqz p1, :cond_1

    .line 177
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->nu()V

    :cond_1
    return-void
.end method
