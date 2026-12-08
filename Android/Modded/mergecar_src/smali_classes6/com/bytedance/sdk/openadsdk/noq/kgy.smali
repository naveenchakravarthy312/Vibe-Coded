.class public Lcom/bytedance/sdk/openadsdk/noq/kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static volatile kgy:Lcom/bytedance/sdk/openadsdk/noq/kgy;


# instance fields
.field private ahm:Z

.field private at:[I

.field private ct:[I

.field private dg:Z

.field private fi:[I

.field private gf:[I

.field private kus:Z

.field private noq:[I

.field private nu:Z

.field private ra:Z

.field private rz:Z

.field private twf:Z

.field private uq:Z

.field private vs:I

.field private xh:Z

.field private yo:[I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/noq/kgy;->ahm()V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/noq/kgy;Z)Z
    .locals 0

    .line 8
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->xh:Z

    return p1
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/noq/kgy;[I)[I
    .locals 0

    .line 8
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->noq:[I

    return-object p1
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/noq/kgy;[Ljava/lang/String;)[I
    .locals 0

    .line 8
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/noq/kgy;->ahm([Ljava/lang/String;)[I

    move-result-object p0

    return-object p0
.end method

.method private ahm([Ljava/lang/String;)[I
    .locals 2

    .line 94
    array-length v0, p1

    const/4 v1, 0x0

    if-lez v0, :cond_0

    .line 95
    aget-object p1, p1, v1

    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/noq/kgy;->rz([Ljava/lang/String;)[I

    move-result-object p1

    return-object p1

    .line 97
    :cond_0
    new-array p1, v1, [I

    return-object p1
.end method

.method static synthetic ct(Lcom/bytedance/sdk/openadsdk/noq/kgy;Z)Z
    .locals 0

    .line 8
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->rz:Z

    return p1
.end method

.method static synthetic ct(Lcom/bytedance/sdk/openadsdk/noq/kgy;[I)[I
    .locals 0

    .line 8
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->fi:[I

    return-object p1
.end method

.method static synthetic fi(Lcom/bytedance/sdk/openadsdk/noq/kgy;Z)Z
    .locals 0

    .line 8
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->nu:Z

    return p1
.end method

.method static synthetic gf(Lcom/bytedance/sdk/openadsdk/noq/kgy;Z)Z
    .locals 0

    .line 8
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->twf:Z

    return p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/noq/kgy;I)I
    .locals 0

    .line 8
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->vs:I

    return p1
.end method

.method public static kgy()Lcom/bytedance/sdk/openadsdk/noq/kgy;
    .locals 2

    .line 33
    sget-object v0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/noq/kgy;

    if-nez v0, :cond_1

    .line 34
    const-class v0, Lcom/bytedance/sdk/openadsdk/core/rz;

    monitor-enter v0

    .line 35
    :try_start_0
    sget-object v1, Lcom/bytedance/sdk/openadsdk/noq/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/noq/kgy;

    if-nez v1, :cond_0

    .line 36
    new-instance v1, Lcom/bytedance/sdk/openadsdk/noq/kgy;

    invoke-direct {v1}, Lcom/bytedance/sdk/openadsdk/noq/kgy;-><init>()V

    sput-object v1, Lcom/bytedance/sdk/openadsdk/noq/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/noq/kgy;

    .line 38
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    .line 40
    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/noq/kgy;

    return-object v0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/noq/kgy;)Z
    .locals 0

    .line 8
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->kus:Z

    return p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/noq/kgy;Z)Z
    .locals 0

    .line 8
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->kus:Z

    return p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/noq/kgy;[Ljava/lang/String;)Z
    .locals 0

    .line 8
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/noq/kgy;->kgy([Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private kgy([Ljava/lang/String;)Z
    .locals 4

    .line 84
    array-length v0, p1

    const/4 v1, 0x2

    const-string v2, "session"

    const/4 v3, 0x1

    if-ne v0, v1, :cond_0

    .line 85
    aget-object p1, p1, v3

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 86
    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    if-ne v0, v3, :cond_1

    .line 87
    aget-object p1, p1, v1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_1
    return v1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/noq/kgy;[I)[I
    .locals 0

    .line 8
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->ct:[I

    return-object p1
.end method

.method static synthetic noq(Lcom/bytedance/sdk/openadsdk/noq/kgy;Z)Z
    .locals 0

    .line 8
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->uq:Z

    return p1
.end method

.method static synthetic noq(Lcom/bytedance/sdk/openadsdk/noq/kgy;[I)[I
    .locals 0

    .line 8
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->gf:[I

    return-object p1
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/noq/kgy;Z)Z
    .locals 0

    .line 8
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->dg:Z

    return p1
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/noq/kgy;[I)[I
    .locals 0

    .line 8
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->yo:[I

    return-object p1
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/noq/kgy;[Ljava/lang/String;)[I
    .locals 0

    .line 8
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/noq/kgy;->rz([Ljava/lang/String;)[I

    move-result-object p0

    return-object p0
.end method

.method private rz([Ljava/lang/String;)[I
    .locals 11

    .line 102
    array-length v0, p1

    new-array v1, v0, [I

    .line 104
    array-length v2, p1

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v6, p1, v4

    .line 106
    :try_start_0
    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    aput v6, v1, v5
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    if-gtz v6, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :catch_0
    move-exception v6

    .line 111
    const-string v7, "WOYolgidZ8OwS8VOiSWpJV4="

    const/16 v8, 0x6f

    const-string v9, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE4oUoTxO/Cg="

    const-string v10, "fessgRaubOSBScJRjQWlC1TgK5wE"

    invoke-static {v6, v9, v10, v7, v8}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    if-eq v5, v0, :cond_2

    .line 118
    new-array p1, v5, [I

    .line 119
    invoke-static {v1, v3, p1, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p1

    :cond_2
    return-object v1
.end method

.method static synthetic uq(Lcom/bytedance/sdk/openadsdk/noq/kgy;Z)Z
    .locals 0

    .line 8
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->ahm:Z

    return p1
.end method

.method static synthetic uq(Lcom/bytedance/sdk/openadsdk/noq/kgy;[I)[I
    .locals 0

    .line 8
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->at:[I

    return-object p1
.end method

.method static synthetic yo(Lcom/bytedance/sdk/openadsdk/noq/kgy;Z)Z
    .locals 0

    .line 8
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->ra:Z

    return p1
.end method


# virtual methods
.method public ahm()V
    .locals 2

    .line 44
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/kus;->ahm()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/bytedance/sdk/openadsdk/noq/kgy$1;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/noq/kgy$1;-><init>(Lcom/bytedance/sdk/openadsdk/noq/kgy;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public at()[I
    .locals 1

    .line 162
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->fi:[I

    return-object v0
.end method

.method public ct()Z
    .locals 1

    .line 134
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->dg:Z

    return v0
.end method

.method public dg()[I
    .locals 1

    .line 178
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->at:[I

    return-object v0
.end method

.method public fi()Z
    .locals 1

    .line 146
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->uq:Z

    return v0
.end method

.method public gf()[I
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->ct:[I

    return-object v0
.end method

.method public kus()Z
    .locals 1

    .line 170
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->ra:Z

    return v0
.end method

.method public noq()Z
    .locals 1

    .line 138
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->ahm:Z

    return v0
.end method

.method public nu()[I
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->yo:[I

    return-object v0
.end method

.method public ra()[I
    .locals 1

    .line 154
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->noq:[I

    return-object v0
.end method

.method public rz()Z
    .locals 1

    .line 126
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->kus:Z

    return v0
.end method

.method public twf()[I
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->gf:[I

    return-object v0
.end method

.method public um()Z
    .locals 1

    .line 186
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->xh:Z

    return v0
.end method

.method public uq()I
    .locals 1

    .line 130
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->vs:I

    return v0
.end method

.method public vs()Z
    .locals 1

    .line 174
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->nu:Z

    return v0
.end method

.method public xh()Z
    .locals 1

    .line 182
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->twf:Z

    return v0
.end method

.method public yo()Z
    .locals 1

    .line 142
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/noq/kgy;->rz:Z

    return v0
.end method
