.class public Lcom/bytedance/sdk/component/adexpress/kgy/ahm/kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private ahm:I

.field private kgy:Landroid/webkit/WebResourceResponse;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 27
    iput v0, p0, Lcom/bytedance/sdk/component/adexpress/kgy/ahm/kgy;->ahm:I

    return-void
.end method


# virtual methods
.method public ahm()I
    .locals 1

    .line 38
    iget v0, p0, Lcom/bytedance/sdk/component/adexpress/kgy/ahm/kgy;->ahm:I

    return v0
.end method

.method public kgy()Landroid/webkit/WebResourceResponse;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/kgy/ahm/kgy;->kgy:Landroid/webkit/WebResourceResponse;

    return-object v0
.end method

.method public kgy(I)V
    .locals 0

    .line 42
    iput p1, p0, Lcom/bytedance/sdk/component/adexpress/kgy/ahm/kgy;->ahm:I

    return-void
.end method

.method public kgy(Landroid/webkit/WebResourceResponse;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/kgy/ahm/kgy;->kgy:Landroid/webkit/WebResourceResponse;

    return-void
.end method
