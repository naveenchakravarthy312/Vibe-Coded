.class Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$kgy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$kgy;)V
    .locals 0

    .line 374
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$kgy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Landroid/view/View;I)V
    .locals 1

    .line 377
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$kgy;

    if-eqz v0, :cond_0

    .line 378
    invoke-interface {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$kgy;->kgy(Landroid/view/View;I)V

    :cond_0
    return-void
.end method
