.class public final Lcom/google/android/play/deku/j$/util/concurrent/h;
.super Lcom/google/android/play/deku/j$/util/concurrent/b;
.source "r8-map-id-bb91944b082bf4b7fbd41b6e2b3f121d681bdc5ad0cdf9802a2430155b14e3ec"

# interfaces
.implements Ljava/util/Set;
.implements Lcom/google/android/play/deku/j$/util/b;


# static fields
.field private static final serialVersionUID:J = 0x6499de129d87293dL


# virtual methods
.method public final add(Ljava/lang/Object;)Z
    .locals 0

    .line 1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    .line 4
    .line 5
    .line 6
    throw p0
.end method

.method public final addAll(Ljava/util/Collection;)Z
    .locals 0

    .line 1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    .line 4
    .line 5
    .line 6
    throw p0
.end method

.method public final contains(Ljava/lang/Object;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/j$/util/concurrent/b;->a:Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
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
    .locals 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lcom/google/android/play/deku/j$/util/concurrent/b;->a:Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;

    .line 5
    .line 6
    iget-object p0, p0, Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;->a:[Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 7
    .line 8
    if-eqz p0, :cond_0

    .line 9
    .line 10
    new-instance v0, Lcom/google/android/play/deku/j$/util/concurrent/n;

    .line 11
    .line 12
    array-length v1, p0

    .line 13
    array-length v2, p0

    .line 14
    invoke-direct {v0, p0, v1, v2}, Lcom/google/android/play/deku/j$/util/concurrent/n;-><init>([Lcom/google/android/play/deku/j$/util/concurrent/j;II)V

    .line 15
    .line 16
    .line 17
    :goto_0
    invoke-virtual {v0}, Lcom/google/android/play/deku/j$/util/concurrent/n;->a()Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    if-eqz p0, :cond_0

    .line 22
    .line 23
    iget-object p0, p0, Lcom/google/android/play/deku/j$/util/concurrent/j;->b:Ljava/lang/Object;

    .line 24
    .line 25
    invoke-interface {p1, p0}, Lcom/google/android/play/deku/java/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 26
    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_0
    return-void
.end method

.method public final hashCode()I
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/google/android/play/deku/j$/util/concurrent/h;->iterator()Ljava/util/Iterator;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    const/4 v0, 0x0

    .line 6
    :goto_0
    move-object v1, p0

    .line 7
    check-cast v1, Lcom/google/android/play/deku/j$/util/concurrent/a;

    .line 8
    .line 9
    invoke-virtual {v1}, Lcom/google/android/play/deku/j$/util/concurrent/a;->hasNext()Z

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    if-eqz v1, :cond_0

    .line 14
    .line 15
    move-object v1, p0

    .line 16
    check-cast v1, Lcom/google/android/play/deku/j$/util/concurrent/g;

    .line 17
    .line 18
    invoke-virtual {v1}, Lcom/google/android/play/deku/j$/util/concurrent/g;->next()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    add-int/2addr v0, v1

    .line 27
    goto :goto_0

    .line 28
    :cond_0
    return v0
.end method

.method public final iterator()Ljava/util/Iterator;
    .locals 6

    .line 1
    iget-object v4, p0, Lcom/google/android/play/deku/j$/util/concurrent/b;->a:Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;

    .line 2
    .line 3
    iget-object v1, v4, Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;->a:[Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 4
    .line 5
    if-nez v1, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    :goto_0
    move v2, p0

    .line 9
    goto :goto_1

    .line 10
    :cond_0
    array-length p0, v1

    .line 11
    goto :goto_0

    .line 12
    :goto_1
    new-instance v0, Lcom/google/android/play/deku/j$/util/concurrent/g;

    .line 13
    .line 14
    const/4 v5, 0x0

    .line 15
    move v3, v2

    .line 16
    invoke-direct/range {v0 .. v5}, Lcom/google/android/play/deku/j$/util/concurrent/g;-><init>([Lcom/google/android/play/deku/j$/util/concurrent/j;IILcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;B)V

    .line 17
    .line 18
    .line 19
    return-object v0
.end method

.method public final remove(Ljava/lang/Object;)Z
    .locals 1

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/j$/util/concurrent/b;->a:Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    invoke-virtual {p0, p1, v0, v0}, Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;->f(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    if-eqz p0, :cond_0

    .line 9
    .line 10
    const/4 p0, 0x1

    .line 11
    return p0

    .line 12
    :cond_0
    const/4 p0, 0x0

    .line 13
    return p0
.end method

.method public final removeIf(Lcom/google/android/play/deku/java/util/function/Predicate;)Z
    .locals 1

    .line 1
    const/4 p1, 0x0

    .line 2
    invoke-static {p1}, Lcom/google/android/play/deku/j$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/google/android/play/deku/j$/util/concurrent/h;->iterator()Ljava/util/Iterator;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    move-object v0, p0

    .line 10
    check-cast v0, Lcom/google/android/play/deku/j$/util/concurrent/a;

    .line 11
    .line 12
    invoke-virtual {v0}, Lcom/google/android/play/deku/j$/util/concurrent/a;->hasNext()Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    if-nez v0, :cond_0

    .line 17
    .line 18
    const/4 p0, 0x0

    .line 19
    return p0

    .line 20
    :cond_0
    check-cast p0, Lcom/google/android/play/deku/j$/util/concurrent/g;

    .line 21
    .line 22
    invoke-virtual {p0}, Lcom/google/android/play/deku/j$/util/concurrent/g;->next()Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-interface {p1, p0}, Lcom/google/android/play/deku/java/util/function/Predicate;->test(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    throw p1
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
