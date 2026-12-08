.class public abstract Lcom/inmobi/media/mc0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# direct methods
.method public static a(Ljava/util/List;)Lorg/json/JSONObject;
    .locals 5

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 18
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inmobi/media/cb0;

    .line 19
    instance-of v2, v1, Lcom/inmobi/media/za0;

    if-eqz v2, :cond_0

    .line 21
    :try_start_0
    move-object v2, v1

    check-cast v2, Lcom/inmobi/media/za0;

    .line 22
    iget-object v2, v2, Lcom/inmobi/media/za0;->b:Lcom/inmobi/media/ya0;

    .line 23
    instance-of v3, v2, Lcom/inmobi/media/xa0;

    if-eqz v3, :cond_1

    move-object v3, v1

    check-cast v3, Lcom/inmobi/media/za0;

    .line 24
    iget-object v3, v3, Lcom/inmobi/media/za0;->a:Ljava/lang/String;

    .line 25
    check-cast v2, Lcom/inmobi/media/xa0;

    .line 26
    iget-object v2, v2, Lcom/inmobi/media/xa0;->a:Lorg/json/JSONObject;

    .line 27
    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    .line 28
    :cond_1
    instance-of v3, v2, Lcom/inmobi/media/wa0;

    if-eqz v3, :cond_2

    move-object v3, v1

    check-cast v3, Lcom/inmobi/media/za0;

    .line 29
    iget-object v3, v3, Lcom/inmobi/media/za0;->a:Ljava/lang/String;

    .line 30
    check-cast v2, Lcom/inmobi/media/wa0;

    .line 31
    iget-object v2, v2, Lcom/inmobi/media/wa0;->a:Lorg/json/JSONArray;

    .line 32
    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    .line 33
    :cond_2
    new-instance v2, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v2}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v2

    .line 38
    check-cast v1, Lcom/inmobi/media/za0;

    .line 39
    iget-object v1, v1, Lcom/inmobi/media/za0;->a:Ljava/lang/String;

    .line 40
    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failed to merge payload for \'"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\': "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    goto :goto_0

    :cond_3
    return-object v0
.end method
