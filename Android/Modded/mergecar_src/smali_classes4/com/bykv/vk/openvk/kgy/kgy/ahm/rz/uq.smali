.class public Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz$ahm;
.implements Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz$ct;
.implements Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz$kgy;
.implements Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz$noq;
.implements Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz$rz;
.implements Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz$uq;
.implements Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz$yo;
.implements Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;
.implements Lcom/bytedance/sdk/component/utils/ft$kgy;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$kgy;
    }
.end annotation


# static fields
.field private static final kgy:Landroid/util/SparseIntArray;


# instance fields
.field private final ahm:Z

.field private at:Z

.field private ay:J

.field private volatile bmz:I

.field private ct:Landroid/graphics/SurfaceTexture;

.field private dg:Lcom/bytedance/sdk/component/utils/ft;

.field private fi:I

.field private fpp:J

.field private fpz:I

.field private ft:Z

.field private final ftg:Ljava/lang/Runnable;

.field private volatile gbb:Z

.field private gf:Z

.field private gm:J

.field private ikw:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private ioy:Z

.field private jpc:Ljava/lang/String;

.field private volatile kus:I

.field private lqi:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private mca:Z

.field private volatile muf:Z

.field private mw:J

.field private noq:Landroid/view/SurfaceHolder;

.field private nu:Z

.field private volatile ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

.field private final rz:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/ref/WeakReference<",
            "Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;",
            ">;>;"
        }
    .end annotation
.end field

.field private sx:J

.field private twf:Z

.field private uf:Z

.field private um:J

.field private final uq:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$kgy;

.field private uxe:Landroid/view/Surface;

.field private vg:Ljava/util/concurrent/CountDownLatch;

.field private vrj:J

.field private vs:J

.field private wl:Z

.field private wy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

.field private xh:Z

.field private yo:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 79
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kgy:Landroid/util/SparseIntArray;

    return-void
.end method

