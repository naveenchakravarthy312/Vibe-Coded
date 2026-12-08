.class public abstract Lcom/inmobi/media/mr;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# direct methods
.method public static final a(Ljava/lang/String;)Lcom/inmobi/media/lr;
    .locals 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    const-string v0, "DEBUG"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lcom/inmobi/media/lr;->b:Lcom/inmobi/media/lr;

    return-object p0

    .line 2
    :cond_0
    const-string v0, "ERROR"

    invoke-static {p0, v0, v1}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object p0, Lcom/inmobi/media/lr;->c:Lcom/inmobi/media/lr;

    return-object p0

    .line 3
    :cond_1
    const-string v0, "INFO"

    invoke-static {p0, v0, v1}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object p0, Lcom/inmobi/media/lr;->a:Lcom/inmobi/media/lr;

    return-object p0

    .line 4
    :cond_2
    const-string v0, "STATE"

    invoke-static {p0, v0, v1}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_3

    sget-object p0, Lcom/inmobi/media/lr;->d:Lcom/inmobi/media/lr;

    return-object p0

    .line 5
    :cond_3
    sget-object p0, Lcom/inmobi/media/lr;->c:Lcom/inmobi/media/lr;

    return-object p0
.end method
