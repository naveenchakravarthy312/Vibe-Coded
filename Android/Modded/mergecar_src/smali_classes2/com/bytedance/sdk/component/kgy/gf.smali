.class public Lcom/bytedance/sdk/component/kgy/gf;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field ahm:Lcom/bytedance/sdk/component/kgy/kgy;

.field final at:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field ct:Landroid/content/Context;

.field fi:Lcom/bytedance/sdk/component/kgy/nu;

.field gf:Lcom/bytedance/sdk/component/kgy/at;

.field kgy:Landroid/webkit/WebView;

.field noq:Z

.field final nu:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field ra:Ljava/lang/String;

.field rz:Ljava/lang/String;

.field twf:Z

.field uq:Lcom/bytedance/sdk/component/kgy/yo;

.field yo:Z


# direct methods
.method constructor <init>()V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    const-string v0, "IESJSBridge"

    iput-object v0, p0, Lcom/bytedance/sdk/component/kgy/gf;->rz:Ljava/lang/String;

    .line 27
    const-string v0, "host"

    iput-object v0, p0, Lcom/bytedance/sdk/component/kgy/gf;->ra:Ljava/lang/String;

    .line 28
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/component/kgy/gf;->nu:Ljava/util/Set;

    .line 29
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/component/kgy/gf;->at:Ljava/util/Set;

    return-void
.end method

.method constructor <init>(Landroid/webkit/WebView;)V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    const-string v0, "IESJSBridge"

    iput-object v0, p0, Lcom/bytedance/sdk/component/kgy/gf;->rz:Ljava/lang/String;

    .line 27
    const-string v0, "host"

    iput-object v0, p0, Lcom/bytedance/sdk/component/kgy/gf;->ra:Ljava/lang/String;

    .line 28
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/component/kgy/gf;->nu:Ljava/util/Set;

    .line 29
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/component/kgy/gf;->at:Ljava/util/Set;

    .line 33
    iput-object p1, p0, Lcom/bytedance/sdk/component/kgy/gf;->kgy:Landroid/webkit/WebView;

    return-void
.end method

.method private ahm()V
    .locals 2

    .line 188
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/gf;->kgy:Landroid/webkit/WebView;

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/bytedance/sdk/component/kgy/gf;->twf:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/gf;->ahm:Lcom/bytedance/sdk/component/kgy/kgy;

    if-eqz v0, :cond_2

    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/gf;->rz:Ljava/lang/String;

    .line 189
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/gf;->kgy:Landroid/webkit/WebView;

    if-nez v0, :cond_2

    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/gf;->uq:Lcom/bytedance/sdk/component/kgy/yo;

    if-eqz v0, :cond_2

    return-void

    .line 191
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Requested arguments aren\'t set properly when building JsBridge."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public ahm(Z)Lcom/bytedance/sdk/component/kgy/gf;
    .locals 0

    .line 111
    iput-boolean p1, p0, Lcom/bytedance/sdk/component/kgy/gf;->yo:Z

    return-object p0
.end method

.method public kgy(Lcom/bytedance/sdk/component/kgy/kgy;)Lcom/bytedance/sdk/component/kgy/gf;
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/bytedance/sdk/component/kgy/gf;->ahm:Lcom/bytedance/sdk/component/kgy/kgy;

    return-object p0
.end method

.method public kgy(Lcom/bytedance/sdk/component/kgy/ra;)Lcom/bytedance/sdk/component/kgy/gf;
    .locals 0

    .line 73
    invoke-static {p1}, Lcom/bytedance/sdk/component/kgy/yo;->kgy(Lcom/bytedance/sdk/component/kgy/ra;)Lcom/bytedance/sdk/component/kgy/yo;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/component/kgy/gf;->uq:Lcom/bytedance/sdk/component/kgy/yo;

    return-object p0
.end method

.method public kgy(Ljava/lang/String;)Lcom/bytedance/sdk/component/kgy/gf;
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/bytedance/sdk/component/kgy/gf;->rz:Ljava/lang/String;

    return-object p0
.end method

.method public kgy(Z)Lcom/bytedance/sdk/component/kgy/gf;
    .locals 0

    .line 106
    iput-boolean p1, p0, Lcom/bytedance/sdk/component/kgy/gf;->noq:Z

    return-object p0
.end method

.method public kgy()Lcom/bytedance/sdk/component/kgy/vs;
    .locals 1

    .line 131
    invoke-direct {p0}, Lcom/bytedance/sdk/component/kgy/gf;->ahm()V

    .line 132
    new-instance v0, Lcom/bytedance/sdk/component/kgy/vs;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/component/kgy/vs;-><init>(Lcom/bytedance/sdk/component/kgy/gf;)V

    return-object v0
.end method
