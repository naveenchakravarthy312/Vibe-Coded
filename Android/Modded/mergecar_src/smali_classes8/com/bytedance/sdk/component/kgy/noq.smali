.class Lcom/bytedance/sdk/component/kgy/noq;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/component/kgy/noq$kgy;
    }
.end annotation


# instance fields
.field private final ahm:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/sdk/component/kgy/ahm;",
            ">;"
        }
    .end annotation
.end field

.field private final ct:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/component/kgy/kus;",
            ">;"
        }
    .end annotation
.end field

.field private final fi:Lcom/bytedance/sdk/component/kgy/kgy;

.field private final kgy:Lcom/bytedance/sdk/component/kgy/yo;

.field private final noq:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/bytedance/sdk/component/kgy/rz;",
            ">;"
        }
    .end annotation
.end field

.field private final rz:Lcom/bytedance/sdk/component/kgy/xh;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/sdk/component/kgy/xh<",
            "Ljava/lang/String;",
            "Lcom/bytedance/sdk/component/kgy/um;",
            ">;"
        }
    .end annotation
.end field

.field private final uq:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/sdk/component/kgy/rz$ahm;",
            ">;"
        }
    .end annotation
.end field

.field private final yo:Lcom/bytedance/sdk/component/kgy/nu;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/component/kgy/gf;Lcom/bytedance/sdk/component/kgy/kgy;)V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/component/kgy/noq;->ahm:Ljava/util/Map;

    .line 24
    new-instance v0, Lcom/bytedance/sdk/component/kgy/xh;

    invoke-direct {v0}, Lcom/bytedance/sdk/component/kgy/xh;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/component/kgy/noq;->rz:Lcom/bytedance/sdk/component/kgy/xh;

    .line 25
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/component/kgy/noq;->uq:Ljava/util/Map;

    .line 26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/component/kgy/noq;->ct:Ljava/util/List;

    .line 27
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/component/kgy/noq;->noq:Ljava/util/Set;

    .line 33
    iput-object p2, p0, Lcom/bytedance/sdk/component/kgy/noq;->fi:Lcom/bytedance/sdk/component/kgy/kgy;

    .line 34
    iget-object p2, p1, Lcom/bytedance/sdk/component/kgy/gf;->uq:Lcom/bytedance/sdk/component/kgy/yo;

    iput-object p2, p0, Lcom/bytedance/sdk/component/kgy/noq;->kgy:Lcom/bytedance/sdk/component/kgy/yo;

    .line 35
    iget-object p1, p1, Lcom/bytedance/sdk/component/kgy/gf;->fi:Lcom/bytedance/sdk/component/kgy/nu;

    iput-object p1, p0, Lcom/bytedance/sdk/component/kgy/noq;->yo:Lcom/bytedance/sdk/component/kgy/nu;

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/component/kgy/noq;)Lcom/bytedance/sdk/component/kgy/yo;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/bytedance/sdk/component/kgy/noq;->kgy:Lcom/bytedance/sdk/component/kgy/yo;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/component/kgy/noq;)Lcom/bytedance/sdk/component/kgy/kgy;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/bytedance/sdk/component/kgy/noq;->fi:Lcom/bytedance/sdk/component/kgy/kgy;

    return-object p0
.end method

.method private kgy(Lcom/bytedance/sdk/component/kgy/kus;Lcom/bytedance/sdk/component/kgy/rz;Lcom/bytedance/sdk/component/kgy/ct;)Lcom/bytedance/sdk/component/kgy/noq$kgy;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 120
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/noq;->noq:Ljava/util/Set;

    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 121
    iget-object v0, p1, Lcom/bytedance/sdk/component/kgy/kus;->ct:Ljava/lang/String;

    invoke-direct {p0, v0, p2}, Lcom/bytedance/sdk/component/kgy/noq;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/ahm;)Ljava/lang/Object;

    move-result-object v0

    new-instance v1, Lcom/bytedance/sdk/component/kgy/noq$1;

    invoke-direct {v1, p0, p2, p1}, Lcom/bytedance/sdk/component/kgy/noq$1;-><init>(Lcom/bytedance/sdk/component/kgy/noq;Lcom/bytedance/sdk/component/kgy/rz;Lcom/bytedance/sdk/component/kgy/kus;)V

    invoke-virtual {p2, v0, p3, v1}, Lcom/bytedance/sdk/component/kgy/rz;->kgy(Ljava/lang/Object;Lcom/bytedance/sdk/component/kgy/ct;Lcom/bytedance/sdk/component/kgy/rz$kgy;)V

    .line 140
    new-instance p1, Lcom/bytedance/sdk/component/kgy/noq$kgy;

    invoke-static {}, Lcom/bytedance/sdk/component/kgy/fpp;->kgy()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    const/4 v0, 0x0

    invoke-direct {p1, v0, p2, p3}, Lcom/bytedance/sdk/component/kgy/noq$kgy;-><init>(ZLjava/lang/String;Lcom/bytedance/sdk/component/kgy/noq$1;)V

    return-object p1
