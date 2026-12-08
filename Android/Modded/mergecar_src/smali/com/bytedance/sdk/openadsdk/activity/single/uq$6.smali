.class Lcom/bytedance/sdk/openadsdk/activity/single/uq$6;
.super Lcom/bytedance/sdk/openadsdk/activity/single/uq$noq;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/activity/single/uq;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/activity/single/uq;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/activity/single/fi;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/activity/single/uq;JLcom/bytedance/sdk/openadsdk/activity/single/fi;)V
    .locals 0

    .line 933
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$6;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/uq;

    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$6;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-direct {p0, p2, p3}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$noq;-><init>(J)V

    return-void
.end method


# virtual methods
.method public kgy()V
    .locals 2

    .line 936
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$6;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/uq;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/uq;->kgy:Landroid/app/Activity;

    invoke-static {v0}, Lcom/bytedance/sdk/component/utils/ahm;->kgy(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 939
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$6;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/uq;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$6;->kgy:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/uq;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/uq;Lcom/bytedance/sdk/openadsdk/activity/single/fi;)V

    return-void
.end method
