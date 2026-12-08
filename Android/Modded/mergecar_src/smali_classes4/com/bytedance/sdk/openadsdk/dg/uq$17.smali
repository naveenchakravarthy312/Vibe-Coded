.class Lcom/bytedance/sdk/openadsdk/dg/uq$17;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/dg/ahm;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/dg/uq;->ahm(Lcom/bytedance/sdk/openadsdk/dg/kgy/uq;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/dg/uq;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/dg/kgy/uq;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/dg/uq;Lcom/bytedance/sdk/openadsdk/dg/kgy/uq;)V
    .locals 0

    .line 239
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/dg/uq$17;->ahm:Lcom/bytedance/sdk/openadsdk/dg/uq;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/dg/uq$17;->kgy:Lcom/bytedance/sdk/openadsdk/dg/kgy/uq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy()Lcom/bytedance/sdk/openadsdk/dg/kgy/rz;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 242
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/dg/uq$17;->kgy:Lcom/bytedance/sdk/openadsdk/dg/kgy/uq;

    return-object v0
.end method
