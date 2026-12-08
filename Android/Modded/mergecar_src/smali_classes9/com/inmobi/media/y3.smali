.class public abstract Lcom/inmobi/media/y3;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/zs;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/u3;)V
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iget-object p1, p1, Lcom/inmobi/media/u3;->a:Lcom/inmobi/media/v3;

    .line 3
    iget-object v0, p1, Lcom/inmobi/media/v3;->b:Lcom/inmobi/media/core/config/models/AdConfig;

    .line 4
    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getTimeouts()Lcom/inmobi/unification/sdk/model/initialization/TimeoutConfigurations;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/unification/sdk/model/initialization/TimeoutConfigurations;->a0()Lcom/inmobi/unification/sdk/model/initialization/TimeoutConfigurations$MediationConfig;

    move-result-object v0

    .line 5
    iget-object p1, p1, Lcom/inmobi/media/v3;->a:Lcom/inmobi/media/t20;

    .line 6
    iget-object p1, p1, Lcom/inmobi/media/t20;->h:Ljava/lang/String;

    .line 7
    sget-object v1, Lcom/inmobi/media/l80;->b:Ljava/lang/String;

    .line 8
    const-string v2, "native"

    invoke-static {v0, p1, v2, v1}, Lcom/inmobi/media/ys;->a(Lcom/inmobi/unification/sdk/model/initialization/TimeoutConfigurations$MediationConfig;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/inmobi/media/zs;

    move-result-object p1

    iput-object p1, p0, Lcom/inmobi/media/y3;->a:Lcom/inmobi/media/zs;

    return-void
.end method


# virtual methods
.method public abstract a()V
.end method

.method public abstract b()V
.end method

.method public c()V
    .locals 0

    return-void
.end method

.method public abstract d()V
.end method

.method public abstract e()V
.end method

.method public f()V
    .locals 0

    return-void
.end method
