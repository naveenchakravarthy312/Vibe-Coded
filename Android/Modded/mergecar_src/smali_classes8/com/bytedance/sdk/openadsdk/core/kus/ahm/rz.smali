.class public Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;
.super Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$kgy;
    }
.end annotation


# instance fields
.field private cc:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ahm;

.field private final dpp:Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;

.field private dta:Z

.field private final ftg:Ljava/lang/String;

.field private final gbb:Z

.field private gg:I

.field private jc:I

.field private lb:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$kgy;",
            ">;"
        }
    .end annotation
.end field

.field private final mca:Z

.field private mw:J

.field private naw:Z

.field private pft:I

.field private pxt:I

.field private final qdr:Lcom/bytedance/sdk/component/utils/jpc$kgy;

.field private sm:Lcom/bytedance/sdk/openadsdk/uq/yo;

.field private tp:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$uq;",
            ">;"
        }
    .end annotation
.end field

.field private vrj:J

.field private final wl:Z

.field private final xrn:Ljava/lang/Runnable;

.field private zjw:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;ZZZLcom/bytedance/sdk/openadsdk/uq/yo;)V
    .locals 2

    .line 447
    invoke-direct {p0, p1, p3, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Landroid/view/ViewGroup;)V

    const-wide/16 v0, 0x0

    .line 71
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->vrj:J

    .line 72
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->mw:J

    const/4 p3, 0x1

    .line 80
    iput-boolean p3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->dta:Z

    const/4 v0, 0x0

    .line 86
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->jc:I

    .line 87
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gg:I

    .line 100
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->dpp:Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;

    .line 600
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->pft:I

    .line 745
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$4;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$4;-><init>(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->xrn:Ljava/lang/Runnable;

    .line 974
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$6;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$6;-><init>(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->qdr:Lcom/bytedance/sdk/component/utils/jpc$kgy;

    .line 1031
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->naw:Z

    .line 448
    invoke-static {p1}, Lcom/bytedance/sdk/component/utils/um;->rz(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->zjw:I

    .line 449
    invoke-virtual {p0, p5}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(Z)V

    .line 450
    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ftg:Ljava/lang/String;

    .line 452
    :try_start_0
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getWidth()I

    move-result p4

    iput p4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->jc:I

    .line 453
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getHeight()I

    move-result p2

    iput p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gg:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    .line 454
    const-string p4, "B+cjnBfi"

    const/16 p5, 0x1c6

    const-string v0, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V+CSRBrMnyYFe3kuJB6ksXuE="

    const-string v1, "de85nBW5X86ET9h+gx+0OlTiIZAR"

    invoke-static {p2, v0, v1, p4, p5}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 456
    :goto_0
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(Landroid/content/Context;)V

    .line 458
    iput-boolean p3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->mca:Z

    .line 460
    iput-boolean p6, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wl:Z

    .line 461
    iput-boolean p7, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gbb:Z

    if-eqz p8, :cond_0

    .line 463
    iput-object p8, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->sm:Lcom/bytedance/sdk/openadsdk/uq/yo;

    :cond_0
    return-void
.end method

.method static synthetic ac(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)J
    .locals 2

    .line 70
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gf:J

    return-wide v0
.end method

.method static synthetic af(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    return-object p0
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method private ahm(JJ)V
    .locals 7

    .line 877
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->uq(J)V

    .line 878
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gf:J

    .line 879
    iput-wide p3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->uxe:J

    .line 880
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy(JJ)V

    .line 881
    invoke-static {p1, p2, p3, p4}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/uq/kgy;->kgy(JJ)I

    move-result v0

    .line 882
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy(I)V

    .line 884
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ft:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    if-eqz v0, :cond_0

    .line 885
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ft:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;->kgy(JJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 887
    const-string v1, "VOAdhwy7e8KTWeJNiBC0LQ=="

    const/16 v2, 0x377

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V+CSRBrMnyYFe3kuJB6ksXuE="

    const-string v4, "de85nBW5X86ET9h+gx+0OlTiIZAR"

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 888
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy:Ljava/lang/String;

    const-string v2, "onProgressUpdate error: "

    invoke-static {v1, v2, v0}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 890
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wuj()Lcom/bytedance/sdk/openadsdk/core/model/uq;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 892
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/uq;->kgy()Lcom/bytedance/sdk/openadsdk/core/twf/uq;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 894
    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    move-wide v2, p1

    move-wide v4, p3

    invoke-virtual/range {v1 .. v6}, Lcom/bytedance/sdk/openadsdk/core/twf/uq;->kgy(JJLcom/bytedance/sdk/openadsdk/core/twf/noq;)V

    :cond_1
    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;JJ)V
    .locals 0

    .line 70
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ahm(JJ)V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;Lcom/bytedance/sdk/openadsdk/uq/yo;)V
    .locals 0

    .line 70
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(Lcom/bytedance/sdk/openadsdk/uq/yo;)V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;Z)Z
    .locals 0

    .line 70
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->lqi:Z

    return p1
.end method

.method static synthetic at(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic ax(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic ay(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->tp:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic bgd(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic bmz(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic cc(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gbb()V

    return-void
.end method

.method private ct(I)V
    .locals 1

    .line 990
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->zjw:I

    if-ne v0, p1, :cond_0

    goto :goto_0

    .line 994
    :cond_0
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->zjw:I

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    .line 997
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->um:Z

    .line 1000
    :cond_1
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->um:Z

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->twf()Z

    move-result v0

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wl:Z

    if-eqz v0, :cond_2

    const/4 v0, 0x2

    .line 1001
    invoke-direct {p0, v0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->rz(II)Z

    .line 1004
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->lb:Ljava/lang/ref/WeakReference;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 1005
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->lb:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$kgy;

    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->zjw:I

    invoke-interface {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$kgy;->kgy(I)V

    :cond_3
    :goto_0
    return-void
.end method

.method static synthetic ct(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ftg()V

    return-void
.end method

.method static synthetic dg(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)V
    .locals 0

    .line 70
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->uxe()V

    return-void
.end method

.method static synthetic dpp(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic dr(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    return-object p0
.end method

.method private dta()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;
    .locals 2

    .line 841
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->nu:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 842
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-eqz v0, :cond_0

    .line 843
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->twf()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method static synthetic dta(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic ebs(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method static synthetic fi(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)J
    .locals 2

    .line 70
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gf:J

    return-wide v0
.end method

.method static synthetic fpp(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method static synthetic fpz(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method static synthetic ft(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Ljava/lang/String;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic ftg(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method private ftg()V
    .locals 8

    .line 603
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->pft:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->pft:I

    .line 604
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-nez v0, :cond_0

    return-void

    .line 607
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ahm()V

    .line 608
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ft:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    if-eqz v0, :cond_1

    .line 609
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ft:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    iget-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->mw:J

    iget-wide v4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gf:J

    iget-wide v6, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->uxe:J

    invoke-static {v4, v5, v6, v7}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/uq/kgy;->kgy(JJ)I

    move-result v4

    invoke-interface {v0, v2, v3, v4}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;->kgy(JI)V

    .line 611
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->vrj:J

    sub-long/2addr v2, v4

    iput-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->mw:J

    .line 612
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->dta:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 613
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0, v3, v2, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/ref/WeakReference;Z)V

    .line 615
    :cond_2
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gm:Z

    if-nez v0, :cond_3

    .line 616
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gm:Z

    .line 617
    iget-wide v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->uxe:J

    iget-wide v5, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->uxe:J

    invoke-direct {p0, v3, v4, v5, v6}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ahm(JJ)V

    .line 618
    iget-wide v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->uxe:J

    iput-wide v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gf:J

    iput-wide v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ra:J

    .line 620
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->sm:Lcom/bytedance/sdk/openadsdk/uq/yo;

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ahm(Lcom/bytedance/sdk/openadsdk/uq/yo;)V

    .line 622
    :cond_3
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->vs:Z

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fpp:Z

    if-eqz v0, :cond_4

    .line 623
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {p0, v0, v2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ct(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/ahm;Landroid/view/View;)V

    .line 625
    :cond_4
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kus:Z

    return-void
.end method

.method static synthetic fxy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method static synthetic gbb(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method private gbb()V
    .locals 8

    .line 762
    :try_start_0
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->dta()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fpz:Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 768
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;->uq()I

    move-result v0

    .line 769
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;->ct()I

    move-result v1

    .line 771
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fpz:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getWidth()I

    move-result v2

    .line 772
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fpz:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getHeight()I

    move-result v3

    if-lez v2, :cond_9

    if-lez v3, :cond_9

    if-lez v1, :cond_9

    if-gtz v0, :cond_1

    goto :goto_4

    :cond_1
    if-ne v0, v1, :cond_3

    if-le v2, v3, :cond_2

    move v0, v3

    goto :goto_0

    :cond_2
    move v0, v2

    :goto_0
    move v1, v0

    goto :goto_1

    :cond_3
    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    const/high16 v6, 0x3f800000    # 1.0f

    if-le v0, v1, :cond_4

    int-to-float v0, v0

    mul-float/2addr v0, v6

    int-to-float v1, v1

    div-float/2addr v0, v1

    int-to-double v6, v2

    mul-double/2addr v6, v4

    float-to-double v0, v0

    div-double/2addr v6, v0

    double-to-int v0, v6

    move v1, v2

    goto :goto_1

    :cond_4
    int-to-float v1, v1

    mul-float/2addr v1, v6

    int-to-float v0, v0

    div-float/2addr v1, v0

    int-to-double v6, v3

    mul-double/2addr v6, v4

    float-to-double v0, v1

    div-double/2addr v6, v0

    double-to-int v0, v6

    move v1, v0

    move v0, v3

    :goto_1
    if-gt v0, v3, :cond_6

    if-gtz v0, :cond_5

    goto :goto_2

    :cond_5
    move v3, v0

    :cond_6
    :goto_2
    if-gt v1, v2, :cond_8

    if-gtz v1, :cond_7

    goto :goto_3

    :cond_7
    move v2, v1

    .line 817
    :cond_8
    :goto_3
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->rz:Lcom/bytedance/sdk/component/utils/ft;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$5;

    invoke-direct {v1, p0, v2, v3}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$5;-><init>(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;II)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/utils/ft;->post(Ljava/lang/Runnable;)Z

    :cond_9
    :goto_4
    return-void

    .line 763
    :cond_a
    :goto_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[step-1] >>>>> mContextRef="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->nu:Landroid/content/Context;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",getIRenderView() ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->dta()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 764
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 835
    const-string v1, "WOYsmwS5X86ET9huhQul"

    const/16 v2, 0x343

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V+CSRBrMnyYFe3kuJB6ksXuE="

    const-string v4, "de85nBW5X86ET9h+gx+0OlTiIZAR"

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 836
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[step-11] >>>>> changeVideoSize error !!!!! \uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    return-void
.end method

.method static synthetic gc(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method static synthetic gf(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Ljava/lang/Runnable;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->xrn:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic gg(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic gm(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method static synthetic ib(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Ljava/lang/String;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic idg(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic ikw(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic ioy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic jc(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic jpc(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Z
    .locals 0

    .line 70
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->mca:Z

    return p0
.end method

.method static synthetic jvt(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method static synthetic jw(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Ljava/lang/String;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;J)J
    .locals 0

    .line 70
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->vrj:J

    return-wide p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method private kgy(Landroid/content/Context;)V
    .locals 9

    .line 428
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->vs:Z

    if-eqz v0, :cond_0

    .line 429
    new-instance v0, Lcom/bytedance/sdk/openadsdk/vs/uq;

    invoke-direct {v0, p1}, Lcom/bytedance/sdk/openadsdk/vs/uq;-><init>(Landroid/content/Context;)V

    goto :goto_0

    .line 431
    :cond_0
    new-instance v0, Lcom/bytedance/sdk/openadsdk/vs/rz;

    invoke-direct {v0, p1}, Lcom/bytedance/sdk/openadsdk/vs/rz;-><init>(Landroid/content/Context;)V

    :goto_0
    move-object v3, v0

    .line 434
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->vs:Z

    if-eqz v0, :cond_1

    .line 435
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ay()Z

    move-result v8

    const/4 v4, 0x1

    const/16 v5, 0x11

    move-object v7, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v8}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;ZILcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;Z)V

    iput-object v1, v7, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    goto :goto_1

    :cond_1
    move-object v7, p0

    move-object v2, p1

    .line 437
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/uq;

    iget-object v6, v7, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 v8, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x11

    invoke-direct/range {v1 .. v8}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/uq;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;ZILcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;Z)V

    iput-object v1, v7, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    .line 439
    :goto_1
    iget-object p1, v7, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {p1, p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/kgy;)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;I)V
    .locals 0

    .line 70
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq(I)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;JJ)V
    .locals 0

    .line 70
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(JJ)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;)V
    .locals 0

    .line 70
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;Lcom/bytedance/sdk/openadsdk/uq/yo;)V
    .locals 0

    .line 70
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(Lcom/bytedance/sdk/openadsdk/uq/yo;)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;II)Z
    .locals 0

    .line 70
    invoke-direct {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->uq(II)Z

    move-result p0

    return p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;Z)Z
    .locals 0

    .line 70
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->lqi:Z

    return p1
.end method

.method static synthetic ko(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method static synthetic kt(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Ljava/lang/String;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic kus(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->lb:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic lb(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method static synthetic lqi(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic mca(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ft:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    return-object p0
.end method

.method static synthetic mh(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic muf(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)J
    .locals 2

    .line 70
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->mw:J

    return-wide v0
.end method

.method static synthetic mw(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)J
    .locals 2

    .line 70
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->uxe:J

    return-wide v0
.end method

.method static synthetic naw(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method static synthetic noq(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method private noq(I)V
    .locals 1

    .line 1011
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ct(I)V

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    .line 1014
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->xh:Z

    :cond_0
    return-void
.end method

.method static synthetic nu(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic owk(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic oyj(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic pft(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method static synthetic pxt(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic qdr(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic qi(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method static synthetic qjb(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic ra(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method private rz(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)V
    .locals 3

    const/4 v0, 0x0

    .line 575
    invoke-virtual {p1, v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->uq(I)V

    .line 576
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    invoke-virtual {v1, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)V

    .line 577
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->vrj:J

    .line 578
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->rz(I)V

    .line 579
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->rz(I)V

    .line 581
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$3;

    invoke-direct {p1, p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$3;-><init>(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)V

    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(Ljava/lang/Runnable;)V

    .line 595
    iget-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->vs:Z

    if-eqz p1, :cond_0

    .line 596
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->dg()V

    :cond_0
    return-void
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;Lcom/bytedance/sdk/openadsdk/uq/yo;)V
    .locals 0

    .line 70
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(Lcom/bytedance/sdk/openadsdk/uq/yo;)V

    return-void
.end method

.method private rz(II)Z
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p2, :cond_0

    .line 951
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ahm()V

    .line 952
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->xh:Z

    .line 953
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-eqz v2, :cond_0

    .line 954
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/ref/WeakReference;Z)V

    :cond_0
    const/4 v2, 0x4

    if-eq p2, v2, :cond_2

    if-eqz p2, :cond_2

    .line 957
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-eqz p2, :cond_1

    .line 958
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy()V

    .line 959
    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ahm()V

    .line 960
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->xh:Z

    .line 961
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->um:Z

    .line 962
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-eqz p2, :cond_3

    .line 963
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v0

    iget-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gbb:Z

    invoke-virtual {p2, p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy(ILcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;Z)Z

    move-result p1

    return p1

    :cond_2
    if-ne p2, v2, :cond_3

    .line 966
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->xh:Z

    .line 967
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-eqz p1, :cond_3

    .line 968
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->vs()V

    :cond_3
    return v1
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;Z)Z
    .locals 0

    .line 70
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->lqi:Z

    return p1
.end method

.method static synthetic sa(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->dta()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object p0

    return-object p0
.end method

.method static synthetic sm(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method static synthetic sx(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/uq/yo;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->sm:Lcom/bytedance/sdk/openadsdk/uq/yo;

    return-object p0
.end method

.method static synthetic tp(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method static synthetic twf(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Z
    .locals 0

    .line 70
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->vs:Z

    return p0
.end method

.method static synthetic uf(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic uh(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method static synthetic um(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method static synthetic uq(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method private uq(II)Z
    .locals 2

    const/16 v0, -0x3f2

    const/4 v1, 0x1

    if-eq p1, v0, :cond_0

    const/16 v0, -0x3ef

    if-eq p1, v0, :cond_0

    const/16 v0, -0x3ec

    if-eq p1, v0, :cond_0

    const/16 v0, -0x6e

    if-eq p1, v0, :cond_0

    const/16 v0, 0x64

    if-eq p1, v0, :cond_0

    const/16 v0, 0xc8

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    move p1, v1

    :goto_0
    if-eq p2, v1, :cond_1

    const/16 v0, 0x2bc

    if-eq p2, v0, :cond_1

    const/16 v0, 0x320

    if-eq p2, v0, :cond_1

    return p1

    :cond_1
    return v1
.end method

.method static synthetic uxe(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ft:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    return-object p0
.end method

.method static synthetic vf(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)J
    .locals 2

    .line 70
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gf:J

    return-wide v0
.end method

.method static synthetic vg(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic vrj(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)J
    .locals 2

    .line 70
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gf:J

    return-wide v0
.end method

.method static synthetic vs(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method static synthetic vz(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic wbb(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Z
    .locals 0

    .line 70
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->dg:Z

    return p0
.end method

.method static synthetic wl(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method private wl()V
    .locals 5

    .line 654
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->twf:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "resumeVideo:  mIsSurfaceValid = "

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    .line 655
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    if-eqz v0, :cond_2

    .line 656
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;->yo()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 657
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->twf:Z

    if-eqz v0, :cond_0

    .line 658
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->sx()V

    goto :goto_0

    .line 660
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->muf:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ahm(Ljava/lang/Runnable;)V

    .line 662
    :goto_0
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->twf:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "resumeVideo: isPaused = true , mIsSurfaceValid = "

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    goto :goto_1

    .line 664
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    iget-wide v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gf:J

    iget-boolean v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->dg:Z

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;->kgy(ZJZ)V

    .line 667
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->sx:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 668
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy()V

    :cond_3
    return-void
.end method

.method static synthetic wy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Ljava/lang/String;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic xh(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic xkh(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic xlt(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)J
    .locals 2

    .line 70
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gf:J

    return-wide v0
.end method

.method static synthetic xrn(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method static synthetic xts(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic xxq(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Ljava/lang/String;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic yjf(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)J
    .locals 2

    .line 70
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gf:J

    return-wide v0
.end method

.method static synthetic yo(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic yx(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method static synthetic zjw(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method static synthetic znm(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method


# virtual methods
.method public ahm(II)V
    .locals 1

    .line 408
    invoke-virtual {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(II)V

    .line 410
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-eqz v0, :cond_0

    if-lez p1, :cond_0

    if-lez p2, :cond_0

    .line 411
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->rz(II)V

    .line 412
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy(II)V

    .line 414
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gbb()V

    :cond_0
    return-void
.end method

.method public ct()V
    .locals 4

    .line 724
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 725
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;->at()V

    .line 726
    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    .line 728
    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->dta:Z

    if-nez v0, :cond_1

    goto :goto_1

    .line 732
    :cond_1
    const-string v0, "embeded_ad"

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ftg:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 733
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v1, v3}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/ref/WeakReference;Z)V

    goto :goto_0

    .line 735
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->sx()V

    .line 738
    :goto_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->rz:Lcom/bytedance/sdk/component/utils/ft;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/utils/ft;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 739
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->at:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 740
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->vs:Z

    if-eqz v0, :cond_3

    .line 741
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->muf()V

    :cond_3
    :goto_1
    return-void
.end method

.method public dg()V
    .locals 2

    .line 1034
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->naw:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ay:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 1037
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    .line 1038
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->naw:Z

    .line 1039
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->qdr:Lcom/bytedance/sdk/component/utils/jpc$kgy;

    invoke-static {v1, v0}, Lcom/bytedance/sdk/component/utils/jpc;->kgy(Lcom/bytedance/sdk/component/utils/jpc$kgy;Landroid/content/Context;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public kgy(Landroid/view/View;Ljava/util/List;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Landroid/view/View;",
            "Lcom/iab/omid/library/bytedance2/adsession/FriendlyObstructionPurpose;",
            ">;>;)",
            "Lcom/bytedance/sdk/openadsdk/core/twf/noq;"
        }
    .end annotation

    .line 471
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->mx()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 472
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    if-nez v0, :cond_0

    .line 473
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/twf/noq;->kgy()Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    .line 475
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0, p1, v1}, Lcom/bytedance/sdk/openadsdk/core/twf/noq;->kgy(Landroid/view/View;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    if-eqz p2, :cond_3

    .line 476
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_3

    .line 477
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/util/Pair;

    if-eqz p2, :cond_1

    .line 479
    iget-object v0, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-nez v0, :cond_2

    sget-object v0, Lcom/iab/omid/library/bytedance2/adsession/FriendlyObstructionPurpose;->OTHER:Lcom/iab/omid/library/bytedance2/adsession/FriendlyObstructionPurpose;

    goto :goto_1

    :cond_2
    iget-object v0, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Lcom/iab/omid/library/bytedance2/adsession/FriendlyObstructionPurpose;

    .line 480
    :goto_1
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    iget-object p2, p2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p2, Landroid/view/View;

    invoke-virtual {v1, p2, v0}, Lcom/bytedance/sdk/openadsdk/core/twf/noq;->kgy(Landroid/view/View;Lcom/iab/omid/library/bytedance2/adsession/FriendlyObstructionPurpose;)V

    goto :goto_0

    .line 484
    :cond_3
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p1

    :cond_4
    const/4 p1, 0x0

    return-object p1
.end method

.method public kgy()V
    .locals 1

    .line 496
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    if-eqz v0, :cond_0

    .line 497
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;->gf()V

    :cond_0
    return-void
.end method

.method public kgy(II)V
    .locals 0

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 402
    :cond_0
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->jc:I

    .line 403
    iput p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gg:I

    :cond_1
    :goto_0
    return-void
.end method

.method public final kgy(IZ)V
    .locals 2

    if-nez p2, :cond_0

    .line 699
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ikw:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    const/4 p2, 0x0

    .line 704
    iput-boolean p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ikw:Z

    .line 706
    :cond_1
    iget-boolean p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gm:Z

    if-nez p2, :cond_2

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->sx:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 707
    new-instance p2, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;

    invoke-direct {p2}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;-><init>()V

    .line 708
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->ahm(J)V

    .line 709
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gf()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->uq(J)V

    .line 710
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->rz(J)V

    .line 711
    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->rz(I)V

    .line 712
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fi()I

    move-result p1

    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;->uq(I)V

    .line 714
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->sm:Lcom/bytedance/sdk/openadsdk/uq/yo;

    invoke-static {p1, p2, v0}, Lcom/bytedance/sdk/openadsdk/uq/ct/kgy/kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm/kgy;Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/vs$kgy;Lcom/bytedance/sdk/openadsdk/uq/yo;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/ahm;Landroid/view/View;)V
    .locals 2

    .line 851
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    if-nez p1, :cond_0

    goto :goto_0

    .line 854
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;->noq()Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_1

    .line 855
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ahm()V

    .line 856
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    const/4 v0, 0x1

    invoke-virtual {p1, v0, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ahm(ZZ)V

    .line 857
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->noq()V

    return-void

    .line 859
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;->yo()Z

    move-result p1

    if-nez p1, :cond_3

    .line 860
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-eqz p1, :cond_2

    .line 861
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fpz:Landroid/view/ViewGroup;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->rz(Landroid/view/ViewGroup;)V

    .line 863
    :cond_2
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gf:J

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ct(J)V

    .line 864
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-eqz p1, :cond_4

    .line 865
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {p1, p2, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ahm(ZZ)V

    return-void

    .line 868
    :cond_3
    invoke-virtual {p0, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo(Z)V

    .line 869
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-eqz p1, :cond_4

    .line 870
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {p1, p2, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ahm(ZZ)V

    :cond_4
    :goto_0
    return-void
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/ahm;Landroid/view/View;Z)V
    .locals 0

    .line 901
    iget-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fpp:Z

    const/4 p2, 0x1

    xor-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->rz(Z)V

    .line 902
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->nu:Landroid/content/Context;

    instance-of p1, p1, Landroid/app/Activity;

    if-nez p1, :cond_0

    goto :goto_1

    .line 906
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-eqz p1, :cond_1

    .line 907
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fpz:Landroid/view/ViewGroup;

    invoke-virtual {p1, p3}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ahm(Landroid/view/ViewGroup;)V

    .line 908
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    const/4 p3, 0x0

    invoke-virtual {p1, p3}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->rz(Z)V

    .line 910
    :cond_1
    invoke-virtual {p0, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(I)V

    .line 911
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->jpc:Ljava/lang/ref/WeakReference;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->jpc:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$ahm;

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_3

    .line 913
    iget-boolean p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fpp:Z

    invoke-interface {p1, p2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$ahm;->kgy(Z)V

    :cond_3
    :goto_1
    return-void
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$uq;)V
    .locals 1

    .line 491
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->tp:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAd;)V
    .locals 1

    .line 389
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->vs:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-eqz v0, :cond_0

    .line 390
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy(Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAd;)V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ahm;)V
    .locals 0

    .line 422
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->cc:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ahm;

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$kgy;)V
    .locals 2

    .line 373
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->vs:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-eqz v0, :cond_0

    .line 374
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$2;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$2;-><init>(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$kgy;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$kgy;)V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$kgy;)V
    .locals 1

    .line 1051
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->lb:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public kgy(ZI)V
    .locals 1

    .line 682
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gm:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->sx:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 684
    invoke-virtual {p0, p2, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(IZ)V

    .line 685
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gm:Z

    goto :goto_0

    .line 687
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->uf()V

    .line 691
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ct()V

    .line 693
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    if-eqz p1, :cond_2

    .line 694
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/twf/noq;->rz()V

    :cond_2
    return-void
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)Z
    .locals 9

    .line 503
    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)Z

    .line 504
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 510
    :cond_0
    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->dg()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    return v2

    .line 517
    :cond_1
    invoke-virtual {p0, v2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ahm(Z)V

    .line 518
    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->dg()Ljava/lang/String;

    .line 520
    const-string v0, "player_force_raw_url"

    invoke-static {v0, v2}, Lcom/bytedance/sdk/openadsdk/lqi/ct;->kgy(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_2

    move v0, v1

    goto :goto_0

    :cond_2
    move v0, v2

    :goto_0
    invoke-virtual {p1, v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ahm(Z)V

    .line 522
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->pxt:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->pxt:I

    .line 523
    iput v0, p1, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ct:I

    .line 525
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ahm(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)V

    .line 527
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->vg()V

    .line 529
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    if-eqz v0, :cond_3

    .line 530
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Lcom/bytedance/sdk/openadsdk/core/twf/noq;->kgy(ZF)V

    .line 533
    :cond_3
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ftg:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ahm(Ljava/lang/String;)Z

    move-result v0

    const-wide/16 v3, 0x0

    if-eqz v0, :cond_4

    iget-wide v5, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gf:J

    cmp-long v0, v5, v3

    if-gtz v0, :cond_5

    .line 534
    :cond_4
    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ra()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gf:J

    .line 536
    :cond_5
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ftg:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ahm(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-wide v5, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gf:J

    iget-wide v7, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->uxe:J

    cmp-long v0, v5, v7

    if-nez v0, :cond_6

    .line 537
    iput-wide v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gf:J

    .line 539
    :cond_6
    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ra()J

    move-result-wide v5

    cmp-long v0, v5, v3

    if-gtz v0, :cond_7

    .line 540
    iput-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gm:Z

    .line 541
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->sx:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto :goto_1

    .line 543
    :cond_7
    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ra()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gf:J

    .line 544
    iget-wide v5, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ra:J

    iget-wide v7, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gf:J

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    iput-wide v5, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ra:J

    .line 546
    :goto_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-eqz v0, :cond_9

    .line 547
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy()V

    .line 549
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->pft:I

    if-nez v0, :cond_8

    .line 550
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->yo()V

    .line 552
    :cond_8
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->fi()I

    move-result v5

    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->gf()I

    move-result v6

    invoke-virtual {v0, v5, v6}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->rz(II)V

    .line 553
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->fpz:Landroid/view/ViewGroup;

    invoke-virtual {v0, v5}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->rz(Landroid/view/ViewGroup;)V

    .line 554
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->fi()I

    move-result v5

    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->gf()I

    move-result v6

    invoke-virtual {v0, v5, v6}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy(II)V

    .line 556
    :cond_9
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    if-nez v0, :cond_a

    .line 557
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    .line 558
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->dpp:Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;

    invoke-virtual {v0, v5}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;)V

    .line 560
    :cond_a
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->um()V

    .line 561
    iput-wide v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->mw:J

    .line 563
    :try_start_0
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->rz(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :catch_0
    move-exception p1

    .line 564
    const-string v0, "S+IsjDW1bcKPf8VR"

    const/16 v1, 0x234

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V+CSRBrMnyYFe3kuJB6ksXuE="

    const-string v4, "de85nBW5X86ET9h+gx+0OlTiIZAR"

    invoke-static {p1, v3, v4, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 565
    new-instance v0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;

    const/16 v1, -0xa

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;-><init>(IILjava/lang/String;)V

    .line 566
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;)V

    .line 567
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy:Ljava/lang/String;

    const-string v1, "[video] invoke NativeVideoController#playVideo cause exception :"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;Ljava/lang/String;)V

    return v2
.end method

.method public mca()I
    .locals 1

    .line 1110
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->pxt:I

    return v0
.end method

.method public muf()V
    .locals 1

    .line 1043
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->naw:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ay:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1046
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->naw:Z

    .line 1047
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->qdr:Lcom/bytedance/sdk/component/utils/jpc$kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/component/utils/jpc;->kgy(Lcom/bytedance/sdk/component/utils/jpc$kgy;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public mw()V
    .locals 2

    .line 1085
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 1086
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ahm(Z)V

    .line 1087
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->vg()V

    .line 1088
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->sx:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1089
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->gm:Z

    .line 1090
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->sm:Lcom/bytedance/sdk/openadsdk/uq/yo;

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(Lcom/bytedance/sdk/openadsdk/uq/yo;)V

    .line 1091
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;->gf()V

    :cond_0
    return-void
.end method

.method public noq(Z)V
    .locals 0

    .line 97
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->dta:Z

    return-void
.end method

.method public rz()V
    .locals 1

    .line 630
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-eqz v0, :cond_0

    .line 631
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy()V

    .line 633
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-eqz v0, :cond_1

    .line 634
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->um()V

    .line 636
    :cond_1
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wl()V

    return-void
.end method

.method public rz(I)V
    .locals 1

    .line 1024
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ct(I)V

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    .line 1026
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->xh:Z

    .line 1027
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->rz()V

    :cond_0
    return-void
.end method

.method public uq()V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x3

    .line 674
    invoke-virtual {p0, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(ZI)V

    return-void
.end method

.method public uq(I)V
    .locals 0

    .line 1106
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->pxt:I

    return-void
.end method

.method public vrj()V
    .locals 2

    .line 1079
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    if-eqz v0, :cond_0

    .line 1080
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/twf/noq;->kgy(I)V

    :cond_0
    return-void
.end method

.method public yo(Z)V
    .locals 1

    .line 640
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-eqz v0, :cond_0

    .line 641
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy()V

    .line 643
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    .line 644
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->um()V

    .line 646
    :cond_1
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wl()V

    return-void
.end method
