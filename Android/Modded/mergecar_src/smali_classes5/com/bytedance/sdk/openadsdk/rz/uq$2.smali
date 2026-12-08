.class Lcom/bytedance/sdk/openadsdk/rz/uq$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/rz/uq;->ahm()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/rz/uq;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/rz/uq;)V
    .locals 0

    .line 129
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/uq$2;->kgy:Lcom/bytedance/sdk/openadsdk/rz/uq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 132
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/uq$2;->kgy:Lcom/bytedance/sdk/openadsdk/rz/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/rz/uq;->kgy(Lcom/bytedance/sdk/openadsdk/rz/uq;)Lcom/bytedance/sdk/openadsdk/rz/uq$kgy;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 133
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/uq$2;->kgy:Lcom/bytedance/sdk/openadsdk/rz/uq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/rz/uq;->kgy(Lcom/bytedance/sdk/openadsdk/rz/uq;)Lcom/bytedance/sdk/openadsdk/rz/uq$kgy;

    move-result-object p1

    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/rz/uq$kgy;->ahm()V

    :cond_0
    return-void
.end method
