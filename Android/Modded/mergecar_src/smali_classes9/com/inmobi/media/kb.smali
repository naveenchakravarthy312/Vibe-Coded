.class public final Lcom/inmobi/media/kb;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/z6;Lcom/inmobi/media/ib;)Lcom/inmobi/media/tg0;
    .locals 3

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-virtual {p1}, Lcom/inmobi/media/z6;->b()I

    move-result v0

    .line 2
    iget-object p2, p2, Lcom/inmobi/media/ib;->b:Lcom/inmobi/media/core/config/models/Config;

    const/16 v1, 0xc8

    if-eq v0, v1, :cond_1

    const/16 p1, 0x130

    if-eq v0, p1, :cond_0

    .line 3
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Config fetch failed with status code "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    add-int/lit16 v0, v0, 0x3e8

    goto :goto_1

    .line 4
    :cond_0
    invoke-virtual {p2}, Lcom/inmobi/media/core/config/models/Config;->getType()Ljava/lang/String;

    move-result-object p1

    .line 5
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Config not modified "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    goto :goto_1

    .line 6
    :cond_1
    :try_start_0
    invoke-virtual {p1}, Lcom/inmobi/media/z6;->a()Lcom/inmobi/media/core/config/models/Config;

    move-result-object p1

    if-nez p1, :cond_2

    const/4 v1, 0x3

    .line 7
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    .line 10
    :cond_2
    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/Config;->isValid()Z

    move-result v1

    if-nez v1, :cond_3

    const/4 v1, 0x4

    .line 12
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_5

    if-eqz p1, :cond_4

    move-object p2, p1

    goto :goto_1

    .line 13
    :cond_4
    const-string p1, "Config object is null"

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 16
    :cond_5
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const/4 v0, 0x2

    .line 34
    :goto_1
    new-instance p1, Lcom/inmobi/media/tg0;

    invoke-direct {p1, v0, p2}, Lcom/inmobi/media/tg0;-><init>(ILcom/inmobi/media/core/config/models/Config;)V

    return-object p1
.end method
