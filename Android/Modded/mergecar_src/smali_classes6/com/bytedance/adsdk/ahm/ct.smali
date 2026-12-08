.class public Lcom/bytedance/adsdk/ahm/ct;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static ahm:Z = false

.field private static volatile at:Lcom/bytedance/adsdk/ahm/uq/yo; = null

.field private static ct:[Ljava/lang/String; = null

.field private static fi:I = 0x0

.field private static gf:Lcom/bytedance/adsdk/ahm/uq/noq; = null

.field public static kgy:Z = false

.field private static noq:[J = null

.field private static volatile nu:Lcom/bytedance/adsdk/ahm/uq/fi; = null

.field private static ra:Lcom/bytedance/adsdk/ahm/uq/ct; = null

.field private static rz:Z = true

.field private static uq:Z = true

.field private static yo:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static ahm(Ljava/lang/String;)F
    .locals 4

    .line 71
    sget v0, Lcom/bytedance/adsdk/ahm/ct;->fi:I

    const/4 v1, 0x0

    if-lez v0, :cond_0

    add-int/lit8 v0, v0, -0x1

    .line 72
    sput v0, Lcom/bytedance/adsdk/ahm/ct;->fi:I

    return v1

    .line 75
    :cond_0
    sget-boolean v0, Lcom/bytedance/adsdk/ahm/ct;->ahm:Z

    if-nez v0, :cond_1

    return v1

    .line 78
    :cond_1
    sget v0, Lcom/bytedance/adsdk/ahm/ct;->yo:I

    add-int/lit8 v0, v0, -0x1

    .line 79
    sput v0, Lcom/bytedance/adsdk/ahm/ct;->yo:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_3

    .line 82
    sget-object v1, Lcom/bytedance/adsdk/ahm/ct;->ct:[Ljava/lang/String;

    aget-object v0, v1, v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 86
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 87
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sget-object p0, Lcom/bytedance/adsdk/ahm/ct;->noq:[J

    sget v2, Lcom/bytedance/adsdk/ahm/ct;->yo:I

    aget-wide v2, p0, v2

    sub-long/2addr v0, v2

    long-to-float p0, v0

    const v0, 0x49742400    # 1000000.0f

    div-float/2addr p0, v0

    return p0

    .line 83
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unbalanced trace call "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ". Expected "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v1, Lcom/bytedance/adsdk/ahm/ct;->ct:[Ljava/lang/String;

    sget v2, Lcom/bytedance/adsdk/ahm/ct;->yo:I

    aget-object v1, v1, v2

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "."

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 80
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Can\'t end trace section. There are none."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static ahm(Landroid/content/Context;)Lcom/bytedance/adsdk/ahm/uq/yo;
    .locals 3

    .line 114
    sget-boolean v0, Lcom/bytedance/adsdk/ahm/ct;->rz:Z

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 117
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 118
    sget-object v0, Lcom/bytedance/adsdk/ahm/ct;->at:Lcom/bytedance/adsdk/ahm/uq/yo;

    if-nez v0, :cond_3

    .line 120
    const-class v0, Lcom/bytedance/adsdk/ahm/uq/yo;

    monitor-enter v0

    .line 121
    :try_start_0
    sget-object v1, Lcom/bytedance/adsdk/ahm/ct;->at:Lcom/bytedance/adsdk/ahm/uq/yo;

    if-nez v1, :cond_2

    .line 123
    new-instance v1, Lcom/bytedance/adsdk/ahm/uq/yo;

    sget-object v2, Lcom/bytedance/adsdk/ahm/ct;->ra:Lcom/bytedance/adsdk/ahm/uq/ct;

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    new-instance v2, Lcom/bytedance/adsdk/ahm/ct$1;

    invoke-direct {v2, p0}, Lcom/bytedance/adsdk/ahm/ct$1;-><init>(Landroid/content/Context;)V

    :goto_0
    invoke-direct {v1, v2}, Lcom/bytedance/adsdk/ahm/uq/yo;-><init>(Lcom/bytedance/adsdk/ahm/uq/ct;)V

    sput-object v1, Lcom/bytedance/adsdk/ahm/ct;->at:Lcom/bytedance/adsdk/ahm/uq/yo;

    .line 129
    :cond_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    :cond_3
    return-object v0
.end method

.method public static kgy(Landroid/content/Context;)Lcom/bytedance/adsdk/ahm/uq/fi;
    .locals 3

    .line 100
    sget-object v0, Lcom/bytedance/adsdk/ahm/ct;->nu:Lcom/bytedance/adsdk/ahm/uq/fi;

    if-nez v0, :cond_2

    .line 102
    const-class v0, Lcom/bytedance/adsdk/ahm/uq/fi;

    monitor-enter v0

    .line 103
    :try_start_0
    sget-object v1, Lcom/bytedance/adsdk/ahm/ct;->nu:Lcom/bytedance/adsdk/ahm/uq/fi;

    if-nez v1, :cond_1

    .line 105
    new-instance v1, Lcom/bytedance/adsdk/ahm/uq/fi;

    invoke-static {p0}, Lcom/bytedance/adsdk/ahm/ct;->ahm(Landroid/content/Context;)Lcom/bytedance/adsdk/ahm/uq/yo;

    move-result-object p0

    sget-object v2, Lcom/bytedance/adsdk/ahm/ct;->gf:Lcom/bytedance/adsdk/ahm/uq/noq;

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/bytedance/adsdk/ahm/uq/ahm;

    invoke-direct {v2}, Lcom/bytedance/adsdk/ahm/uq/ahm;-><init>()V

    :goto_0
    invoke-direct {v1, p0, v2}, Lcom/bytedance/adsdk/ahm/uq/fi;-><init>(Lcom/bytedance/adsdk/ahm/uq/yo;Lcom/bytedance/adsdk/ahm/uq/noq;)V

    sput-object v1, Lcom/bytedance/adsdk/ahm/ct;->nu:Lcom/bytedance/adsdk/ahm/uq/fi;

    .line 107
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    :cond_2
    return-object v0
.end method

.method public static kgy(Ljava/lang/String;)V
    .locals 4

    .line 57
    sget-boolean v0, Lcom/bytedance/adsdk/ahm/ct;->ahm:Z

    if-nez v0, :cond_0

    return-void

    .line 60
    :cond_0
    sget v0, Lcom/bytedance/adsdk/ahm/ct;->yo:I

    const/16 v1, 0x14

    if-ne v0, v1, :cond_1

    .line 61
    sget p0, Lcom/bytedance/adsdk/ahm/ct;->fi:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lcom/bytedance/adsdk/ahm/ct;->fi:I

    return-void

    .line 64
    :cond_1
    sget-object v1, Lcom/bytedance/adsdk/ahm/ct;->ct:[Ljava/lang/String;

    aput-object p0, v1, v0

    .line 65
    sget-object v1, Lcom/bytedance/adsdk/ahm/ct;->noq:[J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    aput-wide v2, v1, v0

    .line 66
    invoke-static {p0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 67
    sget p0, Lcom/bytedance/adsdk/ahm/ct;->yo:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lcom/bytedance/adsdk/ahm/ct;->yo:I

    return-void
.end method

.method public static kgy()Z
    .locals 1

    .line 139
    sget-boolean v0, Lcom/bytedance/adsdk/ahm/ct;->uq:Z

    return v0
.end method
