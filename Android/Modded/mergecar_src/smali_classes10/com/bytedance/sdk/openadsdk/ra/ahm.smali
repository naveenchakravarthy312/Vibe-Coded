.class public Lcom/bytedance/sdk/openadsdk/ra/ahm;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/noq/dg;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/bytedance/sdk/component/noq/dg<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final ahm:Ljava/lang/String;

.field private final kgy:J

.field private final rz:Lcom/bytedance/sdk/component/noq/dg;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/sdk/component/noq/dg<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bytedance/sdk/component/noq/dg;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/sdk/openadsdk/core/model/ioy;",
            "Ljava/lang/String;",
            "Lcom/bytedance/sdk/component/noq/dg<",
            "TT;>;)V"
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/ra/ahm;->kgy:J

    .line 36
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/ra/ahm;->rz:Lcom/bytedance/sdk/component/noq/dg;

    .line 37
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/ra/ahm;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 38
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/ra/ahm;->ahm:Ljava/lang/String;

    .line 39
    new-instance p2, Lcom/bytedance/sdk/openadsdk/ra/ahm$1;

    invoke-direct {p2, p0, p1}, Lcom/bytedance/sdk/openadsdk/ra/ahm$1;-><init>(Lcom/bytedance/sdk/openadsdk/ra/ahm;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/um/rz;->kgy(Lcom/bytedance/sdk/openadsdk/um/uq;)V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/ra/ahm;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/ra/ahm;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/ra/ahm;)Ljava/lang/String;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/ra/ahm;->ahm:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public kgy(ILjava/lang/String;Ljava/lang/Throwable;)V
    .locals 10

    .line 100
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ra/ahm;->rz:Lcom/bytedance/sdk/component/noq/dg;

    if-eqz v0, :cond_0

    .line 101
    invoke-interface {v0, p1, p2, p3}, Lcom/bytedance/sdk/component/noq/dg;->kgy(ILjava/lang/String;Ljava/lang/Throwable;)V

    .line 104
    :cond_0
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/ra/ahm;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz p3, :cond_2

    .line 105
    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Ljava/lang/String;

    move-result-object p3

    .line 106
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_1

    .line 107
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/sdk/openadsdk/ra/ahm;->kgy:J

    sub-long v6, v0, v2

    .line 108
    new-instance v4, Lcom/bytedance/sdk/openadsdk/ra/ahm$4;

    move-object v5, p0

    move v8, p1

    move-object v9, p2

    invoke-direct/range {v4 .. v9}, Lcom/bytedance/sdk/openadsdk/ra/ahm$4;-><init>(Lcom/bytedance/sdk/openadsdk/ra/ahm;JILjava/lang/String;)V

    const-string p1, "load_image_error"

    const/4 p2, 0x0

    invoke-static {p1, p2, v4}, Lcom/bytedance/sdk/openadsdk/dg/uq;->kgy(Ljava/lang/String;ZLcom/bytedance/sdk/openadsdk/dg/ahm;)V

    goto :goto_0

    :cond_1
    move-object v5, p0

    .line 126
    :goto_0
    new-instance p1, Lcom/bytedance/sdk/openadsdk/ra/ahm$5;

    invoke-direct {p1, p0}, Lcom/bytedance/sdk/openadsdk/ra/ahm$5;-><init>(Lcom/bytedance/sdk/openadsdk/ra/ahm;)V

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/um/rz;->rz(Lcom/bytedance/sdk/openadsdk/um/uq;)V

    return-void

    :cond_2
    move-object v5, p0

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/noq/nu;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/sdk/component/noq/nu<",
            "TT;>;)V"
        }
    .end annotation

    .line 57
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ra/ahm;->rz:Lcom/bytedance/sdk/component/noq/dg;

    if-eqz v0, :cond_0

    .line 58
    invoke-interface {v0, p1}, Lcom/bytedance/sdk/component/noq/dg;->kgy(Lcom/bytedance/sdk/component/noq/nu;)V

    .line 61
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ra/ahm;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_1

    .line 62
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/sdk/openadsdk/ra/ahm;->kgy:J

    sub-long v6, v0, v2

    .line 63
    invoke-interface {p1}, Lcom/bytedance/sdk/component/noq/nu;->yo()I

    move-result v0

    div-int/lit16 v8, v0, 0x400

    .line 64
    invoke-interface {p1}, Lcom/bytedance/sdk/component/noq/nu;->noq()Z

    move-result v9

    .line 65
    new-instance v4, Lcom/bytedance/sdk/openadsdk/ra/ahm$2;

    move-object v5, p0

    invoke-direct/range {v4 .. v9}, Lcom/bytedance/sdk/openadsdk/ra/ahm$2;-><init>(Lcom/bytedance/sdk/openadsdk/ra/ahm;JII)V

    const-string p1, "load_image_success"

    const/4 v0, 0x0

    invoke-static {p1, v0, v4}, Lcom/bytedance/sdk/openadsdk/dg/uq;->kgy(Ljava/lang/String;ZLcom/bytedance/sdk/openadsdk/dg/ahm;)V

    .line 82
    new-instance p1, Lcom/bytedance/sdk/openadsdk/ra/ahm$3;

    invoke-direct {p1, p0}, Lcom/bytedance/sdk/openadsdk/ra/ahm$3;-><init>(Lcom/bytedance/sdk/openadsdk/ra/ahm;)V

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/um/rz;->ahm(Lcom/bytedance/sdk/openadsdk/um/uq;)V

    return-void

    :cond_1
    move-object v5, p0

    return-void
.end method
