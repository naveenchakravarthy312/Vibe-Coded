.class public final Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/component/ahm/kgy/nu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "kgy"
.end annotation


# instance fields
.field ahm:Lcom/bytedance/sdk/component/fi/kgy$ahm;

.field public ct:J

.field public fi:Ljava/util/concurrent/TimeUnit;

.field public final kgy:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/component/ahm/kgy/fi;",
            ">;"
        }
    .end annotation
.end field

.field public noq:Ljava/util/concurrent/TimeUnit;

.field public rz:J

.field public uq:Ljava/util/concurrent/TimeUnit;

.field public yo:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->kgy:Ljava/util/List;

    const-wide/16 v0, 0x2710

    .line 56
    iput-wide v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->rz:J

    .line 57
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iput-object v2, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->uq:Ljava/util/concurrent/TimeUnit;

    .line 58
    iput-wide v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->ct:J

    .line 59
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iput-object v2, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->noq:Ljava/util/concurrent/TimeUnit;

    .line 60
    iput-wide v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->yo:J

    .line 61
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iput-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->fi:Ljava/util/concurrent/TimeUnit;

    return-void
.end method

.method public constructor <init>(Lcom/bytedance/sdk/component/ahm/kgy/nu;)V
    .locals 3

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->kgy:Ljava/util/List;

    const-wide/16 v0, 0x2710

    .line 56
    iput-wide v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->rz:J

    .line 57
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iput-object v2, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->uq:Ljava/util/concurrent/TimeUnit;

    .line 58
    iput-wide v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->ct:J

    .line 59
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iput-object v2, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->noq:Ljava/util/concurrent/TimeUnit;

    .line 60
    iput-wide v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->yo:J

    .line 61
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iput-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->fi:Ljava/util/concurrent/TimeUnit;

    .line 72
    iget-wide v0, p1, Lcom/bytedance/sdk/component/ahm/kgy/nu;->ahm:J

    iput-wide v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->rz:J

    .line 73
    iget-object v0, p1, Lcom/bytedance/sdk/component/ahm/kgy/nu;->rz:Ljava/util/concurrent/TimeUnit;

    iput-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->uq:Ljava/util/concurrent/TimeUnit;

    .line 74
    iget-wide v0, p1, Lcom/bytedance/sdk/component/ahm/kgy/nu;->uq:J

    iput-wide v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->ct:J

    .line 75
    iget-object v0, p1, Lcom/bytedance/sdk/component/ahm/kgy/nu;->ct:Ljava/util/concurrent/TimeUnit;

    iput-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->noq:Ljava/util/concurrent/TimeUnit;

    .line 76
    iget-wide v0, p1, Lcom/bytedance/sdk/component/ahm/kgy/nu;->noq:J

    iput-wide v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->yo:J

    .line 77
    iget-object p1, p1, Lcom/bytedance/sdk/component/ahm/kgy/nu;->yo:Ljava/util/concurrent/TimeUnit;

    iput-object p1, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->fi:Ljava/util/concurrent/TimeUnit;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->kgy:Ljava/util/List;

    const-wide/16 v0, 0x2710

    .line 56
    iput-wide v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->rz:J

    .line 57
    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iput-object p1, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->uq:Ljava/util/concurrent/TimeUnit;

    .line 58
    iput-wide v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->ct:J

    .line 59
    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iput-object p1, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->noq:Ljava/util/concurrent/TimeUnit;

    .line 60
    iput-wide v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->yo:J

    .line 61
    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iput-object p1, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->fi:Ljava/util/concurrent/TimeUnit;

    return-void
.end method


# virtual methods
.method public ahm(JLjava/util/concurrent/TimeUnit;)Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;
    .locals 0

    .line 91
    iput-wide p1, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->ct:J

    .line 92
    iput-object p3, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->noq:Ljava/util/concurrent/TimeUnit;

    return-object p0
.end method

.method public kgy(JLjava/util/concurrent/TimeUnit;)Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;
    .locals 0

    .line 85
    iput-wide p1, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->rz:J

    .line 86
    iput-object p3, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->uq:Ljava/util/concurrent/TimeUnit;

    return-object p0
.end method

.method public kgy(Lcom/bytedance/sdk/component/ahm/kgy/fi;)Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->kgy:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public kgy(Lcom/bytedance/sdk/component/fi/kgy$ahm;)Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;
    .locals 0

    .line 112
    iput-object p1, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->ahm:Lcom/bytedance/sdk/component/fi/kgy$ahm;

    return-object p0
.end method

.method public kgy()Lcom/bytedance/sdk/component/ahm/kgy/nu;
    .locals 1

    .line 116
    invoke-static {p0}, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy;->kgy(Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;)Lcom/bytedance/sdk/component/ahm/kgy/nu;

    move-result-object v0

    return-object v0
.end method

.method public rz(JLjava/util/concurrent/TimeUnit;)Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;
    .locals 0

    .line 97
    iput-wide p1, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->yo:J

    .line 98
    iput-object p3, p0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->fi:Ljava/util/concurrent/TimeUnit;

    return-object p0
.end method
