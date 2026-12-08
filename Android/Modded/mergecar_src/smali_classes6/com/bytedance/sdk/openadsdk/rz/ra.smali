.class public Lcom/bytedance/sdk/openadsdk/rz/ra;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/rz/ra$kgy;,
        Lcom/bytedance/sdk/openadsdk/rz/ra$uq;,
        Lcom/bytedance/sdk/openadsdk/rz/ra$rz;,
        Lcom/bytedance/sdk/openadsdk/rz/ra$ahm;
    }
.end annotation


# static fields
.field public static ahm:I

.field public static ct:I

.field public static kgy:Lcom/bytedance/sdk/openadsdk/FilterWord;

.field public static rz:I

.field public static uq:I


# instance fields
.field private at:Ljava/lang/String;

.field private dg:I

.field private final fi:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/bytedance/sdk/openadsdk/rz/ra$uq;",
            ">;"
        }
    .end annotation
.end field

.field private final gf:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/bytedance/sdk/openadsdk/rz/ra$kgy;",
            ">;"
        }
    .end annotation
.end field

.field private kus:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field private final noq:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/bytedance/sdk/openadsdk/rz/ra$rz;",
            ">;"
        }
    .end annotation
.end field

.field private nu:Ljava/lang/String;

.field private ra:Ljava/lang/String;

.field private twf:Lorg/json/JSONObject;

.field private vs:I

.field private xh:Lcom/bytedance/sdk/openadsdk/FilterWord;

.field private final yo:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/bytedance/sdk/openadsdk/rz/ra$ahm;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 18
    new-instance v0, Lcom/bytedance/sdk/openadsdk/FilterWord;

    const-string v1, ""

    invoke-direct {v0, v1, v1}, Lcom/bytedance/sdk/openadsdk/FilterWord;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/bytedance/sdk/openadsdk/rz/ra;->kgy:Lcom/bytedance/sdk/openadsdk/FilterWord;

    const/4 v0, 0x1

    .line 20
    sput v0, Lcom/bytedance/sdk/openadsdk/rz/ra;->ahm:I

    const/4 v0, 0x2

    .line 21
    sput v0, Lcom/bytedance/sdk/openadsdk/rz/ra;->rz:I

    const/4 v0, 0x3

    .line 22
    sput v0, Lcom/bytedance/sdk/openadsdk/rz/ra;->uq:I

    const/4 v0, 0x4

    .line 23
    sput v0, Lcom/bytedance/sdk/openadsdk/rz/ra;->ct:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->noq:Ljava/util/Set;

    .line 43
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->yo:Ljava/util/Set;

    .line 44
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->fi:Ljava/util/Set;

    .line 45
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->gf:Ljava/util/Set;

    return-void
.end method

.method private ra()V
    .locals 3

    .line 80
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->noq:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/openadsdk/rz/ra$rz;

    .line 81
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->xh:Lcom/bytedance/sdk/openadsdk/FilterWord;

    invoke-interface {v1, v2}, Lcom/bytedance/sdk/openadsdk/rz/ra$rz;->kgy(Lcom/bytedance/sdk/openadsdk/FilterWord;)V

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public ahm()Lcom/bytedance/sdk/openadsdk/FilterWord;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->xh:Lcom/bytedance/sdk/openadsdk/FilterWord;

    return-object v0
.end method

.method public ahm(Ljava/lang/String;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->nu:Ljava/lang/String;

    return-void
.end method

.method public ct()V
    .locals 3

    .line 129
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->yo:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/openadsdk/rz/ra$ahm;

    .line 130
    sget v2, Lcom/bytedance/sdk/openadsdk/rz/ra;->rz:I

    invoke-interface {v1, v2}, Lcom/bytedance/sdk/openadsdk/rz/ra$ahm;->kgy(I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public fi()I
    .locals 1

    .line 166
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->vs:I

    return v0
.end method

.method public gf()Z
    .locals 2

    .line 174
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->vs:I

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->dg:I

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public kgy()V
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->noq:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 51
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->yo:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 52
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->fi:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 53
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->gf:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method public kgy(II)V
    .locals 0

    .line 161
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->vs:I

    .line 162
    iput p2, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->dg:I

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/FilterWord;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->xh:Lcom/bytedance/sdk/openadsdk/FilterWord;

    .line 68
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/rz/ra;->ra()V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 0

    .line 157
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->kus:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/rz/ra$ahm;)V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->yo:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/rz/ra$kgy;)V
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->gf:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/rz/ra$rz;)V
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->noq:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/rz/ra$uq;)V
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->fi:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->ra:Ljava/lang/String;

    return-void
