.class Lcom/bytedance/sdk/openadsdk/core/at/uq$1$19;
.super Lcom/bytedance/adsdk/ugeno/core/ahm;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/at/uq$1;->kgy()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/at/uq$1;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/at/uq$1;Ljava/lang/String;)V
    .locals 0

    .line 239
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq$1$19;->kgy:Lcom/bytedance/sdk/openadsdk/core/at/uq$1;

    invoke-direct {p0, p2}, Lcom/bytedance/adsdk/ugeno/core/ahm;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public kgy(Landroid/content/Context;)Lcom/bytedance/adsdk/ugeno/ahm/rz;
    .locals 1

    .line 242
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/noq/ahm;

    invoke-direct {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/noq/ahm;-><init>(Landroid/content/Context;)V

    return-object v0
.end method
