.class public Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/component/gf/ahm/yo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "kgy"
.end annotation


# instance fields
.field private ahm:I

.field private ct:J

.field private fi:Z

.field private gf:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private kgy:Ljava/lang/String;

.field private noq:Z

.field private ra:Ljava/util/concurrent/ThreadFactory;

.field private rz:I

.field private uq:I

.field private yo:Ljava/util/concurrent/TimeUnit;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 275
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 276
    const-string v0, "cache"

    iput-object v0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->kgy:Ljava/lang/String;

    const/4 v0, 0x4

    .line 277
    iput v0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->ahm:I

    const/16 v0, 0x64

    .line 278
    iput v0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->rz:I

    const/4 v0, 0x0

    .line 279
    iput v0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->uq:I

    const-wide/16 v1, 0x7530

    .line 281
    iput-wide v1, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->ct:J

    .line 283
    iput-boolean v0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->noq:Z

    .line 284
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iput-object v1, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->yo:Ljava/util/concurrent/TimeUnit;

    .line 288
    iput-boolean v0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->fi:Z

    .line 290
    new-instance v0, Ljava/util/concurrent/PriorityBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/PriorityBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->gf:Ljava/util/concurrent/BlockingQueue;

    const/4 v0, 0x0

    .line 291
    iput-object v0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->ra:Ljava/util/concurrent/ThreadFactory;

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;)J
    .locals 2

    .line 275
    iget-wide v0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->ct:J

    return-wide v0
.end method

.method static synthetic ct(Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;)Ljava/util/concurrent/ThreadFactory;
    .locals 0

    .line 275
    iget-object p0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->ra:Ljava/util/concurrent/ThreadFactory;

    return-object p0
.end method

.method static synthetic fi(Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;)I
    .locals 0

    .line 275
    iget p0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->uq:I

    return p0
.end method

.method static synthetic gf(Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;)Z
    .locals 0

    .line 275
    iget-boolean p0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->fi:Z

    return p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;)I
    .locals 0

    .line 275
    iget p0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->ahm:I

    return p0
.end method

.method static synthetic noq(Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;)Ljava/lang/String;
    .locals 0

    .line 275
    iget-object p0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->kgy:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic ra(Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;)Z
    .locals 0

    .line 275
    iget-boolean p0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->noq:Z

    return p0
.end method

.method static synthetic rz(Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;)Ljava/util/concurrent/TimeUnit;
    .locals 0

    .line 275
    iget-object p0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->yo:Ljava/util/concurrent/TimeUnit;

    return-object p0
.end method

.method static synthetic uq(Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;)Ljava/util/concurrent/BlockingQueue;
    .locals 0

    .line 275
    iget-object p0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->gf:Ljava/util/concurrent/BlockingQueue;

    return-object p0
.end method

.method static synthetic yo(Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;)I
    .locals 0

    .line 275
    iget p0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->rz:I

    return p0
.end method


# virtual methods
.method public ahm(I)Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;
    .locals 0

    .line 305
    iput p1, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->rz:I

    return-object p0
.end method

.method public ahm(Z)Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;
    .locals 0

    .line 341
    iput-boolean p1, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->fi:Z

    return-object p0
.end method

.method public ct(I)Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;
    .locals 0

    return-object p0
.end method

.method public kgy(I)Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;
    .locals 0

    .line 300
    iput p1, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->ahm:I

    return-object p0
.end method

.method public kgy(J)Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;
    .locals 0

    .line 315
    iput-wide p1, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->ct:J

    return-object p0
.end method

.method public kgy(Ljava/lang/String;)Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;
    .locals 0

    .line 295
    iput-object p1, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->kgy:Ljava/lang/String;

    return-object p0
.end method

.method public kgy(Ljava/util/concurrent/BlockingQueue;)Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;)",
            "Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;"
        }
    .end annotation

    .line 326
    iput-object p1, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->gf:Ljava/util/concurrent/BlockingQueue;

    return-object p0
.end method

.method public kgy(Z)Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;
    .locals 0

    .line 320
    iput-boolean p1, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->noq:Z

    return-object p0
.end method

.method public kgy()Lcom/bytedance/sdk/component/gf/ahm/yo;
    .locals 2

    .line 347
    iget-object v0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->ra:Ljava/util/concurrent/ThreadFactory;

    if-nez v0, :cond_0

    .line 348
    new-instance v0, Lcom/bytedance/sdk/component/gf/ahm/ct;

    iget-object v1, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->kgy:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/bytedance/sdk/component/gf/ahm/ct;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->ra:Ljava/util/concurrent/ThreadFactory;

    .line 351
    :cond_0
    iget v0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->ahm:I

    if-gez v0, :cond_1

    const/16 v0, 0x8

    .line 352
    iput v0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->ahm:I

    .line 355
    :cond_1
    iget v0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->ahm:I

    if-nez v0, :cond_2

    .line 356
    new-instance v0, Ljava/util/concurrent/SynchronousQueue;

    invoke-direct {v0}, Ljava/util/concurrent/SynchronousQueue;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->gf:Ljava/util/concurrent/BlockingQueue;

    .line 359
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->gf:Ljava/util/concurrent/BlockingQueue;

    if-nez v0, :cond_3

    .line 360
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->gf:Ljava/util/concurrent/BlockingQueue;

    .line 363
    :cond_3
    iget v0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->rz:I

    const/16 v1, 0x64

    if-le v0, v1, :cond_4

    .line 364
    iput v1, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->rz:I

    .line 367
    :cond_4
    iget v0, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->rz:I

    iget v1, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->ahm:I

    if-ge v0, v1, :cond_5

    .line 368
    iput v1, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->rz:I

    .line 371
    :cond_5
    new-instance v0, Lcom/bytedance/sdk/component/gf/ahm/yo;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/bytedance/sdk/component/gf/ahm/yo;-><init>(Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;Lcom/bytedance/sdk/component/gf/ahm/yo$1;)V

    return-object v0
.end method

.method public rz(I)Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;
    .locals 0

    .line 310
    iput p1, p0, Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;->uq:I

    return-object p0
.end method

.method public uq(I)Lcom/bytedance/sdk/component/gf/ahm/yo$kgy;
    .locals 0

    return-object p0
.end method
