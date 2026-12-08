.class public abstract Lcom/inmobi/media/oo;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final synthetic a:I


# direct methods
.method public static a(Ljava/lang/String;Ljava/lang/String;)Lcom/inmobi/media/so;
    .locals 9

    const-string v0, "IPv6ResolutionFailure"

    const-string v1, "errorCode"

    const-string v2, "trigger"

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 1
    :try_start_0
    new-instance v6, Ljava/net/DatagramSocket;

    invoke-direct {v6}, Ljava/net/DatagramSocket;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 2
    :try_start_1
    invoke-static {p0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object p0

    const/16 v7, 0x22b8

    invoke-virtual {v6, p0, v7}, Ljava/net/DatagramSocket;->connect(Ljava/net/InetAddress;I)V

    .line 3
    invoke-virtual {v6}, Ljava/net/DatagramSocket;->getLocalAddress()Ljava/net/InetAddress;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v7, 0x0

    .line 4
    :try_start_2
    invoke-static {v6, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 15
    instance-of v6, p0, Ljava/net/Inet6Address;

    if-eqz v6, :cond_1

    move-object v7, p0

    check-cast v7, Ljava/net/Inet6Address;

    invoke-static {v7}, Lcom/inmobi/media/po;->a(Ljava/net/Inet6Address;)Z

    move-result v7

    if-nez v7, :cond_0

    goto :goto_0

    .line 27
    :cond_0
    invoke-static {v2, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    new-array v7, v4, [Lkotlin/Pair;

    aput-object v6, v7, v5

    invoke-static {v7}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object v6

    .line 28
    const-string v7, "IPv6ResolveSuccess"

    invoke-static {v7, v6}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 34
    :try_start_3
    check-cast p0, Ljava/net/Inet6Address;

    invoke-static {p0}, Lcom/inmobi/media/dk;->a(Ljava/net/Inet6Address;)Ljava/lang/String;

    move-result-object p0

    .line 36
    const-string v6, "IPv6EncodeSuccess"

    .line 37
    invoke-static {v2, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    new-array v8, v4, [Lkotlin/Pair;

    aput-object v7, v8, v5

    invoke-static {v8}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object v7

    .line 38
    invoke-static {v6, v7}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 42
    new-instance v6, Lcom/inmobi/media/ro;

    invoke-direct {v6, p0}, Lcom/inmobi/media/ro;-><init>(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    return-object v6

    :catch_0
    const/16 p0, 0xa2b

    .line 43
    invoke-static {p0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v6

    invoke-static {v1, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-static {v2, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    new-array v2, v3, [Lkotlin/Pair;

    aput-object v1, v2, v5

    aput-object p1, v2, v4

    invoke-static {v2}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object p1

    .line 44
    invoke-static {v0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 48
    new-instance p1, Lcom/inmobi/media/qo;

    invoke-direct {p1, p0}, Lcom/inmobi/media/qo;-><init>(S)V

    return-object p1

    :cond_1
    :goto_0
    if-eqz v6, :cond_2

    .line 49
    const-string p0, "non-global-ipv6"

    goto :goto_1

    .line 51
    :cond_2
    const-string p0, "not-ipv6"

    .line 53
    :goto_1
    const-string v6, "No global IPv6 address available: "

    invoke-virtual {v6, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    const/16 p0, 0xa2a

    .line 54
    invoke-static {p0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v6

    invoke-static {v1, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-static {v2, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    new-array v2, v3, [Lkotlin/Pair;

    aput-object v1, v2, v5

    aput-object p1, v2, v4

    invoke-static {v2}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object p1

    .line 55
    invoke-static {v0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 59
    new-instance p1, Lcom/inmobi/media/qo;

    invoke-direct {p1, p0}, Lcom/inmobi/media/qo;-><init>(S)V

    return-object p1

    :catchall_0
    move-exception p0

    .line 60
    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v7

    :try_start_5
    invoke-static {v6, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v7
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    :catch_1
    const/16 p0, 0xa29

    .line 61
    invoke-static {p0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v6

    invoke-static {v1, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-static {v2, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    new-array v2, v3, [Lkotlin/Pair;

    aput-object v1, v2, v5

    aput-object p1, v2, v4

    invoke-static {v2}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object p1

    .line 62
    invoke-static {v0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 66
    new-instance p1, Lcom/inmobi/media/qo;

    invoke-direct {p1, p0}, Lcom/inmobi/media/qo;-><init>(S)V

    return-object p1
.end method
