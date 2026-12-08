.class public final Lcom/inmobi/media/l70;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/f70;

.field public b:J

.field public c:J

.field public d:I

.field public e:I

.field public final f:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final g:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public h:J


# direct methods
.method public constructor <init>(Lcom/inmobi/media/f70;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 2
    sget-object v0, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v1, Lcom/inmobi/media/core/config/models/TelemetryConfig;

    invoke-virtual {v0, v1}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v0

    .line 3
    check-cast v0, Lcom/inmobi/media/core/config/models/TelemetryConfig;

    .line 4
    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 5
    iget-object p1, p1, Lcom/inmobi/media/f70;->k:Lcom/inmobi/media/k70;

    if-eqz p1, :cond_0

    .line 6
    iget p1, p1, Lcom/inmobi/media/k70;->a:I

    goto :goto_0

    .line 7
    :cond_0
    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getMaxTemplateEvents()I

    move-result p1

    .line 8
    :goto_0
    invoke-direct {v1, p1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v1, p0, Lcom/inmobi/media/l70;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 12
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/inmobi/media/l70;->g:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 169
    iget-object v0, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 170
    iget-object v0, v0, Lcom/inmobi/media/f70;->l:Ljava/lang/String;

    .line 171
    const-string v1, "default"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 174
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "RenderProcessUnResponsive"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 175
    :cond_1
    const-string p1, "CompanionRenderProcessUnResponsive"

    return-object p1

    .line 178
    :sswitch_1
    const-string v0, "RenderProcessResponsive"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    return-object v0

    .line 182
    :sswitch_2
    const-string v0, "WebViewLoadFinished"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    .line 183
    :cond_3
    const-string p1, "CompanionWebViewLoadFinished"

    return-object p1

    .line 186
    :sswitch_3
    const-string v0, "WebViewLoadCalled"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    .line 187
    :cond_4
    const-string p1, "CompanionWebViewLoadCalled"

    return-object p1

    .line 190
    :sswitch_4
    const-string v0, "FireAdReady"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_0

    .line 191
    :cond_5
    const-string p1, "CompanionFireAdReady"

    return-object p1

    .line 194
    :sswitch_5
    const-string v0, "FireAdFailed"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_0

    .line 195
    :cond_6
    const-string p1, "CompanionFireAdFailed"

    return-object p1

    .line 198
    :sswitch_6
    const-string v0, "PageStarted"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_0

    .line 199
    :cond_7
    const-string p1, "CompanionWebViewPageStarted"

    :goto_0
    return-object p1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x5331112e -> :sswitch_6
        -0x4d4414a -> :sswitch_5
        0x8c4fc0a -> :sswitch_4
        0xf8394dc -> :sswitch_3
        0x1f0d1211 -> :sswitch_2
        0x2208966d -> :sswitch_1
        0x3bb68ba6 -> :sswitch_0
    .end sparse-switch
.end method

.method public final a()Ljava/util/Map;
    .locals 14

    .line 112
    iget-object v0, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 113
    iget-object v0, v0, Lcom/inmobi/media/f70;->l:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 114
    const-string v0, ""

    :cond_0
    const-string v1, "trigger"

    invoke-static {v1, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    .line 115
    iget-object v1, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 116
    iget-object v1, v1, Lcom/inmobi/media/f70;->a:Lcom/inmobi/media/b2;

    .line 117
    iget-object v1, v1, Lcom/inmobi/media/b2;->f:Ljava/lang/String;

    .line 118
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "plType"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    .line 119
    iget-object v2, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 120
    iget-object v2, v2, Lcom/inmobi/media/f70;->a:Lcom/inmobi/media/b2;

    .line 121
    iget-wide v2, v2, Lcom/inmobi/media/b2;->a:J

    .line 122
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    const-string v3, "plId"

    invoke-static {v3, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    .line 123
    iget-object v3, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 124
    iget-object v3, v3, Lcom/inmobi/media/f70;->a:Lcom/inmobi/media/b2;

    .line 125
    iget-object v3, v3, Lcom/inmobi/media/b2;->e:Ljava/lang/String;

    .line 126
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "adType"

    invoke-static {v4, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    .line 127
    iget-object v4, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 128
    iget-object v4, v4, Lcom/inmobi/media/f70;->b:Ljava/lang/String;

    .line 129
    const-string v5, "markupType"

    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    .line 130
    invoke-static {}, Lcom/inmobi/media/ud;->g()Ljava/lang/String;

    move-result-object v5

    const-string v6, "networkType"

    invoke-static {v6, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    .line 131
    iget-object v6, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 132
    iget v6, v6, Lcom/inmobi/media/f70;->e:I

    .line 133
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    const-string v7, "retryCount"

    invoke-static {v7, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    .line 134
    iget-object v7, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 135
    iget-object v7, v7, Lcom/inmobi/media/f70;->f:Ljava/lang/String;

    .line 136
    const-string v8, "creativeType"

    invoke-static {v8, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    .line 137
    iget-object v8, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 138
    iget-object v8, v8, Lcom/inmobi/media/f70;->g:Ljava/lang/String;

    .line 139
    const-string v9, "creativeId"

    invoke-static {v9, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    .line 140
    iget-object v9, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 141
    iget v9, v9, Lcom/inmobi/media/f70;->i:I

    .line 142
    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    const-string v10, "adPosition"

    invoke-static {v10, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    .line 143
    iget-object v10, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 144
    iget-boolean v10, v10, Lcom/inmobi/media/f70;->h:Z

    .line 145
    invoke-static {v10}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v10

    const-string v11, "isRewarded"

    invoke-static {v11, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v10

    .line 146
    iget-object v11, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 147
    iget-object v11, v11, Lcom/inmobi/media/f70;->c:Ljava/lang/String;

    .line 148
    const-string v12, "impressionId"

    invoke-static {v12, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    const/16 v12, 0xc

    new-array v12, v12, [Lkotlin/Pair;

    const/4 v13, 0x0

    aput-object v0, v12, v13

    const/4 v0, 0x1

    aput-object v1, v12, v0

    const/4 v0, 0x2

    aput-object v2, v12, v0

    const/4 v0, 0x3

    aput-object v3, v12, v0

    const/4 v0, 0x4

    aput-object v4, v12, v0

    const/4 v0, 0x5

    aput-object v5, v12, v0

    const/4 v0, 0x6

    aput-object v6, v12, v0

    const/4 v0, 0x7

    aput-object v7, v12, v0

    const/16 v0, 0x8

    aput-object v8, v12, v0

    const/16 v0, 0x9

    aput-object v9, v12, v0

    const/16 v0, 0xa

    aput-object v10, v12, v0

    const/16 v0, 0xb

    aput-object v11, v12, v0

    .line 149
    invoke-static {v12}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    .line 163
    iget-object v1, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 164
    iget-object v1, v1, Lcom/inmobi/media/f70;->d:Ljava/lang/String;

    .line 165
    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_1

    .line 166
    iget-object v1, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 167
    iget-object v1, v1, Lcom/inmobi/media/f70;->d:Ljava/lang/String;

    .line 168
    const-string v2, "metadataBlob"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v0
.end method

.method public final a(I)V
    .locals 5

    .line 1
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v0, :cond_2

    .line 2
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v1, "im_telemetry_prefs"

    invoke-static {v0, v1}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    .line 3
    sget-object v1, Lcom/inmobi/media/l5;->b:Ljava/lang/String;

    if-nez v1, :cond_0

    .line 4
    const-string v1, "unknown"

    .line 5
    :cond_0
    iget-object v2, v0, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const/4 v3, 0x0

    const-string v4, "last_app_version"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 6
    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 7
    invoke-virtual {p0}, Lcom/inmobi/media/l70;->a()Ljava/util/Map;

    move-result-object v2

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    int-to-short p1, p1

    goto :goto_0

    :pswitch_1
    const/16 p1, 0x940

    goto :goto_0

    :pswitch_2
    const/16 p1, 0x93f

    goto :goto_0

    :pswitch_3
    const/16 p1, 0x93e

    goto :goto_0

    :pswitch_4
    const/16 p1, 0x93d

    .line 8
    :goto_0
    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    const-string v3, "errorCode"

    invoke-interface {v2, v3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    const-string p1, "VideoPlayerNotSupported"

    invoke-static {p1, v2}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    const/4 p1, 0x0

    .line 10
    invoke-virtual {v0, v4, v1, p1}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void

    .line 11
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "App version unchanged: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    :cond_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x2260
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public final a(IJLjava/lang/String;)V
    .locals 2

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 105
    invoke-virtual {p0}, Lcom/inmobi/media/l70;->a()Ljava/util/Map;

    move-result-object v0

    .line 106
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v1, "_"

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p4, "trigger"

    invoke-interface {v0, p4, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string p2, "latency"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    const-string p1, "PingSuccess"

    invoke-static {p1, v0}, Lcom/inmobi/media/j10;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public final a(ILjava/lang/String;S)V
    .locals 2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 101
    invoke-virtual {p0}, Lcom/inmobi/media/l70;->a()Ljava/util/Map;

    move-result-object v0

    .line 102
    invoke-static {p3}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p3

    const-string v1, "errorCode"

    invoke-interface {v0, v1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "_"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "trigger"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    const-string p1, "PingFailed"

    invoke-static {p1, v0}, Lcom/inmobi/media/j10;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public final a(JLjava/lang/Short;)V
    .locals 3

    .line 93
    invoke-virtual {p0}, Lcom/inmobi/media/l70;->a()Ljava/util/Map;

    move-result-object v0

    .line 94
    sget-object v1, Lcom/inmobi/media/sg0;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 95
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sub-long/2addr v1, p1

    .line 96
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string p2, "latency"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p3, :cond_0

    .line 97
    invoke-virtual {p3}, Ljava/lang/Number;->shortValue()S

    move-result p1

    .line 98
    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    const-string p2, "errorCode"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    :cond_0
    const-string p1, "HtmlUrlPrefetchCompleted"

    invoke-static {p1, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    .line 12
    iget-object v0, p0, Lcom/inmobi/media/l70;->g:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 16
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/l70;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v0

    const/4 v1, 0x1

    if-gtz v0, :cond_1

    .line 17
    iget-object p1, p0, Lcom/inmobi/media/l70;->g:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 18
    invoke-virtual {p0}, Lcom/inmobi/media/l70;->a()Ljava/util/Map;

    move-result-object p1

    .line 19
    iget-wide v0, p0, Lcom/inmobi/media/l70;->c:J

    sget-object p2, Lcom/inmobi/media/sg0;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 20
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v2, v0

    .line 21
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string v0, "latency"

    invoke-interface {p1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    const-string p2, "TemplateEventDropped"

    invoke-static {p2, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void

    :cond_1
    const/4 v2, 0x0

    if-eqz p2, :cond_2

    .line 23
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 24
    invoke-virtual {v0}, Lorg/json/JSONObject;->length()I

    move-result v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v0, :cond_2

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p2, v0

    .line 25
    sget-object v0, Lcom/inmobi/media/ge0;->c:Ljava/lang/String;

    .line 26
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Error parsing JSON: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    move-object p2, v2

    .line 32
    :cond_2
    iget-object v0, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 33
    iget-object v0, v0, Lcom/inmobi/media/f70;->l:Ljava/lang/String;

    if-nez v0, :cond_3

    .line 34
    const-string v0, ""

    :cond_3
    const-string v3, "trigger"

    invoke-static {v3, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    .line 35
    iget-object v3, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 36
    iget-object v3, v3, Lcom/inmobi/media/f70;->a:Lcom/inmobi/media/b2;

    .line 37
    iget-object v3, v3, Lcom/inmobi/media/b2;->f:Ljava/lang/String;

    .line 38
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "plType"

    invoke-static {v4, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    .line 39
    iget-object v4, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 40
    iget-object v4, v4, Lcom/inmobi/media/f70;->c:Ljava/lang/String;

    .line 41
    const-string v5, "impressionId"

    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    .line 42
    iget-object v5, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 43
    iget-object v5, v5, Lcom/inmobi/media/f70;->b:Ljava/lang/String;

    .line 44
    const-string v6, "markupType"

    invoke-static {v6, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    .line 45
    invoke-static {}, Lcom/inmobi/media/ud;->g()Ljava/lang/String;

    move-result-object v6

    const-string v7, "networkType"

    invoke-static {v7, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    const/4 v7, 0x5

    new-array v7, v7, [Lkotlin/Pair;

    const/4 v8, 0x0

    aput-object v0, v7, v8

    aput-object v3, v7, v1

    const/4 v0, 0x2

    aput-object v4, v7, v0

    const/4 v0, 0x3

    aput-object v5, v7, v0

    const/4 v0, 0x4

    aput-object v6, v7, v0

    .line 46
    invoke-static {v7}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    if-eqz p2, :cond_4

    .line 55
    const-string v1, "payload"

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    :cond_4
    iget-object p2, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 59
    iget-object p2, p2, Lcom/inmobi/media/f70;->d:Ljava/lang/String;

    .line 60
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_5

    .line 61
    iget-object p2, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 62
    iget-object p2, p2, Lcom/inmobi/media/f70;->d:Ljava/lang/String;

    .line 63
    const-string v1, "metadataBlob"

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    :cond_5
    sget-object p2, Lcom/inmobi/media/ke0;->b:Lcom/inmobi/media/ke0;

    .line 70
    sget-object v1, Lcom/inmobi/media/ge0;->a:Lcom/inmobi/media/ge0;

    .line 71
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 72
    sget-object v3, Lcom/inmobi/media/nm;->d:Lkotlinx/coroutines/CoroutineScope;

    .line 73
    new-instance v6, Lcom/inmobi/media/ee0;

    invoke-direct {v6, p1, v0, p2, v2}, Lcom/inmobi/media/ee0;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/inmobi/media/ke0;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final a(S)V
    .locals 2

    .line 109
    invoke-virtual {p0}, Lcom/inmobi/media/l70;->a()Ljava/util/Map;

    move-result-object v0

    .line 110
    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    const-string v1, "errorCode"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    const-string p1, "RewardFailed"

    invoke-static {p1, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public final a(ZS)V
    .locals 7

    .line 74
    const-string v0, "WebViewRenderProcessGoneEvent"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/l70;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 76
    iget-object v1, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 77
    iget-object v1, v1, Lcom/inmobi/media/f70;->l:Ljava/lang/String;

    if-nez v1, :cond_0

    .line 78
    const-string v1, ""

    :cond_0
    const-string v2, "trigger"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    .line 79
    iget-wide v2, p0, Lcom/inmobi/media/l70;->c:J

    sget-object v4, Lcom/inmobi/media/sg0;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 80
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sub-long/2addr v4, v2

    .line 81
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "latency"

    invoke-static {v3, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    .line 82
    iget-object v3, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 83
    iget-object v3, v3, Lcom/inmobi/media/f70;->a:Lcom/inmobi/media/b2;

    .line 84
    iget-object v3, v3, Lcom/inmobi/media/b2;->e:Ljava/lang/String;

    .line 85
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "render_view_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "source"

    invoke-static {v4, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    .line 86
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v4, "isCrashed"

    invoke-static {v4, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    .line 87
    iget-object v4, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 88
    iget-object v4, v4, Lcom/inmobi/media/f70;->g:Ljava/lang/String;

    .line 89
    const-string v5, "creativeId"

    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    .line 90
    invoke-static {p2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p2

    const-string v5, "errorCode"

    invoke-static {v5, p2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p2

    const/4 v5, 0x6

    new-array v5, v5, [Lkotlin/Pair;

    const/4 v6, 0x0

    aput-object v1, v5, v6

    const/4 v1, 0x1

    aput-object v2, v5, v1

    const/4 v1, 0x2

    aput-object v3, v5, v1

    const/4 v1, 0x3

    aput-object p1, v5, v1

    const/4 p1, 0x4

    aput-object v4, v5, p1

    const/4 p1, 0x5

    aput-object p2, v5, p1

    .line 91
    invoke-static {v5}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object p1

    .line 92
    invoke-static {v0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public final b()V
    .locals 8

    .line 1
    const-string v0, "WebViewLoadCalled"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/l70;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/inmobi/media/l70;->c:J

    .line 3
    invoke-virtual {p0}, Lcom/inmobi/media/l70;->a()Ljava/util/Map;

    move-result-object v1

    .line 4
    const-string v2, "CompanionWebViewLoadCalled"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "latency"

    if-eqz v2, :cond_0

    .line 6
    iget-wide v4, p0, Lcom/inmobi/media/l70;->b:J

    sget-object v2, Lcom/inmobi/media/sg0;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    sub-long/2addr v6, v4

    .line 8
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 10
    :cond_0
    iget-object v2, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 11
    iget-object v2, v2, Lcom/inmobi/media/f70;->j:Lcom/inmobi/media/w3;

    if-eqz v2, :cond_1

    .line 12
    iget-object v2, v2, Lcom/inmobi/media/w3;->a:Lcom/inmobi/media/x3;

    .line 13
    iget-wide v4, v2, Lcom/inmobi/media/x3;->c:J

    .line 14
    sget-object v2, Lcom/inmobi/media/sg0;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    sub-long/2addr v6, v4

    .line 16
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    :cond_1
    :goto_0
    iget-object v2, p0, Lcom/inmobi/media/l70;->a:Lcom/inmobi/media/f70;

    .line 20
    iget-object v2, v2, Lcom/inmobi/media/f70;->g:Ljava/lang/String;

    .line 21
    const-string v3, "creativeId"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    invoke-static {v0, v1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public final b(Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    invoke-virtual {p0}, Lcom/inmobi/media/l70;->a()Ljava/util/Map;

    move-result-object v0

    .line 24
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "_0"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "trigger"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    const-string p1, "PingStarted"

    invoke-static {p1, v0}, Lcom/inmobi/media/j10;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method
