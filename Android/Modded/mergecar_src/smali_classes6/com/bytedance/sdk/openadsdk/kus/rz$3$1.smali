.class Lcom/bytedance/sdk/openadsdk/kus/rz$3$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/adexpress/kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/kus/rz$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/utils/kgy;

.field final synthetic kgy:I

.field final synthetic rz:Lcom/bytedance/sdk/component/ra/fi;

.field final synthetic uq:Lcom/bytedance/sdk/openadsdk/kus/rz$3;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/kus/rz$3;ILcom/bytedance/sdk/openadsdk/utils/kgy;Lcom/bytedance/sdk/component/ra/fi;)V
    .locals 0

    .line 264
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/kus/rz$3$1;->uq:Lcom/bytedance/sdk/openadsdk/kus/rz$3;

    iput p2, p0, Lcom/bytedance/sdk/openadsdk/kus/rz$3$1;->kgy:I

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/kus/rz$3$1;->ahm:Lcom/bytedance/sdk/openadsdk/utils/kgy;

    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/kus/rz$3$1;->rz:Lcom/bytedance/sdk/component/ra/fi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Landroid/app/Activity;)V
    .locals 4

    .line 267
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/kus/rz$3$1;->kgy:I

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 268
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    if-ne v0, p1, :cond_0

    .line 269
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/kus/rz$3$1;->ahm:Lcom/bytedance/sdk/openadsdk/utils/kgy;

    invoke-virtual {p1, p0}, Lcom/bytedance/sdk/openadsdk/utils/kgy;->rz(Lcom/bytedance/sdk/component/adexpress/kgy;)Z

    .line 270
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/kus/rz$3$1;->rz:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ra/fi;->rz()Z

    move-result p1

    if-nez p1, :cond_0

    .line 272
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/kus/rz$3$1;->uq:Lcom/bytedance/sdk/openadsdk/kus/rz$3;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/kus/rz$3;->ct:Lcom/bytedance/sdk/openadsdk/kus/rz;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kus/rz$3$1;->uq:Lcom/bytedance/sdk/openadsdk/kus/rz$3;

    iget v0, v0, Lcom/bytedance/sdk/openadsdk/kus/rz$3;->kgy:I

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/kus/rz$3$1;->uq:Lcom/bytedance/sdk/openadsdk/kus/rz$3;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/kus/rz$3;->rz:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/kus/rz$3$1;->uq:Lcom/bytedance/sdk/openadsdk/kus/rz$3;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/kus/rz$3;->ahm:Ljava/lang/String;

    const/4 v3, 0x5

    invoke-static {p1, v0, v3, v1, v2}, Lcom/bytedance/sdk/openadsdk/kus/rz;->kgy(Lcom/bytedance/sdk/openadsdk/kus/rz;IILcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
