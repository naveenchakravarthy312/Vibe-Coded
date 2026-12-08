.class Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/adexpress/dynamic/noq/ahm;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;->noq()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy$2;->kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Lcom/bytedance/sdk/component/adexpress/dynamic/uq/fi;)V
    .locals 2

    .line 118
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy$2;->kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;->ahm(Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;)V

    .line 119
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy$2;->kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;->rz(Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;)Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ct()Lcom/bytedance/sdk/component/adexpress/ahm/gf;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy$2;->kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;->rz()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/bytedance/sdk/component/adexpress/ahm/gf;->rz(I)V

    .line 120
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy$2;->kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;

    invoke-static {v0, p1}, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;->kgy(Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;Lcom/bytedance/sdk/component/adexpress/dynamic/uq/fi;)V

    .line 121
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy$2;->kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;

    invoke-static {v0, p1}, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;->ahm(Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;Lcom/bytedance/sdk/component/adexpress/dynamic/uq/fi;)V

    .line 122
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 123
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy$2;->kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;

    invoke-static {v0, p1}, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;->rz(Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;Lcom/bytedance/sdk/component/adexpress/dynamic/uq/fi;)V

    goto :goto_0

    .line 125
    :cond_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy$2$1;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy$2$1;-><init>(Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy$2;Lcom/bytedance/sdk/component/adexpress/dynamic/uq/fi;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 132
    :goto_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy$2;->kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;->uq(Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;)Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/DynamicRootView;

    move-result-object v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    .line 133
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy$2;->kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;->uq(Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;)Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/DynamicRootView;

    move-result-object v0

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/adexpress/dynamic/uq/fi;->kgy()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/DynamicRootView;->setBgColor(Ljava/lang/String;)V

    .line 134
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy$2;->kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;->uq(Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;)Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/DynamicRootView;

    move-result-object v0

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/adexpress/dynamic/uq/fi;->ahm()Ljava/util/Map;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/DynamicRootView;->setBgMaterialCenterCalcColor(Ljava/util/Map;)V

    :cond_1
    return-void
.end method
