.class public final Lcom/inmobi/media/kf0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/gn;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/gn;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/kf0;->a:Lcom/inmobi/media/gn;

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/HashMap;
    .locals 3

    .line 1
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 5
    :try_start_0
    iget-object v1, p0, Lcom/inmobi/media/kf0;->a:Lcom/inmobi/media/gn;

    invoke-virtual {v1}, Lcom/inmobi/media/gn;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 6
    sget-object v1, Lcom/inmobi/media/jf0;->a:Lcom/inmobi/media/c4;

    if-eqz v1, :cond_0

    .line 7
    iget-object v1, v1, Lcom/inmobi/media/c4;->a:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 8
    const-string v2, "GPID"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-object v0
.end method
