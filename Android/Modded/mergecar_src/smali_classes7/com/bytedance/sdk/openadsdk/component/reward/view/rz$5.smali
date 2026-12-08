.class Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$5;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

.field final synthetic kgy:Lcom/bytedance/sdk/component/adexpress/ahm/kus;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V
    .locals 0

    .line 272
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$5;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$5;->kgy:Lcom/bytedance/sdk/component/adexpress/ahm/kus;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 275
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$5;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz$5;->kgy:Lcom/bytedance/sdk/component/adexpress/ahm/kus;

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V

    return-void
.end method
