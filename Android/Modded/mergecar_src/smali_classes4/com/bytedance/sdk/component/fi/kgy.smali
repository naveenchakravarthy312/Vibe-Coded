.class public Lcom/bytedance/sdk/component/fi/kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/component/fi/kgy$ahm;,
        Lcom/bytedance/sdk/component/fi/kgy$rz;,
        Lcom/bytedance/sdk/component/fi/kgy$kgy;
    }
.end annotation


# static fields
.field private static ahm:Lcom/bytedance/sdk/component/fi/kgy$rz;

.field private static kgy:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ct;


# instance fields
.field private rz:Lcom/bytedance/sdk/component/ahm/kgy/nu;


# direct methods
.method private constructor <init>(Lcom/bytedance/sdk/component/fi/kgy$kgy;)V
    .locals 4

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;

    invoke-direct {v0}, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;-><init>()V

    iget v1, p1, Lcom/bytedance/sdk/component/fi/kgy$kgy;->kgy:I

    int-to-long v1, v1

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 35
    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->kgy(JLjava/util/concurrent/TimeUnit;)Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;

    move-result-object v0

    iget v1, p1, Lcom/bytedance/sdk/component/fi/kgy$kgy;->rz:I

    int-to-long v1, v1

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 36
    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->rz(JLjava/util/concurrent/TimeUnit;)Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;

    move-result-object v0

    iget v1, p1, Lcom/bytedance/sdk/component/fi/kgy$kgy;->ahm:I

    int-to-long v1, v1

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 37
    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->ahm(JLjava/util/concurrent/TimeUnit;)Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;

    move-result-object v0

    .line 39
    iget-object v1, p1, Lcom/bytedance/sdk/component/fi/kgy$kgy;->ct:Ljava/util/List;

    if-eqz v1, :cond_0

    iget-object v1, p1, Lcom/bytedance/sdk/component/fi/kgy$kgy;->ct:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    .line 40
    iget-object v1, p1, Lcom/bytedance/sdk/component/fi/kgy$kgy;->ct:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/sdk/component/ahm/kgy/fi;

    .line 41
    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->kgy(Lcom/bytedance/sdk/component/ahm/kgy/fi;)Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;

    goto :goto_0

    .line 44
    :cond_0
    invoke-static {p1}, Lcom/bytedance/sdk/component/fi/kgy$kgy;->kgy(Lcom/bytedance/sdk/component/fi/kgy$kgy;)Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 45
    invoke-static {p1}, Lcom/bytedance/sdk/component/fi/kgy$kgy;->kgy(Lcom/bytedance/sdk/component/fi/kgy$kgy;)Landroid/os/Bundle;

    .line 48
    :cond_1
    invoke-static {p1}, Lcom/bytedance/sdk/component/fi/kgy$kgy;->ahm(Lcom/bytedance/sdk/component/fi/kgy$kgy;)Ljava/util/Set;

    .line 50
    iget-object p1, p1, Lcom/bytedance/sdk/component/fi/kgy$kgy;->uq:Lcom/bytedance/sdk/component/fi/kgy$ahm;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->kgy(Lcom/bytedance/sdk/component/fi/kgy$ahm;)Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;

    .line 52
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->kgy()Lcom/bytedance/sdk/component/ahm/kgy/nu;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/component/fi/kgy;->rz:Lcom/bytedance/sdk/component/ahm/kgy/nu;

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/sdk/component/fi/kgy$kgy;Lcom/bytedance/sdk/component/fi/kgy$1;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/component/fi/kgy;-><init>(Lcom/bytedance/sdk/component/fi/kgy$kgy;)V

    return-void
.end method

.method public static ct()Z
    .locals 1

    .line 86
    sget-object v0, Lcom/bytedance/sdk/component/fi/kgy;->kgy:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ct;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 89
    :cond_0
    invoke-interface {v0}, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ct;->kgy()Z

    move-result v0

    return v0
.end method

.method public static kgy()V
    .locals 1

    .line 60
    sget-object v0, Lcom/bytedance/sdk/component/fi/rz/uq$kgy;->kgy:Lcom/bytedance/sdk/component/fi/rz/uq$kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/component/fi/rz/uq;->kgy(Lcom/bytedance/sdk/component/fi/rz/uq$kgy;)V

    return-void
