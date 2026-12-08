.class public Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field public ahm:Ljava/lang/String;

.field private final at:I

.field private ay:Z

.field public ct:I

.field private dg:Ljava/lang/String;

.field private fi:Ljava/lang/String;

.field private fpp:Ljava/lang/String;

.field private fpz:I

.field private ft:I

.field private gf:Z

.field private gm:Z

.field private ioy:I

.field private jpc:I

.field protected kgy:F

.field private kus:I

.field private lqi:I

.field private noq:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

.field private nu:Z

.field private ra:Z

.field public rz:I

.field private sx:J

.field private twf:I

.field private uf:I

.field private um:I

.field public final uq:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private vg:Lorg/json/JSONObject;

.field private vs:I

.field private wy:I

.field private xh:I

.field private yo:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;III)V
    .locals 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x32000

    .line 50
    iput v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->twf:I

    const/4 v0, 0x0

    .line 52
    iput v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->kus:I

    .line 53
    iput v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->vs:I

    const/high16 v1, -0x40800000    # -1.0f

    .line 65
    iput v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->kgy:F

    .line 78
    iput v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ioy:I

    .line 83
    iput v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->lqi:I

    .line 88
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->uq:Ljava/util/HashMap;

    const/16 v1, 0x2710

    .line 91
    iput v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->fpz:I

    .line 92
    iput v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->jpc:I

    .line 93
    iput v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ft:I

    .line 96
    iput v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->wy:I

    const/4 v0, 0x1

    .line 121
    iput v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ct:I

    .line 124
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->vg:Lorg/json/JSONObject;

    .line 42
    iput-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->fi:Ljava/lang/String;

    .line 43
    iput-object p2, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->noq:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    .line 44
    iput-object p3, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->yo:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    .line 45
    iput p4, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ioy:I

    .line 46
    iput p5, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->lqi:I

    .line 47
    iput p6, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->at:I

    return-void
.end method


# virtual methods
.method public ahm(I)V
    .locals 0

    .line 190
    iput p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->xh:I

    return-void
.end method

.method public ahm(Ljava/lang/String;)V
    .locals 0

    .line 182
    iput-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->dg:Ljava/lang/String;

    return-void
.end method

.method public ahm(Z)V
    .locals 0

    .line 415
    iput-boolean p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->gf:Z

    return-void
.end method

.method public ahm()Z
    .locals 2

    .line 112
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->uf:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public at()J
    .locals 2

    .line 234
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->kus()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 235
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->yo:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ct()J

    move-result-wide v0

    return-wide v0

    .line 237
    :cond_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->noq:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    if-eqz v0, :cond_1

    .line 238
    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ct()J

    move-result-wide v0

    return-wide v0

    :cond_1
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public ay()I
    .locals 1

    .line 372
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->wy:I

    return v0
.end method

