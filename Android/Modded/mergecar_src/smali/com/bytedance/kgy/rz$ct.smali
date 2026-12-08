.class public abstract Lcom/bytedance/kgy/rz$ct;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/kgy/rz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "ct"
.end annotation


# instance fields
.field private final ahm:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private at:Z

.field private ct:Lcom/bytedance/kgy/rz$kgy;

.field private fi:Z

.field private gf:J

.field private final kgy:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Class<",
            "+",
            "Lcom/bytedance/kgy/kgy;",
            ">;",
            "Lcom/bytedance/kgy/ahm<",
            "+",
            "Lcom/bytedance/kgy/kgy;",
            ">;>;"
        }
    .end annotation
.end field

.field private noq:Z

.field private nu:I

.field private ra:I

.field private final rz:Ljava/lang/String;

.field private uq:Z

.field private yo:Lcom/bytedance/kgy/rz$uq;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/kgy/rz$ct;->kgy:Ljava/util/HashMap;

    .line 57
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/kgy/rz$ct;->ahm:Ljava/util/HashSet;

    const-wide/16 v0, 0xbb8

    .line 64
    iput-wide v0, p0, Lcom/bytedance/kgy/rz$ct;->gf:J

    const/4 v0, 0x2

    .line 65
    iput v0, p0, Lcom/bytedance/kgy/rz$ct;->ra:I

    const/4 v0, 0x0

    .line 67
    iput-boolean v0, p0, Lcom/bytedance/kgy/rz$ct;->at:Z

    .line 70
    iput-object p1, p0, Lcom/bytedance/kgy/rz$ct;->rz:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public ahm()Lcom/bytedance/kgy/rz$uq;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/bytedance/kgy/rz$ct;->yo:Lcom/bytedance/kgy/rz$uq;

    return-object v0
.end method

.method public ahm(I)V
    .locals 1

    .line 181
    iget-boolean v0, p0, Lcom/bytedance/kgy/rz$ct;->uq:Z

    if-eqz v0, :cond_0

    return-void

    .line 184
    :cond_0
    iput p1, p0, Lcom/bytedance/kgy/rz$ct;->nu:I

    return-void
.end method

.method public final ahm(Z)V
    .locals 0

    .line 138
    iput-boolean p1, p0, Lcom/bytedance/kgy/rz$ct;->uq:Z

    return-void
.end method

.method public final ct()Lcom/bytedance/kgy/rz$kgy;
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/bytedance/kgy/rz$ct;->ct:Lcom/bytedance/kgy/rz$kgy;

    return-object v0
.end method

.method public fi()J
    .locals 2

    .line 157
    iget-wide v0, p0, Lcom/bytedance/kgy/rz$ct;->gf:J

    return-wide v0
.end method

.method public gf()I
    .locals 1

    .line 169
    iget v0, p0, Lcom/bytedance/kgy/rz$ct;->ra:I

    return v0
.end method

.method public kgy(I)Lcom/bytedance/kgy/rz$ct;
    .locals 1

    .line 173
    iget-boolean v0, p0, Lcom/bytedance/kgy/rz$ct;->uq:Z

    if-eqz v0, :cond_0

    return-object p0

    .line 176
    :cond_0
    iput p1, p0, Lcom/bytedance/kgy/rz$ct;->ra:I

    return-object p0
.end method

.method public kgy(J)Lcom/bytedance/kgy/rz$ct;
    .locals 1

    .line 161
    iget-boolean v0, p0, Lcom/bytedance/kgy/rz$ct;->uq:Z

    if-eqz v0, :cond_0

    return-object p0

    .line 164
    :cond_0
    iput-wide p1, p0, Lcom/bytedance/kgy/rz$ct;->gf:J

    return-object p0
.end method

.method public final kgy(Lcom/bytedance/kgy/rz$kgy;)Lcom/bytedance/kgy/rz$ct;
    .locals 1

    .line 100
    iget-boolean v0, p0, Lcom/bytedance/kgy/rz$ct;->uq:Z

    if-eqz v0, :cond_0

    return-object p0

    .line 103
    :cond_0
    iput-object p1, p0, Lcom/bytedance/kgy/rz$ct;->ct:Lcom/bytedance/kgy/rz$kgy;

    return-object p0
.end method

