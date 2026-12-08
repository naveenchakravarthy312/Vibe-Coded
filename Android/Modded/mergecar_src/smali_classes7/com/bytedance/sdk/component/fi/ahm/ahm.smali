.class public Lcom/bytedance/sdk/component/fi/ahm/ahm;
.super Lcom/bytedance/sdk/component/fi/ahm/rz;
.source "SourceFile"


# static fields
.field public static final ahm:Lcom/bytedance/sdk/component/ahm/kgy/kgy;

.field public static final kgy:Lcom/bytedance/sdk/component/ahm/kgy/kgy;


# instance fields
.field private at:Z

.field private nu:Lcom/bytedance/sdk/component/ahm/kgy/kgy;

.field private twf:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    new-instance v0, Lcom/bytedance/sdk/component/ahm/kgy/kgy$kgy;

    invoke-direct {v0}, Lcom/bytedance/sdk/component/ahm/kgy/kgy$kgy;-><init>()V

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ahm/kgy/kgy$kgy;->kgy()Lcom/bytedance/sdk/component/ahm/kgy/kgy$kgy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ahm/kgy/kgy$kgy;->ahm()Lcom/bytedance/sdk/component/ahm/kgy/kgy;

    move-result-object v0

    sput-object v0, Lcom/bytedance/sdk/component/fi/ahm/ahm;->kgy:Lcom/bytedance/sdk/component/ahm/kgy/kgy;

    .line 34
    new-instance v0, Lcom/bytedance/sdk/component/ahm/kgy/kgy$kgy;

    invoke-direct {v0}, Lcom/bytedance/sdk/component/ahm/kgy/kgy$kgy;-><init>()V

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ahm/kgy/kgy$kgy;->ahm()Lcom/bytedance/sdk/component/ahm/kgy/kgy;

    move-result-object v0

    sput-object v0, Lcom/bytedance/sdk/component/fi/ahm/ahm;->ahm:Lcom/bytedance/sdk/component/ahm/kgy/kgy;

    return-void
.end method

