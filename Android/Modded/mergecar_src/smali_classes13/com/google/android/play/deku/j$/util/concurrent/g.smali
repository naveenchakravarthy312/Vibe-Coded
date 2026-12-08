.class public final Lcom/google/android/play/deku/j$/util/concurrent/g;
.super Lcom/google/android/play/deku/j$/util/concurrent/a;
.source "r8-map-id-bb91944b082bf4b7fbd41b6e2b3f121d681bdc5ad0cdf9802a2430155b14e3ec"

# interfaces
.implements Ljava/util/Iterator;
.implements Ljava/util/Enumeration;


# instance fields
.field public final synthetic k:B


# direct methods
.method public synthetic constructor <init>([Lcom/google/android/play/deku/j$/util/concurrent/j;IILcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;B)V
    .locals 0

    .line 1
    iput-byte p5, p0, Lcom/google/android/play/deku/j$/util/concurrent/g;->k:B

    .line 2
    .line 3
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/google/android/play/deku/j$/util/concurrent/a;-><init>([Lcom/google/android/play/deku/j$/util/concurrent/j;IILcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final next()Ljava/lang/Object;
    .locals 2

    .line 1
    iget-byte v0, p0, Lcom/google/android/play/deku/j$/util/concurrent/g;->k:B

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->b:Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 7
    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    iget-object v1, v0, Lcom/google/android/play/deku/j$/util/concurrent/j;->c:Ljava/lang/Object;

    .line 11
    .line 12
    iput-object v0, p0, Lcom/google/android/play/deku/j$/util/concurrent/a;->j:Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 13
    .line 14
    invoke-virtual {p0}, Lcom/google/android/play/deku/j$/util/concurrent/n;->a()Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 15
    .line 16
    .line 17
    return-object v1

    .line 18
    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    .line 19
    .line 20
    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    .line 21
    .line 22
    .line 23
    throw p0

    .line 24
    :pswitch_0
    iget-object v0, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->b:Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 25
    .line 26
    if-eqz v0, :cond_1

    .line 27
    .line 28
    iget-object v1, v0, Lcom/google/android/play/deku/j$/util/concurrent/j;->b:Ljava/lang/Object;

    .line 29
    .line 30
    iput-object v0, p0, Lcom/google/android/play/deku/j$/util/concurrent/a;->j:Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 31
    .line 32
    invoke-virtual {p0}, Lcom/google/android/play/deku/j$/util/concurrent/n;->a()Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 33
    .line 34
    .line 35
    return-object v1

    .line 36
    :cond_1
    new-instance p0, Ljava/util/NoSuchElementException;

    .line 37
    .line 38
    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    .line 39
    .line 40
    .line 41
    throw p0

    .line 42
    nop

    .line 43
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final nextElement()Ljava/lang/Object;
    .locals 1

    .line 1
    iget-byte v0, p0, Lcom/google/android/play/deku/j$/util/concurrent/g;->k:B

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Lcom/google/android/play/deku/j$/util/concurrent/g;->next()Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    return-object p0

    .line 11
    :pswitch_0
    invoke-virtual {p0}, Lcom/google/android/play/deku/j$/util/concurrent/g;->next()Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0

    .line 16
    nop

    .line 17
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
