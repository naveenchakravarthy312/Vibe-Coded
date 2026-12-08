.class Lcom/bytedance/sdk/openadsdk/core/rz/ct$5;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/kgy/kgy/ahm;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/rz/ct;->kgy(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:I

.field final synthetic kgy:I

.field final synthetic rz:Lcom/bytedance/sdk/openadsdk/core/rz/ct;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/rz/ct;II)V
    .locals 0

    .line 204
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct$5;->rz:Lcom/bytedance/sdk/openadsdk/core/rz/ct;

    iput p2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct$5;->kgy:I

    iput p3, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct$5;->ahm:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy()V
    .locals 2

    .line 207
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct$5;->kgy:I

    add-int/lit8 v0, v0, 0x1

    .line 208
    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct$5;->ahm:I

    if-lt v0, v1, :cond_0

    return-void

    .line 211
    :cond_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct$5;->rz:Lcom/bytedance/sdk/openadsdk/core/rz/ct;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->kgy(I)V

    return-void
.end method
