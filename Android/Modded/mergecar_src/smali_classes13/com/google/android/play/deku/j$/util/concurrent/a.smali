.class public abstract Lcom/google/android/play/deku/j$/util/concurrent/a;
.super Lcom/google/android/play/deku/j$/util/concurrent/n;
.source "r8-map-id-bb91944b082bf4b7fbd41b6e2b3f121d681bdc5ad0cdf9802a2430155b14e3ec"


# instance fields
.field public final i:Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;

.field public j:Lcom/google/android/play/deku/j$/util/concurrent/j;


# direct methods
.method public constructor <init>([Lcom/google/android/play/deku/j$/util/concurrent/j;IILcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/google/android/play/deku/j$/util/concurrent/n;-><init>([Lcom/google/android/play/deku/j$/util/concurrent/j;II)V

    .line 2
    .line 3
    .line 4
    iput-object p4, p0, Lcom/google/android/play/deku/j$/util/concurrent/a;->i:Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;

    .line 5
    .line 6
    invoke-virtual {p0}, Lcom/google/android/play/deku/j$/util/concurrent/n;->a()Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 7
    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final hasMoreElements()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->b:Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x1

    .line 6
    return p0

    .line 7
    :cond_0
    const/4 p0, 0x0

    .line 8
    return p0
.end method

.method public final hasNext()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->b:Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x1

    .line 6
    return p0

    .line 7
    :cond_0
    const/4 p0, 0x0

    .line 8
    return p0
.end method

.method public final remove()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/google/android/play/deku/j$/util/concurrent/a;->j:Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    iput-object v1, p0, Lcom/google/android/play/deku/j$/util/concurrent/a;->j:Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 7
    .line 8
    iget-object p0, p0, Lcom/google/android/play/deku/j$/util/concurrent/a;->i:Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;

    .line 9
    .line 10
    iget-object v0, v0, Lcom/google/android/play/deku/j$/util/concurrent/j;->b:Ljava/lang/Object;

    .line 11
    .line 12
    invoke-virtual {p0, v0, v1, v1}, Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;->f(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 17
    .line 18
    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    .line 19
    .line 20
    .line 21
    throw p0
.end method
