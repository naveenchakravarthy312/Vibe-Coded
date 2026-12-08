.class Lcom/bytedance/sdk/openadsdk/core/ra$kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/core/ra;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "kgy"
.end annotation


# static fields
.field private static final kgy:Lcom/bytedance/sdk/openadsdk/core/ra;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 168
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/ra;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ra;-><init>(Lcom/bytedance/sdk/openadsdk/core/ra$1;)V

    sput-object v0, Lcom/bytedance/sdk/openadsdk/core/ra$kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/ra;

    return-void
.end method

.method static synthetic kgy()Lcom/bytedance/sdk/openadsdk/core/ra;
    .locals 1

    .line 167
    sget-object v0, Lcom/bytedance/sdk/openadsdk/core/ra$kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/ra;

    return-object v0
.end method
