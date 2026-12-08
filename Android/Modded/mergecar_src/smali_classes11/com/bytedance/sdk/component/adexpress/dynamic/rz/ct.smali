.class public Lcom/bytedance/sdk/component/adexpress/dynamic/rz/ct;
.super Lcom/bytedance/sdk/component/adexpress/dynamic/rz/xh;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bytedance/sdk/component/adexpress/dynamic/rz/xh<",
        "Lcom/bytedance/sdk/component/adexpress/noq/yo;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/ct;Lcom/bytedance/sdk/component/adexpress/dynamic/uq/yo;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1, p2, p3}, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/xh;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/ct;Lcom/bytedance/sdk/component/adexpress/dynamic/uq/yo;)V

    .line 21
    invoke-direct {p0, p3}, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/ct;->kgy(Lcom/bytedance/sdk/component/adexpress/dynamic/uq/yo;)V

    return-void
.end method

.method private kgy(Lcom/bytedance/sdk/component/adexpress/dynamic/uq/yo;)V
    .locals 1

    .line 26
    new-instance p1, Lcom/bytedance/sdk/component/adexpress/noq/fi;

    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/ct;->ahm:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/bytedance/sdk/component/adexpress/noq/fi;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/ct;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/gm;

    .line 27
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p1, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0x51

    .line 28
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 29
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/ct;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/gm;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/component/adexpress/noq/gm;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 30
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/ct;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/gm;

    instance-of p1, p1, Lcom/bytedance/sdk/component/adexpress/noq/fi;

    if-eqz p1, :cond_0

    .line 31
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/ct;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/gm;

    check-cast p1, Lcom/bytedance/sdk/component/adexpress/noq/fi;

    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/ct;->uq:Lcom/bytedance/sdk/component/adexpress/dynamic/uq/yo;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/dynamic/uq/yo;->pxt()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/adexpress/noq/fi;->setButtonText(Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/ct;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/gm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/noq/gm;->ahm()V

    return-void
.end method

.method public kgy()V
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/ct;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/gm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/noq/gm;->kgy()V

    return-void
.end method

.method protected uq()V
    .locals 0

    return-void
.end method
