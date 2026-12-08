.class public abstract Lcom/bytedance/sdk/component/ahm/kgy/at;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;
    }
.end annotation


# instance fields
.field public ahm:Lcom/bytedance/sdk/component/rz/kgy/kgy;

.field public kgy:Lcom/bytedance/sdk/component/ahm/kgy/nu;

.field private rz:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private uq:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x7530

    .line 18
    iput-wide v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/at;->uq:J

    .line 25
    new-instance v0, Lcom/bytedance/sdk/component/rz/kgy/kgy;

    invoke-direct {v0}, Lcom/bytedance/sdk/component/rz/kgy/kgy;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/at;->ahm:Lcom/bytedance/sdk/component/rz/kgy/kgy;

    return-void
.end method


# virtual methods
.method public ahm()J
    .locals 2

    .line 32
    iget-wide v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/at;->uq:J

    return-wide v0
.end method

.method public abstract ct()Ljava/lang/String;
.end method

.method public abstract fi()Ljava/lang/String;
.end method

.method public abstract gf()I
.end method

.method public kgy()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 28
    iget-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/at;->rz:Ljava/util/List;

    return-object v0
.end method

.method public kgy(Lcom/bytedance/sdk/component/ahm/kgy/nu;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/bytedance/sdk/component/ahm/kgy/at;->kgy:Lcom/bytedance/sdk/component/ahm/kgy/nu;

    return-void
.end method

.method public abstract noq()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end method

.method public nu()Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;
    .locals 1

    .line 62
    new-instance v0, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;-><init>(Lcom/bytedance/sdk/component/ahm/kgy/at;)V

    return-object v0
.end method

.method public ra()Lcom/bytedance/sdk/component/ahm/kgy/twf;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public abstract rz()Ljava/lang/Object;
.end method

.method public abstract uq()Lcom/bytedance/sdk/component/ahm/kgy/yo;
.end method

.method public abstract yo()Lcom/bytedance/sdk/component/ahm/kgy/kgy;
.end method
