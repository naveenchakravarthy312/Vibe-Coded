.class public abstract Lcom/inmobi/media/ua;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final a:Lcom/inmobi/media/eb;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Lcom/inmobi/media/eb;

    .line 2
    new-instance v1, Lcom/inmobi/media/gb;

    invoke-direct {v1}, Lcom/inmobi/media/gb;-><init>()V

    .line 3
    new-instance v2, Lcom/inmobi/media/fb;

    .line 4
    sget-object v3, Lcom/inmobi/media/nm;->d:Lkotlinx/coroutines/CoroutineScope;

    .line 5
    invoke-direct {v2, v3}, Lcom/inmobi/media/fb;-><init>(Lkotlinx/coroutines/CoroutineScope;)V

    .line 6
    invoke-direct {v0, v1, v2}, Lcom/inmobi/media/eb;-><init>(Lcom/inmobi/media/gb;Lcom/inmobi/media/fb;)V

    sput-object v0, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    return-void
.end method

.method public static a(Ljava/lang/String;Lcom/inmobi/media/ob;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    sget-object v0, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/eb;->a:Lcom/inmobi/media/gb;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/gb;->c:Ljava/util/LinkedHashMap;

    .line 4
    invoke-virtual {v0, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    .line 5
    new-instance v1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    .line 50
    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    :cond_0
    check-cast v1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 52
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    return-void
.end method