.end method

.method private kgy(Lcom/bytedance/sdk/component/kgy/kus;Lcom/bytedance/sdk/component/kgy/uq;Lcom/bytedance/sdk/component/kgy/ct;)Lcom/bytedance/sdk/component/kgy/noq$kgy;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 115
    iget-object v0, p1, Lcom/bytedance/sdk/component/kgy/kus;->uq:Ljava/lang/String;

    iget-object p1, p1, Lcom/bytedance/sdk/component/kgy/kus;->ct:Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Lcom/bytedance/sdk/component/kgy/noq;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/ahm;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p2, v0, p1, p3}, Lcom/bytedance/sdk/component/kgy/uq;->kgy(Ljava/lang/String;Ljava/lang/Object;Lcom/bytedance/sdk/component/kgy/ct;)Ljava/lang/Object;

    move-result-object p1

    .line 116
    new-instance p3, Lcom/bytedance/sdk/component/kgy/noq$kgy;

    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/noq;->kgy:Lcom/bytedance/sdk/component/kgy/yo;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/component/kgy/yo;->kgy(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/bytedance/sdk/component/kgy/uq;->ahm()Z

    move-result p2

    invoke-static {p1, p2}, Lcom/bytedance/sdk/component/kgy/fpp;->kgy(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    const/4 v0, 0x1

    invoke-direct {p3, v0, p1, p2}, Lcom/bytedance/sdk/component/kgy/noq$kgy;-><init>(ZLjava/lang/String;Lcom/bytedance/sdk/component/kgy/noq$1;)V

    return-object p3
.end method

.method private kgy(Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/ahm;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 144
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/noq;->kgy:Lcom/bytedance/sdk/component/kgy/yo;

    invoke-static {p2}, Lcom/bytedance/sdk/component/kgy/noq;->kgy(Ljava/lang/Object;)[Ljava/lang/reflect/Type;

    move-result-object p2

    const/4 v1, 0x0

    aget-object p2, p2, v1

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/sdk/component/kgy/yo;->kgy(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method private static kgy(Ljava/lang/Object;)[Ljava/lang/reflect/Type;
    .locals 1

    .line 148
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getGenericSuperclass()Ljava/lang/reflect/Type;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 152
    check-cast p0, Ljava/lang/reflect/ParameterizedType;

    invoke-interface {p0}, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;

    move-result-object p0

    return-object p0

    .line 150
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Method is not parameterized?!"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic rz(Lcom/bytedance/sdk/component/kgy/noq;)Ljava/util/Set;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/bytedance/sdk/component/kgy/noq;->noq:Ljava/util/Set;

    return-object p0
.end method


# virtual methods
.method kgy(Lcom/bytedance/sdk/component/kgy/kus;Lcom/bytedance/sdk/component/kgy/ct;)Lcom/bytedance/sdk/component/kgy/noq$kgy;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/noq;->ahm:Ljava/util/Map;

    iget-object v1, p1, Lcom/bytedance/sdk/component/kgy/kus;->uq:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/component/kgy/ahm;

    .line 41
    const-string v1, "Processing stateless call: "

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 42
    :try_start_0
    instance-of v3, v0, Lcom/bytedance/sdk/component/kgy/uq;

    if-eqz v3, :cond_0

    .line 43
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 44
    check-cast v0, Lcom/bytedance/sdk/component/kgy/uq;

    invoke-direct {p0, p1, v0, p2}, Lcom/bytedance/sdk/component/kgy/noq;->kgy(Lcom/bytedance/sdk/component/kgy/kus;Lcom/bytedance/sdk/component/kgy/uq;Lcom/bytedance/sdk/component/kgy/ct;)Lcom/bytedance/sdk/component/kgy/noq$kgy;

    move-result-object p1

    return-object p1

    .line 47
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/noq;->rz:Lcom/bytedance/sdk/component/kgy/xh;

    iget-object v3, p1, Lcom/bytedance/sdk/component/kgy/kus;->uq:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/bytedance/sdk/component/kgy/xh;->kgy(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/component/kgy/ahm;

    if-eqz v0, :cond_1

    .line 49
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 50
    check-cast v0, Lcom/bytedance/sdk/component/kgy/uq;

    invoke-direct {p0, p1, v0, p2}, Lcom/bytedance/sdk/component/kgy/noq;->kgy(Lcom/bytedance/sdk/component/kgy/kus;Lcom/bytedance/sdk/component/kgy/uq;Lcom/bytedance/sdk/component/kgy/ct;)Lcom/bytedance/sdk/component/kgy/noq$kgy;

    move-result-object p1

    return-object p1

    .line 53
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/noq;->uq:Ljava/util/Map;

    iget-object v1, p1, Lcom/bytedance/sdk/component/kgy/kus;->uq:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/component/kgy/rz$ahm;

    if-eqz v0, :cond_2

    .line 55
    invoke-interface {v0}, Lcom/bytedance/sdk/component/kgy/rz$ahm;->kgy()Lcom/bytedance/sdk/component/kgy/rz;

    move-result-object v0

    .line 56
    iget-object v1, p1, Lcom/bytedance/sdk/component/kgy/kus;->uq:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/kgy/rz;->kgy(Ljava/lang/String;)V

    .line 57
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Processing stateful call: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 58
    invoke-direct {p0, p1, v0, p2}, Lcom/bytedance/sdk/component/kgy/noq;->kgy(Lcom/bytedance/sdk/component/kgy/kus;Lcom/bytedance/sdk/component/kgy/rz;Lcom/bytedance/sdk/component/kgy/ct;)Lcom/bytedance/sdk/component/kgy/noq$kgy;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 69
    :cond_2
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Received call: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    return-object v2

    :catch_0
    move-exception p2

    .line 60
    const-string v0, "U+8jkQ+5Q9SjS9tRphC2KQ=="

    const/16 v1, 0x3c

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTDE40VqjtZ"

    const-string v4, "eO8hmSu9Z8OMT8U="

    invoke-static {p2, v3, v4, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 62
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "No remote permission config fetched, call pending: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 63
    iget-object p2, p0, Lcom/bytedance/sdk/component/kgy/noq;->ct:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 64
    new-instance p1, Lcom/bytedance/sdk/component/kgy/noq$kgy;

    const/4 p2, 0x0

    invoke-static {}, Lcom/bytedance/sdk/component/kgy/fpp;->kgy()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, p2, v0, v2}, Lcom/bytedance/sdk/component/kgy/noq$kgy;-><init>(ZLjava/lang/String;Lcom/bytedance/sdk/component/kgy/noq$1;)V

    return-object p1
.end method

.method kgy()V
    .locals 2

    .line 102
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/noq;->noq:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/component/kgy/rz;

    .line 103
    invoke-virtual {v1}, Lcom/bytedance/sdk/component/kgy/rz;->ct()V

    goto :goto_0

    .line 105
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/noq;->noq:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 106
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/noq;->ahm:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 107
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/noq;->uq:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 108
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/noq;->rz:Lcom/bytedance/sdk/component/kgy/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/kgy/xh;->kgy()V

    return-void
.end method

.method kgy(Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/rz$ahm;)V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/noq;->uq:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method kgy(Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/uq;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/bytedance/sdk/component/kgy/uq<",
            "**>;)V"
        }
    .end annotation

    .line 78
    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/component/kgy/uq;->kgy(Ljava/lang/String;)V

    .line 79
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/noq;->ahm:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method kgy(Ljava/util/Set;Lcom/bytedance/sdk/component/kgy/um;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/bytedance/sdk/component/kgy/um<",
            "**>;)V"
        }
    .end annotation

    .line 84
    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/component/kgy/um;->kgy(Ljava/util/Set;)V

    .line 85
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/noq;->rz:Lcom/bytedance/sdk/component/kgy/xh;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/sdk/component/kgy/xh;->kgy(Ljava/util/Set;Ljava/lang/Object;)V

    .line 86
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "JsBridge stateless method registered: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    return-void
.end method
