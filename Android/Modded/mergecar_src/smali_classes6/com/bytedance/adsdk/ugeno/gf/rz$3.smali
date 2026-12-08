.class Lcom/bytedance/adsdk/ugeno/gf/rz$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/adsdk/ugeno/gf/rz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/adsdk/ugeno/gf/rz;


# direct methods
.method constructor <init>(Lcom/bytedance/adsdk/ugeno/gf/rz;)V
    .locals 0

    .line 256
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/gf/rz$3;->kgy:Lcom/bytedance/adsdk/ugeno/gf/rz;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 259
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/gf/rz$3;->kgy:Lcom/bytedance/adsdk/ugeno/gf/rz;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/gf/rz;->setScrollState(I)V

    .line 260
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/gf/rz$3;->kgy:Lcom/bytedance/adsdk/ugeno/gf/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/gf/rz;->rz()V

    return-void
.end method
