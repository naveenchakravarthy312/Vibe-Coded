.class public final Lcom/google/android/play/deku/j$/util/concurrent/e;
.super Lcom/google/android/play/deku/j$/util/concurrent/b;
.source "r8-map-id-bb91944b082bf4b7fbd41b6e2b3f121d681bdc5ad0cdf9802a2430155b14e3ec"

# interfaces
.implements Ljava/util/Set;
.implements Lcom/google/android/play/deku/j$/util/b;


# static fields
.field private static final serialVersionUID:J = 0x1f364c905893293dL


# virtual methods
.method public final add(Ljava/lang/Object;)Z
    .locals 2

    .line 1
    check-cast p1, Ljava/util/Map$Entry;

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    iget-object p0, p0, Lcom/google/android/play/deku/j$/util/concurrent/b;->a:Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;

    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    invoke-virtual {p0, v0, p1, v1}, Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;->e(Ljava/lang/Object;Ljava/lang/Object;Z)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    if-nez p0, :cond_0

    .line 19
    .line 20
    const/4 p0, 0x1

    .line 21
    return p0

    .line 22
    :cond_0
    return v1
.end method

.method public final addAll(Ljava/util/Collection;)Z
    .locals 5

    .line 1
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    const/4 v0, 0x0

    .line 6
    move v1, v0

    .line 7
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    if-eqz v2, :cond_1

    .line 12
    .line 13
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    check-cast v2, Ljava/util/Map$Entry;

    .line 18
    .line 19
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v3

    .line 23
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    iget-object v4, p0, Lcom/google/android/play/deku/j$/util/concurrent/b;->a:Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;

    .line 28
    .line 29
    invoke-virtual {v4, v3, v2, v0}, Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;->e(Ljava/lang/Object;Ljava/lang/Object;Z)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v2

    .line 33
    if-nez v2, :cond_0

    .line 34
    .line 35
    const/4 v1, 0x1

    .line 36
    goto :goto_0

    .line 37
    :cond_1
    return v1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 1

    .line 1
    instance-of v0, p1, Ljava/util/Set;

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    check-cast p1, Ljava/util/Set;

    .line 6
    .line 7
    if-eq p1, p0, :cond_0

    .line 8
    .line 9
    invoke-virtual {p0, p1}, Lcom/google/android/play/deku/j$/util/concurrent/b;->containsAll(Ljava/util/Collection;)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_1

    .line 14
    .line 15
    invoke-interface {p1, p0}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    if-eqz p0, :cond_1

    .line 20
    .line 21
    :cond_0
    const/4 p0, 0x1

    .line 22
    return p0

    .line 23
    :cond_1
    const/4 p0, 0x0

    .line 24
    return p0
.end method

.method public final forEach(Lcom/google/android/play/deku/java/util/function/Consumer;)V
    .locals 5

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/google/android/play/deku/j$/util/concurrent/b;->a:Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;

    .line 5
    .line 6
    iget-object v0, v0, Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;->a:[Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 7
    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    new-instance v1, Lcom/google/android/play/deku/j$/util/concurrent/n;

    .line 11
    .line 12
    array-length v2, v0

    .line 13
    array-length v3, v0

    .line 14
    invoke-direct {v1, v0, v2, v3}, Lcom/google/android/play/deku/j$/util/concurrent/n;-><init>([Lcom/google/android/play/deku/j$/util/concurrent/j;II)V

    .line 15
    .line 16
    .line 17
    :goto_0
    invoke-virtual {v1}, Lcom/google/android/play/deku/j$/util/concurrent/n;->a()Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    if-eqz v0, :cond_0

    .line 22
    .line 23
    new-instance v2, Lcom/google/android/play/deku/j$/util/concurrent/i;

    .line 24
    .line 25
    iget-object v3, v0, Lcom/google/android/play/deku/j$/util/concurrent/j;->b:Ljava/lang/Object;

    .line 26
    .line 27
    iget-object v0, v0, Lcom/google/android/play/deku/j$/util/concurrent/j;->c:Ljava/lang/Object;

    .line 28
    .line 29
    iget-object v4, p0, Lcom/google/android/play/deku/j$/util/concurrent/b;->a:Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;

    .line 30
    .line 31
    invoke-direct {v2, v3, v0, v4}, Lcom/google/android/play/deku/j$/util/concurrent/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;)V

    .line 32
    .line 33
    .line 34
    invoke-interface {p1, v2}, Lcom/google/android/play/deku/java/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_0
    return-void
.end method

.method public final hashCode()I
    .locals 4

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/j$/util/concurrent/b;->a:Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;->a:[Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    if-eqz p0, :cond_0

    .line 7
    .line 8
    new-instance v1, Lcom/google/android/play/deku/j$/util/concurrent/n;

    .line 9
    .line 10
    array-length v2, p0

    .line 11
    array-length v3, p0

    .line 12
    invoke-direct {v1, p0, v2, v3}, Lcom/google/android/play/deku/j$/util/concurrent/n;-><init>([Lcom/google/android/play/deku/j$/util/concurrent/j;II)V

    .line 13
    .line 14
    .line 15
    :goto_0
    invoke-virtual {v1}, Lcom/google/android/play/deku/j$/util/concurrent/n;->a()Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    if-eqz p0, :cond_0

    .line 20
    .line 21
    invoke-virtual {p0}, Lcom/google/android/play/deku/j$/util/concurrent/j;->hashCode()I

    .line 22
    .line 23
    .line 24
    move-result p0

    .line 25
    add-int/2addr v0, p0

    .line 26
    goto :goto_0

    .line 27
    :cond_0
    return v0
.end method

.method public final removeIf(Lcom/google/android/play/deku/java/util/function/Predicate;)Z
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    throw p0
.end method

.method public final toArray(Lcom/google/android/play/deku/java/util/function/IntFunction;)[Ljava/lang/Object;
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    const/4 p1, 0x0

    .line 3
    invoke-interface {p1, p0}, Lcom/google/android/play/deku/java/util/function/IntFunction;->apply(I)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    throw p1
.end method
