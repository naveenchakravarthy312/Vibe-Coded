.class public final Lcom/inmobi/media/j8;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final synthetic a:Lcom/inmobi/media/m8;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/m8;)V
    .locals 0

    iput-object p1, p0, Lcom/inmobi/media/j8;->a:Lcom/inmobi/media/m8;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/j8;->a:Lcom/inmobi/media/m8;

    .line 2
    iget-boolean v1, v0, Lcom/inmobi/media/m8;->j:Z

    if-nez v1, :cond_0

    const/4 v1, 0x1

    .line 3
    iput-boolean v1, v0, Lcom/inmobi/media/m8;->j:Z

    .line 4
    iget-object v0, v0, Lcom/inmobi/media/m8;->k:Ljava/lang/ref/WeakReference;

    .line 5
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/m60;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->i1:Lcom/inmobi/media/h60;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 7
    const-string v2, "browser"

    const-string v3, "IN_NATIVE_BROWSER"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 8
    const-string v2, "event"

    const-string v3, "onScroll"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 9
    invoke-virtual {v0, v1}, Lcom/inmobi/media/m60;->a(Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method
