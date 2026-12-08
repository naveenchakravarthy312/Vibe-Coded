.class Lcom/bytedance/sdk/component/yo/kgy/ahm/uq$2;
.super Lcom/bytedance/sdk/component/yo/kgy/ct/ct;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;->kgy(Lcom/bytedance/sdk/component/yo/kgy/ct;Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:J

.field final synthetic kgy:Lcom/bytedance/sdk/component/yo/kgy/ct;

.field final synthetic rz:Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;Ljava/lang/String;Lcom/bytedance/sdk/component/yo/kgy/ct;J)V
    .locals 0

    .line 199
    iput-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq$2;->rz:Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;

    iput-object p3, p0, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq$2;->kgy:Lcom/bytedance/sdk/component/yo/kgy/ct;

    iput-wide p4, p0, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq$2;->ahm:J

    invoke-direct {p0, p2}, Lcom/bytedance/sdk/component/yo/kgy/ct/ct;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 203
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq$2;->rz:Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;

    iget-object v1, p0, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq$2;->kgy:Lcom/bytedance/sdk/component/yo/kgy/ct;

    iget-wide v2, p0, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq$2;->ahm:J

    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;->kgy(Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;Lcom/bytedance/sdk/component/yo/kgy/ct;J)V

    return-void
.end method
