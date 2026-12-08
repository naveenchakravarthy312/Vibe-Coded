.class public Lcom/bytedance/adsdk/kgy/ahm/kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final kgy:Lcom/bytedance/adsdk/kgy/ahm/rz/kgy;


# instance fields
.field private final ahm:Lcom/bytedance/adsdk/kgy/ahm/rz/kgy;

.field private ct:Ljava/lang/String;

.field private rz:Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;

.field private uq:Ljava/util/Deque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Deque<",
            "Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/16 v0, 0x9

    .line 35
    new-array v0, v0, [Lcom/bytedance/adsdk/kgy/ahm/rz/kgy/noq;

    new-instance v1, Lcom/bytedance/adsdk/kgy/ahm/rz/kgy/ra;

    invoke-direct {v1}, Lcom/bytedance/adsdk/kgy/ahm/rz/kgy/ra;-><init>()V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Lcom/bytedance/adsdk/kgy/ahm/rz/kgy/uq;

    invoke-direct {v1}, Lcom/bytedance/adsdk/kgy/ahm/rz/kgy/uq;-><init>()V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Lcom/bytedance/adsdk/kgy/ahm/rz/kgy/gf;

    invoke-direct {v1}, Lcom/bytedance/adsdk/kgy/ahm/rz/kgy/gf;-><init>()V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    new-instance v1, Lcom/bytedance/adsdk/kgy/ahm/rz/kgy/ahm;

    invoke-direct {v1}, Lcom/bytedance/adsdk/kgy/ahm/rz/kgy/ahm;-><init>()V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    new-instance v1, Lcom/bytedance/adsdk/kgy/ahm/rz/kgy/ct;

    invoke-direct {v1}, Lcom/bytedance/adsdk/kgy/ahm/rz/kgy/ct;-><init>()V

    const/4 v2, 0x4

    aput-object v1, v0, v2

    new-instance v1, Lcom/bytedance/adsdk/kgy/ahm/rz/kgy/kgy;

    invoke-direct {v1}, Lcom/bytedance/adsdk/kgy/ahm/rz/kgy/kgy;-><init>()V

    const/4 v2, 0x5

    aput-object v1, v0, v2

    new-instance v1, Lcom/bytedance/adsdk/kgy/ahm/rz/kgy/yo;

    invoke-direct {v1}, Lcom/bytedance/adsdk/kgy/ahm/rz/kgy/yo;-><init>()V

    const/4 v2, 0x6

    aput-object v1, v0, v2

    new-instance v1, Lcom/bytedance/adsdk/kgy/ahm/rz/kgy/rz;

    invoke-direct {v1}, Lcom/bytedance/adsdk/kgy/ahm/rz/kgy/rz;-><init>()V

    const/4 v2, 0x7

    aput-object v1, v0, v2

    new-instance v1, Lcom/bytedance/adsdk/kgy/ahm/rz/kgy/fi;

    invoke-direct {v1}, Lcom/bytedance/adsdk/kgy/ahm/rz/kgy/fi;-><init>()V

    const/16 v2, 0x8

    aput-object v1, v0, v2

    .line 46
    new-instance v1, Lcom/bytedance/adsdk/kgy/ahm/kgy$1;

    invoke-direct {v1}, Lcom/bytedance/adsdk/kgy/ahm/kgy$1;-><init>()V

    :goto_0
    if-ltz v2, :cond_0

    .line 54
    aget-object v3, v0, v2

    .line 56
    new-instance v4, Lcom/bytedance/adsdk/kgy/ahm/kgy$2;

    invoke-direct {v4, v3, v1}, Lcom/bytedance/adsdk/kgy/ahm/kgy$2;-><init>(Lcom/bytedance/adsdk/kgy/ahm/rz/kgy/noq;Lcom/bytedance/adsdk/kgy/ahm/rz/kgy;)V

    add-int/lit8 v2, v2, -0x1

    move-object v1, v4

    goto :goto_0

    .line 64
    :cond_0
    sput-object v1, Lcom/bytedance/adsdk/kgy/ahm/kgy;->kgy:Lcom/bytedance/adsdk/kgy/ahm/rz/kgy;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Lcom/bytedance/adsdk/kgy/ahm/rz/kgy;)V
    .locals 1

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/kgy/ahm/kgy;->uq:Ljava/util/Deque;

    .line 73
    iput-object p2, p0, Lcom/bytedance/adsdk/kgy/ahm/kgy;->ahm:Lcom/bytedance/adsdk/kgy/ahm/rz/kgy;

    .line 74
    iput-object p1, p0, Lcom/bytedance/adsdk/kgy/ahm/kgy;->ct:Ljava/lang/String;

    .line 76
    :try_start_0
    invoke-direct {p0}, Lcom/bytedance/adsdk/kgy/ahm/kgy;->kgy()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p2

    .line 78
    new-instance v0, Lcom/bytedance/adsdk/kgy/kgy/ahm;

    invoke-direct {v0, p1, p2}, Lcom/bytedance/adsdk/kgy/kgy/ahm;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static kgy(Ljava/lang/String;)Lcom/bytedance/adsdk/kgy/ahm/kgy;
    .locals 2

    .line 83
    new-instance v0, Lcom/bytedance/adsdk/kgy/ahm/kgy;

    sget-object v1, Lcom/bytedance/adsdk/kgy/ahm/kgy;->kgy:Lcom/bytedance/adsdk/kgy/ahm/rz/kgy;

    invoke-direct {v0, p0, v1}, Lcom/bytedance/adsdk/kgy/ahm/kgy;-><init>(Ljava/lang/String;Lcom/bytedance/adsdk/kgy/ahm/rz/kgy;)V

    return-object v0
