.class Lcom/bytedance/adsdk/ugeno/ahm/rz$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/adsdk/ugeno/ahm/rz;->uq()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/adsdk/ugeno/ahm/rz;


# direct methods
.method constructor <init>(Lcom/bytedance/adsdk/ugeno/ahm/rz;)V
    .locals 0

    .line 564
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ahm/rz$1;->kgy:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 567
    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ahm/rz$1;->kgy:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    iget-object p1, p1, Lcom/bytedance/adsdk/ugeno/ahm/rz;->jvt:Lcom/bytedance/adsdk/ugeno/core/fi;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/bytedance/adsdk/ugeno/ahm/rz$1;->kgy:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    invoke-static {p1}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->rz(Lcom/bytedance/adsdk/ugeno/ahm/rz;)Z

    :cond_0
    return-void
.end method
