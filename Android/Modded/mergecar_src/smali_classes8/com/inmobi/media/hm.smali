.class public final Lcom/inmobi/media/hm;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/tb;


# direct methods
.method public constructor <init>([Lokhttp3/Interceptor;[Lokhttp3/Interceptor;Lokhttp3/Dispatcher;Lcom/inmobi/media/ze0;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    new-instance v0, Lcom/inmobi/media/tb;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/inmobi/media/tb;-><init>([Lokhttp3/Interceptor;[Lokhttp3/Interceptor;Lokhttp3/Dispatcher;Lcom/inmobi/media/ze0;)V

    iput-object v0, p0, Lcom/inmobi/media/hm;->a:Lcom/inmobi/media/tb;

    return-void
.end method
