.class final Lcom/bytedance/sdk/openadsdk/at/kgy/uq$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/kgy/rz$ahm;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/at/kgy/uq;->kgy(Lcom/bytedance/sdk/component/kgy/vs;Lcom/bytedance/sdk/openadsdk/core/uxe;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/uxe;)V
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/at/kgy/uq$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy()Lcom/bytedance/sdk/component/kgy/rz;
    .locals 2

    .line 27
    new-instance v0, Lcom/bytedance/sdk/openadsdk/at/kgy/uq;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/at/kgy/uq$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-direct {v0, v1}, Lcom/bytedance/sdk/openadsdk/at/kgy/uq;-><init>(Lcom/bytedance/sdk/openadsdk/core/uxe;)V

    return-object v0
.end method
