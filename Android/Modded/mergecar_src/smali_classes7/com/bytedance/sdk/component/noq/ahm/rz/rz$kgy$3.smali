.class Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy;->kgy(Lcom/bytedance/sdk/component/noq/nu;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy;

.field final synthetic kgy:Lcom/bytedance/sdk/component/noq/nu;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy;Lcom/bytedance/sdk/component/noq/nu;)V
    .locals 0

    .line 624
    iput-object p1, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy$3;->ahm:Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy;

    iput-object p2, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy$3;->kgy:Lcom/bytedance/sdk/component/noq/nu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 627
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy$3;->ahm:Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy;->kgy(Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy;)Lcom/bytedance/sdk/component/noq/dg;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 628
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy$3;->ahm:Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy;->kgy(Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy;)Lcom/bytedance/sdk/component/noq/dg;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy$3;->kgy:Lcom/bytedance/sdk/component/noq/nu;

    invoke-interface {v0, v1}, Lcom/bytedance/sdk/component/noq/dg;->kgy(Lcom/bytedance/sdk/component/noq/nu;)V

    :cond_0
    return-void
.end method
