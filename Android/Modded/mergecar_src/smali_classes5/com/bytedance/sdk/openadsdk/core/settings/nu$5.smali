.class Lcom/bytedance/sdk/openadsdk/core/settings/nu$5;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ikw()Lcom/bytedance/sdk/openadsdk/core/settings/noq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm<",
        "Lcom/bytedance/sdk/openadsdk/core/settings/noq;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/settings/nu;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/settings/nu;)V
    .locals 0

    .line 731
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu$5;->kgy:Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic ahm(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 731
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu$5;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/noq;

    move-result-object p1

    return-object p1
.end method

.method public kgy(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/noq;
    .locals 1

    .line 734
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/settings/noq;

    invoke-direct {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/noq;-><init>(Ljava/lang/String;)V

    return-object v0
.end method
