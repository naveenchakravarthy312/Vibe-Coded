.class public Lcom/bytedance/sdk/component/kgy/vs;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final ahm:Landroid/webkit/WebView;

.field private volatile ct:Z

.field private final kgy:Lcom/bytedance/sdk/component/kgy/kgy;

.field private final rz:Lcom/bytedance/sdk/component/kgy/gf;

.field private final uq:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/component/kgy/at;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/component/kgy/gf;)V
    .locals 2

    .line 183
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/component/kgy/vs;->uq:Ljava/util/List;

    const/4 v1, 0x0

    .line 23
    iput-boolean v1, p0, Lcom/bytedance/sdk/component/kgy/vs;->ct:Z

    .line 184
    iput-object p1, p0, Lcom/bytedance/sdk/component/kgy/vs;->rz:Lcom/bytedance/sdk/component/kgy/gf;

    .line 185
    iget-object v1, p1, Lcom/bytedance/sdk/component/kgy/gf;->kgy:Landroid/webkit/WebView;

    if-eqz v1, :cond_1

    .line 186
    iget-object v1, p1, Lcom/bytedance/sdk/component/kgy/gf;->ahm:Lcom/bytedance/sdk/component/kgy/kgy;

    if-nez v1, :cond_0

    .line 187
    new-instance v1, Lcom/bytedance/sdk/component/kgy/sx;

    invoke-direct {v1}, Lcom/bytedance/sdk/component/kgy/sx;-><init>()V

    iput-object v1, p0, Lcom/bytedance/sdk/component/kgy/vs;->kgy:Lcom/bytedance/sdk/component/kgy/kgy;

    goto :goto_0

    .line 189
    :cond_0
    iget-object v1, p1, Lcom/bytedance/sdk/component/kgy/gf;->ahm:Lcom/bytedance/sdk/component/kgy/kgy;

    iput-object v1, p0, Lcom/bytedance/sdk/component/kgy/vs;->kgy:Lcom/bytedance/sdk/component/kgy/kgy;

    goto :goto_0

    .line 192
    :cond_1
    iget-object v1, p1, Lcom/bytedance/sdk/component/kgy/gf;->ahm:Lcom/bytedance/sdk/component/kgy/kgy;

    iput-object v1, p0, Lcom/bytedance/sdk/component/kgy/vs;->kgy:Lcom/bytedance/sdk/component/kgy/kgy;

    .line 194
    :goto_0
    iget-object v1, p0, Lcom/bytedance/sdk/component/kgy/vs;->kgy:Lcom/bytedance/sdk/component/kgy/kgy;

    invoke-virtual {v1, p1}, Lcom/bytedance/sdk/component/kgy/kgy;->rz(Lcom/bytedance/sdk/component/kgy/gf;)V

    .line 195
    iget-object v1, p1, Lcom/bytedance/sdk/component/kgy/gf;->kgy:Landroid/webkit/WebView;

    iput-object v1, p0, Lcom/bytedance/sdk/component/kgy/vs;->ahm:Landroid/webkit/WebView;

    .line 196
    iget-object v1, p1, Lcom/bytedance/sdk/component/kgy/gf;->gf:Lcom/bytedance/sdk/component/kgy/at;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 198
    iget-boolean p1, p1, Lcom/bytedance/sdk/component/kgy/gf;->yo:Z

    invoke-static {p1}, Lcom/bytedance/sdk/component/kgy/fpp;->kgy(Z)V

    return-void
.end method

.method private ahm()V
    .locals 2

    .line 207
    iget-boolean v0, p0, Lcom/bytedance/sdk/component/kgy/vs;->ct:Z

    if-eqz v0, :cond_0

    .line 208
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "JsBridge2 is already released!!!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/bytedance/sdk/component/kgy/fi;->kgy(Ljava/lang/RuntimeException;)V

    :cond_0
    return-void
.end method

.method public static kgy(Landroid/webkit/WebView;)Lcom/bytedance/sdk/component/kgy/gf;
    .locals 1

    .line 34
    new-instance v0, Lcom/bytedance/sdk/component/kgy/gf;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/component/kgy/gf;-><init>(Landroid/webkit/WebView;)V

    return-object v0
.end method


