.class public final synthetic Lcom/google/android/play/deku/j$/util/function/a;
.super Ljava/lang/Object;
.source "r8-map-id-bb91944b082bf4b7fbd41b6e2b3f121d681bdc5ad0cdf9802a2430155b14e3ec"

# interfaces
.implements Lcom/google/android/play/deku/java/util/function/Consumer;


# instance fields
.field public final synthetic a:Lcom/google/android/play/deku/java/util/function/Consumer;

.field public final synthetic b:Lcom/google/android/play/deku/java/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/play/deku/java/util/function/Consumer;Lcom/google/android/play/deku/java/util/function/Consumer;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/google/android/play/deku/j$/util/function/a;->a:Lcom/google/android/play/deku/java/util/function/Consumer;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/google/android/play/deku/j$/util/function/a;->b:Lcom/google/android/play/deku/java/util/function/Consumer;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/play/deku/j$/util/function/a;->a:Lcom/google/android/play/deku/java/util/function/Consumer;

    .line 2
    .line 3
    invoke-interface {v0, p1}, Lcom/google/android/play/deku/java/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lcom/google/android/play/deku/j$/util/function/a;->b:Lcom/google/android/play/deku/java/util/function/Consumer;

    .line 7
    .line 8
    invoke-interface {p0, p1}, Lcom/google/android/play/deku/java/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final andThen(Lcom/google/android/play/deku/java/util/function/Consumer;)Lcom/google/android/play/deku/java/util/function/Consumer;
    .locals 1

    .line 1
    invoke-static {p1}, Lcom/google/android/play/deku/j$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    new-instance v0, Lcom/google/android/play/deku/j$/util/function/a;

    .line 5
    .line 6
    invoke-direct {v0, p0, p1}, Lcom/google/android/play/deku/j$/util/function/a;-><init>(Lcom/google/android/play/deku/java/util/function/Consumer;Lcom/google/android/play/deku/java/util/function/Consumer;)V

    .line 7
    .line 8
    .line 9
    return-object v0
.end method
