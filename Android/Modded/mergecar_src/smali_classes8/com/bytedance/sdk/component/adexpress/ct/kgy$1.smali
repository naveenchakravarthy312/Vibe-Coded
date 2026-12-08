.class Lcom/bytedance/sdk/component/adexpress/ct/kgy$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/component/adexpress/ct/kgy;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:F

.field final synthetic kgy:Lcom/bytedance/sdk/component/adexpress/ahm/kus;

.field final synthetic rz:F

.field final synthetic uq:Lcom/bytedance/sdk/component/adexpress/ct/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/component/adexpress/ct/kgy;Lcom/bytedance/sdk/component/adexpress/ahm/kus;FF)V
    .locals 0

    .line 284
    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy$1;->uq:Lcom/bytedance/sdk/component/adexpress/ct/kgy;

    iput-object p2, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy$1;->kgy:Lcom/bytedance/sdk/component/adexpress/ahm/kus;

    iput p3, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy$1;->ahm:F

    iput p4, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy$1;->rz:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 287
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy$1;->uq:Lcom/bytedance/sdk/component/adexpress/ct/kgy;

    iget-object v1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy$1;->kgy:Lcom/bytedance/sdk/component/adexpress/ahm/kus;

    iget v2, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy$1;->ahm:F

    iget v3, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy$1;->rz:F

    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->kgy(Lcom/bytedance/sdk/component/adexpress/ct/kgy;Lcom/bytedance/sdk/component/adexpress/ahm/kus;FF)V

    return-void
.end method
