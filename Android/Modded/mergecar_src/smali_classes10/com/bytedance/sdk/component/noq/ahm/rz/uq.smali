.class public Lcom/bytedance/sdk/component/noq/ahm/rz/uq;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/noq/nu;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/bytedance/sdk/component/noq/nu;"
    }
.end annotation


# instance fields
.field private ahm:Ljava/lang/String;

.field private ct:I

.field private fi:Z

.field private gf:Z

.field private kgy:Ljava/lang/String;

.field private noq:I

.field private nu:I

.field private ra:Lcom/bytedance/sdk/component/noq/yo;

.field private rz:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private uq:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private yo:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ahm()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/uq;->rz:Ljava/lang/Object;

    return-object v0
.end method

.method public ct()Z
    .locals 1

    .line 97
    iget-boolean v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/uq;->fi:Z

    return v0
.end method

.method public kgy(Lcom/bytedance/sdk/component/noq/ahm/rz/rz;Ljava/lang/Object;)Lcom/bytedance/sdk/component/noq/ahm/rz/uq;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/sdk/component/noq/ahm/rz/rz;",
            "TT;)",
            "Lcom/bytedance/sdk/component/noq/ahm/rz/uq;"
        }
    .end annotation

    .line 43
    iput-object p2, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/uq;->rz:Ljava/lang/Object;

    .line 44
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/rz;->fi()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/uq;->kgy:Ljava/lang/String;

    .line 45
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/rz;->kgy()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/uq;->ahm:Ljava/lang/String;

    .line 46
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/rz;->ahm()I

    move-result p2

    iput p2, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/uq;->ct:I

    .line 47
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/rz;->rz()I

    move-result p2

    iput p2, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/uq;->noq:I

    .line 48
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/rz;->at()Z

    move-result p2

    iput-boolean p2, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/uq;->gf:Z

    .line 49
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/rz;->kus()Lcom/bytedance/sdk/component/noq/yo;

    move-result-object p2

    iput-object p2, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/uq;->ra:Lcom/bytedance/sdk/component/noq/yo;

    .line 50
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/rz;->vs()I

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/uq;->nu:I

    return-object p0
.end method

.method public kgy(Lcom/bytedance/sdk/component/noq/ahm/rz/rz;Ljava/lang/Object;Ljava/util/Map;Z)Lcom/bytedance/sdk/component/noq/ahm/rz/uq;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/sdk/component/noq/ahm/rz/rz;",
            "TT;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z)",
            "Lcom/bytedance/sdk/component/noq/ahm/rz/uq;"
        }
    .end annotation

    .line 55
    iput-object p3, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/uq;->yo:Ljava/util/Map;

    .line 56
    iput-boolean p4, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/uq;->fi:Z

    .line 57
    invoke-virtual {p0, p1, p2}, Lcom/bytedance/sdk/component/noq/ahm/rz/uq;->kgy(Lcom/bytedance/sdk/component/noq/ahm/rz/rz;Ljava/lang/Object;)Lcom/bytedance/sdk/component/noq/ahm/rz/uq;

    move-result-object p1

    return-object p1
.end method

.method public kgy()Ljava/lang/String;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/uq;->ahm:Ljava/lang/String;

    return-object v0
.end method

.method public kgy(Ljava/lang/Object;)V
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/uq;->rz:Ljava/lang/Object;

    iput-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/uq;->uq:Ljava/lang/Object;

    .line 80
    iput-object p1, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/uq;->rz:Ljava/lang/Object;

    return-void
.end method

.method public noq()Z
    .locals 1

    .line 101
    iget-boolean v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/uq;->gf:Z

    return v0
.end method

.method public rz()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/uq;->uq:Ljava/lang/Object;

    return-object v0
.end method

.method public uq()Ljava/util/Map;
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

    .line 93
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/uq;->yo:Ljava/util/Map;

    return-object v0
.end method

.method public yo()I
    .locals 1

    .line 110
    iget v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/uq;->nu:I

    return v0
.end method