.method public constructor <init>(Lcom/bytedance/sdk/component/ahm/kgy/nu;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/component/fi/ahm/rz;-><init>(Lcom/bytedance/sdk/component/ahm/kgy/nu;)V

    .line 36
    sget-object p1, Lcom/bytedance/sdk/component/fi/ahm/ahm;->kgy:Lcom/bytedance/sdk/component/ahm/kgy/kgy;

    iput-object p1, p0, Lcom/bytedance/sdk/component/fi/ahm/ahm;->nu:Lcom/bytedance/sdk/component/ahm/kgy/kgy;

    const/4 p1, 0x0

    .line 38
    iput-boolean p1, p0, Lcom/bytedance/sdk/component/fi/ahm/ahm;->at:Z

    .line 40
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/bytedance/sdk/component/fi/ahm/ahm;->twf:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public kgy()Lcom/bytedance/sdk/component/fi/ahm;
    .locals 14

    .line 189
    const-string v0, "UTF-8"

    :try_start_0
    new-instance v1, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;

    invoke-direct {v1}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;-><init>()V

    .line 191
    iget-boolean v2, p0, Lcom/bytedance/sdk/component/fi/ahm/ahm;->at:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v3, ""

    if-eqz v2, :cond_0

    .line 193
    :try_start_1
    iget-object v0, p0, Lcom/bytedance/sdk/component/fi/ahm/ahm;->fi:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;->ahm(Ljava/lang/String;)Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;

    goto/16 :goto_2

    .line 195
    :cond_0
    new-instance v2, Lcom/bytedance/sdk/component/ahm/kgy/yo$kgy;

    invoke-direct {v2}, Lcom/bytedance/sdk/component/ahm/kgy/yo$kgy;-><init>()V

    .line 197
    iget-object v4, p0, Lcom/bytedance/sdk/component/fi/ahm/ahm;->fi:Ljava/lang/String;

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    .line 198
    invoke-virtual {v4}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/bytedance/sdk/component/ahm/kgy/yo$kgy;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/component/ahm/kgy/yo$kgy;

    .line 199
    invoke-virtual {v4}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/bytedance/sdk/component/ahm/kgy/yo$kgy;->ahm(Ljava/lang/String;)Lcom/bytedance/sdk/component/ahm/kgy/yo$kgy;

    .line 200
    invoke-virtual {v4}, Landroid/net/Uri;->getEncodedPath()Ljava/lang/String;

    move-result-object v5

    .line 201
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 202
    const-string v6, "/"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    const/4 v6, 0x1

    .line 203
    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 205
    :cond_1
    invoke-virtual {v2, v5}, Lcom/bytedance/sdk/component/ahm/kgy/yo$kgy;->rz(Ljava/lang/String;)Lcom/bytedance/sdk/component/ahm/kgy/yo$kgy;

    .line 208
    :cond_2
    invoke-virtual {v4}, Landroid/net/Uri;->getQueryParameterNames()Ljava/util/Set;

    move-result-object v5

    if-eqz v5, :cond_3

    .line 209
    invoke-interface {v5}, Ljava/util/Set;->size()I

    move-result v6

    if-lez v6, :cond_3

    .line 210
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 211
    iget-object v7, p0, Lcom/bytedance/sdk/component/fi/ahm/ahm;->twf:Ljava/util/Map;

    invoke-virtual {v4, v6}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v6, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 214
    :cond_3
    iget-object v4, p0, Lcom/bytedance/sdk/component/fi/ahm/ahm;->twf:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_4
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 215
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 216
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 217
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_4

    .line 218
    invoke-static {v6, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v5, :cond_5

    move-object v5, v3

    :cond_5
    invoke-static {v5, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v6, v5}, Lcom/bytedance/sdk/component/ahm/kgy/yo$kgy;->kgy(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/sdk/component/ahm/kgy/yo$kgy;

    goto :goto_1

    .line 222
    :cond_6
    invoke-virtual {v2}, Lcom/bytedance/sdk/component/ahm/kgy/yo$kgy;->ahm()Lcom/bytedance/sdk/component/ahm/kgy/yo;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;->kgy(Lcom/bytedance/sdk/component/ahm/kgy/yo;)Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;

    .line 226
    :goto_2
    invoke-virtual {p0, v1}, Lcom/bytedance/sdk/component/fi/ahm/ahm;->ahm(Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;)V

    .line 228
    invoke-virtual {p0, v1}, Lcom/bytedance/sdk/component/fi/ahm/ahm;->kgy(Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;)V

    .line 230
    iget-object v0, p0, Lcom/bytedance/sdk/component/fi/ahm/ahm;->nu:Lcom/bytedance/sdk/component/ahm/kgy/kgy;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;->kgy(Lcom/bytedance/sdk/component/ahm/kgy/kgy;)Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;

    .line 231
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/fi/ahm/ahm;->uq()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;->kgy(Ljava/lang/Object;)Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;

    .line 233
    invoke-virtual {v1}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;->kgy()Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;->ahm()Lcom/bytedance/sdk/component/ahm/kgy/at;

    move-result-object v0

    .line 235
    iget-object v1, p0, Lcom/bytedance/sdk/component/fi/ahm/ahm;->rz:Lcom/bytedance/sdk/component/ahm/kgy/nu;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/component/ahm/kgy/nu;->kgy(Lcom/bytedance/sdk/component/ahm/kgy/at;)Lcom/bytedance/sdk/component/ahm/kgy/ahm;

    move-result-object v0

    .line 236
    invoke-interface {v0}, Lcom/bytedance/sdk/component/ahm/kgy/ahm;->ahm()Lcom/bytedance/sdk/component/ahm/kgy/kus;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 238
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ahm/kgy/kus;->gf()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/bytedance/sdk/component/fi/ahm/ahm;->kgy(Ljava/lang/String;)V

    .line 239
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    .line 241
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ahm/kgy/kus;->yo()Lcom/bytedance/sdk/component/ahm/kgy/noq;

    move-result-object v1

    if-eqz v1, :cond_7

    const/4 v2, 0x0

    .line 243
    :goto_3
    invoke-virtual {v1}, Lcom/bytedance/sdk/component/ahm/kgy/noq;->kgy()I

    move-result v4

    if-ge v2, v4, :cond_7

    .line 244
    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/component/ahm/kgy/noq;->kgy(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/component/ahm/kgy/noq;->ahm(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v8, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 247
    :cond_7
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ahm/kgy/kus;->noq()Lcom/bytedance/sdk/component/ahm/kgy/vs;

    move-result-object v1

    if-nez v1, :cond_8

    goto :goto_4

    .line 252
    :cond_8
    invoke-virtual {v1}, Lcom/bytedance/sdk/component/ahm/kgy/vs;->ahm()Ljava/lang/String;

    move-result-object v3

    :goto_4
    move-object v9, v3

    .line 254
    new-instance v4, Lcom/bytedance/sdk/component/fi/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ahm/kgy/kus;->uq()Z

    move-result v5

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ahm/kgy/kus;->rz()I

    move-result v6

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ahm/kgy/kus;->ct()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ahm/kgy/kus;->ahm()J

    move-result-wide v10

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ahm/kgy/kus;->kgy()J

    move-result-wide v12

    invoke-direct/range {v4 .. v13}, Lcom/bytedance/sdk/component/fi/ahm;-><init>(ZILjava/lang/String;Ljava/util/Map;Ljava/lang/String;JJ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v4

    :catchall_0
    move-exception v0

    .line 258
    const-string v1, "XvYolhaobO6OXtJPghCs"

    const/16 v2, 0x102

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTDE4IUtGZe9iiWFqhm1Q=="

    const-string v4, "fOs5sBu5atKURcU="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public kgy(Lcom/bytedance/sdk/component/fi/kgy/kgy;)V
    .locals 8

    .line 87
    const-string v0, "UTF-8"

    :try_start_0
    new-instance v1, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;

    invoke-direct {v1}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;-><init>()V

    .line 89
    iget-boolean v2, p0, Lcom/bytedance/sdk/component/fi/ahm/ahm;->at:Z

    if-eqz v2, :cond_0

    .line 91
    iget-object v0, p0, Lcom/bytedance/sdk/component/fi/ahm/ahm;->fi:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;->ahm(Ljava/lang/String;)Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;

    goto/16 :goto_2

    .line 93
    :cond_0
    new-instance v2, Lcom/bytedance/sdk/component/ahm/kgy/yo$kgy;

    invoke-direct {v2}, Lcom/bytedance/sdk/component/ahm/kgy/yo$kgy;-><init>()V

    .line 95
    iget-object v3, p0, Lcom/bytedance/sdk/component/fi/ahm/ahm;->fi:Ljava/lang/String;

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 96
    invoke-virtual {v3}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/bytedance/sdk/component/ahm/kgy/yo$kgy;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/component/ahm/kgy/yo$kgy;

    .line 97
    invoke-virtual {v3}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/bytedance/sdk/component/ahm/kgy/yo$kgy;->ahm(Ljava/lang/String;)Lcom/bytedance/sdk/component/ahm/kgy/yo$kgy;

    .line 98
    invoke-virtual {v3}, Landroid/net/Uri;->getEncodedPath()Ljava/lang/String;

    move-result-object v4

    .line 99
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 100
    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v5, 0x1

    .line 101
    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 103
    :cond_1
    invoke-virtual {v2, v4}, Lcom/bytedance/sdk/component/ahm/kgy/yo$kgy;->rz(Ljava/lang/String;)Lcom/bytedance/sdk/component/ahm/kgy/yo$kgy;

    .line 106
    :cond_2
    invoke-virtual {v3}, Landroid/net/Uri;->getQueryParameterNames()Ljava/util/Set;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 107
    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v5

    if-lez v5, :cond_3

    .line 108
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 109
    iget-object v6, p0, Lcom/bytedance/sdk/component/fi/ahm/ahm;->twf:Ljava/util/Map;

    invoke-virtual {v3, v5}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 112
    :cond_3
    iget-object v3, p0, Lcom/bytedance/sdk/component/fi/ahm/ahm;->twf:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_4
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 113
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 114
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 115
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_4

    .line 116
    invoke-static {v5, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v4, :cond_5

    const-string v4, ""

    :cond_5
    invoke-static {v4, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v5, v4}, Lcom/bytedance/sdk/component/ahm/kgy/yo$kgy;->kgy(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/sdk/component/ahm/kgy/yo$kgy;

    goto :goto_1

    .line 120
    :cond_6
    invoke-virtual {v2}, Lcom/bytedance/sdk/component/ahm/kgy/yo$kgy;->ahm()Lcom/bytedance/sdk/component/ahm/kgy/yo;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;->kgy(Lcom/bytedance/sdk/component/ahm/kgy/yo;)Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;

    .line 125
    :goto_2
    invoke-virtual {p0, v1}, Lcom/bytedance/sdk/component/fi/ahm/ahm;->ahm(Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;)V

    .line 127
    invoke-virtual {p0, v1}, Lcom/bytedance/sdk/component/fi/ahm/ahm;->kgy(Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;)V

    .line 129
    iget-object v0, p0, Lcom/bytedance/sdk/component/fi/ahm/ahm;->nu:Lcom/bytedance/sdk/component/ahm/kgy/kgy;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;->kgy(Lcom/bytedance/sdk/component/ahm/kgy/kgy;)Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;

    .line 130
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/fi/ahm/ahm;->uq()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;->kgy(Ljava/lang/Object;)Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;

    .line 131
    iget-object v0, p0, Lcom/bytedance/sdk/component/fi/ahm/ahm;->ct:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 132
    iget-object v0, p0, Lcom/bytedance/sdk/component/fi/ahm/ahm;->ct:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;

    .line 134
    :cond_7
    iget v0, p0, Lcom/bytedance/sdk/component/fi/ahm/ahm;->noq:I

    if-lez v0, :cond_8

    .line 135
    iget v0, p0, Lcom/bytedance/sdk/component/fi/ahm/ahm;->noq:I

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;->kgy(I)Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;

    .line 138
    :cond_8
    invoke-virtual {v1}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;->kgy()Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;->ahm()Lcom/bytedance/sdk/component/ahm/kgy/at;

    move-result-object v0

    .line 139
    iget-object v1, p0, Lcom/bytedance/sdk/component/fi/ahm/ahm;->rz:Lcom/bytedance/sdk/component/ahm/kgy/nu;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/component/ahm/kgy/nu;->kgy(Lcom/bytedance/sdk/component/ahm/kgy/at;)Lcom/bytedance/sdk/component/ahm/kgy/ahm;

    move-result-object v0

    new-instance v1, Lcom/bytedance/sdk/component/fi/ahm/ahm$1;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/sdk/component/fi/ahm/ahm$1;-><init>(Lcom/bytedance/sdk/component/fi/ahm/ahm;Lcom/bytedance/sdk/component/fi/kgy/kgy;)V

    .line 140
    invoke-interface {v0, v1}, Lcom/bytedance/sdk/component/ahm/kgy/ahm;->kgy(Lcom/bytedance/sdk/component/ahm/kgy/rz;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 175
    const-string v1, "XuA8gAapbO6OXtJPghCs"

    const/16 v2, 0xaf

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTDE4IUtGZe9iiWFqhm1Q=="

    const-string v4, "fOs5sBu5atKURcU="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    if-eqz p1, :cond_9

    .line 180
    new-instance v1, Ljava/io/IOException;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0, v1}, Lcom/bytedance/sdk/component/fi/kgy/kgy;->kgy(Lcom/bytedance/sdk/component/fi/ahm/rz;Ljava/io/IOException;)V

    :cond_9
    return-void
.end method

.method public kgy(Z)V
    .locals 0

    .line 76
    iput-boolean p1, p0, Lcom/bytedance/sdk/component/fi/ahm/ahm;->at:Z

    return-void
.end method
