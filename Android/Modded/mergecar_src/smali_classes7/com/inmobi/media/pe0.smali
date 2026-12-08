.class public final Lcom/inmobi/media/pe0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public a:Lcom/inmobi/media/core/config/models/TelemetryConfig;

.field public final b:Lkotlin/jvm/functions/Function1;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/core/config/models/TelemetryConfig;)V
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/pe0;->a:Lcom/inmobi/media/core/config/models/TelemetryConfig;

    .line 7
    new-instance p1, Lcom/inmobi/media/pe0$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/inmobi/media/pe0$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/pe0;)V

    iput-object p1, p0, Lcom/inmobi/media/pe0;->b:Lkotlin/jvm/functions/Function1;

    .line 8
    sget-object v0, Lcom/inmobi/media/k80;->g:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/lt;

    const/16 v1, 0x96

    const/16 v2, 0x98

    .line 9
    filled-new-array {v1, v2}, [I

    move-result-object v1

    .line 10
    const-string v2, "TelemetryIncidentReporter"

    invoke-virtual {v0, v1, v2, p1}, Lcom/inmobi/media/lt;->a([ILjava/lang/String;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public static final a(Lcom/inmobi/media/pe0;Lcom/inmobi/media/b8;)Lkotlin/Unit;
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget v0, p1, Lcom/inmobi/media/b8;->a:I

    const-string v1, "data"

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_3

    .line 2
    :pswitch_0
    iget-object p1, p1, Lcom/inmobi/media/b8;->c:Ljava/util/Map;

    if-eqz p1, :cond_0

    .line 3
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v2

    :goto_0
    instance-of v0, p1, Lcom/inmobi/media/k5;

    if-eqz v0, :cond_1

    move-object v2, p1

    check-cast v2, Lcom/inmobi/media/k5;

    :cond_1
    invoke-virtual {p0, v2}, Lcom/inmobi/media/pe0;->a(Lcom/inmobi/media/k5;)V

    goto :goto_3

    .line 4
    :pswitch_1
    iget-object p1, p1, Lcom/inmobi/media/b8;->c:Ljava/util/Map;

    if-eqz p1, :cond_2

    .line 5
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_1

    :cond_2
    move-object p1, v2

    :goto_1
    instance-of v0, p1, Lcom/inmobi/media/im0;

    if-eqz v0, :cond_3

    move-object v2, p1

    check-cast v2, Lcom/inmobi/media/im0;

    :cond_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v2, :cond_6

    .line 6
    invoke-static {v2}, Lcom/inmobi/media/sg0;->a(Lcom/inmobi/media/dn;)Z

    move-result p1

    if-eqz p1, :cond_6

    sget-object p1, Lcom/inmobi/media/ud;->a:Lcom/inmobi/media/ud;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/inmobi/media/ud;->t()Z

    move-result p1

    if-nez p1, :cond_6

    .line 7
    const-string p1, "MainThreadBlockedEvent"

    invoke-virtual {p0, p1, v2}, Lcom/inmobi/media/pe0;->a(Ljava/lang/String;Lcom/inmobi/media/dn;)V

    goto :goto_3

    .line 8
    :pswitch_2
    iget-object p1, p1, Lcom/inmobi/media/b8;->c:Ljava/util/Map;

    if-eqz p1, :cond_4

    .line 9
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_2

    :cond_4
    move-object p1, v2

    :goto_2
    instance-of v0, p1, Lcom/inmobi/media/pc;

    if-eqz v0, :cond_5

    move-object v2, p1

    check-cast v2, Lcom/inmobi/media/pc;

    .line 10
    :cond_5
    const-string p1, "CrashEventOccurred"

    invoke-virtual {p0, p1, v2}, Lcom/inmobi/media/pe0;->a(Ljava/lang/String;Lcom/inmobi/media/dn;)V

    .line 11
    :cond_6
    :goto_3
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x96
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/k5;)V
    .locals 2

    .line 12
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    if-eqz p1, :cond_0

    .line 13
    iget v0, p1, Lcom/inmobi/media/k5;->g:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_0

    .line 14
    const-string v0, "ANREvent"

    invoke-virtual {p0, v0, p1}, Lcom/inmobi/media/pe0;->a(Ljava/lang/String;Lcom/inmobi/media/dn;)V

    :cond_0
    return-void
.end method

.method public final a(Ljava/lang/String;Lcom/inmobi/media/dn;)V
    .locals 7

    .line 15
    iget-object v0, p0, Lcom/inmobi/media/pe0;->a:Lcom/inmobi/media/core/config/models/TelemetryConfig;

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getPriorityEventsList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p2, :cond_0

    .line 16
    invoke-static {p2}, Lcom/inmobi/media/sg0;->a(Lcom/inmobi/media/dn;)Z

    move-result p2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 19
    new-instance p2, Ljava/util/LinkedHashMap;

    invoke-direct {p2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 20
    sget-object v0, Lcom/inmobi/media/ke0;->a:Lcom/inmobi/media/ke0;

    .line 21
    sget-object v1, Lcom/inmobi/media/nm;->d:Lkotlinx/coroutines/CoroutineScope;

    .line 22
    new-instance v4, Lcom/inmobi/media/ee0;

    const/4 v2, 0x0

    invoke-direct {v4, p1, p2, v0, v2}, Lcom/inmobi/media/ee0;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/inmobi/media/ke0;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method
