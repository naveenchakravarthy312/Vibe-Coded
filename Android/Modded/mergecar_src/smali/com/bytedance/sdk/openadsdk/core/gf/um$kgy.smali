.class final Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/core/gf/um;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "kgy"
.end annotation


# instance fields
.field private final ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;

.field private ct:Lcom/bytedance/sdk/openadsdk/core/gf/um$ahm;

.field private kgy:Z

.field private rz:Z

.field private final uq:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 3

    .line 201
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 202
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->kgy:Z

    .line 203
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/um$1;)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;

    .line 204
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->rz:Z

    .line 205
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->uq:Ljava/util/Set;

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/sdk/openadsdk/core/gf/um$1;)V
    .locals 0

    .line 201
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;-><init>()V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;
    .locals 0

    .line 201
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;

    return-object p0
.end method

.method private ahm()Z
    .locals 1

    .line 213
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;

    .line 214
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;->ahm(Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;

    .line 215
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;->rz(Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;Z)Z
    .locals 0

    .line 201
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->kgy:Z

    return p1
.end method

.method static synthetic ct(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)Z
    .locals 0

    .line 201
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->rz()Z

    move-result p0

    return p0
.end method

.method static synthetic fi(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)V
    .locals 0

    .line 201
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->uq()V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 201
    invoke-direct {p0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->kgy(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;ZZZ)V
    .locals 0

    .line 201
    invoke-direct {p0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->kgy(ZZZ)V

    return-void
.end method

.method private kgy(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2

    .line 225
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/um$ahm;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p2, p3, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um$ahm;-><init>(Ljava/lang/String;Ljava/lang/String;ZLcom/bytedance/sdk/openadsdk/core/gf/um$1;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->ct:Lcom/bytedance/sdk/openadsdk/core/gf/um$ahm;

    return-void
.end method

.method private kgy(ZZZ)V
    .locals 1

    const/4 v0, 0x0

    .line 233
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->kgy:Z

    .line 234
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->rz:Z

    .line 235
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->uq:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 236
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;

    invoke-static {v0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;ZZZ)V

    .line 237
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->uq()V

    return-void
.end method

.method private kgy()Z
    .locals 1

    .line 209
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->uq:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)Z
    .locals 0

    .line 201
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->rz:Z

    return p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;Z)Z
    .locals 0

    .line 201
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->rz:Z

    return p1
.end method

.method static synthetic noq(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)Ljava/util/Set;
    .locals 0

    .line 201
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->uq:Ljava/util/Set;

    return-object p0
.end method

.method private rz()Z
    .locals 1

    .line 219
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->kgy:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->rz:Z

    if-nez v0, :cond_0

    .line 221
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->kgy()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)Z
    .locals 0

    .line 201
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->kgy:Z

    return p0
.end method

.method private uq()V
    .locals 1

    const/4 v0, 0x0

    .line 229
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->ct:Lcom/bytedance/sdk/openadsdk/core/gf/um$ahm;

    return-void
.end method

.method static synthetic uq(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)Z
    .locals 0

    .line 201
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->ahm()Z

    move-result p0

    return p0
.end method

.method static synthetic yo(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)Lcom/bytedance/sdk/openadsdk/core/gf/um$ahm;
    .locals 0

    .line 201
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->ct:Lcom/bytedance/sdk/openadsdk/core/gf/um$ahm;

    return-object p0
.end method
