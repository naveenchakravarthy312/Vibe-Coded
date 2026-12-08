.class Lcom/bytedance/sdk/component/adexpress/ahm/dg$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/adexpress/ahm/yo;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/component/adexpress/ahm/dg;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/component/adexpress/ahm/dg;

.field final synthetic kgy:Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/component/adexpress/ahm/dg;Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ahm/dg$1;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/dg;

    iput-object p2, p0, Lcom/bytedance/sdk/component/adexpress/ahm/dg$1;->kgy:Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(ILjava/lang/String;)V
    .locals 2

    .line 65
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/dg$1;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/dg;

    iget-object v1, p0, Lcom/bytedance/sdk/component/adexpress/ahm/dg$1;->kgy:Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;

    invoke-static {v0, v1, p1, p2}, Lcom/bytedance/sdk/component/adexpress/ahm/dg;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/dg;Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;ILjava/lang/String;)V

    return-void
.end method

.method public kgy(Landroid/view/View;Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V
    .locals 1

    .line 51
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ahm/dg$1;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/dg;

    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/dg;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/dg;)V

    .line 52
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ahm/dg$1;->kgy:Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;

    invoke-interface {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;->rz()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 55
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ahm/dg$1;->kgy:Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;

    invoke-interface {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;->ahm()Lcom/bytedance/sdk/component/adexpress/ahm/vs;

    move-result-object p1

    if-nez p1, :cond_1

    :goto_0
    return-void

    .line 59
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/dg$1;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/dg;

    invoke-static {v0}, Lcom/bytedance/sdk/component/adexpress/ahm/dg;->ahm(Lcom/bytedance/sdk/component/adexpress/ahm/dg;)Lcom/bytedance/sdk/component/adexpress/ct/kgy;

    move-result-object v0

    invoke-interface {p1, v0, p2}, Lcom/bytedance/sdk/component/adexpress/ahm/vs;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/uq;Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V

    .line 60
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ahm/dg$1;->kgy:Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;

    const/4 p2, 0x1

    invoke-interface {p1, p2}, Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;->kgy(Z)V

    return-void
.end method
