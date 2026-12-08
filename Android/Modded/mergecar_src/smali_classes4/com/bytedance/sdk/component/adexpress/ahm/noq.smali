.class public Lcom/bytedance/sdk/component/adexpress/ahm/noq;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/adexpress/ahm/ra;


# instance fields
.field private ahm:Lcom/bytedance/sdk/component/adexpress/ahm/kgy;

.field private kgy:Landroid/content/Context;

.field private rz:Lcom/bytedance/sdk/component/adexpress/ahm/twf;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/component/adexpress/ahm/twf;Lcom/bytedance/sdk/component/adexpress/ahm/kgy;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ahm/noq;->kgy:Landroid/content/Context;

    .line 18
    iput-object p3, p0, Lcom/bytedance/sdk/component/adexpress/ahm/noq;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/kgy;

    .line 19
    iput-object p2, p0, Lcom/bytedance/sdk/component/adexpress/ahm/noq;->rz:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/component/adexpress/ahm/noq;)Lcom/bytedance/sdk/component/adexpress/ahm/kgy;
    .locals 0

    .line 11
    iget-object p0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/noq;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/kgy;

    return-object p0
.end method


# virtual methods
.method public kgy()V
    .locals 0

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/adexpress/ahm/rz;)V
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/noq;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/kgy;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/component/adexpress/ahm/kgy;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/rz;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;)Z
    .locals 2

    .line 24
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/noq;->rz:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ct()Lcom/bytedance/sdk/component/adexpress/ahm/gf;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/bytedance/sdk/component/adexpress/ahm/gf;->yo(I)V

    .line 25
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/noq;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/kgy;

    new-instance v1, Lcom/bytedance/sdk/component/adexpress/ahm/noq$1;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/sdk/component/adexpress/ahm/noq$1;-><init>(Lcom/bytedance/sdk/component/adexpress/ahm/noq;Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/adexpress/ahm/kgy;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/yo;)V

    const/4 p1, 0x1

    return p1
.end method
