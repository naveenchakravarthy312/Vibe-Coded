.class public final Lcom/inmobi/media/l8;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final synthetic a:Lcom/inmobi/media/m8;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/m8;)V
    .locals 0

    iput-object p1, p0, Lcom/inmobi/media/l8;->a:Lcom/inmobi/media/m8;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .locals 6

    const-string v0, "event"

    const-string v1, "IN_NATIVE_BROWSER"

    const-string v2, "browser"

    if-eqz p1, :cond_0

    .line 1
    iget-object v3, p0, Lcom/inmobi/media/l8;->a:Lcom/inmobi/media/m8;

    .line 2
    iget-object v3, v3, Lcom/inmobi/media/m8;->k:Ljava/lang/ref/WeakReference;

    .line 3
    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/inmobi/media/m60;

    if-eqz v3, :cond_0

    sget-object v4, Lcom/inmobi/media/b70;->i1:Lcom/inmobi/media/h60;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 5
    invoke-virtual {v4, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 6
    const-string v5, "onInteraction"

    invoke-virtual {v4, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 7
    invoke-virtual {v3, v4}, Lcom/inmobi/media/m60;->a(Lorg/json/JSONObject;)V

    .line 9
    :cond_0
    iget-object v3, p0, Lcom/inmobi/media/l8;->a:Lcom/inmobi/media/m8;

    .line 10
    iget-object v3, v3, Lcom/inmobi/media/m8;->k:Ljava/lang/ref/WeakReference;

    .line 11
    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/inmobi/media/m60;

    if-eqz v3, :cond_1

    sget-object v4, Lcom/inmobi/media/b70;->i1:Lcom/inmobi/media/h60;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 13
    invoke-virtual {v4, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 14
    const-string v1, "onClose"

    invoke-virtual {v4, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 15
    invoke-virtual {v3, v4}, Lcom/inmobi/media/m60;->a(Lorg/json/JSONObject;)V

    .line 16
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Session ended: didUserInteract="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    return-void
.end method
