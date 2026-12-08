.class final Lcom/bytedance/adsdk/ahm/fi$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/ahm/nu;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/adsdk/ahm/fi;->kgy(Ljava/lang/String;Ljava/util/concurrent/Callable;)Lcom/bytedance/adsdk/ahm/twf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/bytedance/adsdk/ahm/nu<",
        "Lcom/bytedance/adsdk/ahm/yo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic ahm:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final synthetic kgy:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 0

    .line 655
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/fi$2;->kgy:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/adsdk/ahm/fi$2;->ahm:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Lcom/bytedance/adsdk/ahm/yo;)V
    .locals 1

    .line 658
    invoke-static {}, Lcom/bytedance/adsdk/ahm/fi;->kgy()Ljava/util/Map;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/fi$2;->kgy:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 659
    iget-object p1, p0, Lcom/bytedance/adsdk/ahm/fi$2;->ahm:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 660
    invoke-static {}, Lcom/bytedance/adsdk/ahm/fi;->kgy()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result p1

    if-nez p1, :cond_0

    .line 661
    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/fi;->kgy(Z)V

    :cond_0
    return-void
.end method

.method public bridge synthetic kgy(Ljava/lang/Object;)V
    .locals 0

    .line 655
    check-cast p1, Lcom/bytedance/adsdk/ahm/yo;

    invoke-virtual {p0, p1}, Lcom/bytedance/adsdk/ahm/fi$2;->kgy(Lcom/bytedance/adsdk/ahm/yo;)V

    return-void
.end method
