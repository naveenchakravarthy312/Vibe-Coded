.class public Lcom/bytedance/sdk/openadsdk/core/ra/ahm;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/core/ra/ahm$kgy;
    }
.end annotation


# static fields
.field public static final kgy:Ljava/lang/Long;


# instance fields
.field private ahm:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 31
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    sput-object v0, Lcom/bytedance/sdk/openadsdk/core/ra/ahm;->kgy:Ljava/lang/Long;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 193
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/ra/ahm;->ahm:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/sdk/openadsdk/core/ra/ahm$1;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/ra/ahm;-><init>()V

    return-void
.end method

.method private dg()V
    .locals 2

    .line 196
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/ra/ahm;->kgy()Lcom/bytedance/sdk/openadsdk/core/ra/ahm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/ra/ahm;->ct()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 199
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/ra/ahm;->ahm:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_0
    return-void

    .line 202
    :cond_1
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/ApmHelper;->initAPM()V

    .line 206
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/lqi/ct;->ahm()V

    .line 208
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/gf/ra;->ahm()V

    .line 210
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;->kgy()Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;->ahm()V

    return-void
.end method

.method public static kgy()Lcom/bytedance/sdk/openadsdk/core/ra/ahm;
    .locals 1

    .line 51
    sget-object v0, Lcom/bytedance/sdk/openadsdk/core/ra/ahm$kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/ra/ahm;

    return-object v0
.end method


# virtual methods
.method public ahm()V
    .locals 2

    .line 65
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ahm()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->xrn()Ljava/lang/String;

    move-result-object v0

    .line 66
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 67
    const-string v1, "true"

    invoke-static {v1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    .line 68
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/ra/ahm;->kgy(I)V

    return-void

    .line 69
    :cond_0
    const-string v1, "false"

    invoke-static {v1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 70
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/ra/ahm;->kgy(I)V

    :cond_1
    return-void
.end method

.method public ahm(I)V
    .locals 2

    .line 109
    const-string v0, "user_compliance_status"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v1, "sp_compliance_file"

    invoke-static {v1, v0, p1}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)V

    return-void
.end method

.method public at()Z
    .locals 3

    .line 135
    const-string v0, "user_compliance_status"

    const/4 v1, -0x1

    const-string v2, "sp_compliance_file"

    invoke-static {v2, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public ct()Z
    .locals 1

    .line 90
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/ra/ahm;->uq()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/ra/ahm;->noq()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/ra/ahm;->gf()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public fi()I
    .locals 3

    .line 113
    const-string v0, "user_compliance_status"

    const/4 v1, -0x1

    const-string v2, "sp_compliance_file"

    invoke-static {v2, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public gf()Z
    .locals 3

    .line 118
    const-string v0, "user_compliance_status"

    const/4 v1, -0x1

    const-string v2, "sp_compliance_file"

    invoke-static {v2, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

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

.method public kgy(I)V
    .locals 2

    .line 60
    const-string v0, "app_reg"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v1, "sp_compliance_file"

    invoke-static {v1, v0, p1}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)V

    return-void
.end method

.method public kgy(J)V
    .locals 1

    .line 140
    const-string v0, "allow_req_time"

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string p2, "sp_compliance_file"

    invoke-static {p2, v0, p1}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/ra/uq;Z)V
    .locals 2

    .line 156
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/ra/rz;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/core/ra/rz;-><init>()V

    .line 157
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/ra/ahm$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/ra/ahm$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/ra/ahm;Lcom/bytedance/sdk/openadsdk/core/ra/uq;Z)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ra/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/ra/uq;)V

    .line 177
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/ra/rz;->kgy()V

    return-void
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 2

    .line 150
    const-string v0, "sp_compliance_file"

    const-string v1, "user_compliance_status_reason"

    invoke-static {v0, v1, p1}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public kus()V
    .locals 1

    .line 185
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/ra/ahm;->kgy()Lcom/bytedance/sdk/openadsdk/core/ra/ahm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/ra/ahm;->ahm()V

    return-void
.end method

.method public noq()Z
    .locals 3

    .line 98
    const-string v0, "app_reg"

    const/4 v1, -0x1

    const-string v2, "sp_compliance_file"

    invoke-static {v2, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public nu()Z
    .locals 3

    .line 129
    const-string v0, "user_compliance_status"

    const/4 v1, -0x1

    const-string v2, "sp_compliance_file"

    invoke-static {v2, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public ra()Z
    .locals 3

    .line 124
    const-string v0, "sp_compliance_file"

    const-string v1, "user_compliance_status"

    const/4 v2, -0x1

    invoke-static {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v2, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public rz()I
    .locals 3

    .line 76
    const-string v0, "app_reg"

    const/4 v1, -0x1

    const-string v2, "sp_compliance_file"

    invoke-static {v2, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public twf()J
    .locals 4

    .line 145
    sget-object v0, Lcom/bytedance/sdk/openadsdk/core/ra/ahm;->kgy:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-string v2, "sp_compliance_file"

    const-string v3, "allow_req_time"

    invoke-static {v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public uq()Z
    .locals 4

    .line 81
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/ra/ahm;->twf()J

    move-result-wide v0

    .line 83
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/ra/ahm;->at()Z

    move-result v2

    if-eqz v2, :cond_0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long v0, v2, v0

    if-gez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public vs()V
    .locals 0

    .line 190
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/ra/ahm;->dg()V

    return-void
.end method

.method public yo()Z
    .locals 3

    .line 104
    const-string v0, "sp_compliance_file"

    const-string v1, "app_reg"

    const/4 v2, -0x1

    invoke-static {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v2, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
