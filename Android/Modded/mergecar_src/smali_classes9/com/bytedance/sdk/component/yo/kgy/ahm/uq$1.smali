.class Lcom/bytedance/sdk/component/yo/kgy/ahm/uq$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq$1;->kgy:Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 42
    check-cast p1, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;

    check-cast p2, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;

    invoke-virtual {p0, p1, p2}, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq$1;->kgy(Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;)I

    move-result p1

    return p1
.end method

.method public kgy(Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;)I
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq$1;->kgy:Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;

    invoke-static {v0, p1, p2}, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;->kgy(Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;)I

    move-result p1

    return p1
.end method
