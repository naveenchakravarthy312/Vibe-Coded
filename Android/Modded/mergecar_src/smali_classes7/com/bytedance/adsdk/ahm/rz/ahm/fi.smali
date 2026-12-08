.class public Lcom/bytedance/adsdk/ahm/rz/ahm/fi;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;
    }
.end annotation


# instance fields
.field private final ahm:Lcom/bytedance/adsdk/ahm/rz/kgy/fi;

.field private final kgy:Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;

.field private final rz:Lcom/bytedance/adsdk/ahm/rz/kgy/uq;

.field private final uq:Z


# direct methods
.method public constructor <init>(Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;Lcom/bytedance/adsdk/ahm/rz/kgy/fi;Lcom/bytedance/adsdk/ahm/rz/kgy/uq;Z)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/fi;->kgy:Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;

    .line 21
    iput-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/fi;->ahm:Lcom/bytedance/adsdk/ahm/rz/kgy/fi;

    .line 22
    iput-object p3, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/fi;->rz:Lcom/bytedance/adsdk/ahm/rz/kgy/uq;

    .line 23
    iput-boolean p4, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/fi;->uq:Z

    return-void
.end method


# virtual methods
.method public ahm()Lcom/bytedance/adsdk/ahm/rz/kgy/fi;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/fi;->ahm:Lcom/bytedance/adsdk/ahm/rz/kgy/fi;

    return-object v0
.end method

.method public kgy()Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/fi;->kgy:Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;

    return-object v0
.end method

.method public rz()Lcom/bytedance/adsdk/ahm/rz/kgy/uq;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/fi;->rz:Lcom/bytedance/adsdk/ahm/rz/kgy/uq;

    return-object v0
.end method

.method public uq()Z
    .locals 1

    .line 39
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/fi;->uq:Z

    return v0
.end method
