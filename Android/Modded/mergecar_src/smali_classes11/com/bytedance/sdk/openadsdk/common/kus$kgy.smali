.class public Lcom/bytedance/sdk/openadsdk/common/kus$kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/common/kus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "kgy"
.end annotation


# instance fields
.field private final ahm:Ljava/lang/String;

.field private ct:Z

.field private final kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

.field private noq:Lcom/bytedance/sdk/openadsdk/common/dg;

.field private final rz:Ljava/lang/Runnable;

.field private final uq:Lcom/bytedance/sdk/openadsdk/common/kgy$ahm;

.field private yo:Lcom/bytedance/sdk/openadsdk/common/kgy$kgy;


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;Ljava/lang/String;Ljava/lang/Runnable;Lcom/bytedance/sdk/openadsdk/common/kgy$ahm;)V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 31
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;->ct:Z

    const/4 v0, 0x0

    .line 32
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;->noq:Lcom/bytedance/sdk/openadsdk/common/dg;

    .line 33
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;->yo:Lcom/bytedance/sdk/openadsdk/common/kgy$kgy;

    .line 44
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    .line 45
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;->ahm:Ljava/lang/String;

    .line 46
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;->rz:Ljava/lang/Runnable;

    .line 47
    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;->uq:Lcom/bytedance/sdk/openadsdk/common/kgy$ahm;

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/common/kus$kgy;)Ljava/lang/String;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;->ahm:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic ct(Lcom/bytedance/sdk/openadsdk/common/kus$kgy;)Z
    .locals 0

    .line 23
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;->ct:Z

    return p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/common/kus$kgy;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    return-object p0
.end method

.method static synthetic noq(Lcom/bytedance/sdk/openadsdk/common/kus$kgy;)Lcom/bytedance/sdk/openadsdk/common/dg;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;->noq:Lcom/bytedance/sdk/openadsdk/common/dg;

    return-object p0
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/common/kus$kgy;)Ljava/lang/Runnable;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;->rz:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic uq(Lcom/bytedance/sdk/openadsdk/common/kus$kgy;)Lcom/bytedance/sdk/openadsdk/common/kgy$ahm;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;->uq:Lcom/bytedance/sdk/openadsdk/common/kgy$ahm;

    return-object p0
.end method

.method static synthetic yo(Lcom/bytedance/sdk/openadsdk/common/kus$kgy;)Lcom/bytedance/sdk/openadsdk/common/kgy$kgy;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;->yo:Lcom/bytedance/sdk/openadsdk/common/kgy$kgy;

    return-object p0
.end method


# virtual methods
.method public kgy(Lcom/bytedance/sdk/openadsdk/common/dg;)Lcom/bytedance/sdk/openadsdk/common/kus$kgy;
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;->noq:Lcom/bytedance/sdk/openadsdk/common/dg;

    return-object p0
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/common/kgy$kgy;)Lcom/bytedance/sdk/openadsdk/common/kus$kgy;
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;->yo:Lcom/bytedance/sdk/openadsdk/common/kgy$kgy;

    return-object p0
.end method

.method public kgy(Z)Lcom/bytedance/sdk/openadsdk/common/kus$kgy;
    .locals 0

    .line 52
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;->ct:Z

    return-object p0
.end method

.method public kgy()Lcom/bytedance/sdk/openadsdk/common/kus;
    .locals 2

    .line 76
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    if-eqz v0, :cond_2

    .line 77
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;->rz:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    .line 78
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/kus$kgy;->uq:Lcom/bytedance/sdk/openadsdk/common/kgy$ahm;

    if-eqz v0, :cond_0

    .line 79
    new-instance v0, Lcom/bytedance/sdk/openadsdk/common/kus;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/bytedance/sdk/openadsdk/common/kus;-><init>(Lcom/bytedance/sdk/openadsdk/common/kus$kgy;Lcom/bytedance/sdk/openadsdk/common/kus$1;)V

    return-object v0

    .line 78
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "SkipResultHandler cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 77
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Runnable finishAction cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 76
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "RewardFullContext cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
