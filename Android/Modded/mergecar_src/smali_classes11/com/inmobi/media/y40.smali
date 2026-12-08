.class public abstract Lcom/inmobi/media/y40;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# direct methods
.method public static final a(Lcom/inmobi/media/x40;)V
    .locals 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    instance-of v0, p0, Lcom/inmobi/media/r40;

    if-eqz v0, :cond_0

    .line 2
    const-string v0, "BillingClientNotAvailable"

    goto :goto_0

    .line 4
    :cond_0
    instance-of v0, p0, Lcom/inmobi/media/w40;

    if-eqz v0, :cond_1

    .line 5
    const-string v0, "BillingClientNotCompatible"

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 6
    new-instance v1, Lcom/inmobi/media/y40$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/inmobi/media/y40$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/x40;)V

    .line 7
    sget-object p0, Lcom/inmobi/media/l5;->d:Ljava/lang/String;

    .line 8
    invoke-static {v0, p0, v1}, Lcom/inmobi/media/tz;->a(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    return-void

    .line 9
    :cond_2
    invoke-static {p0}, Lcom/inmobi/media/y40;->c(Lcom/inmobi/media/x40;)V

    return-void
.end method

.method public static final b(Lcom/inmobi/media/x40;)Lkotlin/Unit;
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/inmobi/media/y40;->c(Lcom/inmobi/media/x40;)V

    .line 2
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final c(Lcom/inmobi/media/x40;)V
    .locals 4

    .line 1
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 2
    invoke-virtual {p0}, Lcom/inmobi/media/x40;->a()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 3
    const-string v2, "billingClientVersion"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    :cond_0
    instance-of v1, p0, Lcom/inmobi/media/s40;

    const-string v2, "trigger"

    if-eqz v1, :cond_1

    .line 7
    check-cast p0, Lcom/inmobi/media/s40;

    .line 8
    iget-object p0, p0, Lcom/inmobi/media/s40;->a:Ljava/lang/String;

    .line 9
    invoke-interface {v0, v2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    const-string p0, "BillingClientConnectionError"

    invoke-static {p0, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void

    .line 13
    :cond_1
    instance-of v1, p0, Lcom/inmobi/media/t40;

    const-string v3, "errorCode"

    if-eqz v1, :cond_2

    .line 14
    check-cast p0, Lcom/inmobi/media/t40;

    .line 15
    iget-short p0, p0, Lcom/inmobi/media/t40;->a:S

    .line 16
    invoke-static {p0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p0

    invoke-interface {v0, v3, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    const-string p0, "IAPFetchFailed"

    invoke-static {p0, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void

    .line 20
    :cond_2
    instance-of v1, p0, Lcom/inmobi/media/w40;

    if-eqz v1, :cond_4

    .line 21
    check-cast p0, Lcom/inmobi/media/w40;

    .line 22
    iget-object p0, p0, Lcom/inmobi/media/w40;->a:Ljava/lang/String;

    if-eqz p0, :cond_3

    .line 23
    invoke-interface {v0, v2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    :cond_3
    const-string p0, "BillingClientNotCompatible"

    invoke-static {p0, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void

    .line 27
    :cond_4
    instance-of v1, p0, Lcom/inmobi/media/r40;

    if-eqz v1, :cond_5

    const/16 p0, 0x8b6

    .line 29
    invoke-static {p0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p0

    invoke-interface {v0, v3, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    const-string p0, "BillingClientNotAvailable"

    invoke-static {p0, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void

    .line 33
    :cond_5
    instance-of v1, p0, Lcom/inmobi/media/u40;

    if-eqz v1, :cond_6

    .line 34
    const-string p0, "IAPFetchSuccess"

    invoke-static {p0, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void

    .line 37
    :cond_6
    instance-of v1, p0, Lcom/inmobi/media/v40;

    if-eqz v1, :cond_7

    .line 38
    check-cast p0, Lcom/inmobi/media/v40;

    .line 39
    iget-short p0, p0, Lcom/inmobi/media/v40;->a:S

    .line 40
    invoke-static {p0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p0

    invoke-interface {v0, v3, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    const-string p0, "IAPMisconfigured"

    invoke-static {p0, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void

    .line 42
    :cond_7
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0
.end method
