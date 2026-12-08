.class Lcom/bytedance/kgy/kgy/fi$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/kgy/rz$ahm;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/kgy/kgy/fi;->kgy(Ljava/util/ArrayList;Lcom/bytedance/kgy/kgy/gf;ZLcom/bytedance/kgy/rz$ahm;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/bytedance/kgy/rz$ahm<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/kgy/rz$ahm;

.field final synthetic kgy:Z

.field final synthetic rz:Lcom/bytedance/kgy/kgy/fi;


# direct methods
.method constructor <init>(Lcom/bytedance/kgy/kgy/fi;ZLcom/bytedance/kgy/rz$ahm;)V
    .locals 0

    .line 456
    iput-object p1, p0, Lcom/bytedance/kgy/kgy/fi$2;->rz:Lcom/bytedance/kgy/kgy/fi;

    iput-boolean p2, p0, Lcom/bytedance/kgy/kgy/fi$2;->kgy:Z

    iput-object p3, p0, Lcom/bytedance/kgy/kgy/fi$2;->ahm:Lcom/bytedance/kgy/rz$ahm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Ljava/util/ArrayList;Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "TT;>;Z)V"
        }
    .end annotation

    .line 459
    iget-object v0, p0, Lcom/bytedance/kgy/kgy/fi$2;->rz:Lcom/bytedance/kgy/kgy/fi;

    invoke-static {v0, p2}, Lcom/bytedance/kgy/kgy/fi;->kgy(Lcom/bytedance/kgy/kgy/fi;Z)Z

    .line 460
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 461
    iget-object v1, p0, Lcom/bytedance/kgy/kgy/fi$2;->rz:Lcom/bytedance/kgy/kgy/fi;

    invoke-static {v1}, Lcom/bytedance/kgy/kgy/fi;->kgy(Lcom/bytedance/kgy/kgy/fi;)Lcom/bytedance/kgy/ahm;

    .line 464
    iget-boolean v1, p0, Lcom/bytedance/kgy/kgy/fi$2;->kgy:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/bytedance/kgy/kgy/fi$2;->rz:Lcom/bytedance/kgy/kgy/fi;

    invoke-static {v1}, Lcom/bytedance/kgy/kgy/fi;->rz(Lcom/bytedance/kgy/kgy/fi;)J

    move-result-wide v4

    iget-object v1, p0, Lcom/bytedance/kgy/kgy/fi$2;->rz:Lcom/bytedance/kgy/kgy/fi;

    invoke-static {v1}, Lcom/bytedance/kgy/kgy/fi;->uq(Lcom/bytedance/kgy/kgy/fi;)J

    move-result-wide v6

    cmp-long v1, v4, v6

    if-lez v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v3

    goto :goto_1

    :cond_1
    :goto_0
    move v1, v2

    :goto_1
    if-eqz p2, :cond_3

    .line 467
    iget-object v4, p0, Lcom/bytedance/kgy/kgy/fi$2;->rz:Lcom/bytedance/kgy/kgy/fi;

    iget-object v4, v4, Lcom/bytedance/kgy/kgy/fi;->kgy:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    if-lez v4, :cond_2

    move v4, v2

    goto :goto_2

    :cond_2
    move v4, v3

    .line 468
    :goto_2
    iget-object v5, p0, Lcom/bytedance/kgy/kgy/fi$2;->rz:Lcom/bytedance/kgy/kgy/fi;

    iget-object v5, v5, Lcom/bytedance/kgy/kgy/fi;->kgy:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v5, v3}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 471
    iget-object v3, p0, Lcom/bytedance/kgy/kgy/fi$2;->rz:Lcom/bytedance/kgy/kgy/fi;

    invoke-static {v3, p1}, Lcom/bytedance/kgy/kgy/fi;->kgy(Lcom/bytedance/kgy/kgy/fi;Ljava/util/ArrayList;)V

    .line 473
    iget-object v3, p0, Lcom/bytedance/kgy/kgy/fi$2;->rz:Lcom/bytedance/kgy/kgy/fi;

    invoke-static {v3}, Lcom/bytedance/kgy/kgy/fi;->ct(Lcom/bytedance/kgy/kgy/fi;)Lcom/bytedance/kgy/kgy/ahm;

    move-result-object v3

    iget-object v5, p0, Lcom/bytedance/kgy/kgy/fi$2;->rz:Lcom/bytedance/kgy/kgy/fi;

    invoke-virtual {v3, v5, v1, v2, v4}, Lcom/bytedance/kgy/kgy/ahm;->kgy(Lcom/bytedance/kgy/kgy/fi;ZZZ)V

    goto :goto_3

    .line 475
    :cond_3
    iget-object v4, p0, Lcom/bytedance/kgy/kgy/fi$2;->rz:Lcom/bytedance/kgy/kgy/fi;

    iget-object v4, v4, Lcom/bytedance/kgy/kgy/fi;->kgy:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndAdd(I)I

    .line 478
    iget-object v2, p0, Lcom/bytedance/kgy/kgy/fi$2;->rz:Lcom/bytedance/kgy/kgy/fi;

    invoke-static {v2, p1}, Lcom/bytedance/kgy/kgy/fi;->ahm(Lcom/bytedance/kgy/kgy/fi;Ljava/util/ArrayList;)V

    .line 480
    iget-object v2, p0, Lcom/bytedance/kgy/kgy/fi$2;->rz:Lcom/bytedance/kgy/kgy/fi;

    invoke-static {v2}, Lcom/bytedance/kgy/kgy/fi;->ct(Lcom/bytedance/kgy/kgy/fi;)Lcom/bytedance/kgy/kgy/ahm;

    move-result-object v2

    iget-object v4, p0, Lcom/bytedance/kgy/kgy/fi$2;->rz:Lcom/bytedance/kgy/kgy/fi;

    invoke-virtual {v2, v4, v1, v3, v3}, Lcom/bytedance/kgy/kgy/ahm;->kgy(Lcom/bytedance/kgy/kgy/fi;ZZZ)V

    .line 483
    :goto_3
    iget-object v1, p0, Lcom/bytedance/kgy/kgy/fi$2;->ahm:Lcom/bytedance/kgy/rz$ahm;

    if-eqz v1, :cond_4

    .line 484
    invoke-interface {v1, p1, p2}, Lcom/bytedance/kgy/rz$ahm;->kgy(Ljava/util/ArrayList;Z)V

    :cond_4
    if-eqz p2, :cond_5

    .line 489
    iget-object p1, p0, Lcom/bytedance/kgy/kgy/fi$2;->rz:Lcom/bytedance/kgy/kgy/fi;

    invoke-static {p1}, Lcom/bytedance/kgy/kgy/fi;->noq(Lcom/bytedance/kgy/kgy/fi;)Lcom/bytedance/kgy/kgy/kgy/kgy;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 490
    iget-object p1, p0, Lcom/bytedance/kgy/kgy/fi$2;->rz:Lcom/bytedance/kgy/kgy/fi;

    invoke-static {p1}, Lcom/bytedance/kgy/kgy/fi;->noq(Lcom/bytedance/kgy/kgy/fi;)Lcom/bytedance/kgy/kgy/kgy/kgy;

    move-result-object p1

    const/4 p2, 0x2

    invoke-virtual {p1, p2, v0}, Lcom/bytedance/kgy/kgy/kgy/kgy;->kgy(II)V

    :cond_5
    return-void
.end method
