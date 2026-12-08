.class public final Lcom/fyber/inneractive/sdk/config/g;
.super Lcom/fyber/inneractive/sdk/network/v0;
.source "SourceFile"


# direct methods
.method public constructor <init>(Lcom/fyber/inneractive/sdk/config/f0;Landroid/content/Context;)V
    .locals 1

    .line 1
    new-instance v0, Lcom/fyber/inneractive/sdk/config/f;

    invoke-direct {v0}, Lcom/fyber/inneractive/sdk/config/f;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Lcom/fyber/inneractive/sdk/network/v0;-><init>(Lcom/fyber/inneractive/sdk/network/f0;Landroid/content/Context;Lcom/fyber/inneractive/sdk/cache/a;)V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/lang/Exception;ZLjava/util/HashMap;)V
    .locals 5

    .line 1
    check-cast p1, Lcom/fyber/inneractive/sdk/config/m0;

    if-eqz p4, :cond_4

    .line 2
    sget-object v0, Lcom/fyber/inneractive/sdk/network/n;->DT_COUNTRY:Lcom/fyber/inneractive/sdk/network/n;

    .line 3
    invoke-virtual {v0}, Lcom/fyber/inneractive/sdk/network/n;->a()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p4, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 4
    sget-object v2, Lcom/fyber/inneractive/sdk/network/n;->DT_IS_GDPR:Lcom/fyber/inneractive/sdk/network/n;

    .line 5
    invoke-virtual {v2}, Lcom/fyber/inneractive/sdk/network/n;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 6
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 10
    :cond_0
    :try_start_0
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    if-nez v1, :cond_2

    .line 12
    :cond_1
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    :cond_2
    :goto_0
    const/4 v1, 0x0

    .line 13
    :goto_1
    sget-object v2, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->Q:Lcom/fyber/inneractive/sdk/config/IAConfigManager;

    .line 14
    iput-object v1, v2, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->f:Ljava/lang/Integer;

    .line 15
    iget-object v2, v2, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->C:Lcom/fyber/inneractive/sdk/config/m;

    if-nez v2, :cond_3

    const/4 v0, 0x0

    .line 16
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "DtLocationHeadersStore is null when persistDtLocationHeadersAndInvalidatePrivacyKeys called"

    invoke-static {v1, v0}, Lcom/fyber/inneractive/sdk/util/IAlog;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2

    .line 17
    :cond_3
    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "DtLocationHeadersStore: persisting location headers: country=%s, isGdpr=%s"

    invoke-static {v4, v3}, Lcom/fyber/inneractive/sdk/util/IAlog;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 18
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 19
    const-string v4, "IADtCountry"

    invoke-virtual {v3, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    const-string v0, "IADtIsGdpr"

    invoke-virtual {v3, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    iget-object v0, v2, Lcom/fyber/inneractive/sdk/config/m;->a:Lcom/fyber/inneractive/sdk/cache/b;

    .line 22
    iget-object v0, v0, Lcom/fyber/inneractive/sdk/cache/b;->a:Lcom/fyber/inneractive/sdk/cache/o;

    .line 23
    invoke-virtual {v0, v3}, Lcom/fyber/inneractive/sdk/cache/o;->a(Ljava/util/HashMap;)V

    .line 24
    sget-object v0, Lcom/fyber/inneractive/sdk/util/r;->b:Landroid/os/Handler;

    .line 25
    new-instance v1, Lcom/fyber/inneractive/sdk/config/l0;

    invoke-direct {v1}, Lcom/fyber/inneractive/sdk/config/l0;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 26
    :cond_4
    :goto_2
    invoke-super {p0, p1, p2, p3, p4}, Lcom/fyber/inneractive/sdk/network/t0;->a(Ljava/lang/Object;Ljava/lang/Exception;ZLjava/util/HashMap;)V

    return-void
.end method
