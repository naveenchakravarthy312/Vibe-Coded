.class public Lcom/bytedance/sdk/openadsdk/core/fpp;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private ahm:Z

.field private kgy:Ljava/lang/String;

.field private final rz:Lcom/bytedance/sdk/openadsdk/core/model/ioy;


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/fpp;->rz:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-void
.end method


# virtual methods
.method public ahm()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/fpp;->kgy:Ljava/lang/String;

    return-object v0
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/fpp;->kgy:Ljava/lang/String;

    return-void
.end method

.method public kgy(Z)V
    .locals 0

    .line 21
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/fpp;->ahm:Z

    return-void
.end method

.method public kgy()Z
    .locals 1

    .line 17
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/fpp;->ahm:Z

    return v0
.end method