.method public final kgy(Lcom/bytedance/kgy/rz$uq;)Lcom/bytedance/kgy/rz$ct;
    .locals 1

    .line 80
    iget-boolean v0, p0, Lcom/bytedance/kgy/rz$ct;->uq:Z

    if-eqz v0, :cond_0

    return-object p0

    .line 83
    :cond_0
    iput-object p1, p0, Lcom/bytedance/kgy/rz$ct;->yo:Lcom/bytedance/kgy/rz$uq;

    return-object p0
.end method

.method public final kgy(Ljava/lang/Class;Lcom/bytedance/kgy/ahm;)Lcom/bytedance/kgy/rz$ct;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcom/bytedance/kgy/kgy;",
            ">;",
            "Lcom/bytedance/kgy/ahm<",
            "+",
            "Lcom/bytedance/kgy/kgy;",
            ">;)",
            "Lcom/bytedance/kgy/rz$ct;"
        }
    .end annotation

    .line 108
    iget-boolean v0, p0, Lcom/bytedance/kgy/rz$ct;->uq:Z

    if-nez v0, :cond_2

    if-eqz p1, :cond_2

    if-nez p2, :cond_0

    goto :goto_0

    .line 111
    :cond_0
    invoke-virtual {p2}, Lcom/bytedance/kgy/ahm;->ct()Ljava/lang/String;

    move-result-object v0

    .line 112
    iget-object v1, p0, Lcom/bytedance/kgy/rz$ct;->ahm:Ljava/util/HashSet;

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 116
    :cond_1
    iget-object v1, p0, Lcom/bytedance/kgy/rz$ct;->ahm:Ljava/util/HashSet;

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 117
    iget-object v0, p0, Lcom/bytedance/kgy/rz$ct;->kgy:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    :goto_0
    return-object p0
.end method

.method public final kgy(Z)Lcom/bytedance/kgy/rz$ct;
    .locals 1

    .line 130
    iget-boolean v0, p0, Lcom/bytedance/kgy/rz$ct;->uq:Z

    if-eqz v0, :cond_0

    return-object p0

    .line 133
    :cond_0
    iput-boolean p1, p0, Lcom/bytedance/kgy/rz$ct;->noq:Z

    return-object p0
.end method

.method public abstract kgy()Z
.end method

.method public final noq()Ljava/util/HashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/Class<",
            "+",
            "Lcom/bytedance/kgy/kgy;",
            ">;",
            "Lcom/bytedance/kgy/ahm<",
            "+",
            "Lcom/bytedance/kgy/kgy;",
            ">;>;"
        }
    .end annotation

    .line 122
    iget-object v0, p0, Lcom/bytedance/kgy/rz$ct;->kgy:Ljava/util/HashMap;

    return-object v0
.end method

.method public ra()Z
    .locals 1

    .line 188
    iget-boolean v0, p0, Lcom/bytedance/kgy/rz$ct;->at:Z

    return v0
.end method

.method public rz()I
    .locals 1

    .line 88
    iget v0, p0, Lcom/bytedance/kgy/rz$ct;->nu:I

    return v0
.end method

.method public final rz(Z)Lcom/bytedance/kgy/rz$ct;
    .locals 1

    .line 149
    iget-boolean v0, p0, Lcom/bytedance/kgy/rz$ct;->uq:Z

    if-eqz v0, :cond_0

    return-object p0

    .line 152
    :cond_0
    iput-boolean p1, p0, Lcom/bytedance/kgy/rz$ct;->fi:Z

    return-object p0
.end method

.method public uq(Z)Lcom/bytedance/kgy/rz$ct;
    .locals 1

    .line 192
    iget-boolean v0, p0, Lcom/bytedance/kgy/rz$ct;->uq:Z

    if-eqz v0, :cond_0

    return-object p0

    .line 195
    :cond_0
    iput-boolean p1, p0, Lcom/bytedance/kgy/rz$ct;->at:Z

    return-object p0
.end method

.method public final uq()Ljava/lang/String;
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/bytedance/kgy/rz$ct;->rz:Ljava/lang/String;

    return-object v0
.end method

.method public final yo()Z
    .locals 1

    .line 126
    iget-boolean v0, p0, Lcom/bytedance/kgy/rz$ct;->noq:Z

    return v0
.end method
