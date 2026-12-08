.class public Lcom/bytedance/sdk/component/adexpress/dynamic/rz/rz;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/adexpress/dynamic/rz/yo;


# instance fields
.field kgy:Lcom/bytedance/sdk/component/adexpress/noq/ct;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/ct;Lcom/bytedance/sdk/component/adexpress/dynamic/uq/yo;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance p3, Lcom/bytedance/sdk/component/adexpress/noq/ct;

    invoke-direct {p3, p1}, Lcom/bytedance/sdk/component/adexpress/noq/ct;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/rz;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/ct;

    .line 19
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p2}, Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/ct;->getDynamicHeight()I

    move-result p3

    .line 20
    invoke-virtual {p2}, Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/ct;->getDynamicHeight()I

    move-result p2

    invoke-direct {p1, p3, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 p2, 0x11

    .line 21
    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 22
    iget-object p2, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/rz;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/ct;

    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/component/adexpress/noq/ct;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/rz;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/ct;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/noq/ct;->ahm()V

    return-void
.end method

.method public kgy()V
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/rz;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/ct;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/noq/ct;->kgy()V

    return-void
.end method

.method public synthetic rz()Landroid/view/ViewGroup;
    .locals 1

    .line 14
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/rz;->uq()Lcom/bytedance/sdk/component/adexpress/noq/ct;

    move-result-object v0

    return-object v0
.end method

.method public uq()Lcom/bytedance/sdk/component/adexpress/noq/ct;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/rz;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/ct;

    return-object v0
.end method