# virtual methods
.method public kgy(Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/rz$ahm;)Lcom/bytedance/sdk/component/kgy/vs;
    .locals 1

    const/4 v0, 0x0

    .line 95
    invoke-virtual {p0, p1, v0, p2}, Lcom/bytedance/sdk/component/kgy/vs;->kgy(Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/rz$ahm;)Lcom/bytedance/sdk/component/kgy/vs;

    move-result-object p1

    return-object p1
.end method

.method public kgy(Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/uq;)Lcom/bytedance/sdk/component/kgy/vs;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/bytedance/sdk/component/kgy/uq<",
            "**>;)",
            "Lcom/bytedance/sdk/component/kgy/vs;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 64
    invoke-virtual {p0, p1, v0, p2}, Lcom/bytedance/sdk/component/kgy/vs;->kgy(Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/uq;)Lcom/bytedance/sdk/component/kgy/vs;

    move-result-object p1

    return-object p1
.end method

.method public kgy(Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/rz$ahm;)Lcom/bytedance/sdk/component/kgy/vs;
    .locals 0

    .line 109
    invoke-direct {p0}, Lcom/bytedance/sdk/component/kgy/vs;->ahm()V

    .line 110
    iget-object p2, p0, Lcom/bytedance/sdk/component/kgy/vs;->kgy:Lcom/bytedance/sdk/component/kgy/kgy;

    iget-object p2, p2, Lcom/bytedance/sdk/component/kgy/kgy;->yo:Lcom/bytedance/sdk/component/kgy/noq;

    invoke-virtual {p2, p1, p3}, Lcom/bytedance/sdk/component/kgy/noq;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/rz$ahm;)V

    return-object p0
.end method

.method public kgy(Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/uq;)Lcom/bytedance/sdk/component/kgy/vs;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/bytedance/sdk/component/kgy/uq<",
            "**>;)",
            "Lcom/bytedance/sdk/component/kgy/vs;"
        }
    .end annotation

    .line 80
    invoke-direct {p0}, Lcom/bytedance/sdk/component/kgy/vs;->ahm()V

    .line 81
    iget-object p2, p0, Lcom/bytedance/sdk/component/kgy/vs;->kgy:Lcom/bytedance/sdk/component/kgy/kgy;

    iget-object p2, p2, Lcom/bytedance/sdk/component/kgy/kgy;->yo:Lcom/bytedance/sdk/component/kgy/noq;

    invoke-virtual {p2, p1, p3}, Lcom/bytedance/sdk/component/kgy/noq;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/uq;)V

    return-object p0
.end method

.method public kgy(Ljava/util/Set;Lcom/bytedance/sdk/component/kgy/um;)Lcom/bytedance/sdk/component/kgy/vs;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/bytedance/sdk/component/kgy/um<",
            "**>;)",
            "Lcom/bytedance/sdk/component/kgy/vs;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 68
    invoke-virtual {p0, p1, v0, p2}, Lcom/bytedance/sdk/component/kgy/vs;->kgy(Ljava/util/Set;Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/um;)Lcom/bytedance/sdk/component/kgy/vs;

    move-result-object p1

    return-object p1
.end method

.method public kgy(Ljava/util/Set;Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/um;)Lcom/bytedance/sdk/component/kgy/vs;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/bytedance/sdk/component/kgy/um<",
            "**>;)",
            "Lcom/bytedance/sdk/component/kgy/vs;"
        }
    .end annotation

    .line 89
    invoke-direct {p0}, Lcom/bytedance/sdk/component/kgy/vs;->ahm()V

    .line 90
    iget-object p2, p0, Lcom/bytedance/sdk/component/kgy/vs;->kgy:Lcom/bytedance/sdk/component/kgy/kgy;

    iget-object p2, p2, Lcom/bytedance/sdk/component/kgy/kgy;->yo:Lcom/bytedance/sdk/component/kgy/noq;

    invoke-virtual {p2, p1, p3}, Lcom/bytedance/sdk/component/kgy/noq;->kgy(Ljava/util/Set;Lcom/bytedance/sdk/component/kgy/um;)V

    return-object p0
.end method

.method public kgy()V
    .locals 2

    .line 167
    iget-boolean v0, p0, Lcom/bytedance/sdk/component/kgy/vs;->ct:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 170
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/vs;->kgy:Lcom/bytedance/sdk/component/kgy/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/kgy/kgy;->ahm()V

    const/4 v0, 0x1

    .line 171
    iput-boolean v0, p0, Lcom/bytedance/sdk/component/kgy/vs;->ct:Z

    .line 172
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/vs;->uq:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method