.end method

.method private kgy()V
    .locals 6

    .line 96
    iget-object v0, p0, Lcom/bytedance/adsdk/kgy/ahm/kgy;->ct:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    .line 98
    iget-object v3, p0, Lcom/bytedance/adsdk/kgy/ahm/kgy;->ahm:Lcom/bytedance/adsdk/kgy/ahm/rz/kgy;

    iget-object v4, p0, Lcom/bytedance/adsdk/kgy/ahm/kgy;->ct:Ljava/lang/String;

    iget-object v5, p0, Lcom/bytedance/adsdk/kgy/ahm/kgy;->uq:Ljava/util/Deque;

    invoke-interface {v3, v4, v2, v5}, Lcom/bytedance/adsdk/kgy/ahm/rz/kgy;->kgy(Ljava/lang/String;ILjava/util/Deque;)I

    move-result v3

    if-eq v3, v2, :cond_0

    move v2, v3

    goto :goto_0

    .line 100
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Unrecognized expression, unrecognized characters encountered during parsing:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/bytedance/adsdk/kgy/ahm/kgy;->ct:Ljava/lang/String;

    invoke-virtual {v4, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 104
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 106
    :goto_1
    iget-object v3, p0, Lcom/bytedance/adsdk/kgy/ahm/kgy;->uq:Ljava/util/Deque;

    invoke-interface {v3}, Ljava/util/Deque;->pollFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;

    if-eqz v3, :cond_2

    .line 107
    invoke-interface {v0, v1, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_1

    .line 109
    :cond_2
    iget-object v1, p0, Lcom/bytedance/adsdk/kgy/ahm/kgy;->ct:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/bytedance/adsdk/kgy/ahm/ct/ahm;->kgy(Ljava/util/List;Ljava/lang/String;I)Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/adsdk/kgy/ahm/kgy;->rz:Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;

    const/4 v0, 0x0

    .line 110
    iput-object v0, p0, Lcom/bytedance/adsdk/kgy/ahm/kgy;->uq:Ljava/util/Deque;

    return-void
.end method


# virtual methods
.method public kgy(Ljava/util/Map;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;)TT;"
        }
    .end annotation

    .line 122
    iget-object v0, p0, Lcom/bytedance/adsdk/kgy/ahm/kgy;->rz:Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;

    invoke-interface {v0, p1}, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;->kgy(Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public kgy(Lorg/json/JSONObject;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/json/JSONObject;",
            ")TT;"
        }
    .end annotation

    .line 115
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 116
    const-string v1, "default_key"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    invoke-virtual {p0, v0}, Lcom/bytedance/adsdk/kgy/ahm/kgy;->kgy(Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
