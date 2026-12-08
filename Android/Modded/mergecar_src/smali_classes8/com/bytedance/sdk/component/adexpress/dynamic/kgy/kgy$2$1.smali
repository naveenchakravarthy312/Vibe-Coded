.class Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy$2$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy$2;->kgy(Lcom/bytedance/sdk/component/adexpress/dynamic/uq/fi;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy$2;

.field final synthetic kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/uq/fi;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy$2;Lcom/bytedance/sdk/component/adexpress/dynamic/uq/fi;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy$2$1;->ahm:Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy$2;

    iput-object p2, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy$2$1;->kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/uq/fi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 128
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy$2$1;->ahm:Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy$2;

    iget-object v0, v0, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy$2;->kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;

    iget-object v1, p0, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy$2$1;->kgy:Lcom/bytedance/sdk/component/adexpress/dynamic/uq/fi;

    invoke-static {v0, v1}, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;->rz(Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;Lcom/bytedance/sdk/component/adexpress/dynamic/uq/fi;)V

    return-void
.end method
