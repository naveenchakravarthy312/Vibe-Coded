.class public Lcom/bytedance/sdk/component/adexpress/ahm/twf;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;
    }
.end annotation


# instance fields
.field private ahm:Lcom/bytedance/sdk/component/adexpress/ahm/ct;

.field private at:I

.field private ay:I

.field private bmz:Ljava/lang/String;

.field private ct:I

.field private dg:Z

.field private fi:Ljava/lang/String;

.field private fpp:I

.field private fpz:I

.field private ft:Lorg/json/JSONObject;

.field private gf:Z

.field private gm:I

.field private ikw:I

.field private ioy:Ljava/lang/String;

.field private jpc:Z

.field private kgy:Lorg/json/JSONObject;

.field private kus:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private lqi:D

.field private final muf:Ljava/lang/String;

.field private final mw:Z

.field private noq:Ljava/lang/String;

.field private nu:J

.field private ra:I

.field private rz:Ljava/lang/String;

.field private sx:I

.field private twf:Ljava/lang/String;

.field private uf:Lorg/json/JSONObject;

.field private um:I

.field private uq:Lcom/bytedance/sdk/component/adexpress/ahm/gf;

.field private final uxe:Z

.field private vg:Z

.field private final vrj:Ljava/lang/String;

.field private vs:I

.field private wy:Lorg/json/JSONObject;

.field private xh:Ljava/lang/String;

.field private yo:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)V
    .locals 2

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->kgy:Lorg/json/JSONObject;

    .line 63
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->ahm(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)Lcom/bytedance/sdk/component/adexpress/ahm/ct;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/ct;

    .line 64
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->rz(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->rz:Ljava/lang/String;

    .line 65
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->uq(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)Lcom/bytedance/sdk/component/adexpress/ahm/gf;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->uq:Lcom/bytedance/sdk/component/adexpress/ahm/gf;

    .line 66
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->ct(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ct:I

    .line 67
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->noq(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->noq:Ljava/lang/String;

    .line 68
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->yo(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->yo:Ljava/lang/String;

    .line 69
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->fi(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->fi:Ljava/lang/String;

    .line 70
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->gf(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->gf:Z

    .line 71
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->ra(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ra:I

    .line 72
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->nu(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->nu:J

    .line 73
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->at(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->at:I

    .line 74
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->twf(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->twf:Ljava/lang/String;

    .line 75
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->kus(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->kus:Ljava/util/Map;

    .line 76
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->vs(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->vs:I

    .line 77
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->dg(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->dg:Z

    .line 78
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->xh(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->xh:Ljava/lang/String;

    .line 79
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->um(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->um:I

    .line 80
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->fpp(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->fpp:I

    .line 81
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->sx(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->sx:I

    .line 82
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->gm(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->gm:I

    .line 83
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->ay(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ay:I

    .line 84
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->ioy(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ioy:Ljava/lang/String;

    .line 85
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->lqi(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->lqi:D

    .line 86
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->fpz(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->fpz:I

    .line 87
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->jpc(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->jpc:Z

    .line 88
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->ft(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ft:Lorg/json/JSONObject;

    .line 89
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->wy(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->wy:Lorg/json/JSONObject;

    .line 90
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->uf(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->uf:Lorg/json/JSONObject;

    .line 91
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->vg(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->vg:Z

    .line 92
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->bmz(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->bmz:Ljava/lang/String;

    .line 93
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->ikw(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ikw:I

    .line 94
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->uxe(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->uxe:Z

    .line 95
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->muf(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->muf:Ljava/lang/String;

    .line 96
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->vrj(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->vrj:Ljava/lang/String;

    .line 97
    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->mw(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->mw:Z

    return-void
.end method


# virtual methods
.method public ahm()D
    .locals 2

    .line 105
    iget-wide v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->lqi:D

    return-wide v0
.end method

.method public at()I
    .locals 1

    .line 176
    iget v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->vs:I

    return v0
.end method

.method public ay()I
    .locals 1

    .line 220
    iget v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ay:I

    return v0
.end method

.method public ct()Lcom/bytedance/sdk/component/adexpress/ahm/gf;
    .locals 1

    .line 124
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->uq:Lcom/bytedance/sdk/component/adexpress/ahm/gf;

    return-object v0
.end method

.method public dg()I
    .locals 1

    .line 196
    iget v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->fpp:I

    return v0
.end method

.method public fi()Z
    .locals 1

    .line 152
    iget-boolean v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->gf:Z

    return v0
.end method

.method public fpp()Lorg/json/JSONObject;
    .locals 1

    .line 208
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->wy:Lorg/json/JSONObject;

    return-object v0
.end method

.method public fpz()I
    .locals 1

    .line 236
    iget v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ikw:I

    return v0
.end method

.method public ft()Ljava/lang/String;
    .locals 1

    .line 244
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->muf:Ljava/lang/String;

    return-object v0
.end method

.method public gf()J
    .locals 2

    .line 160
    iget-wide v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->nu:J

    return-wide v0
.end method

.method public gm()I
    .locals 1

    .line 216
    iget v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->gm:I

    return v0
.end method

.method public ioy()Z
    .locals 1

    .line 228
    iget-boolean v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->vg:Z

    return v0
.end method

.method public jpc()Z
    .locals 1

    .line 240
    iget-boolean v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->uxe:Z

    return v0
.end method

.method public kgy()Z
    .locals 1

    .line 101
    iget-boolean v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->jpc:Z

    return v0
.end method

.method public kus()Ljava/lang/String;
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->xh:Ljava/lang/String;

    return-object v0
.end method

.method public lqi()Ljava/lang/String;
    .locals 1

    .line 232
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->bmz:Ljava/lang/String;

    return-object v0
.end method

.method public noq()I
    .locals 1

    .line 128
    iget v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ct:I

    return v0
.end method

.method public nu()Ljava/util/Map;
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

    .line 172
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->kus:Ljava/util/Map;

    return-object v0
.end method

.method public ra()I
    .locals 1

    .line 164
    iget v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->at:I

    return v0
.end method

.method public rz()Lorg/json/JSONObject;
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->kgy:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/ct;

    if-eqz v0, :cond_0

    .line 114
    invoke-interface {v0}, Lcom/bytedance/sdk/component/adexpress/ahm/ct;->kgy()Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->kgy:Lorg/json/JSONObject;

    .line 116
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->kgy:Lorg/json/JSONObject;

    return-object v0
.end method

.method public sx()Lorg/json/JSONObject;
    .locals 1

    .line 212
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->uf:Lorg/json/JSONObject;

    return-object v0
.end method

.method public twf()Z
    .locals 1

    .line 180
    iget-boolean v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->dg:Z

    return v0
.end method

.method public uf()Z
    .locals 1

    .line 252
    iget-boolean v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->mw:Z

    return v0
.end method

.method public um()Lorg/json/JSONObject;
    .locals 1

    .line 204
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ft:Lorg/json/JSONObject;

    return-object v0
.end method

.method public uq()Ljava/lang/String;
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->rz:Ljava/lang/String;

    return-object v0
.end method

.method public vs()I
    .locals 1

    .line 192
    iget v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->um:I

    return v0
.end method

.method public wy()Ljava/lang/String;
    .locals 1

    .line 248
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->vrj:Ljava/lang/String;

    return-object v0
.end method

.method public xh()I
    .locals 1

    .line 200
    iget v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->sx:I

    return v0
.end method

.method public yo()I
    .locals 1

    .line 144
    iget v0, p0, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->fpz:I

    return v0
.end method