.end method

.method public kgy(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/openadsdk/FilterWord;",
            ">;)V"
        }
    .end annotation

    .line 141
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->gf:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/openadsdk/rz/ra$kgy;

    .line 142
    invoke-interface {v1, p1}, Lcom/bytedance/sdk/openadsdk/rz/ra$kgy;->kgy(Ljava/util/List;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public noq()V
    .locals 3

    .line 135
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->yo:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/openadsdk/rz/ra$ahm;

    .line 136
    sget v2, Lcom/bytedance/sdk/openadsdk/rz/ra;->ct:I

    invoke-interface {v1, v2}, Lcom/bytedance/sdk/openadsdk/rz/ra$ahm;->kgy(I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public rz(Ljava/lang/String;)V
    .locals 2

    .line 146
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->at:Ljava/lang/String;

    .line 147
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->fi:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/openadsdk/rz/ra$uq;

    .line 148
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->at:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/bytedance/sdk/openadsdk/rz/ra$uq;->kgy(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public rz()Z
    .locals 2

    .line 76
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->xh:Lcom/bytedance/sdk/openadsdk/FilterWord;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/bytedance/sdk/openadsdk/rz/ra;->kgy:Lcom/bytedance/sdk/openadsdk/FilterWord;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/FilterWord;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public uq()V
    .locals 9

    .line 102
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/rz/ra;->rz()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->at:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 103
    new-instance v0, Lcom/bytedance/sdk/openadsdk/FilterWord;

    const-string v1, "0:00"

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->at:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/FilterWord;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->xh:Lcom/bytedance/sdk/openadsdk/FilterWord;

    .line 105
    :cond_0
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 106
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->xh:Lcom/bytedance/sdk/openadsdk/FilterWord;

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 107
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->ra:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 108
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->at:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 109
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/rz/ahm;->kgy()Lcom/bytedance/sdk/openadsdk/rz/ahm;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->ra:Ljava/lang/String;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->nu:Ljava/lang/String;

    invoke-virtual {v0, v1, v5, v2}, Lcom/bytedance/sdk/openadsdk/rz/ahm;->kgy(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    goto :goto_0

    .line 111
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->twf:Lorg/json/JSONObject;

    if-nez v0, :cond_2

    .line 112
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->kus:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    .line 113
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->twf(Z)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->twf:Lorg/json/JSONObject;

    .line 116
    :cond_2
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/rz/ahm;->kgy()Lcom/bytedance/sdk/openadsdk/rz/ahm;

    move-result-object v3

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->ra:Ljava/lang/String;

    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->twf:Lorg/json/JSONObject;

    iget-object v7, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->at:Ljava/lang/String;

    iget-object v8, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->nu:Ljava/lang/String;

    invoke-virtual/range {v3 .. v8}, Lcom/bytedance/sdk/openadsdk/rz/ahm;->kgy(Ljava/lang/String;Ljava/util/List;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->yo:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/openadsdk/rz/ra$ahm;

    .line 121
    sget v2, Lcom/bytedance/sdk/openadsdk/rz/ra;->ahm:I

    invoke-interface {v1, v2}, Lcom/bytedance/sdk/openadsdk/rz/ra$ahm;->kgy(I)V

    goto :goto_1

    .line 124
    :cond_4
    sget-object v0, Lcom/bytedance/sdk/openadsdk/rz/ra;->kgy:Lcom/bytedance/sdk/openadsdk/FilterWord;

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/rz/ra;->kgy(Lcom/bytedance/sdk/openadsdk/FilterWord;)V

    .line 125
    const-string v0, ""

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/rz/ra;->rz(Ljava/lang/String;)V

    return-void
.end method

.method public yo()Ljava/lang/String;
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/rz/ra;->at:Ljava/lang/String;

    return-object v0
.end method
