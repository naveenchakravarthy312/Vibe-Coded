.class public Lcom/bytedance/sdk/component/adexpress/dynamic/rz/at;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/adexpress/dynamic/rz/yo;


# instance fields
.field private kgy:Lcom/bytedance/sdk/component/adexpress/noq/twf;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/ct;Lcom/bytedance/sdk/component/adexpress/dynamic/uq/yo;)V
    .locals 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance p2, Lcom/bytedance/sdk/component/adexpress/noq/twf;

    invoke-direct {p2, p1}, Lcom/bytedance/sdk/component/adexpress/noq/twf;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/at;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/twf;

    .line 20
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v0, 0x43340000    # 180.0f

    invoke-static {p1, v0}, Lcom/bytedance/sdk/component/adexpress/uq/yo;->kgy(Landroid/content/Context;F)F

    move-result v1

    float-to-int v1, v1

    .line 21
    invoke-static {p1, v0}, Lcom/bytedance/sdk/component/adexpress/uq/yo;->kgy(Landroid/content/Context;F)F

    move-result p1

    float-to-int p1, p1

    invoke-direct {p2, v1, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 p1, 0x11

    .line 22
    iput p1, p2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 23
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/at;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/twf;

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/component/adexpress/noq/twf;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 25
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/at;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/twf;

    invoke-virtual {p3}, Lcom/bytedance/sdk/component/adexpress/dynamic/uq/yo;->pxt()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/component/adexpress/noq/twf;->setGuideText(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/at;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/twf;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/noq/twf;->ahm()V

    return-void
.end method

.method public kgy()V
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/at;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/twf;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/noq/twf;->kgy()V

    return-void
.end method

.method public rz()Landroid/view/ViewGroup;
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/rz/at;->kgy:Lcom/bytedance/sdk/component/adexpress/noq/twf;

    return-object v0
.end method
