.class public Lcom/bytedance/sdk/component/adexpress/ahm/ahm;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/adexpress/ahm/ra;


# instance fields
.field private ahm:Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;

.field private ct:I

.field private kgy:Landroid/content/Context;

.field private rz:Lcom/bytedance/sdk/component/adexpress/ahm/fi;

.field private uq:Lcom/bytedance/sdk/component/adexpress/ahm/twf;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/component/adexpress/ahm/twf;ZLcom/bytedance/sdk/component/adexpress/dynamic/ct/fi;Lcom/bytedance/sdk/component/adexpress/ahm/fi;Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ahm/ahm;->kgy:Landroid/content/Context;

    .line 30
    iput-object p2, p0, Lcom/bytedance/sdk/component/adexpress/ahm/ahm;->uq:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    .line 31
    iput-object p5, p0, Lcom/bytedance/sdk/component/adexpress/ahm/ahm;->rz:Lcom/bytedance/sdk/component/adexpress/ahm/fi;

    .line 32
    iput-object p6, p0, Lcom/bytedance/sdk/component/adexpress/ahm/ahm;->ahm:Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;

    .line 33
    invoke-virtual {p6, p5}, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/fi;)V

    .line 34
    instance-of p1, p4, Lcom/bytedance/sdk/component/adexpress/dynamic/ct/yo;

    if-eqz p1, :cond_0

    const/4 p1, 0x3

    .line 35
    iput p1, p0, Lcom/bytedance/sdk/component/adexpress/ahm/ahm;->ct:I

    return-void

    :cond_0
    const/4 p1, 0x2

    .line 37
    iput p1, p0, Lcom/bytedance/sdk/component/adexpress/ahm/ahm;->ct:I

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/component/adexpress/ahm/ahm;)Lcom/bytedance/sdk/component/adexpress/ahm/twf;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/ahm;->uq:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/component/adexpress/ahm/ahm;)I
    .locals 0

    .line 17
    iget p0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/ahm;->ct:I

    return p0
.end method

.method static synthetic rz(Lcom/bytedance/sdk/component/adexpress/ahm/ahm;)Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/ahm;->ahm:Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;

    return-object p0
.end method


# virtual methods
.method public ahm()Lcom/bytedance/sdk/component/adexpress/dynamic/uq;
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/ahm;->ahm:Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;

    if-eqz v0, :cond_0

    .line 99
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;->uq()Lcom/bytedance/sdk/component/adexpress/dynamic/dynamicview/DynamicRootView;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public kgy()V
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/ahm;->ahm:Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;

    if-eqz v0, :cond_0

    .line 83
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;->ahm()V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;)Z
    .locals 2

    .line 43
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/ahm;->uq:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ct()Lcom/bytedance/sdk/component/adexpress/ahm/gf;

    move-result-object v0

    iget v1, p0, Lcom/bytedance/sdk/component/adexpress/ahm/ahm;->ct:I

    invoke-interface {v0, v1}, Lcom/bytedance/sdk/component/adexpress/ahm/gf;->kgy(I)V

    .line 44
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/ahm;->ahm:Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;

    new-instance v1, Lcom/bytedance/sdk/component/adexpress/ahm/ahm$1;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/sdk/component/adexpress/ahm/ahm$1;-><init>(Lcom/bytedance/sdk/component/adexpress/ahm/ahm;Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/yo;)V

    const/4 p1, 0x1

    return p1
.end method