.method public constructor <init>()V
    .locals 6

    .line 193
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 80
    iput-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ahm:Z

    .line 83
    new-instance v1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->rz:Ljava/util/List;

    .line 84
    new-instance v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$kgy;

    invoke-direct {v1, p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$kgy;-><init>(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;)V

    iput-object v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->uq:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$kgy;

    .line 90
    iput v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->yo:I

    const/4 v1, 0x3

    .line 91
    iput v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi:I

    .line 92
    iput-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->gf:Z

    const/4 v1, 0x0

    .line 93
    iput-object v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    .line 94
    iput-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->nu:Z

    const/16 v2, 0xc9

    .line 97
    iput v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    const-wide/16 v2, -0x1

    .line 98
    iput-wide v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->vs:J

    .line 101
    iput-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->xh:Z

    const-wide/16 v2, 0x0

    .line 102
    iput-wide v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->um:J

    const-wide/high16 v4, -0x8000000000000000L

    .line 104
    iput-wide v4, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fpp:J

    .line 105
    iput-wide v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->sx:J

    .line 106
    iput-wide v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->gm:J

    .line 107
    iput-wide v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ay:J

    .line 110
    iput v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fpz:I

    .line 112
    const-string v4, "0"

    iput-object v4, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->jpc:Ljava/lang/String;

    .line 114
    iput-object v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->wy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    .line 115
    iput-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->uf:Z

    .line 116
    new-instance v4, Ljava/util/concurrent/CountDownLatch;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v4, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->vg:Ljava/util/concurrent/CountDownLatch;

    const/16 v4, 0xc8

    .line 117
    iput v4, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->bmz:I

    .line 120
    new-instance v4, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v4, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v4, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ikw:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 121
    iput-object v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->uxe:Landroid/view/Surface;

    .line 127
    iput-wide v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->vrj:J

    .line 128
    iput-wide v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->mw:J

    .line 130
    iput-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->mca:Z

    .line 132
    new-instance v0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$1;

    invoke-direct {v0, p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$1;-><init>(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;)V

    iput-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ftg:Ljava/lang/Runnable;

    .line 194
    const-string v0, "SSMediaPlayerWrapper"

    invoke-direct {p0, v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kgy(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic ahm(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;)J
    .locals 2

    .line 49
    iget-wide v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fpp:J

    return-wide v0
.end method

.method static synthetic ahm(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;J)J
    .locals 0

    .line 49
    iput-wide p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->um:J

    return-wide p1
.end method

.method private ahm(II)V
    .locals 8

    const/16 p2, 0x2bd

    const v0, 0x7fffffff

    .line 1085
    const-string v1, "bufferCount = "

    const/4 v2, 0x1

    if-ne p1, p2, :cond_2

    .line 1086
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->vrj:J

    .line 1087
    iget p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->yo:I

    add-int/2addr p1, v2

    iput p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->yo:I

    .line 1089
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->rz:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/ref/WeakReference;

    if-eqz p2, :cond_0

    .line 1090
    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 1091
    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;

    const/4 v2, 0x0

    invoke-interface {p2, p0, v0, v2, v2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;III)V

    goto :goto_0

    .line 1094
    :cond_1
    iget p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->yo:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    return-void

    :cond_2
    const/16 p2, 0x2be

    if-ne p1, p2, :cond_6

    .line 1096
    iget-wide p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->vrj:J

    const-wide/16 v2, 0x0

    cmp-long p1, p1, v2

    if-lez p1, :cond_3

    .line 1097
    iget-wide p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->mw:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->vrj:J

    sub-long/2addr v4, v6

    add-long/2addr p1, v4

    iput-wide p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->mw:J

    .line 1098
    iput-wide v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->vrj:J

    .line 1101
    :cond_3
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->rz:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/ref/WeakReference;

    if-eqz p2, :cond_4

    .line 1102
    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 1103
    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;

    invoke-interface {p2, p0, v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;I)V

    goto :goto_1

    .line 1106
    :cond_5
    iget p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->yo:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-wide v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->mw:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string v0, " mBufferTotalTime = "

    filled-new-array {v1, p1, v0, p2}, [Ljava/lang/Object;

    return-void

    .line 1108
    :cond_6
    iget-boolean p2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->mca:Z

    if-eqz p2, :cond_7

    const/4 p2, 0x3

    if-ne p1, p2, :cond_7

    .line 1114
    invoke-direct {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->vg()V

    .line 1116
    invoke-direct {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ft()V

    .line 1117
    iget-boolean p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->uf:Z

    invoke-virtual {p0, p1}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ahm(Z)V

    return-void

    :cond_7
    const/16 p2, 0x325

    if-ne p1, p2, :cond_8

    .line 1122
    iput-boolean v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->wl:Z

    :cond_8
    return-void
.end method

.method private ahm(J)V
    .locals 1

    .line 345
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->uq:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$kgy;

    invoke-virtual {v0, p1, p2}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$kgy;->kgy(J)V

    .line 346
    iget-boolean p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ft:Z

    if-eqz p1, :cond_0

    .line 347
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->uq:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$kgy;

    invoke-direct {p0, p1}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ahm(Ljava/lang/Runnable;)V

    return-void

    .line 349
    :cond_0
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->wy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-direct {p0, p1}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ahm(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 350
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->uq:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$kgy;

    invoke-direct {p0, p1}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ahm(Ljava/lang/Runnable;)V

    return-void

    .line 352
    :cond_1
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->uq:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$kgy;

    invoke-direct {p0, p1}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kgy(Ljava/lang/Runnable;)V

    return-void
.end method

.method private ahm(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;Ljava/io/File;)V
    .locals 5

    .line 884
    :try_start_0
    invoke-static {p2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/yo/kgy;->kgy(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 885
    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->xh()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 886
    invoke-direct {p0, p2}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kgy(Ljava/io/File;)V

    return-void

    .line 889
    :cond_0
    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->rz()Lorg/json/JSONObject;

    move-result-object v1

    .line 890
    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ahm()Z

    move-result v2

    if-eqz v1, :cond_1

    .line 892
    const-string v3, "file_hash"

    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->xh()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 893
    const-string v3, "file_real_hash"

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 894
    const-string v0, "is_change_play_type"

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 895
    const-string v0, "error_real_code"

    const/16 v3, 0x135

    invoke-virtual {v1, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 896
    const-string v0, "error_real_msg"

    const-string v3, "md5_not_match"

    invoke-virtual {v1, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    if-eqz v2, :cond_3

    .line 899
    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v1, :cond_2

    .line 901
    const-string v2, "delete_cache_file"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_2
    if-eqz v0, :cond_3

    .line 904
    invoke-direct {p0, p1}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->rz(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)V

    return-void

    .line 908
    :cond_3
    invoke-direct {p0, p2}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kgy(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 909
    const-string p2, "Tes/nAWlT86MT/5TmBSnOlL6NA=="

    const/16 v0, 0x38d

    const-string v1, "WOEg2wGlYtHOXNwTgwGlJk3lY5YMsXnIjk/ZScIHqSxe4WOYBrhgxs5c3lmJHrAkWvcohw=="

    const-string v2, "aN0AkAe1aPeMS85YniayKUv+KIc="

    invoke-static {p1, v1, v2, p2, v0}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method private ahm(Ljava/lang/Runnable;)V
    .locals 1

    if-eqz p1, :cond_2

    .line 1262
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1265
    :cond_0
    iget-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->twf:Z

    if-nez v0, :cond_1

    .line 1266
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 1268
    :cond_1
    invoke-direct {p0, p1}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kgy(Ljava/lang/Runnable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private ahm(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 927
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 928
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-virtual {v0}, Ljava/io/FileInputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-interface {p1, v1}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->kgy(Ljava/io/FileDescriptor;)V

    .line 929
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    return-void
.end method

.method static synthetic ahm(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;Z)Z
    .locals 0

    .line 49
    iput-boolean p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->nu:Z

    return p1
.end method

.method private ahm(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 358
    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->yo()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private ay()V
    .locals 2

    .line 253
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    if-eqz v0, :cond_0

    .line 255
    new-instance v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$10;

    invoke-direct {v1, p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$10;-><init>(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/utils/ft;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method private bmz()V
    .locals 1

    .line 1255
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->lqi:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1258
    :cond_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->lqi:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic ct(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;)I
    .locals 0

    .line 49
    iget p0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->bmz:I

    return p0
.end method

.method static synthetic fi(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method private fpz()V
    .locals 5

    .line 955
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/utils/ft;->getLooper()Landroid/os/Looper;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 959
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    new-instance v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$6;

    invoke-direct {v1, p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$6;-><init>(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/utils/ft;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 973
    const-string v1, "VOAJkBCoe8iZ"

    const/16 v2, 0x3cd

    const-string v3, "WOEg2wGlYtHOXNwTgwGlJk3lY5YMsXnIjk/ZScIHqSxe4WOYBrhgxs5c3lmJHrAkWvcohw=="

    const-string v4, "aN0AkAe1aPeMS85YniayKUv+KIc="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private ft()V
    .locals 5

    const/4 v0, 0x1

    .line 1174
    iput-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->gbb:Z

    .line 1175
    iput-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->gf:Z

    .line 1176
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ay:J

    sub-long/2addr v0, v2

    .line 1177
    iget-object v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->rz:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    if-eqz v3, :cond_0

    .line 1178
    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 1179
    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;

    invoke-interface {v3, p0, v0, v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;J)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method static synthetic gf(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;)Ljava/util/List;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->rz:Ljava/util/List;

    return-object p0
.end method

.method private gm()V
    .locals 3

    const-wide/16 v0, 0x0

    .line 224
    iput-wide v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->um:J

    const/4 v2, 0x0

    .line 225
    iput v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->yo:I

    .line 226
    iput-wide v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->sx:J

    .line 227
    iput-boolean v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->xh:Z

    const-wide/high16 v0, -0x8000000000000000L

    .line 228
    iput-wide v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fpp:J

    return-void
.end method

.method private ioy()V
    .locals 1

    .line 477
    new-instance v0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$14;

    invoke-direct {v0, p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$14;-><init>(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;)V

    invoke-direct {p0, v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ahm(Ljava/lang/Runnable;)V

    return-void
.end method

.method private jpc()V
    .locals 4

    .line 993
    sget-object v0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kgy:Landroid/util/SparseIntArray;

    iget v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fpz:I

    invoke-virtual {v0, v1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    if-nez v1, :cond_0

    .line 995
    iget v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fpz:I

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    return-void

    .line 997
    :cond_0
    iget v3, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fpz:I

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/2addr v1, v2

    invoke-virtual {v0, v3, v1}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method static synthetic kgy(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;I)I
    .locals 0

    .line 49
    iput p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    return p1
.end method

.method static synthetic kgy(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;J)J
    .locals 0

    .line 49
    iput-wide p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->sx:J

    return-wide p1
.end method

.method static synthetic kgy(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;)Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;)Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    return-object p1
.end method

.method static synthetic kgy(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;Lcom/bytedance/sdk/component/utils/ft;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    return-object p1
.end method

.method static synthetic kgy(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->jpc:Ljava/lang/String;

    return-object p1
.end method

.method private kgy(JJ)V
    .locals 8

    .line 203
    iget-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->gbb:Z

    if-nez v0, :cond_0

    .line 205
    invoke-direct {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ft()V

    .line 207
    :cond_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->rz:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_1

    .line 208
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 209
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;

    move-object v3, p0

    move-wide v4, p1

    move-wide v6, p3

    invoke-interface/range {v2 .. v7}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;JJ)V

    goto :goto_1

    :cond_1
    move-wide v4, p1

    move-wide v6, p3

    :goto_1
    move-wide p1, v4

    move-wide p3, v6

    goto :goto_0

    :cond_2
    return-void
.end method

.method static synthetic kgy(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;II)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ahm(II)V

    return-void
.end method

.method static synthetic kgy(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;JJ)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kgy(JJ)V

    return-void
.end method

.method private kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;Ljava/io/File;)V
    .locals 1

    .line 857
    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->kgy()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 858
    invoke-direct {p0, p1, p2}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ahm(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;Ljava/io/File;)V

    return-void

    .line 860
    :cond_0
    invoke-direct {p0, p2}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kgy(Ljava/io/File;)V

    return-void
.end method

.method private kgy(Ljava/io/File;)V
    .locals 4

    .line 865
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 868
    :try_start_0
    invoke-static {}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz;->kgy()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/component/utils/gm;->kgy(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 869
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->kgy(Ljava/lang/String;)V

    return-void

    .line 872
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ahm(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 875
    const-string v0, "S+IsjC+zasaMfN5ZiR4="

    const/16 v1, 0x36b

    const-string v2, "WOEg2wGlYtHOXNwTgwGlJk3lY5YMsXnIjk/ZScIHqSxe4WOYBrhgxs5c3lmJHrAkWvcohw=="

    const-string v3, "aN0AkAe1aPeMS85YniayKUv+KIc="

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method private kgy(Ljava/lang/Runnable;)V
    .locals 4

    .line 1214
    :try_start_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->lqi:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 1215
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->lqi:Ljava/util/ArrayList;

    .line 1217
    :cond_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->lqi:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 1218
    const-string v0, "XuA8gAapbOaDXt5Sgg=="

    const/16 v1, 0x4c2

    const-string v2, "WOEg2wGlYtHOXNwTgwGlJk3lY5YMsXnIjk/ZScIHqSxe4WOYBrhgxs5c3lmJHrAkWvcohw=="

    const-string v3, "aN0AkAe1aPeMS85YniayKUv+KIc="

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 1219
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    return-void
.end method

.method private kgy(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    .line 215
    iput v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fpz:I

    .line 216
    invoke-static {}, Lcom/bytedance/sdk/component/gf/kgy/kgy;->kgy()Lcom/bytedance/sdk/component/gf/kgy/kgy;

    move-result-object v0

    const-string v1, "csj_"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/sdk/component/gf/kgy/kgy;->kgy(Lcom/bytedance/sdk/component/utils/ft$kgy;Ljava/lang/String;)Lcom/bytedance/sdk/component/utils/ft;

    move-result-object p1

    iput-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    const/4 p1, 0x1

    .line 218
    iput-boolean p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->mca:Z

    .line 219
    invoke-direct {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ay()V

    return-void
.end method

.method private kgy(II)Z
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

.method static synthetic kgy(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;Z)Z
    .locals 0

    .line 49
    iput-boolean p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->xh:Z

    return p1
.end method

.method private lqi()V
    .locals 5

    .line 934
    const-string v0, "SeshkAKvbOqFTt5cvB2hMV78"

    const-string v1, "aN0AkAe1aPeMS85YniayKUv+KIc="

    const-string v2, "WOEg2wGlYtHOXNwTgwGlJk3lY5YMsXnIjk/ZScIHqSxe4WOYBrhgxs5c3lmJHrAkWvcohw=="

    iget-object v3, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    if-nez v3, :cond_0

    goto :goto_1

    .line 936
    :cond_0
    :try_start_0
    iget-object v3, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-interface {v3}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->twf()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    const/16 v4, 0x3a9

    .line 937
    invoke-static {v3, v2, v1, v0, v4}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 940
    :goto_0
    iget-object v3, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    const/4 v4, 0x0

    invoke-interface {v3, v4}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz$ahm;)V

    .line 941
    iget-object v3, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-interface {v3, v4}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz$yo;)V

    .line 942
    iget-object v3, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-interface {v3, v4}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz$kgy;)V

    .line 943
    iget-object v3, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-interface {v3, v4}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz$uq;)V

    .line 944
    iget-object v3, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-interface {v3, v4}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz$rz;)V

    .line 945
    iget-object v3, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-interface {v3, v4}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz$ct;)V

    .line 946
    iget-object v3, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-interface {v3, v4}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz$noq;)V

    .line 948
    :try_start_1
    iget-object v3, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-interface {v3}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->at()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :goto_1
    return-void

    :catchall_1
    move-exception v3

    const/16 v4, 0x3b5

    .line 949
    invoke-static {v3, v2, v1, v0, v4}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic noq(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;)J
    .locals 2

    .line 49
    iget-wide v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->um:J

    return-wide v0
.end method

.method static synthetic nu(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;)J
    .locals 2

    .line 49
    iget-wide v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->vs:J

    return-wide v0
.end method

.method static synthetic ra(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ay()V

    return-void
.end method

.method static synthetic rz(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;J)J
    .locals 0

    .line 49
    iput-wide p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fpp:J

    return-wide p1
.end method

.method private rz(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 915
    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->dg()Ljava/lang/String;

    .line 917
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-interface {v0, p1}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)V

    .line 918
    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->dg()Ljava/lang/String;

    return-void
.end method

.method static synthetic rz(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;)Z
    .locals 0

    .line 49
    iget-boolean p0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->xh:Z

    return p0
.end method

.method static synthetic rz(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;Z)Z
    .locals 0

    .line 49
    iput-boolean p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->muf:Z

    return p1
.end method

.method private uf()V
    .locals 2

    .line 1225
    iget-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->at:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 1228
    iput-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->at:Z

    .line 1229
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->lqi:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1230
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    .line 1231
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 1233
    :cond_1
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->lqi:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x0

    .line 1234
    iput-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->at:Z

    return-void
.end method

.method static synthetic uq(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;)J
    .locals 2

    .line 49
    iget-wide v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->sx:J

    return-wide v0
.end method

.method static synthetic uq(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;J)J
    .locals 0

    .line 49
    iput-wide p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->vs:J

    return-wide p1
.end method

.method static synthetic uq(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;Z)Z
    .locals 0

    .line 49
    iput-boolean p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->uf:Z

    return p1
.end method

.method private vg()V
    .locals 1

    .line 1238
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->lqi:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1243
    :cond_0
    invoke-direct {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->uf()V

    :cond_1
    :goto_0
    return-void
.end method

.method private wy()V
    .locals 2

    .line 1186
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    if-eqz v0, :cond_0

    .line 1187
    new-instance v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$7;

    invoke-direct {v1, p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$7;-><init>(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/utils/ft;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method static synthetic yo(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;)I
    .locals 0

    .line 49
    iget p0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->yo:I

    return p0
.end method


# virtual methods
.method public ahm(I)V
    .locals 0

    .line 1461
    iput p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi:I

    return-void
.end method

.method public ahm(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;)V
    .locals 4

    .line 1132
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi()Z

    move-result p1

    if-eqz p1, :cond_0

    goto/16 :goto_3

    :cond_0
    const/16 p1, 0xcd

    .line 1135
    iput p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    .line 1138
    :try_start_0
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->wy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    if-eqz p1, :cond_1

    .line 1139
    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->vs()F

    move-result p1

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_1

    .line 1142
    new-instance v0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm;

    invoke-direct {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm;-><init>()V

    .line 1143
    invoke-virtual {v0, p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm;->kgy(F)V

    .line 1144
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-interface {p1, v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 1147
    const-string v0, "VOAdhwasaNWFTg=="

    const/16 v1, 0x47b

    const-string v2, "WOEg2wGlYtHOXNwTgwGlJk3lY5YMsXnIjk/ZScIHqSxe4WOYBrhgxs5c3lmJHrAkWvcohw=="

    const-string v3, "aN0AkAe1aPeMS85YniayKUv+KIc="

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 1150
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    if-eqz p1, :cond_3

    .line 1151
    iget-boolean p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->muf:Z

    if-eqz p1, :cond_2

    .line 1152
    invoke-direct {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->wy()V

    goto :goto_1

    .line 1155
    :cond_2
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    const/16 v0, 0x64

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1, v1}, Lcom/bytedance/sdk/component/utils/ft;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/utils/ft;->sendMessage(Landroid/os/Message;)Z

    .line 1158
    :cond_3
    :goto_1
    sget-object p1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kgy:Landroid/util/SparseIntArray;

    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fpz:I

    invoke-virtual {p1, v0}, Landroid/util/SparseIntArray;->delete(I)V

    .line 1159
    iget-boolean p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->mca:Z

    iget-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ioy:Z

    if-nez p1, :cond_4

    if-nez v0, :cond_4

    .line 1162
    invoke-direct {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ft()V

    const/4 p1, 0x1

    .line 1163
    iput-boolean p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ioy:Z

    .line 1165
    :cond_4
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->rz:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_5

    .line 1166
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 1167
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;

    invoke-interface {v0, p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;->ahm(Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;)V

    goto :goto_2

    :cond_6
    :goto_3
    return-void
.end method

.method public ahm(Z)V
    .locals 2

    .line 1273
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1276
    :cond_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    if-nez v0, :cond_1

    :goto_0
    return-void

    .line 1280
    :cond_1
    new-instance v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$8;

    invoke-direct {v1, p0, p1}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$8;-><init>(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;Z)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/utils/ft;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public ahm()Z
    .locals 2

    .line 620
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    const/16 v1, 0xd1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public ahm(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;II)Z
    .locals 4

    .line 1067
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    const/4 v1, 0x0

    if-eq v0, p1, :cond_0

    return v1

    :cond_0
    const/16 p1, -0x3ec

    if-ne p3, p1, :cond_2

    .line 1071
    new-instance p1, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;

    invoke-direct {p1, p2, p3}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;-><init>(II)V

    .line 1072
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->rz:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_1

    .line 1073
    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 1074
    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;

    invoke-interface {v2, p0, p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;)V

    goto :goto_0

    .line 1079
    :cond_2
    invoke-direct {p0, p2, p3}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ahm(II)V

    return v1
.end method

.method public at()V
    .locals 5

    .line 456
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 459
    iput-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->twf:Z

    .line 460
    invoke-direct {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->bmz()V

    .line 461
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    .line 463
    :try_start_0
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/utils/ft;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 464
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    if-eqz v0, :cond_1

    .line 465
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    const/16 v1, 0x67

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/utils/ft;->sendEmptyMessage(I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 470
    :cond_1
    invoke-direct {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fpz()V

    return-void

    :catchall_0
    move-exception v0

    .line 467
    :try_start_1
    const-string v1, "WOEg2wGlYtHOXNwTgwGlJk3lY5YMsXnIjk/ZScIHqSxe4WOYBrhgxs5c3lmJHrAkWvcohw=="

    const-string v2, "aN0AkAe1aPeMS85YniayKUv+KIc="

    const-string v3, "SeshkAKvbA=="

    const/16 v4, 0x1d3

    invoke-static {v0, v1, v2, v3, v4}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 470
    invoke-direct {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fpz()V

    return-void

    :catchall_1
    move-exception v0

    invoke-direct {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fpz()V

    throw v0

    :cond_2
    :goto_0
    return-void
.end method

.method public ct()I
    .locals 1

    .line 1322
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1323
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->vs()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public dg()I
    .locals 1

    .line 1332
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->yo:I

    return v0
.end method

.method public fi()Z
    .locals 1

    .line 608
    iget-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->twf:Z

    return v0
.end method

.method public fpp()Landroid/view/SurfaceHolder;
    .locals 1

    .line 1451
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->noq:Landroid/view/SurfaceHolder;

    return-object v0
.end method

.method public gf()V
    .locals 4

    .line 291
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 295
    :cond_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    if-nez v0, :cond_1

    :goto_0
    return-void

    .line 298
    :cond_1
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ikw:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 299
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    const/16 v2, 0xce

    if-eq v0, v2, :cond_2

    .line 302
    invoke-direct {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->gm()V

    const/4 v0, 0x0

    .line 303
    iput-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->muf:Z

    .line 304
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->uq:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$kgy;

    invoke-virtual {v0, v1}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$kgy;->kgy(Z)V

    const-wide/16 v0, 0x0

    .line 305
    invoke-direct {p0, v0, v1}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ahm(J)V

    .line 307
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    if-eqz v0, :cond_2

    .line 308
    iget-object v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ftg:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/utils/ft;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 309
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    iget-object v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ftg:Ljava/lang/Runnable;

    iget v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->bmz:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/sdk/component/utils/ft;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 313
    :cond_2
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->vg:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public kgy(I)V
    .locals 1

    .line 1443
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1446
    :cond_0
    iput p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->bmz:I

    return-void
.end method

.method public kgy(J)V
    .locals 2

    .line 504
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 507
    :cond_0
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    const/16 v1, 0xcf

    if-eq v0, v1, :cond_2

    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    const/16 v1, 0xce

    if-eq v0, v1, :cond_2

    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    const/16 v1, 0xd1

    if-ne v0, v1, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    return-void

    .line 509
    :cond_2
    :goto_1
    new-instance v0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$2;

    invoke-direct {v0, p0, p1, p2}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$2;-><init>(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;J)V

    invoke-direct {p0, v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ahm(Ljava/lang/Runnable;)V

    return-void
.end method

.method public kgy(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    .line 526
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 529
    :cond_0
    iput-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ct:Landroid/graphics/SurfaceTexture;

    const/4 v0, 0x1

    .line 530
    invoke-virtual {p0, v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kgy(Z)V

    .line 531
    new-instance v0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$3;

    invoke-direct {v0, p0, p1}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$3;-><init>(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;Landroid/graphics/SurfaceTexture;)V

    invoke-direct {p0, v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ahm(Ljava/lang/Runnable;)V

    return-void
.end method

.method public kgy(Landroid/os/Message;)V
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 627
    iget v2, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    .line 628
    iget v3, v0, Landroid/os/Message;->what:I

    .line 630
    iget-object v4, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    if-eqz v4, :cond_11

    .line 631
    iget v4, v0, Landroid/os/Message;->what:I

    const-wide/16 v5, 0x1

    const/16 v7, 0xcb

    const/16 v10, 0xc9

    const/16 v11, 0xca

    const/4 v13, 0x1

    const/16 v8, 0xce

    const/16 v9, 0xcf

    const-string v14, "U+8jkQ+5RNSH"

    const-string v12, "aN0AkAe1aPeMS85YniayKUv+KIc="

    const-string v15, "WOEg2wGlYtHOXNwTgwGlJk3lY5YMsXnIjk/ZScIHqSxe4WOYBrhgxs5c3lmJHrAkWvcohw=="

    packed-switch v4, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_6

    .line 791
    :pswitch_1
    :try_start_0
    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/SurfaceTexture;

    .line 792
    new-instance v2, Landroid/view/Surface;

    invoke-direct {v2, v0}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v2, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->uxe:Landroid/view/Surface;

    .line 793
    iget-object v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    iget-object v2, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->uxe:Landroid/view/Surface;

    invoke-interface {v0, v2}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->kgy(Landroid/view/Surface;)V

    .line 795
    iget-object v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-interface {v0, v13}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->ahm(Z)V

    .line 797
    iget-object v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->vg:Ljava/util/concurrent/CountDownLatch;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v5, v6, v2}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 798
    invoke-direct {v1}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->vg()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_6

    :catchall_0
    move-exception v0

    const/16 v2, 0x31f

    .line 799
    invoke-static {v0, v15, v12, v14, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto/16 :goto_6

    .line 806
    :pswitch_2
    :try_start_1
    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/view/SurfaceHolder;

    .line 807
    iget-object v2, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-interface {v2, v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->kgy(Landroid/view/SurfaceHolder;)V

    .line 811
    iget-object v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-interface {v0, v13}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->ahm(Z)V

    .line 812
    iget-object v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->vg:Ljava/util/concurrent/CountDownLatch;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v5, v6, v2}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 813
    invoke-direct {v1}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->vg()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto/16 :goto_6

    :catchall_1
    move-exception v0

    const/16 v2, 0x32e

    .line 814
    invoke-static {v0, v15, v12, v14, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto/16 :goto_6

    .line 757
    :pswitch_3
    invoke-direct {v1}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->gm()V

    .line 758
    iget v4, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    if-eq v4, v10, :cond_0

    iget v4, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    if-ne v4, v7, :cond_c

    .line 760
    :cond_0
    :try_start_2
    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    .line 762
    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ct()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 763
    invoke-static {}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz;->ahm()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->kgy(Ljava/lang/String;)V

    .line 765
    :cond_1
    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->fpz()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 767
    iget-object v2, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->dg()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->kgy(Ljava/lang/String;)V

    .line 768
    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->dg()Ljava/lang/String;

    goto :goto_0

    .line 770
    :cond_2
    new-instance v2, Ljava/io/File;

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ct()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->xh()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 772
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 773
    invoke-direct {v1, v0, v2}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;Ljava/io/File;)V

    goto :goto_0

    .line 775
    :cond_3
    invoke-direct {v1, v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->rz(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)V

    .line 778
    :goto_0
    iput v11, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto/16 :goto_6

    :catchall_2
    move-exception v0

    const/16 v2, 0x30b

    .line 779
    invoke-static {v0, v15, v12, v14, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto/16 :goto_6

    .line 743
    :pswitch_4
    iget v4, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    if-eq v4, v8, :cond_4

    iget v4, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    if-eq v4, v9, :cond_4

    iget v4, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    const/16 v5, 0xd1

    if-ne v4, v5, :cond_c

    .line 746
    :cond_4
    :try_start_3
    iget-object v2, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    iget v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi:I

    invoke-interface {v2, v3, v4, v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->kgy(JI)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto/16 :goto_6

    :catchall_3
    move-exception v0

    const/16 v2, 0x2eb

    .line 747
    invoke-static {v0, v15, v12, v14, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto/16 :goto_6

    .line 822
    :pswitch_5
    iget v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    const/16 v4, 0xcd

    if-eq v0, v4, :cond_5

    iget v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    if-eq v0, v8, :cond_5

    iget v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    const/16 v4, 0xd0

    if-eq v0, v4, :cond_5

    iget v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    if-eq v0, v9, :cond_5

    iget v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    const/16 v5, 0xd1

    if-ne v0, v5, :cond_c

    .line 825
    :cond_5
    :try_start_4
    iget-object v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->yo()V

    const/16 v4, 0xd0

    .line 826
    iput v4, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto/16 :goto_6

    :catchall_4
    move-exception v0

    const/16 v2, 0x33b

    .line 827
    invoke-static {v0, v15, v12, v14, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto/16 :goto_6

    .line 696
    :pswitch_6
    iget v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    if-eq v0, v11, :cond_6

    iget v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    const/16 v4, 0xd0

    if-ne v0, v4, :cond_c

    .line 698
    :cond_6
    :try_start_5
    iget-object v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->gf()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto/16 :goto_6

    :catchall_5
    move-exception v0

    const/16 v2, 0x2bc

    .line 700
    invoke-static {v0, v15, v12, v14, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto/16 :goto_6

    .line 711
    :pswitch_7
    :try_start_6
    invoke-direct {v1}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->lqi()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto :goto_1

    :catchall_6
    move-exception v0

    const/16 v2, 0x2c9

    .line 713
    invoke-static {v0, v15, v12, v14, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 716
    :goto_1
    iget-object v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->rz:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_7

    .line 717
    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_7

    .line 718
    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;

    invoke-interface {v2, v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;->rz(Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;)V

    goto :goto_2

    .line 721
    :cond_8
    iput v7, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    goto/16 :goto_6

    .line 733
    :pswitch_8
    :try_start_7
    iget-object v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->twf()V

    .line 735
    iput v10, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    goto/16 :goto_6

    :catchall_7
    move-exception v0

    const/16 v2, 0x2e0

    .line 736
    invoke-static {v0, v15, v12, v14, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto/16 :goto_6

    .line 666
    :pswitch_9
    iget-boolean v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->xh:Z

    if-eqz v0, :cond_9

    .line 667
    iget-wide v4, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->um:J

    iget-wide v6, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->sx:J

    add-long/2addr v4, v6

    iput-wide v4, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->um:J

    :cond_9
    const/4 v0, 0x0

    .line 669
    iput-boolean v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->xh:Z

    const-wide/16 v4, 0x0

    .line 670
    iput-wide v4, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->sx:J

    const-wide/high16 v4, -0x8000000000000000L

    .line 671
    iput-wide v4, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fpp:J

    .line 673
    iget v4, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    if-eq v4, v8, :cond_a

    iget v4, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    if-eq v4, v9, :cond_a

    iget v4, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    const/16 v5, 0xd1

    if-ne v4, v5, :cond_c

    .line 677
    :cond_a
    :try_start_8
    iget-object v2, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-interface {v2}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->fi()V

    .line 678
    iput v9, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    .line 679
    iput-boolean v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->muf:Z

    .line 681
    iget-object v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->rz:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_b
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_11

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_b

    .line 682
    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_b

    .line 683
    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;

    invoke-interface {v2, v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;->uq(Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    goto :goto_3

    :catchall_8
    move-exception v0

    const/16 v2, 0x2ae

    .line 686
    invoke-static {v0, v15, v12, v14, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto/16 :goto_6

    .line 634
    :pswitch_a
    iget v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    const/16 v4, 0xcd

    if-eq v0, v4, :cond_f

    iget v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    if-eq v0, v9, :cond_f

    iget v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    const/16 v5, 0xd1

    if-ne v0, v5, :cond_c

    goto :goto_5

    :cond_c
    const/16 v0, 0xc8

    .line 842
    iput v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    .line 843
    iget-boolean v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->nu:Z

    if-nez v0, :cond_11

    .line 844
    new-instance v0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;

    const/16 v4, 0x134

    invoke-direct {v0, v4, v3}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;-><init>(II)V

    .line 845
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ","

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;->kgy(Ljava/lang/String;)V

    .line 846
    iget-object v2, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->rz:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_d
    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    if-eqz v3, :cond_d

    .line 847
    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_d

    .line 848
    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;

    invoke-interface {v3, v1, v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;)V

    goto :goto_4

    .line 851
    :cond_e
    iput-boolean v13, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->nu:Z

    return-void

    .line 637
    :cond_f
    :goto_5
    :try_start_9
    iget-object v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->noq()V

    .line 638
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ay:J

    .line 641
    iput v8, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    .line 643
    iget-wide v2, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->vs:J

    const-wide/16 v16, 0x0

    cmp-long v0, v2, v16

    if-lez v0, :cond_10

    .line 644
    const-string v0, "[video] OP_START, seekTo:"

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iget v3, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v0, v2, v3}, [Ljava/lang/Object;

    .line 645
    iget-object v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    iget-wide v2, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->vs:J

    iget v4, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi:I

    invoke-interface {v0, v2, v3, v4}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->kgy(JI)V

    const-wide/16 v2, -0x1

    .line 646
    iput-wide v2, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->vs:J

    .line 648
    :cond_10
    iget-object v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->wy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    if-eqz v0, :cond_11

    .line 649
    iget-boolean v0, v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->uf:Z

    invoke-virtual {v1, v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ahm(Z)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_9

    goto :goto_6

    :catchall_9
    move-exception v0

    const/16 v2, 0x28d

    .line 653
    invoke-static {v0, v15, v12, v14, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :cond_11
    :goto_6
    return-void

    :pswitch_data_0
    .packed-switch 0x64
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public kgy(Landroid/view/SurfaceHolder;)V
    .locals 1

    .line 544
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 547
    :cond_0
    iput-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->noq:Landroid/view/SurfaceHolder;

    const/4 v0, 0x1

    .line 548
    invoke-virtual {p0, v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kgy(Z)V

    .line 549
    new-instance v0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$4;

    invoke-direct {v0, p0, p1}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$4;-><init>(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;Landroid/view/SurfaceHolder;)V

    invoke-direct {p0, v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ahm(Ljava/lang/Runnable;)V

    return-void
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;)V
    .locals 2

    const/16 p1, 0xd1

    .line 1003
    iput p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    .line 1004
    sget-object p1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kgy:Landroid/util/SparseIntArray;

    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fpz:I

    invoke-virtual {p1, v0}, Landroid/util/SparseIntArray;->delete(I)V

    .line 1005
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    if-eqz p1, :cond_0

    .line 1006
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ftg:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/utils/ft;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1008
    :cond_0
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->rz:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_1

    .line 1009
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1010
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;

    invoke-interface {v0, p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;I)V
    .locals 2

    .line 980
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    if-eq v0, p1, :cond_0

    goto :goto_1

    .line 984
    :cond_0
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->rz:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_1

    .line 985
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 986
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;

    invoke-interface {v0, p0, p2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;->ahm(Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;I)V

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;IIII)V
    .locals 0

    .line 1347
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->rz:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/ref/WeakReference;

    if-eqz p4, :cond_0

    .line 1348
    invoke-virtual {p4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p5

    if-eqz p5, :cond_0

    .line 1349
    invoke-virtual {p4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;

    invoke-interface {p4, p0, p2, p3}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;II)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;)V
    .locals 2

    if-nez p1, :cond_0

    goto :goto_0

    .line 1414
    :cond_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->rz:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_1

    .line 1415
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p1, :cond_1

    :goto_0
    return-void

    .line 1419
    :cond_2
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->rz:Ljava/util/List;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)V
    .locals 1

    .line 574
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 577
    :cond_0
    iput-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->wy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    if-eqz p1, :cond_2

    .line 579
    iget-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->mca:Z

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->yo()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->mca:Z

    .line 581
    :cond_2
    new-instance v0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$5;

    invoke-direct {v0, p0, p1}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$5;-><init>(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)V

    invoke-direct {p0, v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ahm(Ljava/lang/Runnable;)V

    return-void
.end method

.method public kgy(Z)V
    .locals 2

    .line 233
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 236
    :cond_0
    iput-boolean p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ft:Z

    .line 238
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    if-eqz v0, :cond_1

    .line 239
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-interface {v0, p1}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->kgy(Z)V

    return-void

    .line 240
    :cond_1
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    if-eqz v0, :cond_2

    .line 241
    new-instance v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$9;

    invoke-direct {v1, p0, p1}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$9;-><init>(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;Z)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/utils/ft;->post(Ljava/lang/Runnable;)Z

    :cond_2
    :goto_0
    return-void
.end method

.method public kgy(ZJZ)V
    .locals 2

    .line 320
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 323
    :cond_0
    invoke-direct {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ay()V

    .line 324
    iput-boolean p4, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->uf:Z

    .line 325
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ikw:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const/4 v0, 0x0

    .line 326
    iput-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->muf:Z

    .line 327
    invoke-virtual {p0, p4}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ahm(Z)V

    if-eqz p1, :cond_1

    .line 330
    iput-wide p2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->vs:J

    .line 331
    invoke-direct {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ioy()V

    goto :goto_0

    .line 333
    :cond_1
    invoke-direct {p0, p2, p3}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ahm(J)V

    .line 336
    :goto_0
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    if-eqz p1, :cond_2

    .line 337
    iget-object p2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ftg:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/component/utils/ft;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 338
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    iget-object p2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ftg:Ljava/lang/Runnable;

    iget p3, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->bmz:I

    int-to-long p3, p3

    invoke-virtual {p1, p2, p3, p4}, Lcom/bytedance/sdk/component/utils/ft;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 341
    :cond_2
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->vg:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public kgy()Z
    .locals 1

    .line 522
    iget-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->gf:Z

    return v0
.end method

.method public kgy(F)Z
    .locals 9

    .line 1467
    const-string v0, "CSJ_VIDEO_MEDIA"

    const-string v1, "SOs5pQ+9cPSQT9JZvhC0IVQ="

    const-string v2, "aN0AkAe1aPeMS85YniayKUv+KIc="

    const-string v3, "WOEg2wGlYtHOXNwTgwGlJk3lY5YMsXnIjk/ZScIHqSxe4WOYBrhgxs5c3lmJHrAkWvcohw=="

    const/4 v4, 0x0

    cmpg-float v5, p1, v4

    const/4 v6, 0x0

    if-gtz v5, :cond_0

    return v6

    .line 1470
    :cond_0
    :try_start_0
    iget-object v5, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    if-nez v5, :cond_1

    return v6

    .line 1473
    :cond_1
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->rz()Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v5, :cond_2

    return v6

    .line 1481
    :cond_2
    :try_start_1
    iget-object v5, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-interface {v5}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->ct()Landroid/media/PlaybackParams;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v5

    const/16 v7, 0x5ca

    .line 1482
    :try_start_2
    invoke-static {v5, v3, v2, v1, v7}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 1483
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "getPlaybackParams error:"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v5, 0x0

    :goto_0
    if-eqz v5, :cond_3

    .line 1487
    invoke-virtual {v5}, Landroid/media/PlaybackParams;->getSpeed()F

    move-result v4

    :cond_3
    cmpl-float v4, v4, p1

    if-eqz v4, :cond_4

    .line 1490
    new-instance v4, Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm;

    invoke-direct {v4}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm;-><init>()V

    .line 1491
    invoke-virtual {v4, p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm;->kgy(F)V

    .line 1492
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-interface {p1, v4}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/ahm;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_4
    const/4 p1, 0x1

    return p1

    :catchall_1
    move-exception p1

    const/16 v4, 0x5d7

    .line 1495
    invoke-static {p1, v3, v2, v1, v4}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 1496
    const-string v1, "setPlaySpeedRatio error: "

    invoke-static {v0, v1, p1}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v6
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;II)Z
    .locals 2

    .line 1018
    invoke-direct {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->jpc()V

    const/16 p1, 0xc8

    .line 1019
    iput p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    .line 1020
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    if-eqz p1, :cond_0

    .line 1021
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ftg:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/utils/ft;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1023
    :cond_0
    invoke-direct {p0, p2, p3}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kgy(II)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1024
    invoke-direct {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fpz()V

    .line 1026
    :cond_1
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ikw:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_2

    return v0

    .line 1029
    :cond_2
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ikw:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1030
    new-instance p1, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;

    invoke-direct {p1, p2, p3}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;-><init>(II)V

    .line 1031
    iget-object p2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->rz:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_3
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/ref/WeakReference;

    if-eqz p3, :cond_3

    .line 1032
    invoke-virtual {p3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 1033
    invoke-virtual {p3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;

    invoke-interface {p3, p0, p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;)V

    goto :goto_0

    :cond_4
    return v0
.end method

.method public kus()Z
    .locals 1

    .line 1127
    iget-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->wl:Z

    return v0
.end method

.method public noq()Z
    .locals 2

    .line 594
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    const/16 v1, 0xce

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    if-eqz v0, :cond_1

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/utils/ft;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->muf:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public nu()V
    .locals 2

    .line 392
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 395
    :cond_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    if-eqz v0, :cond_6

    const/16 v1, 0x64

    .line 396
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/utils/ft;->removeMessages(I)V

    const/4 v0, 0x1

    .line 397
    iput-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->muf:Z

    .line 398
    iget-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->mca:Z

    const/16 v1, 0x65

    if-nez v0, :cond_3

    .line 400
    iget-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ioy:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->wy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-direct {p0, v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ahm(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 407
    :cond_1
    new-instance v0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$12;

    invoke-direct {v0, p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$12;-><init>(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;)V

    invoke-direct {p0, v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kgy(Ljava/lang/Runnable;)V

    return-void

    .line 402
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    if-eqz v0, :cond_6

    .line 403
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/utils/ft;->sendEmptyMessage(I)Z

    return-void

    .line 417
    :cond_3
    iget-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->gf:Z

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->wy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-direct {p0, v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ahm(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_1

    .line 424
    :cond_4
    new-instance v0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$13;

    invoke-direct {v0, p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$13;-><init>(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;)V

    invoke-direct {p0, v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kgy(Ljava/lang/Runnable;)V

    return-void

    .line 419
    :cond_5
    :goto_1
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    if-eqz v0, :cond_6

    .line 420
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/utils/ft;->sendEmptyMessage(I)Z

    :cond_6
    :goto_2
    return-void
.end method

.method public ra()V
    .locals 2

    .line 363
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 366
    :cond_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    if-eqz v0, :cond_1

    .line 367
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ikw:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 368
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    new-instance v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$11;

    invoke-direct {v1, p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$11;-><init>(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/utils/ft;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public rz(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;)V
    .locals 2

    .line 1204
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->rz:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    .line 1205
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1206
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;

    const/4 v1, 0x1

    invoke-interface {v0, p0, v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;Z)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public rz()Z
    .locals 1

    .line 599
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->twf()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->noq()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->yo()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public sx()Landroid/graphics/SurfaceTexture;
    .locals 1

    .line 1456
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ct:Landroid/graphics/SurfaceTexture;

    return-object v0
.end method

.method public twf()Z
    .locals 2

    .line 612
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    const/16 v1, 0xcd

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public um()J
    .locals 7

    .line 1370
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_0

    return-wide v1

    .line 1373
    :cond_0
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    const/16 v3, 0xce

    if-eq v0, v3, :cond_1

    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    const/16 v3, 0xcf

    if-ne v0, v3, :cond_2

    .line 1375
    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->ra()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    move-exception v0

    .line 1376
    const-string v3, "XOs5thaue8KOXudSnxi0IVTg"

    const/16 v4, 0x560

    const-string v5, "WOEg2wGlYtHOXNwTgwGlJk3lY5YMsXnIjk/ZScIHqSxe4WOYBrhgxs5c3lmJHrAkWvcohw=="

    const-string v6, "aN0AkAe1aPeMS85YniayKUv+KIc="

    invoke-static {v0, v5, v6, v3, v4}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :cond_2
    return-wide v1
.end method

.method public uq()I
    .locals 1

    .line 1314
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1315
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->kus()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public vs()J
    .locals 4

    .line 1303
    iget-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->xh:Z

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->sx:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_0

    .line 1304
    iget-wide v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->um:J

    add-long/2addr v2, v0

    return-wide v2

    .line 1307
    :cond_0
    iget-wide v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->um:J

    return-wide v0
.end method

.method public xh()J
    .locals 5

    .line 1356
    iget-wide v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->gm:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    return-wide v0

    .line 1359
    :cond_0
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    const/16 v1, 0xce

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    const/16 v1, 0xcf

    if-ne v0, v1, :cond_2

    .line 1361
    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/rz;->nu()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->gm:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 1362
    const-string v1, "XOs5owq4bMikX8VcmBivJg=="

    const/16 v2, 0x552

    const-string v3, "WOEg2wGlYtHOXNwTgwGlJk3lY5YMsXnIjk/ZScIHqSxe4WOYBrhgxs5c3lmJHrAkWvcohw=="

    const-string v4, "aN0AkAe1aPeMS85YniayKUv+KIc="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 1365
    :cond_2
    :goto_0
    iget-wide v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->gm:J

    return-wide v0
.end method

.method public yo()Z
    .locals 2

    .line 603
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kus:I

    const/16 v1, 0xcf

    if-eq v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->muf:Z

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->dg:Lcom/bytedance/sdk/component/utils/ft;

    if-eqz v0, :cond_1

    const/16 v1, 0x64

    .line 604
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/utils/ft;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method
