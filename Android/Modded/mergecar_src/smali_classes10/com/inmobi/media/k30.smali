.class public final Lcom/inmobi/media/k30;
.super Lcom/inmobi/media/db0;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# direct methods
.method public constructor <init>()V
    .locals 1

    sget-object v0, Lcom/inmobi/media/lb0;->a:Lcom/inmobi/media/lb0;

    .line 1
    const-string v0, "pps"

    invoke-direct {p0, v0}, Lcom/inmobi/media/db0;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final c(Landroid/content/Context;)Lcom/inmobi/media/cb0;
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    sget-object p1, Lcom/inmobi/media/d30;->a:Lcom/inmobi/media/d30;

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 2
    invoke-virtual {p1, v0, v0, v1, v0}, Lcom/inmobi/media/d30;->a(ZZZZ)Lorg/json/JSONObject;

    move-result-object p1

    .line 3
    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result v0

    .line 4
    iget-object v1, p0, Lcom/inmobi/media/db0;->a:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 5
    new-instance p1, Lcom/inmobi/media/bb0;

    invoke-direct {p1, v1}, Lcom/inmobi/media/bb0;-><init>(Ljava/lang/String;)V

    return-object p1

    .line 9
    :cond_0
    new-instance v0, Lcom/inmobi/media/za0;

    .line 11
    new-instance v2, Lcom/inmobi/media/xa0;

    invoke-direct {v2, p1}, Lcom/inmobi/media/xa0;-><init>(Lorg/json/JSONObject;)V

    .line 12
    invoke-direct {v0, v1, v2}, Lcom/inmobi/media/za0;-><init>(Ljava/lang/String;Lcom/inmobi/media/ya0;)V

    return-object v0
.end method
