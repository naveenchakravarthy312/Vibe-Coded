.class public Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;


# instance fields
.field private ahm:Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/ahm;

.field private at:I

.field private ct:B

.field private fi:J

.field private gf:Ljava/lang/String;

.field protected kgy:Lorg/json/JSONObject;

.field private noq:J

.field private nu:Ljava/lang/String;

.field private ra:B

.field private rz:I

.field private uq:B

.field private yo:J


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/ahm;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->gf:Ljava/lang/String;

    .line 27
    iput-object p2, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->ahm:Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/ahm;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->gf:Ljava/lang/String;

    .line 22
    iput-object p2, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->kgy:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public ahm()B
    .locals 1

    .line 108
    iget-byte v0, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->ra:B

    return v0
.end method

.method public ahm(B)V
    .locals 0

    .line 123
    iput-byte p1, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->uq:B

    return-void
.end method

.method public ahm(I)V
    .locals 0

    .line 174
    iput p1, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->at:I

    return-void
.end method

.method public ahm(J)V
    .locals 0

    .line 148
    iput-wide p1, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->yo:J

    return-void
.end method

.method public ct()B
    .locals 1

    .line 191
    iget-byte v0, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->ct:B

    return v0
.end method

.method public fi()J
    .locals 2

    .line 153
    iget-wide v0, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->yo:J

    return-wide v0
.end method

.method public gf()I
    .locals 1

    .line 169
    iget v0, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->at:I

    return v0
.end method

.method public kgy()Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/ahm;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->ahm:Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/ahm;

    return-object v0
.end method

.method public kgy(B)V
    .locals 0

    .line 103
    iput-byte p1, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->ra:B

    return-void
.end method

.method public kgy(I)V
    .locals 0

    .line 217
    iput p1, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->rz:I

    return-void
.end method

.method public kgy(J)V
    .locals 0

    .line 138
    iput-wide p1, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->noq:J

    return-void
.end method

.method public declared-synchronized noq()Lorg/json/JSONObject;
    .locals 2

    monitor-enter p0

    .line 64
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->kgy:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->ahm:Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/ahm;

    if-eqz v0, :cond_0

    .line 65
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->nu()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/ahm;->kgy(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->kgy:Lorg/json/JSONObject;

    .line 67
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->kgy:Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public nu()Ljava/lang/String;
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->nu:Ljava/lang/String;

    return-object v0
.end method

.method public ra()I
    .locals 1

    .line 221
    iget v0, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->rz:I

    return v0
.end method

.method public rz()Ljava/lang/String;
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->gf:Ljava/lang/String;

    return-object v0
.end method

.method public rz(B)V
    .locals 0

    .line 186
    iput-byte p1, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->ct:B

    return-void
.end method

.method public rz(J)V
    .locals 0

    .line 158
    iput-wide p1, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->fi:J

    return-void
.end method

.method public uq()B
    .locals 1

    .line 118
    iget-byte v0, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->uq:B

    return v0
.end method

.method public yo()J
    .locals 2

    .line 143
    iget-wide v0, p0, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy/kgy;->noq:J

    return-wide v0
.end method
