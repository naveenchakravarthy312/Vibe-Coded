.class public final Lcom/google/android/play/deku/j$/util/concurrent/d;
.super Lcom/google/android/play/deku/j$/util/concurrent/a;
.source "r8-map-id-bb91944b082bf4b7fbd41b6e2b3f121d681bdc5ad0cdf9802a2430155b14e3ec"

# interfaces
.implements Ljava/util/Iterator;


# virtual methods
.method public final next()Ljava/lang/Object;
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->b:Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v1, v0, Lcom/google/android/play/deku/j$/util/concurrent/j;->b:Ljava/lang/Object;

    .line 6
    .line 7
    iget-object v2, v0, Lcom/google/android/play/deku/j$/util/concurrent/j;->c:Ljava/lang/Object;

    .line 8
    .line 9
    iput-object v0, p0, Lcom/google/android/play/deku/j$/util/concurrent/a;->j:Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 10
    .line 11
    invoke-virtual {p0}, Lcom/google/android/play/deku/j$/util/concurrent/n;->a()Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 12
    .line 13
    .line 14
    new-instance v0, Lcom/google/android/play/deku/j$/util/concurrent/i;

    .line 15
    .line 16
    iget-object p0, p0, Lcom/google/android/play/deku/j$/util/concurrent/a;->i:Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;

    .line 17
    .line 18
    invoke-direct {v0, v1, v2, p0}, Lcom/google/android/play/deku/j$/util/concurrent/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;)V

    .line 19
    .line 20
    .line 21
    return-object v0

    .line 22
    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    .line 23
    .line 24
    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    .line 25
    .line 26
    .line 27
    throw p0
.end method
