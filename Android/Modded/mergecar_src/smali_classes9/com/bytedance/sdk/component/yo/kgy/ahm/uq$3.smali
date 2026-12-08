.class Lcom/bytedance/sdk/component/yo/kgy/ahm/uq$3;
.super Lcom/bytedance/sdk/component/yo/kgy/ct/ct;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;->ct()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;

.field final synthetic kgy:Lcom/bytedance/sdk/component/yo/kgy/ahm/ahm/rz;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;Ljava/lang/String;Lcom/bytedance/sdk/component/yo/kgy/ahm/ahm/rz;)V
    .locals 0

    .line 243
    iput-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq$3;->ahm:Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;

    iput-object p3, p0, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq$3;->kgy:Lcom/bytedance/sdk/component/yo/kgy/ahm/ahm/rz;

    invoke-direct {p0, p2}, Lcom/bytedance/sdk/component/yo/kgy/ct/ct;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 247
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq$3;->kgy:Lcom/bytedance/sdk/component/yo/kgy/ahm/ahm/rz;

    if-eqz v0, :cond_0

    const/4 v1, 0x2

    .line 248
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/yo/kgy/ahm/ahm/rz;->rz(I)V

    :cond_0
    return-void
.end method
