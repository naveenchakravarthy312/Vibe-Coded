.class Lcom/bytedance/adsdk/ahm/noq$10;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/adsdk/ahm/noq;->ahm(Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/twf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lcom/bytedance/adsdk/ahm/at<",
        "Lcom/bytedance/adsdk/ahm/yo;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/adsdk/ahm/noq;

.field final synthetic kgy:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/bytedance/adsdk/ahm/noq;Ljava/lang/String;)V
    .locals 0

    .line 961
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/noq$10;->ahm:Lcom/bytedance/adsdk/ahm/noq;

    iput-object p2, p0, Lcom/bytedance/adsdk/ahm/noq$10;->kgy:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 961
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/noq$10;->kgy()Lcom/bytedance/adsdk/ahm/at;

    move-result-object v0

    return-object v0
.end method

.method public kgy()Lcom/bytedance/adsdk/ahm/at;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/bytedance/adsdk/ahm/at<",
            "Lcom/bytedance/adsdk/ahm/yo;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 964
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq$10;->ahm:Lcom/bytedance/adsdk/ahm/noq;

    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/noq;->kus(Lcom/bytedance/adsdk/ahm/noq;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq$10;->ahm:Lcom/bytedance/adsdk/ahm/noq;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/noq$10;->kgy:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/bytedance/adsdk/ahm/fi;->rz(Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/at;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq$10;->ahm:Lcom/bytedance/adsdk/ahm/noq;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/noq$10;->kgy:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/bytedance/adsdk/ahm/fi;->rz(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/at;

    move-result-object v0

    return-object v0
.end method