.method public declared-synchronized ct(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    monitor-enter p0

    .line 339
    :try_start_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->uq:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public ct()Ljava/lang/String;
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->fi:Ljava/lang/String;

    return-object v0
.end method

.method public ct(I)V
    .locals 0

    .line 352
    iput p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->fpz:I

    return-void
.end method

.method public dg()Ljava/lang/String;
    .locals 1

    .line 305
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->kus()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 306
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->yo:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->nu()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 308
    :cond_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->noq:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    if-eqz v0, :cond_1

    .line 309
    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->nu()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public fi()I
    .locals 1

    .line 186
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->xh:I

    return v0
.end method

.method public fi(I)V
    .locals 0

    .line 376
    iput p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->wy:I

    return-void
.end method

.method public fpp()I
    .locals 1

    .line 348
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->fpz:I

    return v0
.end method

.method public fpz()Z
    .locals 1

    .line 419
    iget-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->gf:Z

    return v0
.end method

.method public ft()Ljava/io/File;
    .locals 3

    .line 431
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->xh()Ljava/lang/String;

    move-result-object v0

    .line 432
    iget-object v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->fi:Ljava/lang/String;

    if-eqz v1, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    .line 435
    :cond_0
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->fi:Ljava/lang/String;

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public gf()I
    .locals 1

    .line 194
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->um:I

    return v0
.end method

.method public gm()I
    .locals 1

    .line 364
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ft:I

    return v0
.end method

.method public ioy()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;
    .locals 1

    .line 388
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->noq:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    return-object v0
.end method

.method public jpc()Z
    .locals 1

    .line 427
    iget-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ra:Z

    return v0
.end method

.method public kgy(I)V
    .locals 0

    .line 105
    iput p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->uf:I

    return-void
.end method

.method public kgy(J)V
    .locals 0

    .line 222
    iput-wide p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->sx:J

    return-void
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 0

    .line 148
    iput-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->fi:Ljava/lang/String;

    return-void
.end method

.method public declared-synchronized kgy(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    monitor-enter p0

    .line 335
    :try_start_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->uq:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 336
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public kgy(Z)V
    .locals 0

    .line 230
    iput-boolean p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->gm:Z

    return-void
.end method

.method public kgy()Z
    .locals 3

    .line 109
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->uf:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    return v1
.end method

.method public kus()Z
    .locals 3

    .line 279
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->lqi:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->yo:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->nu()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 281
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v0, v2, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public lqi()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;
    .locals 1

    .line 396
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->yo:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    return-object v0
.end method

.method public noq()I
    .locals 1

    .line 160
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->kus()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 161
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->yo:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->vs()I

    move-result v0

    return v0

    .line 163
    :cond_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->noq:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    if-eqz v0, :cond_1

    .line 164
    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->vs()I

    move-result v0

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public noq(I)V
    .locals 0

    .line 360
    iput p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->jpc:I

    return-void
.end method

.method public nu()Z
    .locals 1

    .line 226
    iget-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->gm:Z

    return v0
.end method

.method public ra()J
    .locals 2

    .line 218
    iget-wide v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->sx:J

    return-wide v0
.end method

.method public rz()Lorg/json/JSONObject;
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->vg:Lorg/json/JSONObject;

    return-object v0
.end method

.method public rz(I)V
    .locals 0

    .line 198
    iput p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->um:I

    return-void
.end method

.method public rz(Ljava/lang/String;)V
    .locals 0

    .line 214
    iput-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->fpp:Ljava/lang/String;

    return-void
.end method

.method public rz(Z)V
    .locals 0

    .line 423
    iput-boolean p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ra:Z

    return-void
.end method

.method public sx()I
    .locals 1

    .line 356
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->jpc:I

    return v0
.end method

.method public twf()Z
    .locals 1

    .line 245
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->kus()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 246
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->yo:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->gm()Z

    move-result v0

    return v0

    .line 248
    :cond_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->noq:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    if-eqz v0, :cond_1

    .line 249
    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->gm()Z

    move-result v0

    return v0

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method public uf()I
    .locals 1

    .line 447
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->at:I

    return v0
.end method

.method public um()I
    .locals 1

    .line 327
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ioy:I

    return v0
.end method

.method public uq()I
    .locals 3

    .line 131
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->vg:Lorg/json/JSONObject;

    const-string v1, "pitaya_cache_size"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public uq(I)V
    .locals 0

    .line 268
    iput p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->rz:I

    return-void
.end method

.method public uq(Ljava/lang/String;)V
    .locals 0

    .line 260
    iput-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ahm:Ljava/lang/String;

    return-void
.end method

.method public uq(Z)V
    .locals 0

    .line 443
    iput-boolean p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->nu:Z

    return-void
.end method

.method public vs()F
    .locals 3

    .line 292
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->kgy:F

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v2, v0, v1

    if-eqz v2, :cond_0

    return v0

    .line 295
    :cond_0
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->kus()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 296
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->yo:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->fi()F

    move-result v0

    return v0

    .line 298
    :cond_1
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->noq:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    if-eqz v0, :cond_2

    .line 299
    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->fi()F

    move-result v0

    return v0

    :cond_2
    return v1
.end method

.method public wy()Z
    .locals 1

    .line 439
    iget-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->nu:Z

    return v0
.end method

.method public xh()Ljava/lang/String;
    .locals 1

    .line 316
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->kus()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 317
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->yo:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->kus()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 319
    :cond_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->noq:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    if-eqz v0, :cond_1

    .line 320
    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->kus()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public yo(I)V
    .locals 0

    .line 368
    iput p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ft:I

    return-void
.end method

.method public yo()Z
    .locals 1

    .line 170
    iget-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ay:Z

    return v0
.end method
