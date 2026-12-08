.class public Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/activity/single/ahm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ct"
.end annotation


# instance fields
.field public final ahm:I

.field public ct:Z

.field public final kgy:Landroid/os/Bundle;

.field public final rz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

.field public uq:Z


# direct methods
.method public constructor <init>(ILcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V
    .locals 1

    .line 557
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 545
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;->kgy:Landroid/os/Bundle;

    .line 558
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;->ahm:I

    .line 559
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;->rz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    .line 570
    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