.end method

.method public static kgy(Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ct;)V
    .locals 0

    .line 93
    sput-object p0, Lcom/bytedance/sdk/component/fi/kgy;->kgy:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ct;

    return-void
.end method

.method public static kgy(Lcom/bytedance/sdk/component/fi/kgy$rz;)V
    .locals 0

    .line 120
    sput-object p0, Lcom/bytedance/sdk/component/fi/kgy;->ahm:Lcom/bytedance/sdk/component/fi/kgy$rz;

    return-void
.end method

.method public static kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ZII)V
    .locals 9

    .line 105
    sget-object v0, Lcom/bytedance/sdk/component/fi/kgy;->ahm:Lcom/bytedance/sdk/component/fi/kgy$rz;

    if-nez v0, :cond_0

    return-void

    :cond_0
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    move v7, p6

    move/from16 v8, p7

    .line 108
    invoke-interface/range {v0 .. v8}, Lcom/bytedance/sdk/component/fi/kgy$rz;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ZII)V

    return-void
.end method

.method public static noq()Z
    .locals 1

    .line 99
    sget-object v0, Lcom/bytedance/sdk/component/fi/kgy;->ahm:Lcom/bytedance/sdk/component/fi/kgy$rz;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 102
    :cond_0
    invoke-interface {v0}, Lcom/bytedance/sdk/component/fi/kgy$rz;->kgy()Z

    move-result v0

    return v0
.end method

.method public static yo()Z
    .locals 1

    .line 112
    sget-object v0, Lcom/bytedance/sdk/component/fi/kgy;->ahm:Lcom/bytedance/sdk/component/fi/kgy$rz;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 115
    :cond_0
    invoke-interface {v0}, Lcom/bytedance/sdk/component/fi/kgy$rz;->ahm()Z

    move-result v0

    return v0
.end method


# virtual methods
.method public ahm()Lcom/bytedance/sdk/component/fi/ahm/uq;
    .locals 2

    .line 64
    new-instance v0, Lcom/bytedance/sdk/component/fi/ahm/uq;

    iget-object v1, p0, Lcom/bytedance/sdk/component/fi/kgy;->rz:Lcom/bytedance/sdk/component/ahm/kgy/nu;

    invoke-direct {v0, v1}, Lcom/bytedance/sdk/component/fi/ahm/uq;-><init>(Lcom/bytedance/sdk/component/ahm/kgy/nu;)V

    return-object v0
.end method

.method public fi()Lcom/bytedance/sdk/component/ahm/kgy/nu;
    .locals 1

    .line 126
    iget-object v0, p0, Lcom/bytedance/sdk/component/fi/kgy;->rz:Lcom/bytedance/sdk/component/ahm/kgy/nu;

    return-object v0
.end method

.method public rz()Lcom/bytedance/sdk/component/fi/ahm/ahm;
    .locals 2

    .line 68
    new-instance v0, Lcom/bytedance/sdk/component/fi/ahm/ahm;

    iget-object v1, p0, Lcom/bytedance/sdk/component/fi/kgy;->rz:Lcom/bytedance/sdk/component/ahm/kgy/nu;

    invoke-direct {v0, v1}, Lcom/bytedance/sdk/component/fi/ahm/ahm;-><init>(Lcom/bytedance/sdk/component/ahm/kgy/nu;)V

    return-object v0
.end method

.method public uq()Lcom/bytedance/sdk/component/fi/ahm/kgy;
    .locals 2

    .line 72
    new-instance v0, Lcom/bytedance/sdk/component/fi/ahm/kgy;

    iget-object v1, p0, Lcom/bytedance/sdk/component/fi/kgy;->rz:Lcom/bytedance/sdk/component/ahm/kgy/nu;

    invoke-direct {v0, v1}, Lcom/bytedance/sdk/component/fi/ahm/kgy;-><init>(Lcom/bytedance/sdk/component/ahm/kgy/nu;)V

    return-object v0
.end method
