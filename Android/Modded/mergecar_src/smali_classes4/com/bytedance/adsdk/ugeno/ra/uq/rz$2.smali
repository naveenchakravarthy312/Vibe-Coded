.class Lcom/bytedance/adsdk/ugeno/ra/uq/rz$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/ugeno/ahm$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/adsdk/ugeno/ra/uq/rz;->ra()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/adsdk/ugeno/ra/uq/rz;


# direct methods
.method constructor <init>(Lcom/bytedance/adsdk/ugeno/ra/uq/rz;)V
    .locals 0

    .line 189
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/rz$2;->kgy:Lcom/bytedance/adsdk/ugeno/ra/uq/rz;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Landroid/graphics/Bitmap;)V
    .locals 0

    if-nez p1, :cond_0

    .line 193
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/rz$2;->kgy:Lcom/bytedance/adsdk/ugeno/ra/uq/rz;

    invoke-static {p1}, Lcom/bytedance/adsdk/ugeno/ra/uq/rz;->at(Lcom/bytedance/adsdk/ugeno/ra/uq/rz;)Lcom/bytedance/adsdk/ugeno/core/noq;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 194
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/rz$2;->kgy:Lcom/bytedance/adsdk/ugeno/ra/uq/rz;

    invoke-static {p1}, Lcom/bytedance/adsdk/ugeno/ra/uq/rz;->twf(Lcom/bytedance/adsdk/ugeno/ra/uq/rz;)Lcom/bytedance/adsdk/ugeno/core/noq;

    return-void

    .line 197
    :cond_0
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/rz$2;->kgy:Lcom/bytedance/adsdk/ugeno/ra/uq/rz;

    invoke-static {p1}, Lcom/bytedance/adsdk/ugeno/ra/uq/rz;->kus(Lcom/bytedance/adsdk/ugeno/ra/uq/rz;)Lcom/bytedance/adsdk/ugeno/core/noq;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 198
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ra/uq/rz$2;->kgy:Lcom/bytedance/adsdk/ugeno/ra/uq/rz;

    invoke-static {p1}, Lcom/bytedance/adsdk/ugeno/ra/uq/rz;->vs(Lcom/bytedance/adsdk/ugeno/ra/uq/rz;)Lcom/bytedance/adsdk/ugeno/core/noq;

    :cond_1
    return-void
.end method
