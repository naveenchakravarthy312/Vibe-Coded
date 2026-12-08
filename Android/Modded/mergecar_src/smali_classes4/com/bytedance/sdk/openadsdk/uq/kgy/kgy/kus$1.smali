.class Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kus$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kus;->kgy(Ljava/util/ArrayList;Lcom/bytedance/kgy/rz$ahm;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/kgy/rz$ahm;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;

.field final synthetic rz:Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kus;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kus;Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;Lcom/bytedance/kgy/rz$ahm;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kus$1;->rz:Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kus;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kus$1;->kgy:Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kus$1;->ahm:Lcom/bytedance/kgy/rz$ahm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 79
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kus$1;->rz:Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kus;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kus$1;->kgy:Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kus$1;->ahm:Lcom/bytedance/kgy/rz$ahm;

    invoke-static {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kus;->kgy(Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kus;Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;Lcom/bytedance/kgy/rz$ahm;)V

    return-void
.end method
