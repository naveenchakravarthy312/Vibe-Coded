.class public abstract Lcom/inmobi/media/p80;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# direct methods
.method public static a(Lcom/inmobi/media/qn;B)B
    .locals 5

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-byte v0, p0, Lcom/inmobi/media/qn;->c:B

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    return v0

    :cond_1
    const/4 v3, 0x3

    if-eq p1, v2, :cond_3

    if-ne p1, v3, :cond_2

    goto :goto_0

    :cond_2
    return v1

    .line 2
    :cond_3
    :goto_0
    sget-object v4, Lcom/inmobi/media/n80;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    if-ne p1, v2, :cond_4

    move v1, v0

    goto :goto_1

    :cond_4
    if-ne p1, v3, :cond_5

    move v1, v2

    :cond_5
    :goto_1
    sput-byte v1, Lcom/inmobi/media/n80;->f:B

    .line 3
    iget-object p0, p0, Lcom/inmobi/media/qn;->e:Lcom/inmobi/sdk/SdkInitializationListener;

    if-eqz p0, :cond_6

    .line 4
    sget-object p1, Lcom/inmobi/media/n80;->e:Ljava/util/ArrayList;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 8
    :cond_6
    sget-byte p0, Lcom/inmobi/media/n80;->f:B

    if-ne p0, v0, :cond_7

    .line 9
    const-string p0, "PROVIDER"

    goto :goto_2

    :cond_7
    if-ne p0, v2, :cond_8

    .line 10
    const-string p0, "PUBLISHER"

    goto :goto_2

    .line 11
    :cond_8
    const-string p0, "NONE"

    .line 12
    :goto_2
    sget-object p1, Lcom/inmobi/media/n80;->e:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Publisher SDK init joined active SDK init; activeSource="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " pendingListeners="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    return v2
.end method
