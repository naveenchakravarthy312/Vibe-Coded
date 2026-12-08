.class Lcom/bytedance/sdk/component/adexpress/ahm/dg$kgy;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/component/adexpress/ahm/dg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "kgy"
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/component/adexpress/ahm/dg;

.field kgy:Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;

.field private rz:I


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/component/adexpress/ahm/dg;ILcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;)V
    .locals 0

    .line 114
    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ahm/dg$kgy;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/dg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    iput p2, p0, Lcom/bytedance/sdk/component/adexpress/ahm/dg$kgy;->rz:I

    .line 116
    iput-object p3, p0, Lcom/bytedance/sdk/component/adexpress/ahm/dg$kgy;->kgy:Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 121
    iget v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/dg$kgy;->rz:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 123
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/dg$kgy;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/dg;

    invoke-static {v0}, Lcom/bytedance/sdk/component/adexpress/ahm/dg;->ahm(Lcom/bytedance/sdk/component/adexpress/ahm/dg;)Lcom/bytedance/sdk/component/adexpress/ct/kgy;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->kgy(Z)V

    .line 124
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/dg$kgy;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/dg;

    iget-object v1, p0, Lcom/bytedance/sdk/component/adexpress/ahm/dg$kgy;->kgy:Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;

    const/16 v2, 0x6b

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/sdk/component/adexpress/ahm/dg;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/dg;Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;ILjava/lang/String;)V

    :cond_0
    return-void
.end method
