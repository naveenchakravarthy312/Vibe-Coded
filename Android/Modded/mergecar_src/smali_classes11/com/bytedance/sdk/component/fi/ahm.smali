.class public Lcom/bytedance/sdk/component/fi/ahm;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field final ahm:Ljava/lang/String;

.field final ct:J

.field private fi:Ljava/io/File;

.field private final gf:Z

.field final kgy:I

.field final noq:J

.field private ra:[B

.field final rz:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final uq:Ljava/lang/String;

.field yo:Lcom/bytedance/sdk/component/ahm/kgy/ra;


# direct methods
.method public constructor <init>(ZILjava/lang/String;Ljava/util/Map;Ljava/lang/String;JJ)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZI",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "JJ)V"
        }
    .end annotation

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 54
    iput-object v0, p0, Lcom/bytedance/sdk/component/fi/ahm;->fi:Ljava/io/File;

    .line 56
    iput-object v0, p0, Lcom/bytedance/sdk/component/fi/ahm;->ra:[B

    .line 60
    iput-boolean p1, p0, Lcom/bytedance/sdk/component/fi/ahm;->gf:Z

    .line 61
    iput p2, p0, Lcom/bytedance/sdk/component/fi/ahm;->kgy:I

    .line 62
    iput-object p3, p0, Lcom/bytedance/sdk/component/fi/ahm;->ahm:Ljava/lang/String;

    .line 63
    iput-object p4, p0, Lcom/bytedance/sdk/component/fi/ahm;->rz:Ljava/util/Map;

    .line 64
    iput-object p5, p0, Lcom/bytedance/sdk/component/fi/ahm;->uq:Ljava/lang/String;

    .line 65
    iput-wide p6, p0, Lcom/bytedance/sdk/component/fi/ahm;->ct:J

    .line 66
    iput-wide p8, p0, Lcom/bytedance/sdk/component/fi/ahm;->noq:J

    return-void
.end method


# virtual methods
.method public ahm()Ljava/lang/String;
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/bytedance/sdk/component/fi/ahm;->ahm:Ljava/lang/String;

    return-object v0
.end method

.method public ct()Ljava/io/File;
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/bytedance/sdk/component/fi/ahm;->fi:Ljava/io/File;

    return-object v0
.end method

.method public kgy()I
    .locals 1

    .line 70
    iget v0, p0, Lcom/bytedance/sdk/component/fi/ahm;->kgy:I

    return v0
.end method

.method public kgy(Lcom/bytedance/sdk/component/ahm/kgy/ra;)V
    .locals 0

    .line 122
    iput-object p1, p0, Lcom/bytedance/sdk/component/fi/ahm;->yo:Lcom/bytedance/sdk/component/ahm/kgy/ra;

    return-void
.end method

.method public kgy(Ljava/io/File;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/bytedance/sdk/component/fi/ahm;->fi:Ljava/io/File;

    return-void
.end method

.method public kgy([B)V
    .locals 0

    .line 114
    iput-object p1, p0, Lcom/bytedance/sdk/component/fi/ahm;->ra:[B

    return-void
.end method

.method public noq()Z
    .locals 1

    .line 102
    iget-boolean v0, p0, Lcom/bytedance/sdk/component/fi/ahm;->gf:Z

    return v0
.end method

.method public rz()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 78
    iget-object v0, p0, Lcom/bytedance/sdk/component/fi/ahm;->rz:Ljava/util/Map;

    return-object v0
.end method

.method public uq()Ljava/lang/String;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/bytedance/sdk/component/fi/ahm;->uq:Ljava/lang/String;

    return-object v0
.end method

.method public yo()Lcom/bytedance/sdk/component/ahm/kgy/ra;
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/bytedance/sdk/component/fi/ahm;->yo:Lcom/bytedance/sdk/component/ahm/kgy/ra;

    return-object v0
.end method
