.class public Lcom/inmobi/media/b70;
.super Lcom/inmobi/media/r7;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/j0;
.implements Lcom/inmobi/media/y7;
.implements Landroid/view/GestureDetector$OnGestureListener;
.implements Landroid/view/GestureDetector$OnDoubleTapListener;
.implements Lcom/inmobi/media/zz;
.implements Lcom/inmobi/media/f50;


# static fields
.field public static final i1:Lcom/inmobi/media/h60;

.field public static final j1:Lcom/inmobi/media/g60;

.field public static final k1:Ljava/lang/String;

.field public static final l1:Lcom/inmobi/media/x5;


# instance fields
.field public volatile A:Lkotlinx/coroutines/Job;

.field public A0:Lcom/inmobi/media/at;

.field public B:Ljava/lang/String;

.field public final B0:Landroid/view/GestureDetector;

.field public C:Lcom/inmobi/media/jt;

.field public final C0:Lcom/inmobi/media/gf0;

.field public D:Z

.field public D0:Z

.field public E:Lorg/json/JSONObject;

.field public E0:Z

.field public F:Lorg/json/JSONObject;

.field public F0:Lcom/inmobi/media/te;

.field public G:Z

.field public G0:Lcom/inmobi/media/re;

.field public H:Z

.field public H0:Ljava/lang/String;

.field public I:Z

.field public I0:Lcom/inmobi/media/yz;

.field public J:Z

.field public J0:Z

.field public K:Lcom/inmobi/media/sl0;

.field public K0:Lcom/inmobi/media/r2;

.field public L:Z

.field public final L0:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public M:Z

.field public M0:Z

.field public N:Ljava/lang/String;

.field public N0:Lcom/inmobi/media/a1;

.field public final O:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public O0:Ljava/lang/String;

.field public final P:Ljava/lang/Object;

.field public P0:Z

.field public final Q:Ljava/lang/Object;

.field public Q0:Lcom/inmobi/media/in0;

.field public R:Z

.field public R0:Z

.field public final S:Z

.field public S0:Ljava/util/Map;

.field public T:Landroid/view/View;

.field public final T0:Lcom/inmobi/media/l60;

.field public U:Landroid/webkit/WebChromeClient$CustomViewCallback;

.field public final U0:Lcom/inmobi/media/a70;

.field public V:I

.field public V0:Ljava/lang/String;

.field public W:Z

.field public final W0:Lcom/inmobi/media/q60;

.field public final X0:Lcom/inmobi/media/m60;

.field public final Y0:Lcom/inmobi/media/j60;

.field public Z0:Z

.field public a0:Z

.field public a1:Lcom/inmobi/media/yb;

.field public final b:B

.field public b0:J

.field public b1:Lcom/inmobi/media/yj;

.field public final c:Ljava/util/Set;

.field public c0:Ljava/lang/String;

.field public c1:Z

.field public d:Ljava/lang/String;

.field public final d0:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public d1:Lcom/inmobi/media/z60;

.field public final e:Z

.field public e0:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

.field public e1:Lcom/inmobi/media/sk;

.field public f:Ljava/lang/String;

.field public f0:Lcom/inmobi/media/l70;

.field public final f1:Lcom/inmobi/media/u60;

.field public volatile g:J

.field public final g0:Lkotlin/Lazy;

.field public final g1:Lcom/inmobi/media/f60;

.field public final h:Lcom/inmobi/media/f70;

.field public h0:Lcom/inmobi/media/d10;

.field public h1:Lcom/inmobi/media/gn0;

.field public final i:Lcom/inmobi/media/am;

.field public final i0:Lkotlin/Lazy;

.field public final j:Lcom/inmobi/media/c80;

.field public j0:Ljava/lang/String;

.field public final k:Lcom/inmobi/media/vm0;

.field public k0:Ljava/util/Map;

.field public final l:Lcom/inmobi/media/u1;

.field public l0:Lcom/inmobi/media/x7;

.field public final m:Lcom/inmobi/media/core/config/models/AdConfig;

.field public m0:Lcom/inmobi/media/j0;

.field public volatile n:Z

.field public n0:Z

.field public volatile o:Z

.field public o0:Lcom/inmobi/media/c2;

.field public volatile p:Z

.field public p0:Lcom/inmobi/media/ql0;

.field public q:Lcom/inmobi/media/a10;

.field public final q0:Z

.field public r:B

.field public r0:I

.field public final s:Lcom/inmobi/media/s90;

.field public s0:Ljava/lang/String;

.field public final t:Lkotlin/Lazy;

.field public t0:[I

.field public u:Ljava/lang/ref/WeakReference;

.field public u0:J

.field public v:Ljava/lang/ref/WeakReference;

.field public v0:I

.field public w:Ljava/lang/ref/WeakReference;

.field public final w0:Lcom/inmobi/media/k60;

.field public x:Lcom/inmobi/media/d70;

.field public final x0:Lcom/inmobi/media/o60;

.field public final y:Lkotlinx/coroutines/sync/Mutex;

.field public y0:I

.field public final z:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public z0:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/inmobi/media/h60;

    invoke-direct {v0}, Lcom/inmobi/media/h60;-><init>()V

    sput-object v0, Lcom/inmobi/media/b70;->i1:Lcom/inmobi/media/h60;

    .line 1
    new-instance v0, Lcom/inmobi/media/g60;

    invoke-direct {v0}, Lcom/inmobi/media/g60;-><init>()V

    sput-object v0, Lcom/inmobi/media/b70;->j1:Lcom/inmobi/media/g60;

    .line 5
    const-string v0, "b70"

    sput-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    .line 20
    new-instance v0, Lcom/inmobi/media/x5;

    .line 21
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v2, Lcom/inmobi/media/b70$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Lcom/inmobi/media/b70$$ExternalSyntheticLambda3;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x1

    .line 22
    invoke-direct {v0, v1, v2, v3, v4}, Lcom/inmobi/media/x5;-><init>(Ljava/lang/Object;Lkotlin/jvm/functions/Function0;ZZ)V

    sput-object v0, Lcom/inmobi/media/b70;->l1:Lcom/inmobi/media/x5;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;BLjava/util/LinkedHashSet;Ljava/lang/String;Ljava/lang/String;JLcom/inmobi/media/f70;Lcom/inmobi/media/am;Lcom/inmobi/media/c80;Lcom/inmobi/media/vm0;Lcom/inmobi/media/u1;Lcom/inmobi/media/core/config/models/AdConfig;I)V
    .locals 18

    move/from16 v0, p14

    and-int/lit8 v1, v0, 0x4

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move-object v6, v2

    goto :goto_0

    :cond_0
    move-object/from16 v6, p3

    :goto_0
    and-int/lit8 v1, v0, 0x8

    if-eqz v1, :cond_1

    move-object v7, v2

    goto :goto_1

    :cond_1
    move-object/from16 v7, p4

    :goto_1
    and-int/lit8 v1, v0, 0x10

    if-eqz v1, :cond_2

    const/4 v1, 0x0

    goto :goto_2

    :cond_2
    const/4 v1, 0x1

    :goto_2
    move v8, v1

    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_3

    .line 1
    const-string v1, "DEFAULT"

    move-object v9, v1

    goto :goto_3

    :cond_3
    move-object/from16 v9, p5

    :goto_3
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_4

    const-wide/16 v3, -0x1

    move-wide v10, v3

    goto :goto_4

    :cond_4
    move-wide/from16 v10, p6

    :goto_4
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_5

    move-object v12, v2

    goto :goto_5

    :cond_5
    move-object/from16 v12, p8

    :goto_5
    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move/from16 v5, p2

    move-object/from16 v13, p9

    move-object/from16 v14, p10

    move-object/from16 v15, p11

    move-object/from16 v16, p12

    move-object/from16 v17, p13

    .line 2
    invoke-direct/range {v3 .. v17}, Lcom/inmobi/media/b70;-><init>(Landroid/content/Context;BLjava/util/Set;Ljava/lang/String;ZLjava/lang/String;JLcom/inmobi/media/f70;Lcom/inmobi/media/am;Lcom/inmobi/media/c80;Lcom/inmobi/media/vm0;Lcom/inmobi/media/u1;Lcom/inmobi/media/core/config/models/AdConfig;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;BLjava/util/Set;Ljava/lang/String;ZLjava/lang/String;JLcom/inmobi/media/f70;Lcom/inmobi/media/am;Lcom/inmobi/media/c80;Lcom/inmobi/media/vm0;Lcom/inmobi/media/u1;Lcom/inmobi/media/core/config/models/AdConfig;)V
    .locals 1

    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p0, v0}, Lcom/inmobi/media/r7;-><init>(Landroid/content/Context;)V

    .line 4
    iput-byte p2, p0, Lcom/inmobi/media/b70;->b:B

    .line 5
    iput-object p3, p0, Lcom/inmobi/media/b70;->c:Ljava/util/Set;

    .line 6
    iput-object p4, p0, Lcom/inmobi/media/b70;->d:Ljava/lang/String;

    .line 7
    iput-boolean p5, p0, Lcom/inmobi/media/b70;->e:Z

    .line 8
    iput-object p6, p0, Lcom/inmobi/media/b70;->f:Ljava/lang/String;

    .line 9
    iput-wide p7, p0, Lcom/inmobi/media/b70;->g:J

    .line 10
    iput-object p9, p0, Lcom/inmobi/media/b70;->h:Lcom/inmobi/media/f70;

    .line 11
    iput-object p10, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    .line 12
    iput-object p11, p0, Lcom/inmobi/media/b70;->j:Lcom/inmobi/media/c80;

    .line 13
    iput-object p12, p0, Lcom/inmobi/media/b70;->k:Lcom/inmobi/media/vm0;

    .line 15
    iput-object p13, p0, Lcom/inmobi/media/b70;->l:Lcom/inmobi/media/u1;

    .line 16
    iput-object p14, p0, Lcom/inmobi/media/b70;->m:Lcom/inmobi/media/core/config/models/AdConfig;

    const/4 p3, 0x1

    .line 60
    iput-boolean p3, p0, Lcom/inmobi/media/b70;->p:Z

    .line 390
    new-instance p4, Lcom/inmobi/media/x60;

    invoke-direct {p4, p0}, Lcom/inmobi/media/x60;-><init>(Lcom/inmobi/media/b70;)V

    iput-object p4, p0, Lcom/inmobi/media/b70;->q:Lcom/inmobi/media/a10;

    .line 417
    new-instance p4, Lcom/inmobi/media/s90;

    invoke-direct {p4, p10}, Lcom/inmobi/media/s90;-><init>(Lcom/inmobi/media/am;)V

    iput-object p4, p0, Lcom/inmobi/media/b70;->s:Lcom/inmobi/media/s90;

    .line 418
    new-instance p4, Lcom/inmobi/media/b70$$ExternalSyntheticLambda13;

    invoke-direct {p4, p0}, Lcom/inmobi/media/b70$$ExternalSyntheticLambda13;-><init>(Lcom/inmobi/media/b70;)V

    invoke-static {p4}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p4

    iput-object p4, p0, Lcom/inmobi/media/b70;->t:Lkotlin/Lazy;

    .line 428
    new-instance p4, Ljava/lang/ref/WeakReference;

    const/4 p5, 0x0

    invoke-direct {p4, p5}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p4, p0, Lcom/inmobi/media/b70;->u:Ljava/lang/ref/WeakReference;

    .line 432
    new-instance p4, Ljava/lang/ref/WeakReference;

    invoke-direct {p4, p5}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p4, p0, Lcom/inmobi/media/b70;->v:Ljava/lang/ref/WeakReference;

    const/4 p4, 0x0

    .line 439
    invoke-static {p4, p3, p5}, Lkotlinx/coroutines/sync/MutexKt;->Mutex$default(ZILjava/lang/Object;)Lkotlinx/coroutines/sync/Mutex;

    move-result-object p5

    iput-object p5, p0, Lcom/inmobi/media/b70;->y:Lkotlinx/coroutines/sync/Mutex;

    .line 440
    new-instance p5, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p5, p4}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p5, p0, Lcom/inmobi/media/b70;->z:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 446
    const-string p5, "Default"

    iput-object p5, p0, Lcom/inmobi/media/b70;->B:Ljava/lang/String;

    .line 456
    iput-boolean p3, p0, Lcom/inmobi/media/b70;->G:Z

    .line 458
    iput-boolean p3, p0, Lcom/inmobi/media/b70;->H:Z

    .line 462
    iput-boolean p3, p0, Lcom/inmobi/media/b70;->J:Z

    .line 463
    sget-object p5, Lcom/inmobi/media/sl0;->a:Lcom/inmobi/media/sl0;

    iput-object p5, p0, Lcom/inmobi/media/b70;->K:Lcom/inmobi/media/sl0;

    .line 479
    new-instance p5, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p5, p4}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p5, p0, Lcom/inmobi/media/b70;->O:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 480
    new-instance p5, Ljava/lang/Object;

    invoke-direct {p5}, Ljava/lang/Object;-><init>()V

    iput-object p5, p0, Lcom/inmobi/media/b70;->P:Ljava/lang/Object;

    .line 481
    new-instance p5, Ljava/lang/Object;

    invoke-direct {p5}, Ljava/lang/Object;-><init>()V

    iput-object p5, p0, Lcom/inmobi/media/b70;->Q:Ljava/lang/Object;

    .line 483
    iput-boolean p3, p0, Lcom/inmobi/media/b70;->S:Z

    const/4 p5, -0x1

    .line 486
    iput p5, p0, Lcom/inmobi/media/b70;->V:I

    const-wide/high16 p5, -0x8000000000000000L

    .line 491
    iput-wide p5, p0, Lcom/inmobi/media/b70;->b0:J

    .line 495
    new-instance p5, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p5, p4}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p5, p0, Lcom/inmobi/media/b70;->d0:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 502
    sget-object p5, Lkotlin/LazyThreadSafetyMode;->PUBLICATION:Lkotlin/LazyThreadSafetyMode;

    new-instance p6, Lcom/inmobi/media/b70$$ExternalSyntheticLambda14;

    invoke-direct {p6, p0}, Lcom/inmobi/media/b70$$ExternalSyntheticLambda14;-><init>(Lcom/inmobi/media/b70;)V

    invoke-static {p5, p6}, Lkotlin/LazyKt;->lazy(Lkotlin/LazyThreadSafetyMode;Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p5

    iput-object p5, p0, Lcom/inmobi/media/b70;->g0:Lkotlin/Lazy;

    .line 507
    new-instance p5, Lcom/inmobi/media/b70$$ExternalSyntheticLambda1;

    invoke-direct {p5}, Lcom/inmobi/media/b70$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p5}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p5

    iput-object p5, p0, Lcom/inmobi/media/b70;->i0:Lkotlin/Lazy;

    .line 555
    new-instance p5, Lcom/inmobi/media/k60;

    invoke-direct {p5, p0}, Lcom/inmobi/media/k60;-><init>(Lcom/inmobi/media/b70;)V

    iput-object p5, p0, Lcom/inmobi/media/b70;->w0:Lcom/inmobi/media/k60;

    .line 561
    new-instance p5, Lcom/inmobi/media/o60;

    invoke-direct {p5, p0}, Lcom/inmobi/media/o60;-><init>(Lcom/inmobi/media/b70;)V

    iput-object p5, p0, Lcom/inmobi/media/b70;->x0:Lcom/inmobi/media/o60;

    const/high16 p5, -0x80000000

    .line 573
    iput p5, p0, Lcom/inmobi/media/b70;->y0:I

    .line 574
    iput p5, p0, Lcom/inmobi/media/b70;->z0:I

    .line 588
    new-instance p5, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p5, p3}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p5, p0, Lcom/inmobi/media/b70;->L0:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 608
    new-instance p5, Lcom/inmobi/media/l60;

    invoke-direct {p5, p0}, Lcom/inmobi/media/l60;-><init>(Lcom/inmobi/media/b70;)V

    iput-object p5, p0, Lcom/inmobi/media/b70;->T0:Lcom/inmobi/media/l60;

    .line 623
    new-instance p5, Lcom/inmobi/media/a70;

    invoke-direct {p5, p0}, Lcom/inmobi/media/a70;-><init>(Lcom/inmobi/media/b70;)V

    iput-object p5, p0, Lcom/inmobi/media/b70;->U0:Lcom/inmobi/media/a70;

    .line 638
    const-string p5, "html"

    iput-object p5, p0, Lcom/inmobi/media/b70;->V0:Ljava/lang/String;

    .line 640
    new-instance p5, Lcom/inmobi/media/q60;

    invoke-direct {p5, p0, p1}, Lcom/inmobi/media/q60;-><init>(Lcom/inmobi/media/b70;Landroid/content/Context;)V

    iput-object p5, p0, Lcom/inmobi/media/b70;->W0:Lcom/inmobi/media/q60;

    .line 688
    new-instance p5, Lcom/inmobi/media/m60;

    invoke-direct {p5, p0}, Lcom/inmobi/media/m60;-><init>(Lcom/inmobi/media/b70;)V

    iput-object p5, p0, Lcom/inmobi/media/b70;->X0:Lcom/inmobi/media/m60;

    .line 751
    new-instance p5, Lcom/inmobi/media/j60;

    invoke-direct {p5, p0}, Lcom/inmobi/media/j60;-><init>(Lcom/inmobi/media/b70;)V

    iput-object p5, p0, Lcom/inmobi/media/b70;->Y0:Lcom/inmobi/media/j60;

    .line 767
    sget-object p5, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p5, Ljava/lang/StringBuilder;

    const-string p6, "init constructor "

    invoke-direct {p5, p6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 771
    sget-object p5, Lcom/inmobi/media/b70;->i1:Lcom/inmobi/media/h60;

    .line 772
    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 773
    sget-object p5, Lcom/inmobi/media/b70;->l1:Lcom/inmobi/media/x5;

    .line 774
    invoke-virtual {p5}, Lcom/inmobi/media/x5;->a()V

    .line 775
    iput-object p0, p0, Lcom/inmobi/media/b70;->m0:Lcom/inmobi/media/j0;

    .line 776
    iput-boolean p3, p0, Lcom/inmobi/media/b70;->q0:Z

    .line 777
    new-instance p5, Lcom/inmobi/media/yz;

    invoke-direct {p5}, Lcom/inmobi/media/yz;-><init>()V

    iput-object p5, p0, Lcom/inmobi/media/b70;->I0:Lcom/inmobi/media/yz;

    .line 778
    new-instance p5, Landroid/view/GestureDetector;

    invoke-direct {p5, p1, p0}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    .line 779
    invoke-virtual {p5, p0}, Landroid/view/GestureDetector;->setOnDoubleTapListener(Landroid/view/GestureDetector$OnDoubleTapListener;)V

    if-ne p2, p3, :cond_0

    goto :goto_0

    :cond_0
    move p3, p4

    .line 780
    :goto_0
    invoke-virtual {p5, p3}, Landroid/view/GestureDetector;->setIsLongpressEnabled(Z)V

    .line 781
    iput-object p5, p0, Lcom/inmobi/media/b70;->B0:Landroid/view/GestureDetector;

    .line 785
    new-instance p2, Lcom/inmobi/media/gf0;

    invoke-direct {p2, p0}, Lcom/inmobi/media/gf0;-><init>(Lcom/inmobi/media/b70;)V

    iput-object p2, p0, Lcom/inmobi/media/b70;->C0:Lcom/inmobi/media/gf0;

    .line 786
    iget-boolean p2, p0, Lcom/inmobi/media/b70;->n:Z

    if-eqz p2, :cond_1

    .line 787
    iget-object p2, p0, Lcom/inmobi/media/b70;->A0:Lcom/inmobi/media/at;

    if-nez p2, :cond_1

    .line 788
    new-instance p2, Lcom/inmobi/media/at;

    invoke-direct {p2, p0}, Lcom/inmobi/media/at;-><init>(Lcom/inmobi/media/b70;)V

    iput-object p2, p0, Lcom/inmobi/media/b70;->A0:Lcom/inmobi/media/at;

    :cond_1
    if-eqz p9, :cond_2

    .line 789
    new-instance p2, Lcom/inmobi/media/l70;

    invoke-direct {p2, p9}, Lcom/inmobi/media/l70;-><init>(Lcom/inmobi/media/f70;)V

    iput-object p2, p0, Lcom/inmobi/media/b70;->f0:Lcom/inmobi/media/l70;

    .line 791
    :cond_2
    invoke-static {p0, p10}, Lcom/inmobi/media/d60;->a(Ljava/lang/Object;Lcom/inmobi/media/am;)V

    if-eqz p13, :cond_4

    .line 792
    iget-object p2, p13, Lcom/inmobi/media/u1;->a:Ljava/lang/String;

    .line 793
    invoke-virtual {p0, p2}, Lcom/inmobi/media/b70;->setAdType(Ljava/lang/String;)V

    .line 794
    iget-boolean p2, p13, Lcom/inmobi/media/u1;->b:Z

    .line 795
    iput-boolean p2, p0, Lcom/inmobi/media/b70;->Z0:Z

    .line 796
    iget-wide p2, p13, Lcom/inmobi/media/u1;->c:J

    .line 797
    iput-wide p2, p0, Lcom/inmobi/media/b70;->b0:J

    .line 798
    iget-boolean p2, p13, Lcom/inmobi/media/u1;->d:Z

    .line 799
    iput-boolean p2, p0, Lcom/inmobi/media/b70;->n0:Z

    .line 800
    iget-object p2, p13, Lcom/inmobi/media/u1;->e:Ljava/lang/String;

    .line 801
    invoke-virtual {p0, p2}, Lcom/inmobi/media/b70;->setCreativeId(Ljava/lang/String;)V

    .line 802
    iget-object p2, p13, Lcom/inmobi/media/u1;->i:Lcom/inmobi/media/c2;

    .line 803
    iput-object p2, p0, Lcom/inmobi/media/b70;->o0:Lcom/inmobi/media/c2;

    .line 804
    iget-object p2, p13, Lcom/inmobi/media/u1;->j:Ljava/lang/String;

    .line 805
    iput-object p2, p0, Lcom/inmobi/media/b70;->s0:Ljava/lang/String;

    .line 806
    iget-object p2, p13, Lcom/inmobi/media/u1;->g:Ljava/lang/String;

    .line 807
    iput-object p2, p0, Lcom/inmobi/media/b70;->V0:Ljava/lang/String;

    .line 808
    iget-object p2, p13, Lcom/inmobi/media/u1;->h:Ljava/lang/String;

    if-eqz p2, :cond_3

    .line 809
    invoke-direct {p0, p2}, Lcom/inmobi/media/b70;->setAdSize(Ljava/lang/String;)V

    .line 810
    :cond_3
    iget-object p2, p13, Lcom/inmobi/media/u1;->k:Ljava/util/Map;

    .line 811
    invoke-virtual {p0, p2}, Lcom/inmobi/media/b70;->setTelemetryManagerMap(Ljava/util/Map;)V

    .line 812
    iget-object p2, p13, Lcom/inmobi/media/u1;->f:Ljava/lang/String;

    .line 813
    invoke-virtual {p0, p2}, Lcom/inmobi/media/b70;->b(Ljava/lang/String;)V

    .line 1537
    :cond_4
    new-instance p2, Lcom/inmobi/media/z60;

    invoke-direct {p2, p0}, Lcom/inmobi/media/z60;-><init>(Lcom/inmobi/media/b70;)V

    iput-object p2, p0, Lcom/inmobi/media/b70;->d1:Lcom/inmobi/media/z60;

    .line 1673
    new-instance p2, Lcom/inmobi/media/p60;

    invoke-direct {p2, p0}, Lcom/inmobi/media/p60;-><init>(Lcom/inmobi/media/b70;)V

    iput-object p2, p0, Lcom/inmobi/media/b70;->e1:Lcom/inmobi/media/sk;

    .line 2500
    new-instance p2, Lcom/inmobi/media/u60;

    invoke-direct {p2, p0}, Lcom/inmobi/media/u60;-><init>(Lcom/inmobi/media/b70;)V

    iput-object p2, p0, Lcom/inmobi/media/b70;->f1:Lcom/inmobi/media/u60;

    .line 2539
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object p2

    invoke-virtual {p2}, Lcom/inmobi/media/core/config/models/AdConfig;->getRendering()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object p2

    invoke-virtual {p2}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getDisableShowCustomView()Z

    move-result p2

    if-eqz p2, :cond_5

    .line 2540
    new-instance p2, Lcom/inmobi/media/f60;

    invoke-direct {p2, p0}, Lcom/inmobi/media/f60;-><init>(Lcom/inmobi/media/b70;)V

    goto :goto_1

    .line 2542
    :cond_5
    new-instance p2, Lcom/inmobi/media/i60;

    invoke-direct {p2, p0}, Lcom/inmobi/media/i60;-><init>(Lcom/inmobi/media/b70;)V

    .line 2543
    :goto_1
    iput-object p2, p0, Lcom/inmobi/media/b70;->g1:Lcom/inmobi/media/f60;

    .line 3187
    iget-boolean p2, p0, Lcom/inmobi/media/b70;->Z0:Z

    if-nez p2, :cond_7

    invoke-static {p1}, Lcom/inmobi/media/ba;->a(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_6

    goto :goto_2

    .line 3195
    :cond_6
    new-instance p1, Lcom/inmobi/media/gn0;

    invoke-direct {p1, p4, p4, p4, p4}, Lcom/inmobi/media/gn0;-><init>(IIII)V

    goto :goto_3

    .line 3196
    :cond_7
    :goto_2
    new-instance p1, Lcom/inmobi/media/gn0;

    const/16 p2, 0x2c

    invoke-direct {p1, p4, p2, p2, p4}, Lcom/inmobi/media/gn0;-><init>(IIII)V

    .line 3197
    :goto_3
    iput-object p1, p0, Lcom/inmobi/media/b70;->h1:Lcom/inmobi/media/gn0;

    return-void
.end method

.method public static final A()Z
    .locals 3

    .line 1
    sget-object v0, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 2
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "default"

    invoke-static {v0, v1}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    .line 4
    iget-object v0, v0, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-string v1, "enableImraidLogs"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static final C()Lcom/inmobi/media/core/config/models/TelemetryConfig$LandingPageConfig;
    .locals 2

    .line 1
    sget-object v0, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v1, Lcom/inmobi/media/core/config/models/TelemetryConfig;

    invoke-virtual {v0, v1}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v0

    .line 2
    check-cast v0, Lcom/inmobi/media/core/config/models/TelemetryConfig;

    .line 3
    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/TelemetryConfig;->getLpConfig()Lcom/inmobi/media/core/config/models/TelemetryConfig$LandingPageConfig;

    move-result-object v0

    return-object v0
.end method

.method public static final a(Lcom/inmobi/media/b70;Z)Lkotlin/Unit;
    .locals 3

    .line 365
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    .line 366
    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "onRenderProcessGone"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 367
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getListener()Lcom/inmobi/media/d70;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/inmobi/media/d70;->a(Lcom/inmobi/media/b70;Z)V

    .line 368
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a(Lcom/inmobi/media/j70;)Lkotlin/Unit;
    .locals 0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->m()V

    .line 8
    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 9
    invoke-virtual {p0}, Landroid/webkit/WebView;->destroy()V

    .line 10
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a(Ljava/lang/String;Ljava/util/Map;)Lkotlin/Unit;
    .locals 1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    sget-object v0, Lcom/inmobi/ads/rendering/InMobiAdActivity;->u:Lcom/inmobi/media/b70;

    if-eqz v0, :cond_0

    .line 5
    invoke-virtual {v0, p0, p1}, Lcom/inmobi/media/b70;->b(Ljava/lang/String;Ljava/util/Map;)V

    .line 6
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a(Lorg/json/JSONObject;)Lkotlin/Unit;
    .locals 1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    sget-object v0, Lcom/inmobi/ads/rendering/InMobiAdActivity;->u:Lcom/inmobi/media/b70;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0, p0}, Lcom/inmobi/media/b70;->c(Lorg/json/JSONObject;)V

    .line 3
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static a(Lcom/inmobi/media/b70;)V
    .locals 3

    .line 371
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getFullScreenActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 372
    iget-object p0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p0, Lcom/inmobi/media/bm;

    const-string v2, "fullScreenActivity is not null and finishing"

    invoke-virtual {p0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 373
    :cond_0
    instance-of p0, v0, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    if-eqz p0, :cond_1

    move-object p0, v0

    check-cast p0, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_2

    .line 374
    invoke-virtual {p0}, Lcom/inmobi/ads/rendering/InMobiAdActivity;->b()V

    return-void

    .line 375
    :cond_2
    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    :cond_3
    return-void
.end method

.method public static final a(Lcom/inmobi/media/b70;[BLcom/inmobi/ads/WatermarkData;)V
    .locals 3

    .line 71
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "adding overlay to renderview"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Lcom/inmobi/ads/WatermarkData;->getAlpha()F

    move-result p2

    invoke-static {v0, p1, p2}, Lcom/inmobi/media/lm0;->a(Landroid/content/Context;[BF)Landroid/widget/FrameLayout;

    move-result-object p1

    .line 74
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 76
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p2, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 77
    :cond_1
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getViewableAd()Lcom/inmobi/media/ql0;

    move-result-object p2

    .line 79
    sget-object v0, Lcom/iab/omid/library/inmobi/adsession/FriendlyObstructionPurpose;->NOT_VISIBLE:Lcom/iab/omid/library/inmobi/adsession/FriendlyObstructionPurpose;

    .line 80
    invoke-virtual {p2, p1, v0}, Lcom/inmobi/media/ql0;->a(Landroid/view/View;Lcom/iab/omid/library/inmobi/adsession/FriendlyObstructionPurpose;)V

    .line 81
    iget-object p1, p0, Lcom/inmobi/media/b70;->e0:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    if-eqz p1, :cond_2

    .line 82
    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    const/4 p1, 0x0

    .line 83
    iput-object p1, p0, Lcom/inmobi/media/b70;->e0:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    :cond_2
    return-void
.end method

.method public static final b(Lcom/inmobi/media/j70;)Lkotlin/Unit;
    .locals 0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 95
    invoke-virtual {p0}, Lcom/inmobi/media/j70;->p()V

    .line 96
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final b(Lcom/inmobi/media/b70;)V
    .locals 1

    .line 94
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getListener()Lcom/inmobi/media/d70;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/inmobi/media/d70;->j(Lcom/inmobi/media/b70;)V

    return-void
.end method

.method public static final c(Lcom/inmobi/media/b70;)Lcom/inmobi/media/ve0;
    .locals 3

    .line 1
    new-instance v0, Lcom/inmobi/media/ve0;

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object p0

    invoke-virtual {p0}, Lcom/inmobi/media/core/config/models/AdConfig;->getRendering()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object p0

    invoke-virtual {p0}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getScrollThrottleInterval()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Lcom/inmobi/media/ve0;-><init>(J)V

    return-object v0
.end method

.method public static final c(Lcom/inmobi/media/j70;)Lkotlin/Unit;
    .locals 0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    invoke-virtual {p0}, Lcom/inmobi/media/j70;->p()V

    .line 13
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final d(Lcom/inmobi/media/b70;)Lcom/inmobi/media/e90;
    .locals 2

    .line 1
    new-instance v0, Lcom/inmobi/media/e90;

    .line 2
    iget-object v1, p0, Lcom/inmobi/media/b70;->k:Lcom/inmobi/media/vm0;

    .line 3
    iget-object p0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    .line 4
    invoke-direct {v0, v1, p0}, Lcom/inmobi/media/e90;-><init>(Lcom/inmobi/media/vm0;Lcom/inmobi/media/am;)V

    return-object v0
.end method

.method public static d(I)Ljava/lang/String;
    .locals 2

    .line 251
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SDK_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final d(Lcom/inmobi/media/b70;Ljava/lang/String;)V
    .locals 3

    const-string v0, "javascript:try{"

    .line 225
    :try_start_0
    iget-object v1, p0, Lcom/inmobi/media/b70;->O:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_1

    .line 226
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "}catch(e){}"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 227
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "Injecting javascript"

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 231
    :cond_0
    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->c(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 235
    iget-object p0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p0, :cond_1

    .line 236
    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 237
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SDK encountered an unexpected error injecting JavaScript in the Ad container; "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 238
    check-cast p0, Lcom/inmobi/media/bm;

    invoke-virtual {p0, v0, p1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public static final g()Lkotlin/Unit;
    .locals 1

    .line 1
    sget-object v0, Lcom/inmobi/ads/rendering/InMobiAdActivity;->u:Lcom/inmobi/media/b70;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->F()V

    .line 3
    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public static synthetic getAdType$annotations()V
    .locals 0

    return-void
.end method

.method public static synthetic getCloseAssetArea$annotations()V
    .locals 0

    return-void
.end method

.method public static synthetic getImpressionType$annotations()V
    .locals 0

    return-void
.end method

.method private final getLandingPageConfig()Lcom/inmobi/media/core/config/models/TelemetryConfig$LandingPageConfig;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i0:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/core/config/models/TelemetryConfig$LandingPageConfig;

    return-object v0
.end method

.method public static synthetic getMarkupType$annotations()V
    .locals 0

    return-void
.end method

.method public static synthetic getMarkupTypeAdUnit$annotations()V
    .locals 0

    return-void
.end method

.method private final getMraidConfig()Lcom/inmobi/media/core/config/models/AdConfig$MraidConfig;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getMraidConfig()Lcom/inmobi/media/core/config/models/AdConfig$MraidConfig;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic getPlacementType$annotations()V
    .locals 0

    return-void
.end method

.method private final getScrollThrottler()Lcom/inmobi/media/ve0;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->g0:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/ve0;

    return-object v0
.end method

.method public static synthetic getViewState$annotations()V
    .locals 0

    return-void
.end method

.method public static synthetic getWindowInsetListener$annotations()V
    .locals 0

    return-void
.end method

.method public static final m(Ljava/lang/String;)S
    .locals 0

    .line 270
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Ljava/lang/Short;->parseShort(Ljava/lang/String;)S

    move-result p0

    return p0
.end method

.method private final setAdSize(Ljava/lang/String;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setAdSize "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    :cond_0
    sget-object v0, Lcom/inmobi/media/ie;->a:Lcom/inmobi/media/ke;

    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "x"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2}, Lkotlin/text/Regex;->split(Ljava/lang/CharSequence;I)Ljava/util/List;

    move-result-object v0

    .line 2471
    new-array v3, v2, [Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 2472
    aget-object v0, v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    int-to-float v0, v0

    .line 2473
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v3

    mul-float/2addr v3, v0

    float-to-int v0, v3

    .line 2474
    iput v0, p0, Lcom/inmobi/media/b70;->r0:I

    .line 2477
    new-instance v0, Lkotlin/text/Regex;

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, v2}, Lkotlin/text/Regex;->split(Ljava/lang/CharSequence;I)Ljava/util/List;

    move-result-object p1

    .line 4946
    new-array v0, v2, [Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    const/4 v0, 0x1

    .line 4947
    aget-object p1, p1, v0

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    int-to-float p1, p1

    .line 4948
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v0

    mul-float/2addr v0, p1

    float-to-int p1, v0

    .line 4949
    iget v0, p0, Lcom/inmobi/media/b70;->r0:I

    mul-int/2addr p1, v0

    int-to-long v0, p1

    iput-wide v0, p0, Lcom/inmobi/media/b70;->u0:J

    return-void
.end method

.method private final setOmidViewableAd(Lcom/inmobi/media/hf0;)V
    .locals 17

    move-object/from16 v2, p0

    move-object/from16 v0, p1

    .line 1
    iget-boolean v1, v2, Lcom/inmobi/media/b70;->c1:Z

    const-string v3, "customReferenceData"

    const/4 v4, 0x0

    if-eqz v1, :cond_8

    .line 2
    iget-object v8, v2, Lcom/inmobi/media/b70;->b1:Lcom/inmobi/media/yj;

    if-eqz v8, :cond_7

    iget-object v1, v2, Lcom/inmobi/media/b70;->p0:Lcom/inmobi/media/ql0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v13, v2, Lcom/inmobi/media/b70;->s0:Ljava/lang/String;

    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 572
    iget-object v5, v8, Lcom/inmobi/media/yj;->g:Ljava/lang/ref/WeakReference;

    invoke-virtual {v5}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/Context;

    if-nez v5, :cond_0

    goto/16 :goto_5

    .line 573
    :cond_0
    invoke-virtual {v2}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v6

    invoke-virtual {v6}, Lcom/inmobi/media/core/config/models/AdConfig;->getViewability()Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;

    move-result-object v6

    invoke-virtual {v6}, Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;->getOmidConfig()Lcom/inmobi/media/core/config/models/AdConfig$OmidConfig;

    move-result-object v6

    invoke-virtual {v6}, Lcom/inmobi/media/core/config/models/AdConfig$OmidConfig;->getOmidEnabled()Z

    move-result v6

    iput-boolean v6, v8, Lcom/inmobi/media/yj;->h:Z

    .line 574
    new-instance v6, Lcom/inmobi/media/pz;

    move-object v7, v4

    .line 578
    iget-object v4, v8, Lcom/inmobi/media/yj;->d:Lkotlinx/coroutines/CoroutineScope;

    move-object v15, v1

    move-object v1, v5

    .line 579
    new-instance v5, Lcom/inmobi/media/px;

    .line 580
    iget-object v9, v8, Lcom/inmobi/media/yj;->d:Lkotlinx/coroutines/CoroutineScope;

    .line 581
    iget-object v10, v8, Lcom/inmobi/media/yj;->c:Lcom/inmobi/media/am;

    .line 582
    invoke-direct {v5, v9, v10}, Lcom/inmobi/media/px;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/am;)V

    .line 583
    iget-object v0, v0, Lcom/inmobi/media/hf0;->b:Ljava/util/HashMap;

    .line 584
    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    instance-of v9, v3, Ljava/lang/String;

    if-eqz v9, :cond_1

    check-cast v3, Ljava/lang/String;

    goto :goto_0

    :cond_1
    move-object v3, v7

    .line 586
    :goto_0
    const-string v9, "isolateVerificationScripts"

    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    instance-of v10, v9, Ljava/lang/Boolean;

    if-eqz v10, :cond_2

    check-cast v9, Ljava/lang/Boolean;

    goto :goto_1

    :cond_2
    move-object v9, v7

    .line 587
    :goto_1
    const-string v10, "macros"

    invoke-interface {v0, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v10, v0, Ljava/util/Map;

    if-eqz v10, :cond_3

    check-cast v0, Ljava/util/Map;

    goto :goto_2

    :cond_3
    move-object v0, v7

    .line 588
    :goto_2
    new-instance v7, Lcom/inmobi/media/uj;

    .line 589
    iget-object v10, v8, Lcom/inmobi/media/yj;->a:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;

    invoke-virtual {v10}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;->getOmidTrackers()Ljava/util/List;

    move-result-object v10

    .line 590
    new-instance v11, Ljava/util/ArrayList;

    const/16 v12, 0xa

    invoke-static {v10, v12}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v12

    invoke-direct {v11, v12}, Ljava/util/ArrayList;-><init>(I)V

    .line 591
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_3
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_4

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 592
    check-cast v12, Lcom/inmobi/media/videoPlayer/model/HtmlOmidTracker;

    .line 593
    new-instance v14, Lcom/inmobi/media/qz;

    move-object/from16 p1, v0

    invoke-virtual {v12}, Lcom/inmobi/media/videoPlayer/model/HtmlOmidTracker;->getVendor()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v16, v1

    invoke-virtual {v12}, Lcom/inmobi/media/videoPlayer/model/HtmlOmidTracker;->getVerificationParams()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v12}, Lcom/inmobi/media/videoPlayer/model/HtmlOmidTracker;->getUrl()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v14, v0, v1, v12}, Lcom/inmobi/media/qz;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 604
    invoke-virtual {v11, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, p1

    move-object/from16 v1, v16

    goto :goto_3

    :cond_4
    move-object/from16 p1, v0

    move-object/from16 v16, v1

    if-nez p1, :cond_5

    .line 605
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    goto :goto_4

    :cond_5
    move-object/from16 v0, p1

    :goto_4
    if-nez v3, :cond_6

    .line 606
    const-string v3, ""

    :cond_6
    move-object v12, v3

    .line 608
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v9, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    move-object v9, v7

    move-object v10, v11

    move-object v11, v0

    .line 609
    invoke-direct/range {v9 .. v14}, Lcom/inmobi/media/uj;-><init>(Ljava/util/ArrayList;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 610
    iget-object v7, v8, Lcom/inmobi/media/yj;->c:Lcom/inmobi/media/am;

    move-object v0, v6

    move-object v6, v9

    move-object v3, v15

    move-object/from16 v1, v16

    .line 611
    invoke-direct/range {v0 .. v7}, Lcom/inmobi/media/pz;-><init>(Landroid/content/Context;Lcom/inmobi/media/b70;Lcom/inmobi/media/ql0;Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/px;Lcom/inmobi/media/uj;Lcom/inmobi/media/am;)V

    iput-object v0, v8, Lcom/inmobi/media/yj;->o:Lcom/inmobi/media/pz;

    move-object v4, v0

    goto/16 :goto_a

    :cond_7
    :goto_5
    move-object v7, v4

    goto :goto_9

    :cond_8
    move-object v7, v4

    .line 612
    iget-object v1, v0, Lcom/inmobi/media/hf0;->b:Ljava/util/HashMap;

    const-string v4, "omidAdSession"

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    instance-of v4, v1, Lcom/inmobi/media/l3;

    if-eqz v4, :cond_9

    check-cast v1, Lcom/inmobi/media/l3;

    goto :goto_6

    :cond_9
    move-object v1, v7

    .line 613
    :goto_6
    iget-object v4, v0, Lcom/inmobi/media/hf0;->b:Ljava/util/HashMap;

    const-string v5, "deferred"

    invoke-interface {v4, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    .line 614
    iget-object v4, v0, Lcom/inmobi/media/hf0;->b:Ljava/util/HashMap;

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_a

    const/4 v4, 0x1

    goto :goto_7

    :cond_a
    const/4 v4, 0x0

    .line 615
    :goto_7
    iget-object v0, v0, Lcom/inmobi/media/hf0;->b:Ljava/util/HashMap;

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v3, v0, Ljava/lang/String;

    if-eqz v3, :cond_b

    check-cast v0, Ljava/lang/String;

    goto :goto_8

    :cond_b
    move-object v0, v7

    :goto_8
    if-eqz v4, :cond_c

    if-eqz v1, :cond_c

    .line 619
    iget-object v3, v2, Lcom/inmobi/media/b70;->s0:Ljava/lang/String;

    .line 620
    sget-object v4, Lcom/inmobi/media/uz;->a:Lcom/inmobi/media/vz;

    .line 621
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 622
    iget-object v4, v4, Lcom/inmobi/media/vz;->b:Lcom/iab/omid/library/inmobi/adsession/Partner;

    .line 623
    invoke-static {v4, v2, v3, v0}, Lcom/iab/omid/library/inmobi/adsession/AdSessionContext;->createHtmlAdSessionContext(Lcom/iab/omid/library/inmobi/adsession/Partner;Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;)Lcom/iab/omid/library/inmobi/adsession/AdSessionContext;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 624
    move-object v3, v1

    check-cast v3, Lcom/inmobi/media/az;

    .line 625
    iput-object v0, v3, Lcom/inmobi/media/az;->c:Lcom/iab/omid/library/inmobi/adsession/AdSessionContext;

    :cond_c
    if-eqz v1, :cond_d

    .line 626
    new-instance v4, Lcom/inmobi/media/mz;

    iget-object v0, v2, Lcom/inmobi/media/b70;->p0:Lcom/inmobi/media/ql0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, v2, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    invoke-direct {v4, v2, v0, v1, v3}, Lcom/inmobi/media/mz;-><init>(Lcom/inmobi/media/b70;Lcom/inmobi/media/ql0;Lcom/inmobi/media/l3;Lcom/inmobi/media/am;)V

    goto :goto_a

    :cond_d
    :goto_9
    move-object v4, v7

    :goto_a
    if-eqz v4, :cond_e

    .line 627
    iput-object v4, v2, Lcom/inmobi/media/b70;->p0:Lcom/inmobi/media/ql0;

    return-void

    .line 629
    :cond_e
    iget-object v0, v2, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_10

    .line 630
    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 631
    iget-boolean v3, v2, Lcom/inmobi/media/b70;->c1:Z

    if-eqz v3, :cond_f

    .line 632
    const-string v3, "Failed to create OMID tracked hybrid video ad."

    goto :goto_b

    .line 634
    :cond_f
    const-string v3, "Did not find a OMID ad session; the IAB decorator will not be applied."

    .line 635
    :goto_b
    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v3}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    return-void
.end method


# virtual methods
.method public final B()Z
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "banner"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getMraid3Config()Lcom/inmobi/media/core/config/models/AdConfig$Mraid3Config;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$Mraid3Config;->getBannerEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "int"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getMraid3Config()Lcom/inmobi/media/core/config/models/AdConfig$Mraid3Config;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$Mraid3Config;->getInterstitialEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    return v0

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method public final D()V
    .locals 6

    .line 1
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getPlacementType()B

    move-result v0

    if-nez v0, :cond_5

    .line 2
    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onBannerAttachedToWindow "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 3
    iget-object v0, p0, Lcom/inmobi/media/b70;->v:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-nez v0, :cond_5

    .line 5
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getRendering()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getUpperBoundForActivityContext()I

    move-result v0

    const/4 v1, 0x0

    move-object v2, p0

    :goto_0
    const/4 v3, 0x0

    if-eqz v2, :cond_4

    if-ge v1, v0, :cond_4

    .line 6
    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    .line 9
    instance-of v5, v4, Landroid/app/Activity;

    if-eqz v5, :cond_0

    move-object v3, v4

    check-cast v3, Landroid/app/Activity;

    goto :goto_3

    .line 13
    :cond_0
    :goto_1
    instance-of v5, v4, Landroid/content/ContextWrapper;

    if-eqz v5, :cond_2

    .line 14
    instance-of v5, v4, Landroid/app/Activity;

    if-eqz v5, :cond_1

    move-object v3, v4

    check-cast v3, Landroid/app/Activity;

    goto :goto_3

    .line 15
    :cond_1
    check-cast v4, Landroid/content/ContextWrapper;

    invoke-virtual {v4}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v4

    goto :goto_1

    .line 19
    :cond_2
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 20
    instance-of v4, v2, Landroid/view/View;

    if-eqz v4, :cond_3

    check-cast v2, Landroid/view/View;

    goto :goto_2

    :cond_3
    move-object v2, v3

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    :goto_3
    if-eqz v3, :cond_5

    .line 21
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/inmobi/media/b70;->v:Ljava/lang/ref/WeakReference;

    .line 22
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_5
    return-void
.end method

.method public E()V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onImpressionFired "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->H()V

    .line 3
    iget-object v0, p0, Lcom/inmobi/media/b70;->b1:Lcom/inmobi/media/yj;

    if-eqz v0, :cond_5

    .line 4
    iget-object v1, v0, Lcom/inmobi/media/yj;->i:Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;

    .line 5
    iget-object v0, v0, Lcom/inmobi/media/yj;->o:Lcom/inmobi/media/pz;

    if-eqz v0, :cond_5

    invoke-virtual {v1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;->getSkippable()Z

    move-result v2

    invoke-virtual {v1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;->getSkipOffset()F

    move-result v3

    invoke-virtual {v1}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerConfig;->getAutoplay()Z

    move-result v1

    .line 6
    iget-object v4, v0, Lcom/inmobi/media/pz;->e:Lcom/inmobi/media/px;

    if-eqz v2, :cond_1

    if-eqz v4, :cond_2

    .line 7
    invoke-virtual {v4, v3, v1}, Lcom/inmobi/media/q7;->a(FZ)V

    goto :goto_0

    :cond_1
    if-eqz v4, :cond_2

    .line 12
    invoke-virtual {v4, v1}, Lcom/inmobi/media/q7;->a(Z)V

    .line 14
    :cond_2
    :goto_0
    iget-object v0, v0, Lcom/inmobi/media/pz;->e:Lcom/inmobi/media/px;

    if-eqz v0, :cond_5

    .line 15
    iget-object v1, v0, Lcom/inmobi/media/k3;->e:Lcom/iab/omid/library/inmobi/adsession/AdEvents;

    .line 19
    iget-object v2, v0, Lcom/inmobi/media/k3;->b:Lcom/inmobi/media/am;

    const-string v3, "k3"

    if-nez v1, :cond_3

    if-eqz v2, :cond_5

    .line 20
    check-cast v2, Lcom/inmobi/media/bm;

    const-string v0, "Failed to registerImpression: AdEvent is null"

    invoke-virtual {v2, v3, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    if-eqz v2, :cond_4

    .line 23
    check-cast v2, Lcom/inmobi/media/bm;

    const-string v1, "registerImpression"

    invoke-virtual {v2, v3, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    :cond_4
    iget-object v1, v0, Lcom/inmobi/media/k3;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v2, Lcom/inmobi/media/f3;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3}, Lcom/inmobi/media/f3;-><init>(Lcom/inmobi/media/k3;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v2}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/Job;

    .line 26
    :cond_5
    :goto_1
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getListener()Lcom/inmobi/media/d70;

    move-result-object v0

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getTelemetryOnAdImpression()Lcom/inmobi/media/qe0;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/inmobi/media/d70;->a(Lcom/inmobi/media/qe0;)V

    return-void
.end method

.method public final F()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onUserLandingCompleted "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    const-string v0, "window.imraid.broadcastEvent(\'onUserLandingCompleted\');"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void
.end method

.method public final G()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "processUnload "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->O:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_4

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "unload called on destroyed view"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 6
    :cond_1
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->B()Z

    move-result v0

    if-nez v0, :cond_2

    .line 7
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_4

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "mraid 3.0 is not enabled"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 10
    :cond_2
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->E0:Z

    if-eqz v0, :cond_3

    .line 11
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_4

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "unload called on failed view"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 14
    :cond_3
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->R0:Z

    if-nez v0, :cond_4

    const/4 v0, 0x1

    .line 15
    iput-boolean v0, p0, Lcom/inmobi/media/b70;->R0:Z

    .line 16
    sget-object v0, Lcom/inmobi/media/pf;->e:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/hs;

    .line 17
    new-instance v1, Lcom/inmobi/media/b70$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/inmobi/media/b70$$ExternalSyntheticLambda2;-><init>(Lcom/inmobi/media/b70;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 59
    iget-object v0, v0, Lcom/inmobi/media/hs;->a:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_4
    return-void
.end method

.method public final H()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "recordContextualData "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->a1:Lcom/inmobi/media/yb;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/inmobi/media/yb;->a()V

    :cond_1
    return-void
.end method

.method public final I()V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "sendTelemetryEventForNetworkLoad "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 3
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getCreativeId()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v2, "creativeId"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    :cond_1
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getImpressionId()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    const-string v2, "impressionId"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    :cond_2
    iget-boolean v1, p0, Lcom/inmobi/media/b70;->D0:Z

    if-eqz v1, :cond_3

    const/16 v1, 0x8a4

    goto :goto_0

    :cond_3
    const/16 v1, 0x8a3

    .line 9
    :goto_0
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    const-string v2, "errorCode"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    iget-object v1, p0, Lcom/inmobi/media/b70;->h:Lcom/inmobi/media/f70;

    if-eqz v1, :cond_4

    .line 12
    iget-object v1, v1, Lcom/inmobi/media/f70;->j:Lcom/inmobi/media/w3;

    if-eqz v1, :cond_4

    .line 13
    iget-object v1, v1, Lcom/inmobi/media/w3;->a:Lcom/inmobi/media/x3;

    .line 14
    iget-wide v1, v1, Lcom/inmobi/media/x3;->c:J

    .line 15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long/2addr v3, v1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "latency"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    :cond_4
    iget-object v1, p0, Lcom/inmobi/media/b70;->h:Lcom/inmobi/media/f70;

    if-eqz v1, :cond_5

    .line 18
    iget-object v1, v1, Lcom/inmobi/media/f70;->a:Lcom/inmobi/media/b2;

    if-eqz v1, :cond_5

    .line 19
    iget-object v1, v1, Lcom/inmobi/media/b2;->f:Ljava/lang/String;

    if-eqz v1, :cond_5

    .line 20
    const-string v2, "plType"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    :cond_5
    iget-object v1, p0, Lcom/inmobi/media/b70;->h:Lcom/inmobi/media/f70;

    if-eqz v1, :cond_6

    .line 22
    iget-object v1, v1, Lcom/inmobi/media/f70;->f:Ljava/lang/String;

    if-eqz v1, :cond_6

    .line 23
    const-string v2, "creativeType"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    :cond_6
    iget-object v1, p0, Lcom/inmobi/media/b70;->h:Lcom/inmobi/media/f70;

    if-eqz v1, :cond_7

    .line 25
    iget-object v1, v1, Lcom/inmobi/media/f70;->b:Ljava/lang/String;

    if-eqz v1, :cond_7

    .line 26
    const-string v2, "markupType"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    :cond_7
    iget-object v1, p0, Lcom/inmobi/media/b70;->h:Lcom/inmobi/media/f70;

    if-eqz v1, :cond_8

    .line 28
    iget-object v1, v1, Lcom/inmobi/media/f70;->a:Lcom/inmobi/media/b2;

    if-eqz v1, :cond_8

    .line 29
    iget-object v1, v1, Lcom/inmobi/media/b2;->e:Ljava/lang/String;

    if-eqz v1, :cond_8

    .line 30
    const-string v2, "adType"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    :cond_8
    iget-object v1, p0, Lcom/inmobi/media/b70;->h:Lcom/inmobi/media/f70;

    if-eqz v1, :cond_9

    .line 32
    iget-object v1, v1, Lcom/inmobi/media/f70;->d:Ljava/lang/String;

    if-eqz v1, :cond_9

    .line 33
    const-string v2, "metadataBlob"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    :cond_9
    iget-object v1, p0, Lcom/inmobi/media/b70;->h:Lcom/inmobi/media/f70;

    if-eqz v1, :cond_a

    .line 36
    iget-boolean v1, v1, Lcom/inmobi/media/f70;->h:Z

    .line 37
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "isRewarded"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    :cond_a
    const-string v1, "NetworkLoadLimitExceeded"

    invoke-virtual {p0, v1, v0}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/util/HashMap;)V

    return-void
.end method

.method public final J()V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setCurrentPosition "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/inmobi/media/b70;->F:Lorg/json/JSONObject;

    const/4 v0, 0x2

    .line 3
    new-array v0, v0, [I

    .line 4
    invoke-virtual {p0, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v1, 0x0

    .line 6
    :try_start_0
    iget-object v2, p0, Lcom/inmobi/media/b70;->F:Lorg/json/JSONObject;

    if-eqz v2, :cond_1

    const-string v3, "x"

    aget v4, v0, v1

    int-to-float v4, v4

    .line 7
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v5

    div-float/2addr v4, v5

    invoke-static {v4}, Lcom/inmobi/media/ba;->b(F)I

    move-result v4

    .line 8
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 9
    :cond_1
    iget-object v2, p0, Lcom/inmobi/media/b70;->F:Lorg/json/JSONObject;

    if-eqz v2, :cond_2

    const-string v3, "y"

    const/4 v4, 0x1

    aget v0, v0, v4

    int-to-float v0, v0

    .line 10
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v4

    div-float/2addr v0, v4

    invoke-static {v0}, Lcom/inmobi/media/ba;->b(F)I

    move-result v0

    .line 11
    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 12
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 13
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v2

    div-float/2addr v0, v2

    invoke-static {v0}, Lcom/inmobi/media/ba;->b(F)I

    move-result v0

    .line 14
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    .line 15
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v3

    div-float/2addr v2, v3

    invoke-static {v2}, Lcom/inmobi/media/ba;->b(F)I

    move-result v2

    .line 16
    iget-object v3, p0, Lcom/inmobi/media/b70;->F:Lorg/json/JSONObject;

    if-eqz v3, :cond_3

    const-string v4, "width"

    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 17
    :cond_3
    iget-object v0, p0, Lcom/inmobi/media/b70;->F:Lorg/json/JSONObject;

    if-eqz v0, :cond_4

    const-string v3, "height"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 20
    :catch_0
    :cond_4
    iget-object v0, p0, Lcom/inmobi/media/b70;->Q:Ljava/lang/Object;

    monitor-enter v0

    .line 21
    :try_start_1
    iput-boolean v1, p0, Lcom/inmobi/media/b70;->H:Z

    .line 22
    iget-object v1, p0, Lcom/inmobi/media/b70;->Q:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 23
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 24
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public final K()V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setDefaultPosition "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x2

    .line 2
    new-array v0, v0, [I

    .line 3
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iput-object v1, p0, Lcom/inmobi/media/b70;->E:Lorg/json/JSONObject;

    .line 4
    iget-object v1, p0, Lcom/inmobi/media/b70;->w:Ljava/lang/ref/WeakReference;

    const/4 v2, 0x0

    if-nez v1, :cond_2

    .line 5
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_1

    check-cast v3, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_1
    move-object v3, v2

    :goto_0
    invoke-direct {v1, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/inmobi/media/b70;->w:Ljava/lang/ref/WeakReference;

    .line 7
    :cond_2
    iget-object v1, p0, Lcom/inmobi/media/b70;->w:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Landroid/view/ViewGroup;

    :cond_3
    const/4 v1, 0x0

    if-eqz v2, :cond_a

    .line 8
    iget-object v2, p0, Lcom/inmobi/media/b70;->w:Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    if-eqz v2, :cond_4

    invoke-virtual {v2, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 10
    :cond_4
    :try_start_0
    iget-object v2, p0, Lcom/inmobi/media/b70;->E:Lorg/json/JSONObject;

    if-eqz v2, :cond_5

    const-string v3, "x"

    aget v4, v0, v1

    int-to-float v4, v4

    .line 11
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v5

    div-float/2addr v4, v5

    invoke-static {v4}, Lcom/inmobi/media/ba;->b(F)I

    move-result v4

    .line 12
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 13
    :cond_5
    iget-object v2, p0, Lcom/inmobi/media/b70;->E:Lorg/json/JSONObject;

    if-eqz v2, :cond_6

    const-string v3, "y"

    const/4 v4, 0x1

    aget v0, v0, v4

    int-to-float v0, v0

    .line 14
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v4

    div-float/2addr v0, v4

    invoke-static {v0}, Lcom/inmobi/media/ba;->b(F)I

    move-result v0

    .line 15
    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 16
    :cond_6
    iget-object v0, p0, Lcom/inmobi/media/b70;->w:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    goto :goto_1

    :cond_7
    move v0, v1

    :goto_1
    int-to-float v0, v0

    .line 17
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v2

    div-float/2addr v0, v2

    invoke-static {v0}, Lcom/inmobi/media/ba;->b(F)I

    move-result v0

    .line 18
    iget-object v2, p0, Lcom/inmobi/media/b70;->w:Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    goto :goto_2

    :cond_8
    move v2, v1

    :goto_2
    int-to-float v2, v2

    .line 19
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v3

    div-float/2addr v2, v3

    invoke-static {v2}, Lcom/inmobi/media/ba;->b(F)I

    move-result v2

    .line 20
    iget-object v3, p0, Lcom/inmobi/media/b70;->E:Lorg/json/JSONObject;

    if-eqz v3, :cond_9

    const-string v4, "width"

    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 21
    :cond_9
    iget-object v0, p0, Lcom/inmobi/media/b70;->E:Lorg/json/JSONObject;

    if-eqz v0, :cond_e

    const-string v3, "height"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    .line 22
    :catch_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_3

    .line 26
    :cond_a
    :try_start_1
    iget-object v0, p0, Lcom/inmobi/media/b70;->E:Lorg/json/JSONObject;

    if-eqz v0, :cond_b

    const-string v2, "x"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 27
    :cond_b
    iget-object v0, p0, Lcom/inmobi/media/b70;->E:Lorg/json/JSONObject;

    if-eqz v0, :cond_c

    const-string v2, "y"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 28
    :cond_c
    iget-object v0, p0, Lcom/inmobi/media/b70;->E:Lorg/json/JSONObject;

    if-eqz v0, :cond_d

    const-string v2, "width"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 29
    :cond_d
    iget-object v0, p0, Lcom/inmobi/media/b70;->E:Lorg/json/JSONObject;

    if-eqz v0, :cond_e

    const-string v2, "height"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    .line 30
    :catch_1
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 33
    :cond_e
    :goto_3
    iget-object v0, p0, Lcom/inmobi/media/b70;->P:Ljava/lang/Object;

    monitor-enter v0

    .line 34
    :try_start_2
    iput-boolean v1, p0, Lcom/inmobi/media/b70;->G:Z

    .line 35
    iget-object v1, p0, Lcom/inmobi/media/b70;->P:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 36
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 37
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public final L()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setFallbackImpressionMinPercentageViewed "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->H0:Ljava/lang/String;

    const-string v1, "video"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getViewability()Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;->getVideoImpressionMinPercentageViewed()I

    move-result v0

    goto :goto_0

    .line 5
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/b70;->H0:Ljava/lang/String;

    const-string v1, "audio"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 6
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 7
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getViewability()Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;->getAudioImpressionMinPercentageViewed()I

    move-result v0

    goto :goto_0

    .line 9
    :cond_2
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getViewability()Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;->getWebImpressionMinPercentageViewed()I

    move-result v0

    goto :goto_0

    .line 12
    :cond_3
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getViewability()Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;->getWebImpressionMinPercentageViewed()I

    move-result v0

    .line 13
    :goto_0
    iput v0, p0, Lcom/inmobi/media/b70;->z0:I

    return-void
.end method

.method public final M()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->H0:Ljava/lang/String;

    const-string v1, "video"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getViewability()Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;->getVideoImpressionMinTimeViewed()I

    move-result v0

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->H0:Ljava/lang/String;

    const-string v1, "audio"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 4
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 5
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getViewability()Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;->getAudioImpressionMinTimeViewed()I

    move-result v0

    goto :goto_0

    .line 7
    :cond_1
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getViewability()Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;->getWebImpressionMinTimeViewed()I

    move-result v0

    goto :goto_0

    .line 10
    :cond_2
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getViewability()Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;->getWebImpressionMinTimeViewed()I

    move-result v0

    .line 11
    :goto_0
    iput v0, p0, Lcom/inmobi/media/b70;->y0:I

    return-void
.end method

.method public final N()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setFallbackImpressionParams "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->M()V

    .line 3
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->L()V

    .line 4
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->O()V

    return-void
.end method

.method public final O()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setFallbackImpressionType "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdType()Ljava/lang/String;

    move-result-object v0

    .line 3
    const-string v1, "banner"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getViewability()Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;->getBannerImpressionType()B

    move-result v0

    goto :goto_0

    .line 4
    :cond_1
    const-string v1, "audio"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getViewability()Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;->getAudioImpressionType()B

    move-result v0

    goto :goto_0

    .line 5
    :cond_2
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getViewability()Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;->getInterstitialImpressionType()B

    move-result v0

    .line 6
    :goto_0
    iput-byte v0, p0, Lcom/inmobi/media/b70;->r:B

    return-void
.end method

.method public final P()V
    .locals 9

    const-string v0, "frame"

    const-string v1, "pixel"

    const-string v2, "view"

    const-string v3, "time"

    const-string v4, "type"

    .line 1
    iget-object v5, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v5, :cond_0

    sget-object v6, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "setImpressionParams "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    check-cast v5, Lcom/inmobi/media/bm;

    invoke-virtual {v5, v6, v7}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v5, p0, Lcom/inmobi/media/b70;->c:Ljava/util/Set;

    if-nez v5, :cond_1

    .line 3
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->N()V

    return-void

    .line 7
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->N()V

    .line 8
    iget-object v5, p0, Lcom/inmobi/media/b70;->c:Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/inmobi/media/hf0;

    .line 9
    iget-byte v7, v6, Lcom/inmobi/media/hf0;->a:B

    const/4 v8, 0x2

    if-ne v7, v8, :cond_2

    .line 10
    iget-object v7, v6, Lcom/inmobi/media/hf0;->b:Ljava/util/HashMap;

    invoke-interface {v7, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 12
    iget-object v7, v6, Lcom/inmobi/media/hf0;->b:Ljava/util/HashMap;

    invoke-interface {v7, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    int-to-byte v7, v7

    .line 13
    iput-byte v7, p0, Lcom/inmobi/media/b70;->r:B

    goto :goto_1

    .line 16
    :cond_3
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->O()V

    .line 18
    :goto_1
    iget-object v7, v6, Lcom/inmobi/media/hf0;->b:Ljava/util/HashMap;

    invoke-interface {v7, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 20
    iget-object v7, v6, Lcom/inmobi/media/hf0;->b:Ljava/util/HashMap;

    invoke-interface {v7, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 21
    iput v7, p0, Lcom/inmobi/media/b70;->y0:I

    goto :goto_2

    .line 24
    :cond_4
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->M()V

    .line 26
    :goto_2
    iget-object v7, v6, Lcom/inmobi/media/hf0;->b:Ljava/util/HashMap;

    invoke-interface {v7, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 28
    iget-object v7, v6, Lcom/inmobi/media/hf0;->b:Ljava/util/HashMap;

    invoke-interface {v7, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 29
    iput v7, p0, Lcom/inmobi/media/b70;->z0:I

    goto :goto_3

    .line 32
    :cond_5
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->L()V

    .line 34
    :goto_3
    iget-byte v7, p0, Lcom/inmobi/media/b70;->r:B

    if-ne v7, v8, :cond_2

    .line 35
    iget-object v7, v6, Lcom/inmobi/media/hf0;->b:Ljava/util/HashMap;

    invoke-interface {v7, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 37
    iget-object v7, v6, Lcom/inmobi/media/hf0;->b:Ljava/util/HashMap;

    invoke-interface {v7, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 38
    iput v7, p0, Lcom/inmobi/media/b70;->v0:I

    goto :goto_4

    .line 41
    :cond_6
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->O()V

    .line 43
    :goto_4
    iget-object v7, v6, Lcom/inmobi/media/hf0;->b:Ljava/util/HashMap;

    invoke-interface {v7, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    .line 45
    iget-object v6, v6, Lcom/inmobi/media/hf0;->b:Ljava/util/HashMap;

    invoke-interface {v6, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    instance-of v7, v6, [I

    if-eqz v7, :cond_7

    check-cast v6, [I

    goto :goto_5

    :cond_7
    const/4 v6, 0x0

    .line 46
    :goto_5
    iput-object v6, p0, Lcom/inmobi/media/b70;->t0:[I

    goto/16 :goto_0

    .line 49
    :cond_8
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->O()V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    .line 58
    :catch_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_9

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "SDK encountered an unexpected error in parsing impression parameters"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    :cond_9
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->N()V

    goto :goto_6

    .line 60
    :catch_1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_a

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "Exception in parsing the impressionType and pixel frame"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    :cond_a
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->N()V

    :cond_b
    :goto_6
    return-void
.end method

.method public final Q()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setIsViewHardwareAccelerated "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-virtual {p0}, Landroid/webkit/WebView;->isHardwareAccelerated()Z

    move-result v0

    iput-boolean v0, p0, Lcom/inmobi/media/b70;->D:Z

    return-void
.end method

.method public final R()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "skipFromInterActive "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->a1:Lcom/inmobi/media/yb;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/inmobi/media/yb;->h()V

    .line 3
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_2

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "skipFromInterActive"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public final S()V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "startTrackingAudioVolume "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->B()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/inmobi/media/b70;->e:Z

    if-nez v0, :cond_2

    .line 3
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getMraid3Config()Lcom/inmobi/media/core/config/models/AdConfig$Mraid3Config;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$Mraid3Config;->isAudioTrackerV2Enabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 4
    sget-object v0, Lcom/inmobi/media/x;->a:Lcom/inmobi/media/x;

    iget-object v0, p0, Lcom/inmobi/media/b70;->w0:Lcom/inmobi/media/k60;

    iget-object v2, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 103
    sget-object v3, Lcom/inmobi/media/x;->g:Lkotlinx/coroutines/CoroutineScope;

    new-instance v6, Lcom/inmobi/media/t;

    invoke-direct {v6, v2, v0, v1}, Lcom/inmobi/media/t;-><init>(Lcom/inmobi/media/am;Lcom/inmobi/media/k;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    .line 104
    :cond_1
    sget-object v0, Lcom/inmobi/media/r;->a:Lcom/inmobi/media/r;

    iget-object v0, p0, Lcom/inmobi/media/b70;->w0:Lcom/inmobi/media/k60;

    iget-object v2, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    .line 105
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 189
    sget-object v3, Lcom/inmobi/media/r;->g:Lkotlinx/coroutines/CoroutineScope;

    new-instance v6, Lcom/inmobi/media/m;

    invoke-direct {v6, v2, v0, v1}, Lcom/inmobi/media/m;-><init>(Lcom/inmobi/media/am;Lcom/inmobi/media/k;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_2
    return-void
.end method

.method public final T()V
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "startTrackingExposure "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->B()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/inmobi/media/b70;->e:Z

    if-nez v0, :cond_3

    .line 3
    new-instance v1, Lcom/inmobi/media/a1;

    .line 5
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getFriendlyViews()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toMutableSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v0

    if-nez v0, :cond_2

    :cond_1
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    :cond_2
    move-object v3, v0

    .line 6
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getMraid3Config()Lcom/inmobi/media/core/config/models/AdConfig$Mraid3Config;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$Mraid3Config;->getExposureChangeInterval()J

    move-result-wide v4

    .line 7
    iget-object v6, p0, Lcom/inmobi/media/b70;->x0:Lcom/inmobi/media/o60;

    .line 8
    iget-object v7, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    move-object v2, p0

    .line 9
    invoke-direct/range {v1 .. v7}, Lcom/inmobi/media/a1;-><init>(Lcom/inmobi/media/b70;Ljava/util/Set;JLcom/inmobi/media/u0;Lcom/inmobi/media/am;)V

    iput-object v1, v2, Lcom/inmobi/media/b70;->N0:Lcom/inmobi/media/a1;

    goto :goto_0

    :cond_3
    move-object v2, p0

    .line 17
    iget-object v0, v2, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_4

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v3, "exposureTracker is already initialized"

    invoke-virtual {v0, v1, v3}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    :cond_4
    :goto_0
    iget-object v0, v2, Lcom/inmobi/media/b70;->N0:Lcom/inmobi/media/a1;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/inmobi/media/a1;->a()V

    :cond_5
    return-void
.end method

.method public final U()V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "stopTrackingAudioVolume "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getMraid3Config()Lcom/inmobi/media/core/config/models/AdConfig$Mraid3Config;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$Mraid3Config;->isAudioTrackerV2Enabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 3
    sget-object v0, Lcom/inmobi/media/x;->a:Lcom/inmobi/media/x;

    iget-object v0, p0, Lcom/inmobi/media/b70;->w0:Lcom/inmobi/media/k60;

    iget-object v2, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    .line 4
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 133
    sget-object v3, Lcom/inmobi/media/x;->g:Lkotlinx/coroutines/CoroutineScope;

    new-instance v6, Lcom/inmobi/media/v;

    invoke-direct {v6, v2, v0, v1}, Lcom/inmobi/media/v;-><init>(Lcom/inmobi/media/am;Lcom/inmobi/media/k;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    .line 134
    :cond_1
    sget-object v0, Lcom/inmobi/media/r;->a:Lcom/inmobi/media/r;

    iget-object v0, p0, Lcom/inmobi/media/b70;->w0:Lcom/inmobi/media/k60;

    iget-object v2, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    .line 135
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 250
    sget-object v3, Lcom/inmobi/media/r;->g:Lkotlinx/coroutines/CoroutineScope;

    new-instance v6, Lcom/inmobi/media/o;

    invoke-direct {v6, v2, v0, v1}, Lcom/inmobi/media/o;-><init>(Lcom/inmobi/media/am;Lcom/inmobi/media/k;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final V()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "stopTrackingExposure "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->N0:Lcom/inmobi/media/a1;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/inmobi/media/a1;->b()V

    :cond_1
    return-void
.end method

.method public final W()J
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "timeSincePodShow "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->o0:Lcom/inmobi/media/c2;

    if-eqz v0, :cond_1

    check-cast v0, Lcom/inmobi/media/r3;

    invoke-virtual {v0}, Lcom/inmobi/media/r3;->U()J

    move-result-wide v0

    return-wide v0

    :cond_1
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final X()V
    .locals 3

    .line 1
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getListener()Lcom/inmobi/media/d70;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/inmobi/media/d70;->e(Lcom/inmobi/media/b70;)V

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "ad dismissed"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0}, Lcom/inmobi/media/bm;->a()V

    .line 4
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/b70;->K0:Lcom/inmobi/media/r2;

    if-nez v0, :cond_2

    const-string v0, "adQualityManager"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 5
    :cond_2
    iget-object v1, v0, Lcom/inmobi/media/r2;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 6
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 7
    const-string v1, "session end is already triggered"

    invoke-virtual {v0, v1}, Lcom/inmobi/media/r2;->a(Ljava/lang/String;)V

    return-void

    .line 10
    :cond_3
    iget-object v1, v0, Lcom/inmobi/media/r2;->a:Lcom/inmobi/media/core/config/models/AdConfig$AdQualityConfig;

    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/AdConfig$AdQualityConfig;->getEnabled()Z

    move-result v1

    if-nez v1, :cond_4

    .line 11
    const-string v1, "config kill switch - false. ad quality will skip"

    invoke-virtual {v0, v1}, Lcom/inmobi/media/r2;->a(Ljava/lang/String;)V

    return-void

    .line 14
    :cond_4
    iget-object v1, v0, Lcom/inmobi/media/r2;->g:Lcom/inmobi/media/ads/network/common/model/AdQualityControl;

    if-nez v1, :cond_5

    .line 15
    const-string v1, "setup not done. ignore trigger"

    invoke-virtual {v0, v1}, Lcom/inmobi/media/r2;->a(Ljava/lang/String;)V

    return-void

    .line 18
    :cond_5
    iget-object v1, v0, Lcom/inmobi/media/r2;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const/4 v1, 0x0

    .line 19
    invoke-virtual {v0, v1}, Lcom/inmobi/media/r2;->a(Z)V

    return-void
.end method

.method public final Y()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "unregisterBackButtonPressedEventListener "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lcom/inmobi/media/b70;->N:Ljava/lang/String;

    return-void
.end method

.method public final Z()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "updateActivitiesOrientationProperties "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->u:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_2

    .line 3
    instance-of v1, v0, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    if-eqz v1, :cond_2

    .line 4
    check-cast v0, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    iget-object v1, p0, Lcom/inmobi/media/b70;->I0:Lcom/inmobi/media/yz;

    .line 5
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 750
    iget-object v0, v0, Lcom/inmobi/ads/rendering/InMobiAdActivity;->a:Lcom/inmobi/media/zk;

    if-nez v0, :cond_1

    const-string v0, "orientationHandler"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_1
    invoke-virtual {v0, v1}, Lcom/inmobi/media/zk;->a(Lcom/inmobi/media/yz;)V

    :cond_2
    return-void
.end method

.method public final a(FF)V
    .locals 3

    .line 52
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->p:Z

    .line 56
    iget-object v1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-nez v0, :cond_1

    if-eqz v1, :cond_0

    .line 57
    sget-object p1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v1, Lcom/inmobi/media/bm;

    const-string p2, "Touch Begin is disabled via enableTouchBegin API"

    invoke-virtual {v1, p1, p2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    if-eqz v1, :cond_2

    .line 60
    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v1, Lcom/inmobi/media/bm;

    const-string v2, "onTouchBegin detected"

    invoke-virtual {v1, v0, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    :cond_2
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 63
    :try_start_0
    invoke-static {p1}, Lcom/inmobi/media/ba;->c(F)I

    move-result p1

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    .line 64
    invoke-static {p2}, Lcom/inmobi/media/ba;->c(F)I

    move-result p1

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 66
    iget-object p2, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p2, :cond_3

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p2, Lcom/inmobi/media/bm;

    const-string v2, "Exception in onTouchBegin"

    invoke-virtual {p2, v1, v2, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 68
    :cond_3
    :goto_0
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    .line 69
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 70
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "window.imraidview.onGestureDetected(\'9\', \'"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\');"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void
.end method

.method public final a(I)V
    .locals 4

    .line 294
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fireOrientationChange "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 295
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "window.imraid.broadcastEvent(\'orientationChange\',\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\');"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void
.end method

.method public final a(II)V
    .locals 4

    .line 292
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fireSizeChanged "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " w-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " h-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 293
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "window.mraidview.broadcastEvent(\'sizeChange\',"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ");"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void
.end method

.method public final a(Landroid/view/MotionEvent;)V
    .locals 4

    .line 123
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->e:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/inmobi/media/b70;->W:Z

    if-nez v0, :cond_0

    .line 124
    iput-boolean v1, p0, Lcom/inmobi/media/b70;->W:Z

    .line 125
    sget-object v0, Lcom/inmobi/ads/rendering/InMobiAdActivity;->t:Landroid/util/SparseArray;

    .line 126
    sget-object v0, Lcom/inmobi/media/b70;->i1:Lcom/inmobi/media/h60;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 127
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 128
    const-string v2, "browser"

    const-string v3, "IN_CUSTOM_BROWSER"

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 129
    const-string v2, "event"

    const-string v3, "onInteraction"

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 130
    sget-object v2, Lcom/inmobi/ads/rendering/InMobiAdActivity;->u:Lcom/inmobi/media/b70;

    if-eqz v2, :cond_0

    .line 131
    invoke-virtual {v2, v0}, Lcom/inmobi/media/b70;->c(Lorg/json/JSONObject;)V

    .line 132
    :cond_0
    iget-byte v0, p0, Lcom/inmobi/media/b70;->b:B

    if-ne v0, v1, :cond_1

    .line 133
    iget-object v0, p0, Lcom/inmobi/media/b70;->A0:Lcom/inmobi/media/at;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/inmobi/media/at;->a(Landroid/view/MotionEvent;)V

    .line 135
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/b70;->B0:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    return-void
.end method

.method public final a(Landroid/widget/RelativeLayout;)V
    .locals 9

    .line 215
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "inflateVideoPlayer "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "HtmlVideoPlayer"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 216
    :cond_0
    iget-object v3, p0, Lcom/inmobi/media/b70;->b1:Lcom/inmobi/media/yj;

    if-eqz v3, :cond_a

    const/4 v0, 0x2

    .line 217
    new-array v4, v0, [Lcom/inmobi/media/vj;

    sget-object v0, Lcom/inmobi/media/vj;->b:Lcom/inmobi/media/vj;

    const/4 v1, 0x0

    aput-object v0, v4, v1

    sget-object v0, Lcom/inmobi/media/vj;->c:Lcom/inmobi/media/vj;

    const/4 v1, 0x1

    aput-object v0, v4, v1

    .line 218
    sget-object v0, Lcom/inmobi/media/ej;->a:[Lcom/inmobi/media/ej;

    const/4 v7, 0x0

    const/16 v8, 0x8

    .line 219
    const-string v5, "createVideoPlayer"

    const-string v6, "inflate"

    invoke-static/range {v3 .. v8}, Lcom/inmobi/media/yj;->a(Lcom/inmobi/media/yj;[Lcom/inmobi/media/vj;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/vj;I)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_2

    .line 228
    :cond_1
    iget-object v0, v3, Lcom/inmobi/media/yj;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_2

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "HybridVideoPlayerHandler"

    const-string v4, "Inflate called"

    invoke-virtual {v0, v2, v4}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    :cond_2
    iget-boolean v0, v3, Lcom/inmobi/media/yj;->h:Z

    if-eqz v0, :cond_9

    .line 230
    iget-object v0, v3, Lcom/inmobi/media/yj;->o:Lcom/inmobi/media/pz;

    if-eqz v0, :cond_9

    .line 231
    iget-object v2, v0, Lcom/inmobi/media/pz;->g:Lcom/inmobi/media/am;

    if-eqz v2, :cond_3

    check-cast v2, Lcom/inmobi/media/bm;

    const-string v4, "pz"

    const-string v5, "startOmidSession"

    invoke-virtual {v2, v4, v5}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 232
    :cond_3
    iget-object v2, v0, Lcom/inmobi/media/pz;->e:Lcom/inmobi/media/px;

    const/4 v4, 0x0

    const-string v5, "k3"

    if-eqz v2, :cond_6

    .line 233
    iget-object v6, v2, Lcom/inmobi/media/k3;->c:Lcom/iab/omid/library/inmobi/adsession/AdSession;

    .line 237
    iget-object v7, v2, Lcom/inmobi/media/k3;->b:Lcom/inmobi/media/am;

    if-nez v6, :cond_4

    if-eqz v7, :cond_6

    .line 238
    check-cast v7, Lcom/inmobi/media/bm;

    const-string v2, "Failed to registerAdView. adSession is null"

    invoke-virtual {v7, v5, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    if-eqz v7, :cond_5

    .line 241
    check-cast v7, Lcom/inmobi/media/bm;

    const-string v6, "registerAdView"

    invoke-virtual {v7, v5, v6}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 243
    :cond_5
    iget-object v6, v2, Lcom/inmobi/media/k3;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v7, Lcom/inmobi/media/e3;

    invoke-direct {v7, v2, p1, v4}, Lcom/inmobi/media/e3;-><init>(Lcom/inmobi/media/k3;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    invoke-static {v6, v7}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/Job;

    .line 244
    :cond_6
    :goto_0
    iget-object v0, v0, Lcom/inmobi/media/pz;->e:Lcom/inmobi/media/px;

    if-eqz v0, :cond_9

    .line 245
    iget-object v2, v0, Lcom/inmobi/media/k3;->c:Lcom/iab/omid/library/inmobi/adsession/AdSession;

    .line 249
    iget-object v6, v0, Lcom/inmobi/media/k3;->b:Lcom/inmobi/media/am;

    if-nez v2, :cond_7

    if-eqz v6, :cond_9

    .line 250
    check-cast v6, Lcom/inmobi/media/bm;

    const-string v0, "Failed to startAdSession. adSession is null"

    invoke-virtual {v6, v5, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_7
    if-eqz v6, :cond_8

    .line 253
    check-cast v6, Lcom/inmobi/media/bm;

    const-string v2, "startAdSession"

    invoke-virtual {v6, v5, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 255
    :cond_8
    iget-object v2, v0, Lcom/inmobi/media/k3;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v5, Lcom/inmobi/media/h3;

    invoke-direct {v5, v0, v4}, Lcom/inmobi/media/h3;-><init>(Lcom/inmobi/media/k3;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2, v5}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/Job;

    .line 256
    :cond_9
    :goto_1
    iget-object v0, v3, Lcom/inmobi/media/yj;->j:Lcom/inmobi/media/qi;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/qi;->a(Landroid/widget/RelativeLayout;)V

    .line 257
    iget-object p1, v3, Lcom/inmobi/media/yj;->j:Lcom/inmobi/media/qi;

    invoke-virtual {p1}, Lcom/inmobi/media/qi;->e()V

    .line 258
    iput-boolean v1, v3, Lcom/inmobi/media/yj;->n:Z

    :cond_a
    :goto_2
    return-void
.end method

.method public final a(Lcom/inmobi/media/ads/network/common/model/Ad;)V
    .locals 4

    .line 269
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "initContextualData "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 270
    :cond_0
    new-instance v0, Lcom/inmobi/media/yb;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/inmobi/media/ads/network/common/model/Ad;->getContextData()Lcom/inmobi/media/ads/network/common/model/ContextData;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    iget-wide v1, p0, Lcom/inmobi/media/b70;->b0:J

    invoke-direct {v0, p1, v1, v2}, Lcom/inmobi/media/yb;-><init>(Lcom/inmobi/media/ads/network/common/model/ContextData;J)V

    iput-object v0, p0, Lcom/inmobi/media/b70;->a1:Lcom/inmobi/media/yb;

    return-void
.end method

.method public final a(Lcom/inmobi/media/at;)V
    .locals 6

    .line 11
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->e:Z

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getRenderingConfig()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getSupportedGestures()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x2

    .line 12
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 17
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_2

    .line 18
    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    iget-object v2, p1, Lcom/inmobi/media/at;->i:Lorg/json/JSONArray;

    if-eqz v2, :cond_1

    .line 20
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 21
    :goto_0
    iget-object v3, p1, Lcom/inmobi/media/at;->i:Lorg/json/JSONArray;

    .line 22
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "onPanDetected\n "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \n "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lkotlin/text/StringsKt;->trimIndent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 23
    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    :cond_2
    iget-object p1, p1, Lcom/inmobi/media/at;->i:Lorg/json/JSONArray;

    .line 25
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "window.imraidview.onGestureDetected(\'2\', \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\');"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void

    .line 26
    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p1, :cond_4

    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "Pan gesture is disabled from config"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    return-void
.end method

.method public final a(Lcom/inmobi/media/at;Landroid/view/MotionEvent;Landroid/view/MotionEvent;)V
    .locals 4

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 27
    iget-boolean p1, p0, Lcom/inmobi/media/b70;->e:Z

    if-nez p1, :cond_2

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getRenderingConfig()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getSupportedGestures()Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x4

    .line 28
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_0

    .line 33
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " onScaleDetected\n "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " \n "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lkotlin/text/StringsKt;->trimIndent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, p2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    :cond_1
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    .line 36
    new-instance p2, Lorg/json/JSONArray;

    .line 38
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p3, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    add-float/2addr v2, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v2, v0

    invoke-static {v2}, Lcom/inmobi/media/ba;->c(F)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 39
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {p3, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p3

    add-float/2addr p3, v3

    div-float/2addr p3, v0

    invoke-static {p3}, Lcom/inmobi/media/ba;->c(F)I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Integer;

    const/4 v3, 0x0

    aput-object v2, v0, v3

    aput-object p3, v0, v1

    .line 40
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p3

    .line 41
    invoke-direct {p2, p3}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    .line 42
    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 50
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "window.imraidview.onGestureDetected(\'4\', \'"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\');"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void

    .line 51
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p1, :cond_3

    sget-object p2, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string p3, "Pinch gesture is disabled from config"

    invoke-virtual {p1, p2, p3}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public final a(Lcom/inmobi/media/b70;Ljava/lang/String;)V
    .locals 4

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 376
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fireDestroyWebViewSuccess "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 377
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 378
    const-string v1, "id"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 380
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "window.imraidview.broadcastEvent(\'destroyWebView\',"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ");"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 381
    invoke-virtual {p1, p2}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void
.end method

.method public final a(Lcom/inmobi/media/d70;)V
    .locals 12

    .line 136
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "initialize "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    iget-object v1, p0, Lcom/inmobi/media/b70;->V0:Ljava/lang/String;

    const-string v2, "htmlUrl"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x2

    if-eqz v1, :cond_1

    .line 138
    invoke-virtual {p0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    .line 140
    :cond_1
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->P()V

    .line 142
    iput-object p1, p0, Lcom/inmobi/media/b70;->x:Lcom/inmobi/media/d70;

    .line 143
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v3, v1, Landroid/view/ViewGroup;

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    check-cast v1, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_2
    move-object v1, v4

    :goto_0
    invoke-direct {p1, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/inmobi/media/b70;->w:Ljava/lang/ref/WeakReference;

    .line 144
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getRenderingConfig()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getWebviewBackgroundColor()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 145
    new-instance v5, Lcom/inmobi/media/ct;

    .line 146
    invoke-direct {p0}, Lcom/inmobi/media/b70;->getMraidConfig()Lcom/inmobi/media/core/config/models/AdConfig$MraidConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/AdConfig$MraidConfig;->getUrl()Ljava/lang/String;

    move-result-object v6

    .line 147
    invoke-direct {p0}, Lcom/inmobi/media/b70;->getMraidConfig()Lcom/inmobi/media/core/config/models/AdConfig$MraidConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/AdConfig$MraidConfig;->getMaxRetries()I

    move-result v7

    .line 148
    invoke-direct {p0}, Lcom/inmobi/media/b70;->getMraidConfig()Lcom/inmobi/media/core/config/models/AdConfig$MraidConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/AdConfig$MraidConfig;->getRetryInterval()I

    move-result v8

    .line 149
    invoke-direct {p0}, Lcom/inmobi/media/b70;->getMraidConfig()Lcom/inmobi/media/core/config/models/AdConfig$MraidConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/AdConfig$MraidConfig;->getExpiry()J

    move-result-wide v9

    .line 150
    iget-object v11, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    .line 151
    invoke-direct/range {v5 .. v11}, Lcom/inmobi/media/ct;-><init>(Ljava/lang/String;IIJLcom/inmobi/media/am;)V

    if-nez v6, :cond_3

    if-eqz v11, :cond_4

    .line 152
    iget-object p1, v5, Lcom/inmobi/media/ct;->f:Ljava/lang/String;

    check-cast v11, Lcom/inmobi/media/bm;

    const-string v1, "MRAID Js Url provided is invalid."

    invoke-virtual {v11, p1, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    move-object p1, v5

    .line 153
    sget-object v5, Lcom/inmobi/media/nm;->d:Lkotlinx/coroutines/CoroutineScope;

    .line 154
    new-instance v8, Lcom/inmobi/media/bt;

    invoke-direct {v8, p1, v4}, Lcom/inmobi/media/bt;-><init>(Lcom/inmobi/media/ct;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 155
    :cond_4
    :goto_1
    invoke-virtual {p0, v2}, Landroid/webkit/WebView;->setImportantForAccessibility(I)V

    const/4 p1, 0x0

    .line 157
    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->setScrollable(Z)V

    .line 158
    invoke-virtual {p0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    .line 159
    iget-object v2, p0, Lcom/inmobi/media/b70;->h:Lcom/inmobi/media/f70;

    if-eqz v2, :cond_5

    .line 160
    iget-boolean v2, v2, Lcom/inmobi/media/f70;->n:Z

    goto :goto_2

    :cond_5
    move v2, p1

    .line 161
    :goto_2
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 164
    invoke-virtual {p0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 165
    invoke-virtual {p0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/inmobi/media/core/config/models/AdConfig;->getRendering()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getEnableDomStorage()Z

    move-result v3

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 166
    invoke-virtual {p0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setGeolocationEnabled(Z)V

    .line 167
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->f()V

    .line 168
    iget-boolean v1, p0, Lcom/inmobi/media/b70;->e:Z

    if-eqz v1, :cond_6

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/AdConfig;->getEnableCookiesOnInAppBrowser()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 169
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v1

    .line 170
    invoke-virtual {v1, v2}, Landroid/webkit/CookieManager;->setAcceptCookie(Z)V

    .line 172
    invoke-virtual {v1, p0, v2}, Landroid/webkit/CookieManager;->setAcceptThirdPartyCookies(Landroid/webkit/WebView;Z)V

    .line 173
    :cond_6
    iget-object v1, p0, Lcom/inmobi/media/b70;->g1:Lcom/inmobi/media/f60;

    invoke-virtual {p0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 175
    iget-boolean v1, p0, Lcom/inmobi/media/b70;->e:Z

    if-nez v1, :cond_8

    .line 176
    new-instance v1, Lcom/inmobi/media/cp;

    iget-byte v2, p0, Lcom/inmobi/media/b70;->b:B

    invoke-direct {v1, v2, p0}, Lcom/inmobi/media/cp;-><init>(ILcom/inmobi/media/b70;)V

    .line 177
    iget-object v2, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v2, :cond_7

    .line 178
    iput-object v2, v1, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    .line 179
    :cond_7
    const-string v2, "sdkController"

    invoke-static {p0, v1, v2}, Lcom/safedk/android/internal/partials/InMobiNetworkBridge;->webviewAddJavascriptInterface(Landroid/webkit/WebView;Ljava/lang/Object;Ljava/lang/String;)V

    .line 182
    :cond_8
    new-instance v1, Lcom/inmobi/media/jt;

    iget-object v2, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    invoke-direct {v1, p0, v2}, Lcom/inmobi/media/jt;-><init>(Lcom/inmobi/media/b70;Lcom/inmobi/media/am;)V

    iput-object v1, p0, Lcom/inmobi/media/b70;->C:Lcom/inmobi/media/jt;

    .line 183
    new-instance v1, Lcom/inmobi/media/r2;

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/AdConfig;->getAdQuality()Lcom/inmobi/media/core/config/models/AdConfig$AdQualityConfig;

    move-result-object v2

    iget-object v3, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    invoke-direct {v1, v2, v3}, Lcom/inmobi/media/r2;-><init>(Lcom/inmobi/media/core/config/models/AdConfig$AdQualityConfig;Lcom/inmobi/media/am;)V

    iput-object v1, p0, Lcom/inmobi/media/b70;->K0:Lcom/inmobi/media/r2;

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_9

    .line 184
    new-instance v0, Lcom/inmobi/media/h70;

    iget-object v1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    iget-object v2, p0, Lcom/inmobi/media/b70;->f0:Lcom/inmobi/media/l70;

    invoke-direct {v0, v1, v2}, Lcom/inmobi/media/h70;-><init>(Lcom/inmobi/media/am;Lcom/inmobi/media/l70;)V

    .line 185
    sget-object v1, Lcom/inmobi/media/pf;->c:Lkotlin/Lazy;

    invoke-interface {v1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v1, Ljava/util/concurrent/ExecutorService;

    .line 186
    invoke-virtual {p0, v1, v0}, Landroid/webkit/WebView;->setWebViewRenderProcessClient(Ljava/util/concurrent/Executor;Landroid/webkit/WebViewRenderProcessClient;)V

    .line 187
    :cond_9
    iget-object v0, p0, Lcom/inmobi/media/b70;->l:Lcom/inmobi/media/u1;

    if-eqz v0, :cond_f

    .line 188
    iget-object v0, v0, Lcom/inmobi/media/u1;->n:Lcom/inmobi/media/ads/network/common/model/AdQualityControl;

    if-eqz v0, :cond_f

    .line 189
    iget-object v1, p0, Lcom/inmobi/media/b70;->K0:Lcom/inmobi/media/r2;

    if-nez v1, :cond_a

    const-string v1, "adQualityManager"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v4

    :cond_a
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 190
    const-string v2, "adQuality session setup"

    invoke-virtual {v1, v2}, Lcom/inmobi/media/r2;->a(Ljava/lang/String;)V

    .line 191
    iget-object v2, v1, Lcom/inmobi/media/r2;->a:Lcom/inmobi/media/core/config/models/AdConfig$AdQualityConfig;

    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/AdConfig$AdQualityConfig;->getEnabled()Z

    move-result v2

    if-nez v2, :cond_b

    .line 192
    const-string v0, "config kill switch while setup - false. ad quality will skip"

    invoke-virtual {v1, v0}, Lcom/inmobi/media/r2;->a(Ljava/lang/String;)V

    goto :goto_3

    .line 193
    :cond_b
    iget-object v2, v1, Lcom/inmobi/media/r2;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_c

    .line 194
    const-string v0, "session already started. skip"

    invoke-virtual {v1, v0}, Lcom/inmobi/media/r2;->a(Ljava/lang/String;)V

    goto :goto_3

    .line 195
    :cond_c
    const-string v2, "verifying control flags"

    invoke-virtual {v1, v2}, Lcom/inmobi/media/r2;->a(Ljava/lang/String;)V

    .line 196
    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/common/model/AdQualityControl;->getBeacon()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_e

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_e

    .line 197
    const-string v0, "no beacon received. aborting..."

    invoke-virtual {v1, v0}, Lcom/inmobi/media/r2;->a(Ljava/lang/String;)V

    .line 198
    sget-object v0, Lcom/inmobi/media/k2;->e:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v0, :cond_d

    new-instance v2, Ljava/util/concurrent/CancellationException;

    const-string v3, "Shutdown"

    invoke-direct {v2, v3}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;)V

    .line 199
    :cond_d
    sput-object v4, Lcom/inmobi/media/k2;->e:Lkotlinx/coroutines/CoroutineScope;

    .line 200
    const-string v0, "session end - cleanup"

    invoke-virtual {v1, v0}, Lcom/inmobi/media/r2;->a(Ljava/lang/String;)V

    .line 201
    iput-object v4, v1, Lcom/inmobi/media/r2;->g:Lcom/inmobi/media/ads/network/common/model/AdQualityControl;

    .line 202
    iget-object v0, v1, Lcom/inmobi/media/r2;->f:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    .line 203
    iget-object v0, v1, Lcom/inmobi/media/r2;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 204
    iget-object v0, v1, Lcom/inmobi/media/r2;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 205
    const-string v0, "ad quality session is already in progress. skipping..."

    invoke-virtual {v1, v0}, Lcom/inmobi/media/r2;->a(Ljava/lang/String;)V

    goto :goto_3

    .line 206
    :cond_e
    iput-object v0, v1, Lcom/inmobi/media/r2;->g:Lcom/inmobi/media/ads/network/common/model/AdQualityControl;

    .line 207
    :cond_f
    :goto_3
    iget-object v0, p0, Lcom/inmobi/media/b70;->l:Lcom/inmobi/media/u1;

    if-eqz v0, :cond_10

    .line 208
    iget-object v0, v0, Lcom/inmobi/media/u1;->m:Lcom/inmobi/ads/WatermarkData;

    if-eqz v0, :cond_10

    .line 209
    invoke-virtual {p0, v0}, Lcom/inmobi/media/b70;->setWatermark(Lcom/inmobi/ads/WatermarkData;)V

    .line 211
    :cond_10
    iget-object v0, p0, Lcom/inmobi/media/b70;->l:Lcom/inmobi/media/u1;

    if-eqz v0, :cond_11

    .line 212
    iget-object p1, v0, Lcom/inmobi/media/u1;->l:Ljava/lang/Boolean;

    .line 213
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    :cond_11
    if-eqz p1, :cond_12

    .line 214
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->n()V

    :cond_12
    return-void
.end method

.method public final a(Lcom/inmobi/media/sj;Ljava/lang/Object;)V
    .locals 3

    .line 259
    instance-of v0, p2, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 260
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 261
    :cond_0
    iget-object p1, p1, Lcom/inmobi/media/sj;->a:Ljava/lang/String;

    .line 262
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "window.imraid.broadcastEvent(\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\', "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ");"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 263
    iget-object p2, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p2, :cond_1

    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "fireHtmlVideoEvents: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast p2, Lcom/inmobi/media/bm;

    invoke-virtual {p2, v0, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 264
    :cond_1
    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void
.end method

.method public final a(Lcom/inmobi/media/wz;)V
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 327
    iget-object p1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onOrientationUpdate "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final a(Lcom/inmobi/media/wz;Lcom/inmobi/media/hn0;)V
    .locals 4

    .line 328
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fireOnSafeAreaChanged "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 329
    :cond_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 330
    :try_start_0
    iget-object p2, p2, Lcom/inmobi/media/hn0;->a:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/inmobi/media/gn0;

    if-eqz p2, :cond_1

    .line 331
    invoke-virtual {p2}, Lcom/inmobi/media/gn0;->a()Lorg/json/JSONObject;

    move-result-object p2

    .line 332
    const-string v0, "orientation"

    invoke-static {p1}, Lcom/inmobi/media/xz;->a(Lcom/inmobi/media/wz;)I

    move-result p1

    invoke-virtual {p2, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_1
    const/4 p2, 0x0

    .line 333
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "window.imraid.broadcastEvent(\'onSafeAreaChange\', "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 334
    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/inmobi/media/yz;)V
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 315
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setOrientationProperties "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 316
    :cond_0
    iput-object p1, p0, Lcom/inmobi/media/b70;->I0:Lcom/inmobi/media/yz;

    .line 317
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getDeferOrientation()Z

    move-result v0

    if-nez v0, :cond_1

    .line 318
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->Z()V

    return-void

    .line 321
    :cond_1
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getFullScreenActivity()Landroid/app/Activity;

    move-result-object v0

    instance-of v0, v0, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    if-eqz v0, :cond_2

    const/4 p1, 0x0

    .line 322
    iput-boolean p1, p0, Lcom/inmobi/media/b70;->J0:Z

    .line 323
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->Z()V

    return-void

    :cond_2
    const/4 v0, 0x1

    .line 325
    iput-boolean v0, p0, Lcom/inmobi/media/b70;->J0:Z

    .line 326
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_3

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "orientation stored until ad is visible "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public final a(Ljava/lang/Exception;)V
    .locals 9

    .line 350
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "handlePingException "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 351
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->q:Lcom/inmobi/media/a10;

    .line 353
    sget-object v1, Lcom/inmobi/media/ye;->a:[Lcom/inmobi/media/ye;

    .line 355
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 356
    move-object v2, v0

    check-cast v2, Lcom/inmobi/media/x60;

    const-string v5, "Ping exception occurred"

    const/4 v8, 0x0

    const-string v3, ""

    const/16 v4, -0x6b

    invoke-virtual/range {v2 .. v8}, Lcom/inmobi/media/x60;->a(Ljava/lang/String;ILjava/lang/String;JI)V

    .line 363
    sget-object v0, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    .line 364
    invoke-static {p1}, Lcom/inmobi/media/wl;->a(Ljava/lang/Exception;)V

    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 282
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "sendFraudBeaconAndTelemetryEvent "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 283
    :cond_0
    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->e(Ljava/lang/String;)V

    .line 286
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdType()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    const-string v0, "banner"

    .line 287
    :cond_1
    invoke-virtual {p0, p1, v0}, Lcom/inmobi/media/b70;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 307
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fireJavaScriptCallback "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-nez p1, :cond_1

    return-void

    .line 311
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 312
    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 296
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fireError "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-eqz p1, :cond_2

    if-nez p3, :cond_1

    goto :goto_0

    .line 300
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "broadcastEvent(\'error\',\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\", \""

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "\")"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 301
    invoke-virtual {p0, p1, p2}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 7

    const-string v0, "report - "

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 84
    :try_start_0
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 85
    iget-object p2, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    if-eqz p2, :cond_0

    :try_start_1
    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdType()Ljava/lang/String;

    move-result-object v2

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " type - sdk - "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast p2, Lcom/inmobi/media/bm;

    invoke-virtual {p2, v1, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p1, v0

    move-object v1, p0

    goto :goto_2

    .line 86
    :cond_0
    :goto_0
    :try_start_2
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdType()Ljava/lang/String;

    move-result-object p2

    const-string v0, "int"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1d

    if-lt p2, v0, :cond_1

    .line 87
    iget-object p2, p0, Lcom/inmobi/media/b70;->u:Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p2

    move-object v1, p2

    check-cast v1, Landroid/app/Activity;

    if-eqz v1, :cond_1

    .line 88
    sget-object p2, Lcom/inmobi/media/k2;->a:Lkotlin/Lazy;

    .line 94
    iget-object v6, p0, Lcom/inmobi/media/b70;->T0:Lcom/inmobi/media/l60;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    move-object v2, p0

    move-object v3, p1

    move v4, p3

    .line 95
    :try_start_3
    invoke-static/range {v1 .. v6}, Lcom/inmobi/media/k2;->a(Landroid/app/Activity;Lcom/inmobi/media/b70;Ljava/lang/String;ZLorg/json/JSONObject;Lcom/inmobi/media/l60;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    move-object v1, v2

    return-void

    :catch_1
    move-exception v0

    move-object v1, v2

    goto :goto_1

    :cond_1
    move-object v1, p0

    move-object v3, p1

    move v4, p3

    .line 106
    :try_start_4
    sget-object p1, Lcom/inmobi/media/k2;->a:Lkotlin/Lazy;

    .line 112
    iget-object v6, v1, Lcom/inmobi/media/b70;->T0:Lcom/inmobi/media/l60;

    move-object v2, p0

    .line 113
    invoke-static/range {v1 .. v6}, Lcom/inmobi/media/k2;->a(Lcom/inmobi/media/b70;Lcom/inmobi/media/b70;Ljava/lang/String;ZLorg/json/JSONObject;Lcom/inmobi/media/l60;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    return-void

    :catch_2
    move-exception v0

    goto :goto_1

    :catch_3
    move-exception v0

    move-object v1, p0

    :goto_1
    move-object p1, v0

    .line 122
    :goto_2
    iget-object p2, v1, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p2, :cond_2

    sget-object p3, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p2, Lcom/inmobi/media/bm;

    const-string v0, "issue wile reporting ad"

    invoke-virtual {p2, p3, v0, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    :cond_2
    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/util/HashMap;)V
    .locals 4

    .line 313
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "processTelemetryEvent "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 314
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getListener()Lcom/inmobi/media/d70;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/inmobi/media/d70;->a(Ljava/lang/String;Ljava/util/HashMap;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Z)V
    .locals 13

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez p2, :cond_0

    .line 271
    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->k(Ljava/lang/String;)V

    return-void

    .line 275
    :cond_0
    iget-object p2, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p2, :cond_1

    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p2, Lcom/inmobi/media/bm;

    const-string v1, "loadHtmlUrl: prefetching URL content before WebView load"

    invoke-virtual {p2, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 276
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 277
    iget-object p2, p0, Lcom/inmobi/media/b70;->f0:Lcom/inmobi/media/l70;

    if-eqz p2, :cond_2

    .line 278
    invoke-virtual {p2}, Lcom/inmobi/media/l70;->a()Ljava/util/Map;

    move-result-object p2

    .line 279
    const-string v0, "HtmlUrlPrefetchStarted"

    invoke-static {v0, p2}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 280
    :cond_2
    sget-object p2, Lcom/inmobi/media/nm;->d:Lkotlinx/coroutines/CoroutineScope;

    .line 281
    new-instance v2, Lcom/inmobi/media/s60;

    const/4 v7, 0x0

    move-object v4, p0

    move-object v3, p1

    invoke-direct/range {v2 .. v7}, Lcom/inmobi/media/s60;-><init>(Ljava/lang/String;Lcom/inmobi/media/b70;JLkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v7, p2

    move-object v10, v2

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, v4, Lcom/inmobi/media/b70;->A:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final a(Ljava/util/HashMap;)V
    .locals 1

    .line 265
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getListener()Lcom/inmobi/media/d70;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/inmobi/media/d70;->a(Ljava/util/HashMap;)V

    .line 266
    iget-object p1, p0, Lcom/inmobi/media/b70;->b1:Lcom/inmobi/media/yj;

    if-eqz p1, :cond_0

    .line 267
    iget-object p1, p1, Lcom/inmobi/media/yj;->o:Lcom/inmobi/media/pz;

    if-eqz p1, :cond_0

    .line 268
    iget-object p1, p1, Lcom/inmobi/media/pz;->e:Lcom/inmobi/media/px;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/iab/omid/library/inmobi/adsession/media/InteractionType;->CLICK:Lcom/iab/omid/library/inmobi/adsession/media/InteractionType;

    invoke-virtual {p1, v0}, Lcom/inmobi/media/k3;->a(Lcom/iab/omid/library/inmobi/adsession/media/InteractionType;)V

    :cond_0
    return-void
.end method

.method public final a(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 4

    .line 302
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fireError "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 306
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "window.imraidview.broadcastEvent(\'error\',\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\', \'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\');"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void
.end method

.method public final a(Z)V
    .locals 5

    .line 288
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fireNextAdLoadComplete "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 289
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "window.imraidview.broadcastEvent(\'adLoadSuccess\',"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ");"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 290
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getCurrentRenderingPodAdIndex()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " Index: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 291
    :cond_1
    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void
.end method

.method public final a(ZS)V
    .locals 3

    .line 369
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "fireRenderProcessGoneTelemetry"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 370
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->f0:Lcom/inmobi/media/l70;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1, p2}, Lcom/inmobi/media/l70;->a(ZS)V

    :cond_1
    return-void
.end method

.method public final a()Z
    .locals 8

    .line 341
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    .line 342
    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 343
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getViewTouchTimestamp()J

    move-result-wide v2

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getRenderingConfig()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getUserTouchResetTime()J

    move-result-wide v4

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "hasUserInteracted "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 344
    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 348
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getRenderingConfig()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getAutoRedirectionEnforcement()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/inmobi/media/b70;->n0:Z

    if-nez v0, :cond_2

    .line 349
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getViewTouchTimestamp()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getViewTouchTimestamp()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getRenderingConfig()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getUserTouchResetTime()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    return v0

    :cond_2
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public final a(Landroid/webkit/JsResult;)Z
    .locals 4

    .line 335
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "shouldRenderPopup "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 336
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getRenderingConfig()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->shouldRenderPopup()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p1, 0x1

    return p1

    .line 339
    :cond_1
    invoke-virtual {p1}, Landroid/webkit/JsResult;->cancel()V

    .line 340
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->z()V

    const/4 p1, 0x0

    return p1
.end method

.method public b()V
    .locals 4

    .line 43
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "destroyContainer "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->m()V

    .line 46
    iget-object v0, p0, Lcom/inmobi/media/b70;->k:Lcom/inmobi/media/vm0;

    new-instance v1, Lcom/inmobi/media/b70$$ExternalSyntheticLambda7;

    invoke-direct {v1}, Lcom/inmobi/media/b70$$ExternalSyntheticLambda7;-><init>()V

    invoke-virtual {v0, v1}, Lcom/inmobi/media/vm0;->b(Lkotlin/jvm/functions/Function1;)V

    .line 49
    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 50
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getViewability()Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;->getOmidConfig()Lcom/inmobi/media/core/config/models/AdConfig$OmidConfig;

    move-result-object v0

    .line 51
    iget-boolean v1, p0, Lcom/inmobi/media/b70;->q0:Z

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$OmidConfig;->isOmidEnabled()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 52
    sget-object v1, Lcom/inmobi/media/uz;->a:Lcom/inmobi/media/vz;

    .line 53
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 54
    invoke-static {}, Lcom/iab/omid/library/inmobi/Omid;->isActive()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 55
    new-instance v1, Lcom/inmobi/media/g70;

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$OmidConfig;->getWebViewRetainTime()J

    move-result-wide v2

    invoke-direct {v1, p0, v2, v3}, Lcom/inmobi/media/g70;-><init>(Lcom/inmobi/media/b70;J)V

    .line 56
    invoke-virtual {v1}, Lcom/inmobi/media/g70;->a()V

    return-void

    .line 58
    :cond_1
    invoke-super {p0}, Landroid/webkit/WebView;->destroy()V

    return-void
.end method

.method public final b(FF)V
    .locals 3

    .line 24
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->o:Z

    .line 28
    iget-object v1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-nez v0, :cond_1

    if-eqz v1, :cond_0

    .line 29
    sget-object p1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v1, Lcom/inmobi/media/bm;

    const-string p2, "Touch End is disabled via enableTouchEnd API"

    invoke-virtual {v1, p1, p2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    if-eqz v1, :cond_2

    .line 32
    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v1, Lcom/inmobi/media/bm;

    const-string v2, "onTouchEnd detected"

    invoke-virtual {v1, v0, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    :cond_2
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 35
    :try_start_0
    invoke-static {p1}, Lcom/inmobi/media/ba;->c(F)I

    move-result p1

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    .line 36
    invoke-static {p2}, Lcom/inmobi/media/ba;->c(F)I

    move-result p1

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 38
    iget-object p2, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p2, :cond_3

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p2, Lcom/inmobi/media/bm;

    const-string v2, "Exception in onTouchEnd"

    invoke-virtual {p2, v1, v2, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 40
    :cond_3
    :goto_0
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    .line 41
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 42
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "window.imraidview.onGestureDetected(\'10\', \'"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\');"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void
.end method

.method public final b(I)V
    .locals 4

    .line 97
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "loadPodAd "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->K:Lcom/inmobi/media/sl0;

    sget-object v1, Lcom/inmobi/media/sl0;->c:Lcom/inmobi/media/sl0;

    if-ne v0, v1, :cond_2

    .line 99
    iget-object v0, p0, Lcom/inmobi/media/b70;->o0:Lcom/inmobi/media/c2;

    if-eqz v0, :cond_2

    .line 100
    iget-object v0, p0, Lcom/inmobi/media/b70;->O:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2

    .line 101
    iget-object v0, p0, Lcom/inmobi/media/b70;->o0:Lcom/inmobi/media/c2;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1, p0}, Lcom/inmobi/media/c2;->a(ILcom/inmobi/media/b70;)V

    :cond_1
    return-void

    .line 103
    :cond_2
    iget-object p1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p1, :cond_3

    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "Cannot load index pod ad as the current ad is not viewable"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    const/4 p1, 0x0

    .line 104
    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->a(Z)V

    return-void
.end method

.method public final b(Lcom/inmobi/media/at;Landroid/view/MotionEvent;Landroid/view/MotionEvent;)V
    .locals 6

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->e:Z

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getRenderingConfig()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getSupportedGestures()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x3

    .line 2
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 7
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    .line 8
    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    iget p1, p1, Lcom/inmobi/media/at;->h:F

    .line 10
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " Rotation detected "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " \n "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lkotlin/text/StringsKt;->trimIndent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 11
    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    :cond_1
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    .line 16
    new-instance v0, Lorg/json/JSONArray;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-static {v1}, Lcom/inmobi/media/ba;->c(F)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-static {v2}, Lcom/inmobi/media/ba;->c(F)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Integer;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    const/4 v1, 0x1

    aput-object v2, v4, v1

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 17
    new-instance v0, Lorg/json/JSONArray;

    invoke-virtual {p2, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    invoke-static {v2}, Lcom/inmobi/media/ba;->c(F)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p2, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p2

    invoke-static {p2}, Lcom/inmobi/media/ba;->c(F)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-array v4, v3, [Ljava/lang/Integer;

    aput-object v2, v4, v5

    aput-object p2, v4, v1

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-direct {v0, p2}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 18
    new-instance p2, Lorg/json/JSONArray;

    invoke-virtual {p3}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-static {v0}, Lcom/inmobi/media/ba;->c(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p3}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-static {v2}, Lcom/inmobi/media/ba;->c(F)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v4, v3, [Ljava/lang/Integer;

    aput-object v0, v4, v5

    aput-object v2, v4, v1

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p2, v0}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 19
    new-instance p2, Lorg/json/JSONArray;

    invoke-virtual {p3, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-static {v0}, Lcom/inmobi/media/ba;->c(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p3, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p3

    invoke-static {p3}, Lcom/inmobi/media/ba;->c(F)I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    new-array v2, v3, [Ljava/lang/Integer;

    aput-object v0, v2, v5

    aput-object p3, v2, v1

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p3

    invoke-direct {p2, p3}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 22
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "window.imraidview.onGestureDetected(\'3\', \'"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\');"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void

    .line 23
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p1, :cond_3

    sget-object p2, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string p3, "Rotation gesture is disabled from config"

    invoke-virtual {p1, p2, p3}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public final b(Lcom/inmobi/media/b70;Ljava/lang/String;)V
    .locals 4

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 122
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fireLoadWebViewSuccess "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 124
    const-string v1, "id"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 127
    iget-object p2, p0, Lcom/inmobi/media/b70;->f0:Lcom/inmobi/media/l70;

    if-eqz p2, :cond_1

    .line 128
    iget-wide v1, p2, Lcom/inmobi/media/l70;->h:J

    goto :goto_0

    :cond_1
    const-wide/16 v1, 0x0

    .line 129
    :goto_0
    const-string p2, "latency"

    invoke-virtual {v0, p2, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 134
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "window.imraidview.broadcastEvent(\'webViewLoaded\', "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ");"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 135
    invoke-virtual {p1, p2}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void
.end method

.method public final b(Lcom/inmobi/media/wz;)V
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 59
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "handle orientationChange "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    :cond_0
    invoke-static {p1}, Lcom/inmobi/media/xz;->a(Lcom/inmobi/media/wz;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->a(I)V

    return-void
.end method

.method public final b(Ljava/lang/String;)V
    .locals 4

    .line 109
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "creativeType "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    :cond_0
    iput-object p1, p0, Lcom/inmobi/media/b70;->H0:Ljava/lang/String;

    return-void
.end method

.method public final b(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 64
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "processMediaPlaybackRequest "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    :cond_0
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->R0:Z

    if-eqz v0, :cond_1

    .line 66
    iget-object p1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p1, :cond_5

    sget-object p2, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "Media playback is not allowed after unload! Ignoring request ..."

    invoke-virtual {p1, p2, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 69
    :cond_1
    iget-byte v0, p0, Lcom/inmobi/media/b70;->b:B

    const/4 v1, 0x1

    if-eq v1, v0, :cond_2

    .line 70
    iget-object p1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p1, :cond_5

    .line 71
    sget-object p2, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 72
    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "Media playback is only supported on full screen ads! Ignoring request ..."

    invoke-virtual {p1, p2, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 78
    :cond_2
    iget-object v0, p0, Lcom/inmobi/media/b70;->u:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-nez v0, :cond_4

    .line 80
    iget-object p2, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    const-string v0, "Media playback is  not allowed before it is visible! Ignoring request ..."

    if-eqz p2, :cond_3

    .line 81
    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 82
    check-cast p2, Lcom/inmobi/media/bm;

    invoke-virtual {p2, v1, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    :cond_3
    const-string p2, "playVideo"

    invoke-virtual {p0, p1, v0, p2}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 93
    :cond_4
    iget-object p1, p0, Lcom/inmobi/media/b70;->C:Lcom/inmobi/media/jt;

    if-eqz p1, :cond_5

    invoke-virtual {p1, v0, p2}, Lcom/inmobi/media/jt;->a(Landroid/app/Activity;Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method public final b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 111
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean v2, p0, Lcom/inmobi/media/b70;->e:Z

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onUserLandingInitialized "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " isInAppBrowser: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    :cond_0
    const-string v0, "window.imraid.broadcastEvent(\'onUserLandingInitialized\');"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    if-nez p2, :cond_1

    return-void

    .line 116
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "broadcastEvent(\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "Successful\',\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "\');"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 117
    invoke-virtual {p0, p2, p1}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final b(Ljava/lang/String;Ljava/util/Map;)V
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 120
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fireLandingPageTracker "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getListener()Lcom/inmobi/media/d70;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Lcom/inmobi/media/d70;->a(Lcom/inmobi/media/b70;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public final b(Lorg/json/JSONObject;)V
    .locals 4

    .line 118
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onCTLifeCycleEvent "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "window.imraid.broadcastEvent(\'onCTLifeCycleEvent\', "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ");"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void
.end method

.method public final b(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 4

    .line 61
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fireError "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "window.imraidview.broadcastEvent(\'error\',\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\');"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    .line 63
    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->d(Lorg/json/JSONObject;)V

    return-void
.end method

.method public final b(Z)V
    .locals 5

    .line 105
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fireNextAdShowComplete "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "window.imraidview.broadcastEvent(\'adShowSuccess\',"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ");"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 107
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getCurrentRenderingPodAdIndex()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " Index: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    :cond_1
    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void
.end method

.method public final c(I)V
    .locals 4

    .line 21
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "showPodAdAtIndex "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->K:Lcom/inmobi/media/sl0;

    sget-object v1, Lcom/inmobi/media/sl0;->c:Lcom/inmobi/media/sl0;

    if-ne v0, v1, :cond_2

    .line 23
    iget-object v0, p0, Lcom/inmobi/media/b70;->o0:Lcom/inmobi/media/c2;

    if-eqz v0, :cond_2

    .line 24
    iget-object v0, p0, Lcom/inmobi/media/b70;->O:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2

    .line 25
    iget-object v0, p0, Lcom/inmobi/media/b70;->o0:Lcom/inmobi/media/c2;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getFullScreenActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-interface {v0, p1, p0, v1}, Lcom/inmobi/media/c2;->a(ILcom/inmobi/media/b70;Landroid/content/Context;)V

    :cond_1
    return-void

    .line 27
    :cond_2
    iget-object p1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p1, :cond_3

    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "Cannot show index pod ad as the current ad is not viewable"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    const/4 p1, 0x0

    .line 28
    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->b(Z)V

    return-void
.end method

.method public final c(Lcom/inmobi/media/b70;Ljava/lang/String;)V
    .locals 4

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 32
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fireShowWebViewSuccess "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 34
    const-string v1, "id"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 36
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "window.imraidview.broadcastEvent(\'webViewShown\',"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ");"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 37
    invoke-virtual {p1, p2}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void
.end method

.method public final c(Ljava/lang/String;)V
    .locals 4

    .line 14
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "evaluateScript "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    .line 15
    invoke-virtual {p0, p1, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method public final c(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "sendTelemetryForAutoRedirectFraud "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getCreativeId()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v2, "creativeId"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    :cond_1
    const-string v1, "trigger"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getImpressionId()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    const-string v1, "impressionId"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    :cond_2
    const-string p1, "adType"

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    const-string p1, "BlockAutoRedirection"

    invoke-virtual {p0, p1, v0}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/util/HashMap;)V

    return-void
.end method

.method public final c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "retrievedBlob"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "("

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ");"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final c(Lorg/json/JSONObject;)V
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 29
    invoke-direct {p0}, Lcom/inmobi/media/b70;->getLandingPageConfig()Lcom/inmobi/media/core/config/models/TelemetryConfig$LandingPageConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/TelemetryConfig$LandingPageConfig;->getEnableOnLpLifeCycleEvent()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 30
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onLpLifeCycleEvent "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "window.imraid.broadcastEvent(\'onLpLifeCycleEvent\', "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ");"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final c(Z)V
    .locals 4

    .line 10
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fireViewableChange "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 11
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "window.mraidview.broadcastEvent(\'viewableChange\',"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ");"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void
.end method

.method public final c()Z
    .locals 4

    .line 16
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "canRedirectExternally Called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 17
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getRenderingConfig()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getAutoRedirectionEnforcement()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 18
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getViewTouchTimestamp()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getViewTouchTimestamp()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getRenderingConfig()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getUserTouchResetTime()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    return v0

    :cond_2
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public final d()Lcom/inmobi/media/cq;
    .locals 20

    move-object/from16 v5, p0

    .line 168
    iget-object v0, v5, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "initLandingPageHandler "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    :cond_0
    new-instance v2, Lcom/inmobi/media/dq;

    .line 170
    iget-boolean v7, v5, Lcom/inmobi/media/b70;->e:Z

    .line 171
    iget-object v8, v5, Lcom/inmobi/media/b70;->f:Ljava/lang/String;

    .line 172
    invoke-virtual {v5}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->isCCTEnabled()Z

    move-result v9

    .line 173
    invoke-virtual {v5}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getPartialTabsEnabled()Z

    move-result v10

    .line 174
    iget-object v0, v5, Lcom/inmobi/media/b70;->h:Lcom/inmobi/media/f70;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 175
    iget-object v0, v0, Lcom/inmobi/media/f70;->m:Lcom/inmobi/media/ads/network/common/model/InlineParams;

    move-object v11, v0

    goto :goto_0

    :cond_1
    move-object v11, v1

    :goto_0
    move-object v6, v2

    .line 176
    invoke-direct/range {v6 .. v11}, Lcom/inmobi/media/dq;-><init>(ZLjava/lang/String;ZZLcom/inmobi/media/ads/network/common/model/InlineParams;)V

    move-object v2, v6

    .line 183
    new-instance v0, Lcom/inmobi/media/cq;

    move-object v3, v1

    .line 184
    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object v4, v3

    .line 186
    iget-object v3, v5, Lcom/inmobi/media/b70;->X0:Lcom/inmobi/media/m60;

    move-object v6, v4

    .line 187
    iget-object v4, v5, Lcom/inmobi/media/b70;->W0:Lcom/inmobi/media/q60;

    .line 189
    iget-boolean v7, v5, Lcom/inmobi/media/b70;->e:Z

    if-eqz v7, :cond_2

    move-object/from16 v19, v0

    goto/16 :goto_6

    .line 190
    :cond_2
    new-instance v8, Lcom/inmobi/media/hq;

    .line 191
    iget-object v6, v5, Lcom/inmobi/media/b70;->h:Lcom/inmobi/media/f70;

    if-eqz v6, :cond_3

    .line 192
    iget-object v6, v6, Lcom/inmobi/media/f70;->a:Lcom/inmobi/media/b2;

    if-eqz v6, :cond_3

    .line 193
    iget-wide v6, v6, Lcom/inmobi/media/b2;->a:J

    goto :goto_1

    :cond_3
    const-wide/16 v6, 0x0

    :goto_1
    move-wide v9, v6

    .line 194
    invoke-virtual {v5}, Lcom/inmobi/media/b70;->getImpressionId()Ljava/lang/String;

    move-result-object v6

    const-string v7, ""

    if-nez v6, :cond_4

    move-object v11, v7

    goto :goto_2

    :cond_4
    move-object v11, v6

    .line 195
    :goto_2
    iget-object v6, v5, Lcom/inmobi/media/b70;->h:Lcom/inmobi/media/f70;

    if-eqz v6, :cond_5

    .line 196
    iget-object v12, v6, Lcom/inmobi/media/f70;->a:Lcom/inmobi/media/b2;

    if-eqz v12, :cond_5

    .line 197
    iget-object v12, v12, Lcom/inmobi/media/b2;->f:Ljava/lang/String;

    if-nez v12, :cond_6

    :cond_5
    move-object v12, v7

    :cond_6
    if-eqz v6, :cond_7

    .line 199
    iget-object v13, v6, Lcom/inmobi/media/f70;->a:Lcom/inmobi/media/b2;

    if-eqz v13, :cond_7

    .line 200
    iget-object v13, v13, Lcom/inmobi/media/b2;->e:Ljava/lang/String;

    if-nez v13, :cond_8

    :cond_7
    move-object v13, v7

    :cond_8
    if-eqz v6, :cond_9

    .line 202
    iget-object v14, v6, Lcom/inmobi/media/f70;->b:Ljava/lang/String;

    if-nez v14, :cond_a

    :cond_9
    move-object v14, v7

    :cond_a
    if-eqz v6, :cond_b

    .line 204
    iget-object v15, v6, Lcom/inmobi/media/f70;->f:Ljava/lang/String;

    if-nez v15, :cond_c

    :cond_b
    move-object v15, v7

    :cond_c
    move-object/from16 v19, v0

    if-eqz v6, :cond_e

    .line 206
    iget-object v0, v6, Lcom/inmobi/media/f70;->d:Ljava/lang/String;

    if-nez v0, :cond_d

    goto :goto_3

    :cond_d
    move-object/from16 v16, v0

    goto :goto_4

    :cond_e
    :goto_3
    move-object/from16 v16, v7

    :goto_4
    if-eqz v6, :cond_f

    .line 208
    iget-boolean v0, v6, Lcom/inmobi/media/f70;->h:Z

    goto :goto_5

    :cond_f
    const/4 v0, 0x0

    :goto_5
    move/from16 v17, v0

    .line 209
    iget-object v0, v5, Lcom/inmobi/media/b70;->f:Ljava/lang/String;

    move-object/from16 v18, v0

    .line 210
    invoke-direct/range {v8 .. v18}, Lcom/inmobi/media/hq;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    move-object v6, v8

    .line 211
    :goto_6
    iget-object v7, v5, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    .line 212
    new-instance v8, Ljava/lang/ref/WeakReference;

    invoke-direct {v8, v5}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    move-object/from16 v0, v19

    .line 213
    invoke-direct/range {v0 .. v8}, Lcom/inmobi/media/cq;-><init>(Landroid/content/Context;Lcom/inmobi/media/dq;Lcom/inmobi/media/m60;Lcom/inmobi/media/tp;Lcom/inmobi/media/f50;Lcom/inmobi/media/hq;Lcom/inmobi/media/am;Ljava/lang/ref/WeakReference;)V

    return-object v0
.end method

.method public final d(Ljava/lang/String;)V
    .locals 6

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 239
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->R0:Z

    if-eqz v0, :cond_1

    .line 240
    iget-object p1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "fireAdFailed "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " - Ad is already unloaded"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x1

    .line 243
    iput-boolean v0, p0, Lcom/inmobi/media/b70;->E0:Z

    .line 244
    iget-object v0, p0, Lcom/inmobi/media/b70;->f0:Lcom/inmobi/media/l70;

    if-eqz v0, :cond_2

    .line 245
    invoke-virtual {v0}, Lcom/inmobi/media/l70;->a()Ljava/util/Map;

    move-result-object v1

    .line 246
    iget-wide v2, v0, Lcom/inmobi/media/l70;->c:J

    sget-object v4, Lcom/inmobi/media/sg0;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 247
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sub-long/2addr v4, v2

    .line 248
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "latency"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 249
    const-string v2, "FireAdFailed"

    invoke-virtual {v0, v2}, Lcom/inmobi/media/l70;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 250
    :cond_2
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getListener()Lcom/inmobi/media/d70;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/inmobi/media/d70;->a(Lcom/inmobi/media/b70;Ljava/lang/String;)V

    return-void
.end method

.method public final d(Lorg/json/JSONObject;)V
    .locals 5

    .line 214
    const-string v0, "errorCode"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 215
    new-instance v1, Lcom/inmobi/media/b70$$ExternalSyntheticLambda4;

    invoke-direct {v1, p1}, Lcom/inmobi/media/b70$$ExternalSyntheticLambda4;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/inmobi/media/da;->a(Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;

    move-result-object p1

    .line 217
    invoke-static {p1}, Lkotlin/Result;->isSuccess-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->shortValue()S

    move-result p1

    .line 218
    iget-object v1, p0, Lcom/inmobi/media/b70;->f0:Lcom/inmobi/media/l70;

    if-eqz v1, :cond_0

    .line 219
    invoke-virtual {v1}, Lcom/inmobi/media/l70;->a()Ljava/util/Map;

    move-result-object v2

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    int-to-short p1, p1

    goto :goto_0

    :pswitch_0
    const/16 p1, 0x8d8

    goto :goto_0

    :pswitch_1
    const/16 p1, 0x8d9

    goto :goto_0

    :pswitch_2
    const/16 p1, 0x8da

    goto :goto_0

    :pswitch_3
    const/16 p1, 0x8db

    goto :goto_0

    :pswitch_4
    const/16 p1, 0x8d7

    goto :goto_0

    :pswitch_5
    const/16 p1, 0x8d6

    goto :goto_0

    :pswitch_6
    const/16 p1, 0x8d5

    goto :goto_0

    :pswitch_7
    const/16 p1, 0x8e9

    goto :goto_0

    :pswitch_8
    const/16 p1, 0x8e8

    goto :goto_0

    :pswitch_9
    const/16 p1, 0x8e6

    goto :goto_0

    :pswitch_a
    const/16 p1, 0x8e5

    goto :goto_0

    :pswitch_b
    const/16 p1, 0x8e4

    goto :goto_0

    :pswitch_c
    const/16 p1, 0x8e3

    goto :goto_0

    :pswitch_d
    const/16 p1, 0x8e2

    goto :goto_0

    :pswitch_e
    const/16 p1, 0x8e1

    goto :goto_0

    :pswitch_f
    const/16 p1, 0x8e0

    goto :goto_0

    :pswitch_10
    const/16 p1, 0x8df

    goto :goto_0

    :pswitch_11
    const/16 p1, 0x8de

    goto :goto_0

    :pswitch_12
    const/16 p1, 0x8dd

    goto :goto_0

    :pswitch_13
    const/16 p1, 0x8dc

    .line 220
    :goto_0
    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    invoke-interface {v2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    iget-wide v0, v1, Lcom/inmobi/media/l70;->c:J

    sget-object p1, Lcom/inmobi/media/sg0;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 222
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long/2addr v3, v0

    .line 223
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string v0, "latency"

    invoke-interface {v2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 224
    const-string p1, "CompanionWebViewLoadFailed"

    invoke-static {p1, v2}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    :cond_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x65
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x12d
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
    .end packed-switch
.end method

.method public final d(Z)V
    .locals 13

    if-eqz p1, :cond_0

    .line 5
    sget-object v0, Lcom/inmobi/media/sl0;->c:Lcom/inmobi/media/sl0;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/inmobi/media/sl0;->b:Lcom/inmobi/media/sl0;

    .line 6
    :goto_0
    iget-object v1, p0, Lcom/inmobi/media/b70;->K:Lcom/inmobi/media/sl0;

    if-eq v1, v0, :cond_9

    .line 7
    iget-boolean v1, p0, Lcom/inmobi/media/b70;->R:Z

    if-nez v1, :cond_3

    .line 8
    iput-object v0, p0, Lcom/inmobi/media/b70;->K:Lcom/inmobi/media/sl0;

    if-eqz p1, :cond_1

    .line 10
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getListener()Lcom/inmobi/media/d70;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/inmobi/media/d70;->i(Lcom/inmobi/media/b70;)V

    .line 11
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getDeferOrientation()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 12
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->e()V

    .line 15
    :cond_1
    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->c(Z)V

    .line 16
    iget-object v0, p0, Lcom/inmobi/media/b70;->K0:Lcom/inmobi/media/r2;

    if-eqz v0, :cond_2

    .line 17
    iget-object v1, p0, Lcom/inmobi/media/b70;->K:Lcom/inmobi/media/sl0;

    .line 18
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 110
    iput-object v1, v0, Lcom/inmobi/media/r2;->h:Lcom/inmobi/media/sl0;

    .line 111
    :cond_2
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->r()V

    .line 113
    :cond_3
    iget-object v2, p0, Lcom/inmobi/media/b70;->b1:Lcom/inmobi/media/yj;

    if-eqz v2, :cond_9

    .line 114
    sget-object v0, Lcom/inmobi/media/vj;->c:Lcom/inmobi/media/vj;

    .line 115
    sget-object v1, Lcom/inmobi/media/vj;->e:Lcom/inmobi/media/vj;

    .line 116
    sget-object v8, Lcom/inmobi/media/vj;->f:Lcom/inmobi/media/vj;

    const/4 v9, 0x3

    new-array v3, v9, [Lcom/inmobi/media/vj;

    const/4 v10, 0x0

    aput-object v0, v3, v10

    const/4 v11, 0x1

    aput-object v1, v3, v11

    const/4 v12, 0x2

    aput-object v8, v3, v12

    .line 117
    sget-object v4, Lcom/inmobi/media/ej;->a:[Lcom/inmobi/media/ej;

    if-eqz p1, :cond_4

    .line 119
    const-string v4, "show"

    goto :goto_1

    :cond_4
    const-string v4, "hide"

    :goto_1
    move-object v5, v4

    const/4 v6, 0x0

    const/16 v7, 0x8

    .line 120
    const-string v4, "executeVideoPlayerActions"

    invoke-static/range {v2 .. v7}, Lcom/inmobi/media/yj;->a(Lcom/inmobi/media/yj;[Lcom/inmobi/media/vj;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/vj;I)Z

    move-result v3

    if-nez v3, :cond_5

    goto :goto_2

    .line 130
    :cond_5
    iget-boolean v3, v2, Lcom/inmobi/media/yj;->k:Z

    if-eq v3, p1, :cond_9

    .line 131
    iput-boolean p1, v2, Lcom/inmobi/media/yj;->k:Z

    if-eqz p1, :cond_7

    .line 132
    new-array v3, v9, [Lcom/inmobi/media/vj;

    aput-object v0, v3, v10

    aput-object v1, v3, v11

    aput-object v8, v3, v12

    const/4 v6, 0x0

    const/16 v7, 0x8

    .line 133
    const-string v4, "executeVideoPlayerActions"

    const-string v5, "show"

    invoke-static/range {v2 .. v7}, Lcom/inmobi/media/yj;->a(Lcom/inmobi/media/yj;[Lcom/inmobi/media/vj;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/vj;I)Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_2

    .line 144
    :cond_6
    iget-object p1, v2, Lcom/inmobi/media/yj;->j:Lcom/inmobi/media/qi;

    .line 145
    iget-object v0, p1, Lcom/inmobi/media/qi;->r:Lcom/inmobi/media/z10;

    .line 146
    sget-object v1, Lcom/inmobi/media/z10;->e:Lcom/inmobi/media/z10;

    if-ne v0, v1, :cond_9

    .line 147
    invoke-virtual {p1}, Lcom/inmobi/media/qi;->e()V

    .line 148
    iget-object p1, v2, Lcom/inmobi/media/yj;->j:Lcom/inmobi/media/qi;

    sget-object v0, Lcom/inmobi/media/z10;->d:Lcom/inmobi/media/z10;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 149
    iput-object v0, p1, Lcom/inmobi/media/qi;->r:Lcom/inmobi/media/z10;

    return-void

    .line 150
    :cond_7
    new-array v3, v9, [Lcom/inmobi/media/vj;

    aput-object v0, v3, v10

    aput-object v1, v3, v11

    aput-object v8, v3, v12

    const/4 v6, 0x0

    const/16 v7, 0x8

    .line 151
    const-string v4, "executeVideoPlayerActions"

    const-string v5, "hide"

    invoke-static/range {v2 .. v7}, Lcom/inmobi/media/yj;->a(Lcom/inmobi/media/yj;[Lcom/inmobi/media/vj;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/vj;I)Z

    move-result p1

    if-nez p1, :cond_8

    goto :goto_2

    .line 162
    :cond_8
    iget-object p1, v2, Lcom/inmobi/media/yj;->j:Lcom/inmobi/media/qi;

    .line 163
    iget-object p1, p1, Lcom/inmobi/media/qi;->n:Landroidx/media3/exoplayer/ExoPlayer;

    .line 164
    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 165
    iget-object p1, v2, Lcom/inmobi/media/yj;->j:Lcom/inmobi/media/qi;

    invoke-virtual {p1}, Lcom/inmobi/media/qi;->f()V

    .line 166
    iget-object p1, v2, Lcom/inmobi/media/yj;->j:Lcom/inmobi/media/qi;

    sget-object v0, Lcom/inmobi/media/z10;->e:Lcom/inmobi/media/z10;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 167
    iput-object v0, p1, Lcom/inmobi/media/qi;->r:Lcom/inmobi/media/z10;

    :cond_9
    :goto_2
    return-void
.end method

.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    const-string v0, "InMobi|SafeDK: Execution> Lcom/inmobi/media/b70;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.inmobi"

    invoke-static {v0, p0, p1}, Lcom/safedk/android/analytics/brandsafety/DetectTouchUtils;->viewOnTouch(Ljava/lang/String;Landroid/view/View;Landroid/view/MotionEvent;)V

    invoke-virtual/range {p0 .. p1}, Lcom/inmobi/media/b70;->safedk_b70_dispatchTouchEvent_0c459042f52ed9d876b09ca1d8986e9d(Landroid/view/MotionEvent;)Z

    move-result v2

    return v2
.end method

.method public final e()V
    .locals 5

    .line 3
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->J0:Z

    if-nez v0, :cond_0

    .line 4
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->Z()V

    return-void

    .line 7
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getFullScreenActivity()Landroid/app/Activity;

    move-result-object v0

    instance-of v0, v0, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x0

    .line 10
    iput-boolean v0, p0, Lcom/inmobi/media/b70;->J0:Z

    .line 11
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_2

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p0, Lcom/inmobi/media/b70;->I0:Lcom/inmobi/media/yz;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "applying stored orientation "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    :cond_2
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->Z()V

    return-void
.end method

.method public final e(Ljava/lang/String;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fireDetectAutoRedirectFraud "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "window.mraidview.fireRedirectFraudBeacon(\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\')"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void
.end method

.method public final e(Z)V
    .locals 4

    .line 13
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "processDisableCloseRegionRequest "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    :cond_0
    iput-boolean p1, p0, Lcom/inmobi/media/b70;->L:Z

    .line 15
    new-instance v0, Lcom/inmobi/media/u9;

    .line 17
    iget-boolean v1, p0, Lcom/inmobi/media/b70;->I:Z

    xor-int/lit8 v1, v1, 0x1

    xor-int/lit8 p1, p1, 0x1

    .line 19
    iget-object v2, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    .line 20
    invoke-direct {v0, p0, v1, p1, v2}, Lcom/inmobi/media/u9;-><init>(Lcom/inmobi/media/b70;ZZLcom/inmobi/media/am;)V

    .line 25
    iget-object p1, p0, Lcom/inmobi/media/b70;->h1:Lcom/inmobi/media/gn0;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/u9;->a(Lcom/inmobi/media/gn0;)V

    return-void
.end method

.method public final f()V
    .locals 10

    .line 1
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->e:Z

    .line 18
    iget-object v1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    if-eqz v1, :cond_0

    .line 19
    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v1, Lcom/inmobi/media/bm;

    const-string v2, "view is in-app browser. Using EmbeddedBrowserViewClient."

    invoke-virtual {v1, v0, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 21
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getCustomBrowser()Lcom/inmobi/media/core/config/models/AdConfig$CustomBrowserConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$CustomBrowserConfig;->getInt()Lcom/inmobi/media/core/config/models/AdConfig$FormatCustomBrowserConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$FormatCustomBrowserConfig;->getLoadCompletionDeBounce()J

    move-result-wide v8

    .line 22
    new-instance v1, Lcom/inmobi/media/te;

    new-instance v3, Lcom/inmobi/media/b70$$ExternalSyntheticLambda9;

    invoke-direct {v3}, Lcom/inmobi/media/b70$$ExternalSyntheticLambda9;-><init>()V

    new-instance v4, Lcom/inmobi/media/b70$$ExternalSyntheticLambda10;

    invoke-direct {v4}, Lcom/inmobi/media/b70$$ExternalSyntheticLambda10;-><init>()V

    new-instance v5, Lcom/inmobi/media/b70$$ExternalSyntheticLambda11;

    invoke-direct {v5}, Lcom/inmobi/media/b70$$ExternalSyntheticLambda11;-><init>()V

    .line 31
    iget-object v6, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    iget-object v7, p0, Lcom/inmobi/media/b70;->e1:Lcom/inmobi/media/sk;

    .line 32
    const-string v2, "IN_CUSTOM_BROWSER"

    invoke-direct/range {v1 .. v9}, Lcom/inmobi/media/te;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lcom/inmobi/media/am;Lcom/inmobi/media/sk;J)V

    .line 42
    iput-object v1, p0, Lcom/inmobi/media/b70;->F0:Lcom/inmobi/media/te;

    goto :goto_1

    :cond_1
    if-eqz v1, :cond_2

    .line 45
    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v1, Lcom/inmobi/media/bm;

    const-string v2, "view is ad. Using RenderViewClient"

    invoke-virtual {v1, v0, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    :cond_2
    new-instance v1, Lcom/inmobi/media/c70;

    .line 47
    iget-object v0, p0, Lcom/inmobi/media/b70;->f0:Lcom/inmobi/media/l70;

    .line 48
    iget-object v2, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    .line 49
    new-instance v3, Lcom/inmobi/media/b70$$ExternalSyntheticLambda12;

    invoke-direct {v3, p0}, Lcom/inmobi/media/b70$$ExternalSyntheticLambda12;-><init>(Lcom/inmobi/media/b70;)V

    .line 50
    invoke-direct {v1, v0, v2, v3}, Lcom/inmobi/media/c70;-><init>(Lcom/inmobi/media/l70;Lcom/inmobi/media/am;Lkotlin/jvm/functions/Function1;)V

    .line 55
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdType()Ljava/lang/String;

    move-result-object v0

    .line 56
    const-string v2, "banner"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getRendering()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getBannerNetworkLoadsLimit()I

    move-result v0

    goto :goto_0

    .line 57
    :cond_3
    const-string v2, "audio"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getRendering()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getAudioNetworkLoadsLimit()I

    move-result v0

    goto :goto_0

    .line 58
    :cond_4
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getRendering()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getOtherNetworkLoadsLimit()I

    move-result v0

    .line 59
    :goto_0
    iput v0, v1, Lcom/inmobi/media/s7;->b:I

    .line 60
    :goto_1
    invoke-virtual {p0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    return-void
.end method

.method public final f(Ljava/lang/String;)V
    .locals 4

    .line 61
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fireStateChange "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "window.mraidview.broadcastEvent(\'stateChange\',\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\');"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void
.end method

.method public final f(Z)V
    .locals 4

    .line 63
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "processUseCustomCloseRequest "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    :cond_0
    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->setUseCustomClose(Z)V

    .line 65
    new-instance p1, Lcom/inmobi/media/u9;

    .line 67
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->I:Z

    xor-int/lit8 v0, v0, 0x1

    .line 68
    iget-boolean v1, p0, Lcom/inmobi/media/b70;->L:Z

    xor-int/lit8 v1, v1, 0x1

    .line 69
    iget-object v2, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    .line 70
    invoke-direct {p1, p0, v0, v1, v2}, Lcom/inmobi/media/u9;-><init>(Lcom/inmobi/media/b70;ZZLcom/inmobi/media/am;)V

    .line 75
    iget-object v0, p0, Lcom/inmobi/media/b70;->h1:Lcom/inmobi/media/gn0;

    invoke-virtual {p1, v0}, Lcom/inmobi/media/u9;->a(Lcom/inmobi/media/gn0;)V

    return-void
.end method

.method public final g(Ljava/lang/String;)V
    .locals 8

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getPingsV2Config()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;->getEnabled()Z

    move-result v0

    .line 11
    iget-object v1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_2

    if-eqz v1, :cond_0

    .line 12
    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "handlePing "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v1, Lcom/inmobi/media/bm;

    invoke-virtual {v1, v0, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->h0:Lcom/inmobi/media/d10;

    if-nez v0, :cond_1

    .line 14
    new-instance v0, Lcom/inmobi/media/d10;

    iget-object v1, p0, Lcom/inmobi/media/b70;->q:Lcom/inmobi/media/a10;

    iget-object v2, p0, Lcom/inmobi/media/b70;->f0:Lcom/inmobi/media/l70;

    invoke-direct {v0, v1, v2}, Lcom/inmobi/media/d10;-><init>(Lcom/inmobi/media/a10;Lcom/inmobi/media/l70;)V

    iput-object v0, p0, Lcom/inmobi/media/b70;->h0:Lcom/inmobi/media/d10;

    .line 16
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/b70;->h0:Lcom/inmobi/media/d10;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    sget-object v1, Lcom/inmobi/media/nm;->e:Lkotlinx/coroutines/CoroutineScope;

    .line 18
    new-instance v4, Lcom/inmobi/media/b10;

    const/4 v2, 0x0

    invoke-direct {v4, v0, p1, v2}, Lcom/inmobi/media/b10;-><init>(Lcom/inmobi/media/d10;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_2
    if-eqz v1, :cond_3

    .line 19
    sget-object p1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "pings v2 is disabled "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v1, Lcom/inmobi/media/bm;

    invoke-virtual {v1, p1, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    :cond_3
    iget-object p1, p0, Lcom/inmobi/media/b70;->f0:Lcom/inmobi/media/l70;

    if-eqz p1, :cond_4

    .line 21
    const-string v0, "unknown"

    const/16 v1, 0x8d1

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0, v1}, Lcom/inmobi/media/l70;->a(ILjava/lang/String;S)V

    .line 22
    :cond_4
    iget-object p1, p0, Lcom/inmobi/media/b70;->q:Lcom/inmobi/media/a10;

    .line 24
    sget-object v0, Lcom/inmobi/media/ye;->a:[Lcom/inmobi/media/ye;

    .line 26
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 27
    move-object v1, p1

    check-cast v1, Lcom/inmobi/media/x60;

    const-string v4, "Ping V2 is disabled from SDK config"

    const/4 v7, 0x0

    const-string v2, ""

    const/16 v3, -0x64

    invoke-virtual/range {v1 .. v7}, Lcom/inmobi/media/x60;->a(Ljava/lang/String;ILjava/lang/String;JI)V

    return-void
.end method

.method public getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->m:Lcom/inmobi/media/core/config/models/AdConfig;

    return-object v0
.end method

.method public final getAdMetaData()Lcom/inmobi/media/u1;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->l:Lcom/inmobi/media/u1;

    return-object v0
.end method

.method public final getAdPodHandler()Lcom/inmobi/media/c2;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->o0:Lcom/inmobi/media/c2;

    return-object v0
.end method

.method public final getAdQualityManager()Lcom/inmobi/media/r2;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->K0:Lcom/inmobi/media/r2;

    if-nez v0, :cond_0

    const-string v0, "adQualityManager"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    return-object v0
.end method

.method public getAdType()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->j0:Ljava/lang/String;

    return-object v0
.end method

.method public final getAllowAutoRedirection()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->n0:Z

    return v0
.end method

.method public final getArea()I
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    mul-int/2addr v1, v0

    return v1
.end method

.method public final getBannerHolderActivity()Ljava/lang/ref/WeakReference;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->v:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method public final getBeaconUrl()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->O0:Ljava/lang/String;

    return-object v0
.end method

.method public final getCloseAssetArea()Lcom/inmobi/media/gn0;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->h1:Lcom/inmobi/media/gn0;

    return-object v0
.end method

.method public final getConfiguredArea()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/inmobi/media/b70;->u0:J

    return-wide v0
.end method

.method public getContainerContext()Landroid/content/Context;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->u:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object v0
.end method

.method public final getContentURL()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->s0:Ljava/lang/String;

    return-object v0
.end method

.method public final getContextualDataHandler()Lcom/inmobi/media/yb;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->a1:Lcom/inmobi/media/yb;

    return-object v0
.end method

.method public final getCreativeID()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getCreativeId()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    :cond_0
    return-object v0
.end method

.method public getCreativeId()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->c0:Ljava/lang/String;

    return-object v0
.end method

.method public final getCurrentPosition()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->F:Lorg/json/JSONObject;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    return-object v0

    :cond_1
    :goto_0
    const-string v0, ""

    return-object v0
.end method

.method public final getCurrentPositionMonitor()Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->Q:Ljava/lang/Object;

    return-object v0
.end method

.method public final getCurrentRenderingPodAdIndex()I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->o0:Lcom/inmobi/media/c2;

    if-eqz v0, :cond_0

    check-cast v0, Lcom/inmobi/media/r3;

    invoke-virtual {v0, p0}, Lcom/inmobi/media/r3;->l(Lcom/inmobi/media/b70;)I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getDataModel()Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getDefaultPosition()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->E:Lorg/json/JSONObject;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    return-object v0

    :cond_1
    :goto_0
    const-string v0, ""

    return-object v0
.end method

.method public final getDefaultPositionMonitor()Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->P:Ljava/lang/Object;

    return-object v0
.end method

.method public final getEmbeddedBrowserJsCallbacks()Lcom/inmobi/media/re;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->G0:Lcom/inmobi/media/re;

    return-object v0
.end method

.method public final getExposureTracker()Lcom/inmobi/media/a1;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->N0:Lcom/inmobi/media/a1;

    return-object v0
.end method

.method public getFriendlyViews()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Lcom/iab/omid/library/inmobi/adsession/FriendlyObstructionPurpose;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->k0:Ljava/util/Map;

    return-object v0
.end method

.method public final getFullScreenActivity()Landroid/app/Activity;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->u:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    return-object v0
.end method

.method public getFullScreenEventsListener()Lcom/inmobi/media/i0;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->f1:Lcom/inmobi/media/u60;

    return-object v0
.end method

.method public getImpressionId()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->d:Ljava/lang/String;

    return-object v0
.end method

.method public final getImpressionType()B
    .locals 1

    .line 1
    iget-byte v0, p0, Lcom/inmobi/media/b70;->r:B

    return v0
.end method

.method public final getInAppActivityBrowserClientListener()Lcom/inmobi/media/sk;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->e1:Lcom/inmobi/media/sk;

    return-object v0
.end method

.method public final getLandingScheme()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->f:Ljava/lang/String;

    return-object v0
.end method

.method public final getListener()Lcom/inmobi/media/d70;
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->x:Lcom/inmobi/media/d70;

    if-nez v0, :cond_1

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "listener getter "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    sget-object v0, Lcom/inmobi/media/b70;->j1:Lcom/inmobi/media/g60;

    iput-object v0, p0, Lcom/inmobi/media/b70;->x:Lcom/inmobi/media/d70;

    :cond_1
    return-object v0
.end method

.method public final getMCreativeType()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->H0:Ljava/lang/String;

    return-object v0
.end method

.method public final getMImpressionMinPercentageViewed()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/inmobi/media/b70;->z0:I

    return v0
.end method

.method public final getMImpressionMinTimeViewed()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/inmobi/media/b70;->y0:I

    return v0
.end method

.method public final getMViewableAd()Lcom/inmobi/media/ql0;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->p0:Lcom/inmobi/media/ql0;

    return-object v0
.end method

.method public getMarkupType()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->V0:Ljava/lang/String;

    return-object v0
.end method

.method public final getMarkupTypeAdUnit()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->V0:Ljava/lang/String;

    return-object v0
.end method

.method public final getMediaProcessor()Lcom/inmobi/media/jt;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->C:Lcom/inmobi/media/jt;

    return-object v0
.end method

.method public final getMinimumPixelsPainted()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/inmobi/media/b70;->v0:I

    return v0
.end method

.method public final getMraidJsString()Ljava/lang/String;
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "mraidJsString getter "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v1, "mraid_js_store"

    invoke-static {v0, v1}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    .line 4
    iget-object v0, v0, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-string v1, "mraid_js_string"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 5
    iget-object v1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-nez v0, :cond_2

    .line 6
    const-string v0, "var imIsObjValid=function(a){return\"undefined\"!=typeof a&&null!=a?!0:!1},EventListeners=function(a){if(\"undefined\"===typeof a)throw Error(\"EventListeners constructor requires an event name\");this.event=a;this.count=0;var b=[];this.shouldRemember=-1!==[\"exposureChange\"].indexOf(a);this.lastArgs=null;this.add=function(a){b.push(a);++this.count;if(this.shouldRemember&&this.lastArgs)try{a.apply({},this.lastArgs)}catch(e){}};this.remove=function(a){var e=!1,d=this;b=b.filter(function(b){if(b=b===a)--d.count,\ne=!0;return!b});return e};this.removeAll=function(){b=[];this.count=0};this.broadcast=function(a){this.shouldRemember&&(this.lastArgs=a);b.forEach(function(b){try{b.apply({},a)}catch(d){}})};this.toString=function(){var c=[a,\":\"];b.forEach(function(a){c.push(\"|\",String(a),\"|\")});return c.join(\"\")}},InmobiObj=function(){this.listeners=[];this.addEventListener=function(a,b){try{if(imIsObjValid(b)&&imIsObjValid(a)){var c=this.listeners;c[a]||(c[a]=new EventListeners(a));c[a].add(b);\"micIntensityChange\"==\na&&window.imraidview.startListeningMicIntensity();\"deviceMuted\"==a&&window.imraidview.startListeningDeviceMuteEvents();\"deviceVolumeChange\"==a&&window.imraidview.startListeningDeviceVolumeChange();\"volumeChange\"==a&&window.imraidview.startListeningVolumeChange();\"headphones\"==a&&window.imraidview.startListeningHeadphonePluggedEvents();\"backButtonPressed\"==a&&window.imraidview.startListeningForBackButtonPressedEvent();\"downloadStatusChanged\"==a&&window.imraidview.registerDownloaderCallbacks()}}catch(e){this.log(e)}};\nthis.removeEventListener=function(a,b){if(imIsObjValid(a)){var c=this.listeners;imIsObjValid(c[a])&&(imIsObjValid(b)?c[a].remove(b):c[a].removeAll());\"micIntensityChange\"==a&&0==c[a].count&&window.imraidview.stopListeningMicIntensity();\"deviceMuted\"==a&&0==c[a].count&&window.imraidview.stopListeningDeviceMuteEvents();\"deviceVolumeChange\"==a&&0==c[a].count&&window.imraidview.stopListeningDeviceVolumeChange();\"volumeChange\"==a&&0==c[a].count&&window.imraidview.stopListeningVolumeChange();\"headphones\"==\na&&0==c[a].count&&window.imraidview.stopListeningHeadphonePluggedEvents();\"backButtonPressed\"==a&&0==c[a].count&&window.imraidview.stopListeningForBackButtonPressedEvent();\"downloadStatusChanged\"==a&&0==c[a].count&&window.imraidview.unregisterDownloaderCallbacks()}};this.broadcastEvent=function(a){if(imIsObjValid(a)){for(var b=Array(arguments.length),c=0;c<arguments.length;c++)b[c]=arguments[c];c=b.shift();try{var e=this.listeners;e[c]||(e[c]=new EventListeners(c));e[c].broadcast(b)}catch(d){}}};\nthis.sendSaveContentResult=function(a){if(imIsObjValid(a)){for(var b=Array(arguments.length),c=0;c<arguments.length;c++)if(2==c){var e=arguments[c],e=JSON.parse(e);b[c]=e}else b[c]=arguments[c];e=b[1];\"success\"!=e&&(c=b[0].substring(b[0].indexOf(\"_\")+1),imraid.saveContentIDMap[c]&&delete imraid.saveContentIDMap[c]);window.imraid.broadcastEvent(b[0],b[1],b[2])}}},__im__iosNativeMessageHandler=void 0;\nwindow.webkit&&(window.webkit.messageHandlers&&window.webkit.messageHandlers.nativeMessageHandler)&&(__im__iosNativeMessageHandler=window.webkit.messageHandlers.nativeMessageHandler);\nvar __im__iosNativeCall={nativeCallInFlight:!1,nativeCallQueue:[],executeNativeCall:function(a){this.nativeCallInFlight?this.nativeCallQueue.push(a):(this.nativeCallInFlight=!0,imIsObjValid(__im__iosNativeMessageHandler)?__im__iosNativeMessageHandler.postMessage(a):window.location=a)},nativeCallComplete:function(a){0==this.nativeCallQueue.length?this.nativeCallInFlight=!1:(a=this.nativeCallQueue.shift(),imIsObjValid(__im__iosNativeMessageHandler)?__im__iosNativeMessageHandler.postMessage(a):window.location=\na)}},IOSNativeCall=function(){this.urlScheme=\"\";this.executeNativeCall=function(a){if(imIsObjValid(__im__iosNativeMessageHandler)){e={};e.command=a;e.scheme=this.urlScheme;for(var b={},c=1;c<arguments.length;c+=2)d=arguments[c+1],null!=d&&(b[arguments[c]]=\"\"+d);e.params=b}else for(var e=this.urlScheme+\"://\"+a,d,b=!0,c=1;c<arguments.length;c+=2)d=arguments[c+1],null!=d&&(b?(e+=\"?\",b=!1):e+=\"&\",e+=arguments[c]+\"=\"+escape(d));__im__iosNativeCall.executeNativeCall(e);return\"OK\"};this.nativeCallComplete=\nfunction(a){__im__iosNativeCall.nativeCallComplete(a);return\"OK\"};this.updateKV=function(a,b){this[a]=b;var c=this.broadcastMap[a];c&&this.broadcastEvent(c,b)}};\n(function(){var a=window.mraidview={};a.orientationProperties={allowOrientationChange:!0,forceOrientation:\"none\",direction:\"right\"};var b=[],c=!1;a.detectAndBlockFraud=function(b){a.isPossibleFraud()&&a.fireRedirectFraudBeacon(b);return!1};a.popupBlocked=function(b){a.firePopupBlockedBeacon(b)};a.zeroPad=function(a){var b=\"\";10>a&&(b+=\"0\");return b+a};a.supports=function(a){console.log(\"bridge: supports (MRAID)\");if(\"string\"!=typeof a)window.mraid.broadcastEvent(\"error\",\"Supports method expects string parameter\",\n\"supports\");else return\"false\"!=sdkController.supports(\"window.mraidview\",a)};a.useCustomClose=function(a){try{sdkController.useCustomClose(\"window.mraidview\",a)}catch(b){imraidview.showAlert(\"use CustomClose: \"+b)}};a.close=function(){try{sdkController.close(\"window.mraidview\")}catch(a){imraidview.showAlert(\"close: \"+a)}};a.stackCommands=function(a,d){c?b.push(a):(eval(a),d&&(c=!0))};a.setOrientationProperties=function(b){try{b?(\"undefined\"!=typeof b.allowOrientationChange&&(a.orientationProperties.allowOrientationChange=\nb.allowOrientationChange),\"undefined\"!=typeof b.forceOrientation&&(a.orientationProperties.forceOrientation=b.forceOrientation)):b=null,sdkController.setOrientationProperties(\"window.mraidview\",a.stringify(a.orientationProperties))}catch(d){imraidview.showAlert(\"setOrientationProperties: \"+d+\", props = \"+b)}};a.getOrientationProperties=function(){return{forceOrientation:a.orientationProperties.forceOrientation,allowOrientationChange:a.orientationProperties.allowOrientationChange}};a.resizeProps=null;\na.open=function(a){\"undefined\"==typeof a&&(a=null);try{sdkController.open(\"window.mraidview\",a)}catch(b){imraidview.showAlert(\"open: \"+b)}};a.getScreenSize=function(){try{return eval(\"(\"+sdkController.getScreenSize(\"window.mraidview\")+\")\")}catch(a){imraidview.showAlert(\"getScreenSize: \"+a)}};a.getMaxSize=function(){try{return eval(\"(\"+sdkController.getMaxSize(\"window.mraidview\")+\")\")}catch(a){imraidview.showAlert(\"getMaxSize: \"+a)}};a.getCurrentPosition=function(){try{return eval(\"(\"+sdkController.getCurrentPosition(\"window.mraidview\")+\n\")\")}catch(a){imraidview.showAlert(\"getCurrentPosition: \"+a)}};a.getDefaultPosition=function(){try{return eval(\"(\"+sdkController.getDefaultPosition(\"window.mraidview\")+\")\")}catch(a){imraidview.showAlert(\"getDefaultPosition: \"+a)}};a.getState=function(){try{return String(sdkController.getState(\"window.mraidview\"))}catch(a){imraidview.showAlert(\"getState: \"+a)}};a.isViewable=function(){if(imraidview.fallbackViewabilityEnabled())return imraidview.checkFallbackViewable();try{return sdkController.isViewable(\"window.mraidview\")}catch(a){imraidview.showAlert(\"isViewable: \"+\na)}};a.getPlacementType=function(){return sdkController.getPlacementType(\"window.mraidview\")};a.close=function(){try{sdkController.close(\"window.mraidview\")}catch(a){imraidview.showAlert(\"close: \"+a)}};\"function\"!=typeof String.prototype.startsWith&&(String.prototype.startsWith=function(a){return 0==this.indexOf(a)});a.playVideo=function(a){var b=\"\";null!=a&&(b=a);try{sdkController.playVideo(\"window.mraidview\",b)}catch(c){imraidview.showAlert(\"playVideo: \"+c)}};a.stringify=function(b){if(\"undefined\"===\ntypeof JSON){var d=\"\",c;if(\"undefined\"==typeof b.length)return a.stringifyArg(b);for(c=0;c<b.length;c++)0<c&&(d+=\",\"),d+=a.stringifyArg(b[c]);return d+\"]\"}return JSON.stringify(b)};a.stringifyArg=function(a){var b,c,f;c=typeof a;b=\"\";if(\"number\"===c||\"boolean\"===c)b+=args;else if(a instanceof Array)b=b+\"[\"+a+\"]\";else if(a instanceof Object){c=!0;b+=\"{\";for(f in a)null!==a[f]&&(c||(b+=\",\"),b=b+\'\"\'+f+\'\":\',c=typeof a[f],b=\"number\"===c||\"boolean\"===c?b+a[f]:\"function\"===typeof a[f]?b+\'\"\"\':a[f]instanceof\nObject?b+this.stringify(args[i][f]):b+\'\"\'+a[f]+\'\"\',c=!1);b+=\"}\"}else a=a.replace(/\\\\/g,\"\\\\\\\\\"),a=a.replace(/\"/g,\'\\\\\"\'),b=b+\'\"\'+a+\'\"\';imraidview.showAlert(\"json:\"+b);return b};getPID=function(a){var b=\"\";null!=a&&(\"undefined\"!=typeof a.id&&null!=a.id)&&(b=a.id);return b};a.storePicture=function(b){console.log(\"bridge: storePicture\");if(\"string\"!=typeof b)window.mraid.broadcastEvent(\"error\",\"storePicture method expects url as string parameter\",\"storePicture\");else{if(a.supports(\"storePicture\"))return!window.confirm(\"Do you want to download the file?\")?\n(window.mraid.broadcastEvent(\"error\",\"Store picture on \"+b+\" was cancelled by user.\",\"storePicture\"),!1):sdkController.storePicture(\"window.mraidview\",b);window.mraid.broadcastEvent(\"error\",\"Store picture on \"+b+\" was cancelled because it is unsupported in this device/app.\",\"storePicture\")}};a.fireMediaTrackingEvent=function(a,b){};a.fireMediaErrorEvent=function(a,b){};a.fireMediaTimeUpdateEvent=function(a,b,c){};a.fireMediaCloseEvent=function(a,b,c){};a.fireMediaVolumeChangeEvent=function(a,b,c){};\na.broadcastEvent=function(){window.mraid.broadcastEvent.apply(window.mraid,arguments)};a.unload=function(){try{sdkController.unload(\"window.mraidview\")}catch(a){}};a.getCurrentAppOrientation=function(){var b;switch(a.orientation){case 0:case 180:b=\"portrait\";break;case 90:case 270:b=\"landscape\";break;default:b=\"none\"}return{orientation:b,locked:!1}};a.expand=function(a){try{\"undefined\"==typeof a&&(a=null),sdkController.expand(\"window.mraidview\",a)}catch(b){imraidview.showAlert(\"executeNativeExpand: \"+\nb+\", URL = \"+a)}};a.setExpandProperties=function(b){try{b?this.props=b:b=null;if(\"undefined\"!=typeof b.lockOrientation&&null!=b.lockOrientation&&\"undefined\"!=typeof b.orientation&&null!=b.orientation){var c={};c.allowOrientationChange=!b.lockOrientation;c.forceOrientation=b.orientation;a.setOrientationProperties(c)}sdkController.setExpandProperties(\"window.mraidview\",a.stringify(b))}catch(k){imraidview.showAlert(\"executeNativesetExpandProperties: \"+k+\", props = \"+b)}};a.getExpandProperties=function(){try{return eval(\"(\"+\nsdkController.getExpandProperties(\"window.mraidview\")+\")\")}catch(a){imraidview.showAlert(\"getExpandProperties: \"+a)}};a.resizeProps=null;a.setResizeProperties=function(b){var c,k;try{c=parseInt(b.width);k=parseInt(b.height);if(isNaN(c)||isNaN(k)||1>c||1>k)throw\"Invalid\";b.width=c;b.height=k;a.resizeProps=b;sdkController.setResizeProperties(\"window.mraidview\",a.stringify(b))}catch(f){window.mraid.broadcastEvent(\"error\",\"Invalid properties.\",\"setResizeProperties\")}};a.getResizeProperties=function(){try{return eval(\"(\"+\nsdkController.getResizeProperties(\"window.mraidview\")+\")\")}catch(a){imraidview.showAlert(\"getResizeProperties: \"+a)}};a.resize=function(){if(null==a.resizeProps)window.mraid.broadcastEvent(\"error\",\"Valid resize dimensions must be provided before calling resize\",\"resize\");else try{sdkController.resize(\"window.mraidview\")}catch(b){imraidview.showAlert(\"resize called in bridge\")}}})();\n(function(){var a=window.mraid=new InmobiObj,b=window.mraidview,c=!1;b.isAdShownToUser=!1;b.onUserInteraction=function(){imraidview.onUserInteraction();c=!0};b.isPossibleFraud=function(){return a.supports(\"redirectFraudDetection\")&&(!b.isAdShownToUser||!c)};b.fireRedirectFraudBeacon=function(a){if(\"undefined\"!=typeof inmobi&&inmobi.recordEvent){var c={};c.trigger=a;c.isAdShown=b.isAdShownToUser.toString();inmobi.recordEvent(135,c)}};b.getSdkVersionInt=function(){for(var a=imraid.getSdkVersion().split(\".\"),\nb=a.length,c=\"\",f=0;f<b;f++)c+=a[f];return parseInt(c)};b.firePopupBlockedBeacon=function(a){if(\"undefined\"!=typeof inmobi&&inmobi.recordEvent){var b={};b.trigger=a;inmobi.recordEvent(136,b)}};window.onbeforeunload=function(){b.detectAndBlockFraud(\"redirect\")};a.addEventListener(\"viewableChange\",function(a){a&&!b.isAdShownToUser&&(b.isAdShownToUser=!0);\"function\"===typeof b.iosBannerExposureChange&&b.iosBannerExposureChange(a)});a.useCustomClose=b.useCustomClose;a.close=b.close;a.getExpandProperties=\nfunction(){if(1083<=b.getSdkVersionInt())return window.mraid.broadcastEvent(\"error\",\"Method not supported\",\"getExpandProperties\"),null;window.mraid.broadcastEvent(\"error\",\"MRAID getExpandProperties is deprecated\",\"getExpandProperties\");return b.getExpandProperties()};a.setExpandProperties=function(c){1083<=b.getSdkVersionInt()?window.mraid.broadcastEvent(\"error\",\"Method not supported\",\"setExpandProperties\"):(\"undefined\"!=typeof c&&(\"useCustomClose\"in c&&\"undefined\"!=typeof a.getState()&&\"expanded\"!=\na.getState())&&a.useCustomClose(c.useCustomClose),window.mraid.broadcastEvent(\"error\",\"MRAID setExpandProperties is deprecated\",\"setExpandProperties\"),b.setExpandProperties(c))};a.getResizeProperties=function(){if(1083<=b.getSdkVersionInt())return window.mraid.broadcastEvent(\"error\",\"Method not supported\",\"getResizeProperties\"),null;window.mraid.broadcastEvent(\"error\",\"MRAID getResizeProperties is deprecated\",\"getResizeProperties\");return b.getResizeProperties()};a.setResizeProperties=function(a){1083<=\nb.getSdkVersionInt()?window.mraid.broadcastEvent(\"error\",\"Method not supported\",\"setResizeProperties\"):(window.mraid.broadcastEvent(\"error\",\"MRAID setResizeProperties is deprecated\",\"setResizeProperties\"),b.setResizeProperties(a))};a.getOrientationProperties=b.getOrientationProperties;a.setOrientationProperties=b.setOrientationProperties;a.expand=function(a){try{1083<=b.getSdkVersionInt()?\"string\"===typeof a&&\"\"!==a.trim()?b.open(a):window.mraid.broadcastEvent(\"error\",\"Method not supported\",\"expand\"):\n(window.mraid.broadcastEvent(\"error\",\"MRAID expand is deprecated\",\"expand\"),b.expand(a))}catch(c){window.mraid.broadcastEvent(\"error\",\"error\",\"expand\")}};a.getMaxSize=b.getMaxSize;a.getState=b.getState;a.isViewable=b.isViewable;a.createCalendarEvent=function(a){window.mraid.broadcastEvent(\"error\",\"Method not supported\",\"createCalendarEvent\")};a.open=function(c){b.detectAndBlockFraud(\"mraid.open\")||(\"string\"!=typeof c?a.broadcastEvent(\"error\",\"URL is required.\",\"open\"):b.open(c))};a.resize=function(){try{1083<=\nb.getSdkVersionInt()?window.mraid.broadcastEvent(\"error\",\"MRAID resize not supported\",\"resize\"):(window.mraid.broadcastEvent(\"error\",\"MRAID resize is deprecated\",\"resize\"),b.expand())}catch(a){window.mraid.broadcastEvent(\"error\",\"error\",\"expand\")}};a.getVersion=function(){return\"3.0\"};a.getPlacementType=b.getPlacementType;a.playVideo=function(a){b.playVideo(a)};a.getScreenSize=b.getScreenSize;a.getCurrentPosition=b.getCurrentPosition;a.getDefaultPosition=b.getDefaultPosition;a.supports=function(a){return b.supports(a)};\na.storePicture=function(c){\"string\"!=typeof c?a.broadcastEvent(\"error\",\"Request must specify a valid URL\",\"storePicture\"):b.storePicture(c)};a.unload=function(){b.unload()};a.getCurrentAppOrientation=b.getCurrentAppOrientation;a.getLocation=function(){return null};a.getAudioVolume=b.getAudioVolume})();\n(function(){var a=window.imraidview={},b=!1,c={RESUME:\"resume\",PAUSE:\"pause\",MUTE:\"mute\",UNMUTE:\"unmute\",SHOW:\"show\",HIDE:\"hide\",SKIP:\"skip\"};a.setOrientationProperties=function(b){try{b?(\"undefined\"!=typeof b.allowOrientationChange&&(mraidview.orientationProperties.allowOrientationChange=b.allowOrientationChange),\"undefined\"!=typeof b.forceOrientation&&(mraidview.orientationProperties.forceOrientation=b.forceOrientation),\"undefined\"!=typeof b.direction&&(mraidview.orientationProperties.direction=\nb.direction)):b=null,sdkController.setOrientationProperties(\"window.imraidview\",mraidview.stringify(mraidview.orientationProperties))}catch(c){a.showAlert(\"setOrientationProperties: \"+c+\", props = \"+b)}};a.getOrientationProperties=function(){return mraidview.orientationProperties};a.firePostStatusEvent=function(a){window.imraid.broadcastEvent(\"postStatus\",a)};a.fireMediaTrackingEvent=function(a,b){var c={};c.name=a;var d=\"inmobi_media_\"+a;\"undefined\"!=typeof b&&(null!=b&&\"\"!=b)&&(d=d+\"_\"+b);window.imraid.broadcastEvent(d,\nc)};a.fireMediaErrorEvent=function(a,b){var c={name:\"error\"};c.code=b;var d=\"inmobi_media_\"+c.name;\"undefined\"!=typeof a&&(null!=a&&\"\"!=a)&&(d=d+\"_\"+a);window.imraid.broadcastEvent(d,c)};a.fireMediaTimeUpdateEvent=function(a,b,c){var d={name:\"timeupdate\",target:{}};d.target.currentTime=b;d.target.duration=c;b=\"inmobi_media_\"+d.name;\"undefined\"!=typeof a&&(null!=a&&\"\"!=a)&&(b=b+\"_\"+a);window.imraid.broadcastEvent(b,d)};a.saveContent=function(a,b,c){window.imraid.addEventListener(\"saveContent_\"+a,c);\nsdkController.saveContent(\"window.imraidview\",a,b)};a.cancelSaveContent=function(a){sdkController.cancelSaveContent(\"window.imraidview\",a)};a.disableCloseRegion=function(a){sdkController.disableCloseRegion(\"window.imraidview\",a)};a.fireGalleryImageSelectedEvent=function(a,b,c){var d=new Image;d.src=\"data:image/jpeg;base64,\"+a;d.width=b;d.height=c;window.imraid.broadcastEvent(\"galleryImageSelected\",d)};a.fireCameraPictureCatpturedEvent=function(a,b,c){var d=new Image;d.src=\"data:image/jpeg;base64,\"+\na;d.width=b;d.height=c;window.imraid.broadcastEvent(\"cameraPictureCaptured\",d)};a.fireMediaCloseEvent=function(a,b,c){var d={name:\"close\"};d.viaUserInteraction=b;d.target={};d.target.currentTime=c;b=\"inmobi_media_\"+d.name;\"undefined\"!=typeof a&&(null!=a&&\"\"!=a)&&(b=b+\"_\"+a);window.imraid.broadcastEvent(b,d)};a.fireMediaVolumeChangeEvent=function(a,b,c){var d={name:\"volumechange\",target:{}};d.target.volume=b;d.target.muted=c;b=\"inmobi_media_\"+d.name;\"undefined\"!=typeof a&&(null!=a&&\"\"!=a)&&(b=b+\"_\"+\na);window.imraid.broadcastEvent(b,d)};a.fireDeviceMuteChangeEvent=function(a){window.imraid.broadcastEvent(\"deviceMuted\",a)};a.fireDeviceVolumeChangeEvent=function(a){window.imraid.broadcastEvent(\"deviceVolumeChange\",a)};a.fireHeadphonePluggedEvent=function(a){window.imraid.broadcastEvent(\"headphones\",a)};a.showAlert=function(a){sdkController.showAlert(\"window.imraidview\",a)};a.openExternal=function(b,c){try{600<=getSdkVersionInt()?sdkController.openExternal(\"window.imraidview\",b,c):sdkController.openExternal(\"window.imraidview\",\nb)}catch(d){a.showAlert(\"openExternal: \"+d)}};a.log=function(b){try{sdkController.log(\"window.imraidview\",b)}catch(c){a.showAlert(\"log: \"+c)}};a.getPlatform=function(){return\"android\"};a.asyncPing=function(b){try{sdkController.asyncPing(\"window.imraidview\",b)}catch(c){a.showAlert(\"asyncPing: \"+c)}};a.startListeningDeviceMuteEvents=function(){sdkController.registerDeviceMuteEventListener(\"window.imraidview\")};a.stopListeningDeviceMuteEvents=function(){sdkController.unregisterDeviceMuteEventListener(\"window.imraidview\")};\na.startListeningDeviceVolumeChange=function(){sdkController.registerDeviceVolumeChangeEventListener(\"window.imraidview\")};a.stopListeningDeviceVolumeChange=function(){sdkController.unregisterDeviceVolumeChangeEventListener(\"window.imraidview\")};a.startListeningHeadphonePluggedEvents=function(){sdkController.registerHeadphonePluggedEventListener(\"window.imraidview\")};a.stopListeningHeadphonePluggedEvents=function(){sdkController.unregisterHeadphonePluggedEventListener(\"window.imraidview\")};getSdkVersionInt=\nfunction(){for(var b=a.getSdkVersion().split(\".\"),c=b.length,d=\"\",e=0;e<c;e++)d+=b[e];return parseInt(d)};a.getSdkVersionInt=getSdkVersionInt;a.getSdkVersion=function(){return window._im_imaiview.getSdkVersion()};a.supports=function(a){console.log(\"bridge: supports (IMRAID)\");if(\"string\"!=typeof a)window.imraid.broadcastEvent(\"error\",\"Supports method expects string parameter\",\"supports\");else return\"false\"!=sdkController.supports(\"window.imraidview\",a)};a.postToSocial=function(b,c,d,e){window.imraid.broadcastEvent(\"error\",\n\"Method not supported\",\"postToSocial\");a.log(\"Method postToSocial not supported\")};a.incentCompleted=function(a){if(\"object\"!=typeof a||null==a)sdkController.incentCompleted(\"window.imraidview\",null);else try{sdkController.incentCompleted(\"window.imraidview\",JSON.stringify(a))}catch(b){sdkController.incentCompleted(\"window.imraidview\",null)}};a.getOrientation=function(){try{return String(sdkController.getOrientation(\"window.imraidview\"))}catch(b){a.showAlert(\"getOrientation: \"+b)}};a.acceptAction=\nfunction(b){try{sdkController.acceptAction(\"window.imraidview\",mraidview.stringify(b))}catch(c){a.showAlert(\"acceptAction: \"+c+\", params = \"+b)}};a.rejectAction=function(b){try{sdkController.rejectAction(\"window.imraidview\",mraidview.stringify(b))}catch(c){a.showAlert(\"rejectAction: \"+c+\", params = \"+b)}};a.updateToPassbook=function(b){window.imraid.broadcastEvent(\"error\",\"Method not supported\",\"updateToPassbook\");a.log(\"Method not supported\")};a.isDeviceMuted=function(){return\"false\"!=sdkController.isDeviceMuted(\"window.imraidview\")};\na.getDeviceVolume=function(){return 603>=getSdkVersionInt()?-1:sdkController.getDeviceVolume(\"window.imraidview\")};a.isHeadPhonesPlugged=function(){return\"false\"!=sdkController.isHeadphonePlugged(\"window.imraidview\")};a.sendSaveContentResult=function(){window.imraid.sendSaveContentResult.apply(window.imraid,arguments)};a.broadcastEvent=function(){window.imraid.broadcastEvent.apply(window.imraid,arguments)};a.disableBackButton=function(a){void 0==a||\"boolean\"!=typeof a?console.log(\"disableBackButton called with invalid params\"):\nsdkController.disableBackButton(\"window.imraidview\",a)};a.isBackButtonDisabled=function(){return sdkController.isBackButtonDisabled(\"window.imraidview\")};a.startListeningForBackButtonPressedEvent=function(){sdkController.registerBackButtonPressedEventListener(\"window.imraidview\")};a.stopListeningForBackButtonPressedEvent=function(){sdkController.unregisterBackButtonPressedEventListener(\"window.imraidview\")};a.hideStatusBar=function(){};a.setOpaqueBackground=function(){};a.startDownloader=function(a,\nb,c){682<=getSdkVersionInt()&&sdkController.startDownloader(\"window.imraidview\",a,b,c)};a.registerDownloaderCallbacks=function(){682<=getSdkVersionInt()&&sdkController.registerDownloaderCallbacks(\"window.imraidview\")};a.unregisterDownloaderCallbacks=function(){682<=getSdkVersionInt()&&sdkController.unregisterDownloaderCallbacks(\"window.imraidview\")};a.getDownloadProgress=function(){return 682<=getSdkVersionInt()?sdkController.getDownloadProgress(\"window.imraidview\"):-1};a.getDownloadStatus=function(){return 682<=\ngetSdkVersionInt()?sdkController.getDownloadStatus(\"window.imraidview\"):-1};a.fireEvent=function(a){700<=getSdkVersionInt()&&(\"fireSkip\"===a?sdkController.fireSkip(\"window.imraidview\"):\"fireComplete\"===a?sdkController.fireComplete(\"window.imraidview\"):\"showEndCard\"===a&&sdkController.showEndCard(\"window.imraidview\"))};a.saveBlob=function(a){700<=getSdkVersionInt()&&sdkController.saveBlob(\"window.imraidview\",a)};a.getBlob=function(a,b){700<=getSdkVersionInt()&&sdkController.getBlob(a,b)};a.setCloseEndCardTracker=\nfunction(a){700<=getSdkVersionInt()&&sdkController.setCloseEndCardTracker(\"window.imraidview\",a)};a.getRenderableAdIndexes=function(){try{if(917<=getSdkVersionInt())return sdkController.getRenderableAdIndexes(\"window.imraidview\")}catch(a){}return\"[]\"};a.getCurrentRenderingIndex=function(){try{if(917<=getSdkVersionInt())return sdkController.getCurrentRenderingIndex(\"window.imraidview\")}catch(a){}return-1};a.showAd=function(a){try{917<=getSdkVersionInt()&&sdkController.showAd(\"window.imraidview\",a)}catch(b){}};\na.timeSinceShow=function(){try{if(917<=getSdkVersionInt())return sdkController.timeSinceShow(\"window.imraidview\")}catch(a){}return-1};a.getShowTimeStamp=function(){try{if(917<=getSdkVersionInt())return sdkController.getShowTimeStamp(\"window.imraidview\")}catch(a){}return-1};a.closeAll=function(){try{917<=getSdkVersionInt()&&sdkController.closeAll(\"window.imraidview\")}catch(a){}};a.loadAd=function(a){try{917<=getSdkVersionInt()&&sdkController.loadAd(\"window.imraidview\",a)}catch(b){}};a.setAdContext=\nfunction(a){try{917<=getSdkVersionInt()&&sdkController.setAdContext(\"window.imraidview\",a)}catch(b){}};a.getAdContext=function(){try{if(917<=getSdkVersionInt())return sdkController.getAdContext(\"window.imraidview\")}catch(a){}return\"\"};a.openWithoutTracker=function(a){try{\"undefined\"==typeof a&&(a=null),sdkController.openWithoutTracker(\"window.imraidview\",a)}catch(b){}};a.openInlineInstaller=function(b,c,d){try{\"undefined\"==typeof b&&(b=null),\"undefined\"==typeof d&&(d=null),sdkController.openInlineInstaller(\"window.imraidview\",\nb,c,d)}catch(e){a.showAlert(\"openInlineInstaller: \"+e)}};a.impressionRendered=function(){window.imraid.broadcastEvent(\"impressionRendered\")};a.customExpandInNative=function(a,b,c){try{void 0==a||\"string\"!=typeof a?console.log(\"url called with invalid params\"):void 0==b||\"number\"!=typeof b?console.log(\"screenPercentage called with invalid params\"):void 0==c||\"boolean\"!=typeof c?console.log(\"hideCloseButton called with invalid params\"):sdkController.customExpandInNative(\"window.imraidview\",a,b,c)}catch(d){}};\na.customExpand=function(b,c,d,e,f){try{void 0==d||\"number\"!=typeof d?console.log(\"screenPercentage called with invalid params\"):void 0==c||\"number\"!=typeof c?console.log(\"inputType called with invalid params\"):void 0==e||\"boolean\"!=typeof e?console.log(\"topNavBarVisible called with invalid params\"):void 0==f||\"boolean\"!=typeof f?console.log(\"bottomNavBarVisible called with invalid params\"):sdkController.customExpand(\"window.imraidview\",b,c,d,e,f)}catch(k){a.showAlert(\"executeNativeCustomExpand: \"+\nk+\", input = \"+b+\", inputType = \"+c+\", screenPercentage = \"+d+\", bottomNavBarVisible = \"+f+\", topNavBarVisible = \"+e)}};a.closeCustomExpand=function(){try{sdkController.closeCustomExpand(\"window.imraidview\")}catch(a){}};a.onGestureDetected=function(a,b){window.imraid.broadcastEvent(\"onGestureDetected\",a,b)};a.onUserLandingCompleted=function(){window.imraid.broadcastEvent(\"onUserLandingCompleted\")};a.onUserInteraction=function(){window.imraid.broadcastEvent(\"onUserInteraction\")};a.impressionFired=\nfunction(){try{sdkController.impressionFired(\"window.imraidview\")}catch(a){}};a.getMaxDeviceVolume=function(){try{return sdkController.getMaxDeviceVolume(\"window.imraidview\")}catch(a){return 15}};a.zoom=function(a){try{sdkController.zoom(\"window.imraidview\",a)}catch(b){}};a.onAudioStateChanged=function(a){try{sdkController.onAudioStateChanged(\"window.imraidview\",a)}catch(b){}};a.submitAdReport=function(a){try{sdkController.submitAdReport(\"window.imraidview\",void 0!=a.adQualityUrl?a.adQualityUrl:null,\nvoid 0!=a.enableUserAdReportScreenshot?a.enableUserAdReportScreenshot:null,void 0!=a.templateInfo?a.templateInfo:null)}catch(b){}};a.logTelemetryEvent=function(a){try{var b=void 0!=a.eventType?a.eventType:null,c=void 0!=a.payload?a.payload:null;a=null;null!=c&&(a=mraidview.stringify(c));sdkController.logTelemetryEvent(\"window.imraidview\",b,a)}catch(d){}};a.onUserAudioMuteInteraction=function(a){try{sdkController.onUserAudioMuteInteraction(\"window.imraidview\",a)}catch(b){}};a.enableFallbackViewabilityFunctionality=\nfunction(){b=!0;a.checkFallbackViewable()&&window.mraid.broadcastEvent(\"viewableChange\",!0);mraid.addEventListener(\"sizeChange\",function(){window.mraid.broadcastEvent(\"viewableChange\",a.checkFallbackViewable())})};a.checkFallbackViewable=function(){try{var b=mraidview.getCurrentPosition(),c=b.height;return 40<=b.width&&40<=c?!0:!1}catch(d){a.showAlert(\"checkFallbackViewable: \"+d)}};a.fallbackViewabilityEnabled=function(){return b};a.getSafeArea=function(){try{return JSON.parse(sdkController.getSafeArea(\"window.imraidview\"))}catch(a){return null}};\na.loadWebView=function(b,c){try{\"string\"!==typeof b?a.showAlert(\"loadWebView: id parameter should be a string\"):\"string\"!==typeof c?a.showAlert(\"loadWebView: html parameter should be a string\"):sdkController.loadWebView(\"window.imraidview\",b,c)}catch(d){a.showAlert(\"loadWebView: \"+d)}};a.showWebView=function(b){try{\"string\"!==typeof b?a.showAlert(\"showWebView: id parameter should be a string\"):sdkController.showWebView(\"window.imraidview\",b)}catch(c){a.showAlert(\"showWebView: \"+c)}};a.sendMessage=\nfunction(b,c){try{\"string\"!==typeof b?a.showAlert(\"sendMessage: id parameter should be a string\"):\"string\"!==typeof c?a.showAlert(\"sendMessage: message parameter should be a string\"):sdkController.sendMessage(\"window.imraidview\",b,c)}catch(d){a.showAlert(\"sendMessage: \"+d)}};a.destroyWebView=function(b){try{\"string\"!==typeof b?a.showAlert(\"destroyWebView: id parameter should be a string\"):sdkController.destroyWebView(\"window.imraidview\",b)}catch(c){a.showAlert(\"destroyWebView: \"+c)}};a.pingV2=function(b){if(\"object\"===\ntypeof b&&null!==b)try{sdkController.pingV2(\"window.imraidview\",JSON.stringify(b))}catch(c){a.showAlert(\"pingV2: \"+c)}else a.showAlert(\"pingV2: pingJson is not a valid JSON object\")};a.enableNativeGestures=function(b){try{\"boolean\"!==typeof b?a.log(\"enableNativeGestures: \'enabled\' must be a boolean.\"):sdkController.enableNativeGestures(\"window.imraidview\",b)}catch(c){a.showAlert(\"enableNativeGestures: \"+c)}};a.enableTouchBeginCallback=function(b){try{\"boolean\"!==typeof b?a.log(\"enableTouchEndCallback: \'enabled\' must be a boolean.\"):\nsdkController.enableTouchBeginCallback(\"window.imraidview\",b)}catch(c){a.showAlert(\"enableTouchBeginCallback: \"+c)}};a.enableTouchEndCallback=function(b){try{\"boolean\"!==typeof b?a.log(\"enableTouchEndCallback: \'enabled\' must be a boolean.\"):sdkController.enableTouchEndCallback(\"window.imraidview\",b)}catch(c){a.showAlert(\"enableTouchEndCallback: \"+c)}};var e=function(){try{var a=window.mraidview.getSdkVersionInt();return 1110===a||1111===a}catch(b){return!1}},d=0,k=function(a,b){var c=Number(a);return!isNaN(c)&&\nisFinite(c)?Math.round(c*b):a};a.createVideoPlayer=function(b){try{if(!(0<d))try{d=\"number\"===typeof window.devicePixelRatio&&0<window.devicePixelRatio?window.devicePixelRatio:1}catch(c){d=1}if(e())try{var f=b.config;\"undefined\"!==typeof f.playbackUpdateInterval&&null!==f.playbackUpdateInterval&&(f.playbackInterval=f.playbackUpdateInterval);var g=f.videoViewPosition;null!==g&&(\"undefined\"!==typeof g&&\"undefined\"!==typeof g.x&&null!==g.x)&&(g.x=k(g.x,d));null!==g&&(\"undefined\"!==typeof g&&\"undefined\"!==\ntypeof g.y&&null!==g.y)&&(g.y=k(g.y,d))}catch(l){a.showAlert(\"applyCreateVideoPlayerContractPatch: \"+l)}h();n();sdkController.createVideoPlayer(\"window.imraidview\",JSON.stringify(b))}catch(r){a.showAlert(\"createVideoPlayer: \"+r)}};a.updateVideoPosition=function(b){try{sdkController.updateVideoPosition(\"window.imraidview\",JSON.stringify(b))}catch(c){a.showAlert(\"updateVideoPosition: \"+c)}};a.executeVideoPlayerActions=function(b,d){try{if(!Object.values(c).includes(b))throw Error(\"Invalid videoCommand\");\nsdkController.executeVideoPlayerActions(\"window.imraidview\",b,JSON.stringify(d))}catch(e){a.showAlert(\"executeVideoPlayerActions: \"+e)}};a.getPlaybackState=function(){try{return sdkController.getPlaybackState(\"window.imraidview\")}catch(b){return a.showAlert(\"getPlaybackState: \"+b),null}};a.destroyVideoPlayer=function(){try{l(),sdkController.destroyVideoPlayer(\"window.imraidview\")}catch(b){a.showAlert(\"destroyVideoPlayer: \"+b)}};var f=null,g=!1,h=function(){if(!g&&e())try{f=window.imraid.broadcastEvent,\nwindow.imraid.broadcastEvent=function(b){try{if(1<arguments.length&&\"VideoPlayerPosition\"===arguments[0]&&window.mraidview){var c=arguments[1];c&&(\"undefined\"!==typeof c.x&&null!==c.x)&&(c.x=k(c.x,1/d));c&&(\"undefined\"!==typeof c.y&&null!==c.y)&&(c.y=k(c.y,1/d))}if(\"function\"===typeof f)return f.apply(this,arguments)}catch(e){a.showAlert(\"originalBroadcastEvent failed: \"+e)}},g=!0}catch(b){l(),a.showAlert(\"Registering listener failed: \"+b)}},l=function(){try{g&&(window.imraid.broadcastEvent=f,f=null,\ng=!1)}catch(b){a.showAlert(\"Unregistering listener failed: \"+b)}},n=function(){try{if(window.imraid&&!(\"function\"!==typeof window.imraid.addEventListener||\"function\"!==typeof window.imraid.broadcastEvent)&&!window.imraid.__videoErrorRelaysRegistered)window.imraid.addEventListener(\"VideoPlaybackError\",function(b){try{window.imraid.broadcastEvent(\"error\",{command:\"VideoPlayerError\",errorCode:b&&b.errorCode},\"VideoPlaybackError\")}catch(c){a.showAlert(\"VideoPlaybackError relay failed: \"+c)}}),window.imraid.addEventListener(\"VideoCommandError\",\nfunction(b){try{window.imraid.broadcastEvent(\"error\",{command:b&&b.jsCommand,errorMsg:b&&b.errorMessage},\"VideoCommandError\")}catch(c){a.showAlert(\"VideoCommandError relay failed: \"+c)}}),window.imraid.__videoErrorRelaysRegistered=!0}catch(b){a.showAlert(\"registerVideoErrorRelays failed: \"+b)}}})();\n(function(){var a=window.imraid=new InmobiObj,b=window.imraidview;a.getOrientation=b.getOrientation;a.setOrientationProperties=b.setOrientationProperties;a.getOrientationProperties=b.getOrientationProperties;a.saveContentIDMap={};a.saveContent=function(c,e,f){var g=arguments.length,h,l=null;if(3>g){if(\"function\"===typeof arguments[g-1])h=arguments[g-1];else return;l={reason:1}}else a.saveContentIDMap[c]&&(h=arguments[2],l={reason:11,url:arguments[1]});\"function\"!==!h&&(l?(window.imraid.addEventListener(\"saveContent_failed_\"+\nc,h),window.imraid.sendSaveContentResult(\"saveContent_failed_\"+c,\"failed\",JSON.stringify(l))):(a.removeEventListener(\"saveContent_\"+c),a.saveContentIDMap[c]=!0,b.saveContent(c,e,f)))};a.cancelSaveContent=function(a){b.cancelSaveContent(a)};a.asyncPing=function(c){\"string\"!=typeof c?a.broadcastEvent(\"error\",\"URL is required.\",\"asyncPing\"):b.asyncPing(c)};a.disableCloseRegion=b.disableCloseRegion;a.getSdkVersion=b.getSdkVersion;a.log=function(c){\"undefined\"==typeof c?a.broadcastEvent(\"error\",\"message is required.\",\n\"log\"):\"string\"==typeof c?b.log(c):b.log(JSON.stringify(c))};a.getInMobiAIVersion=function(){return\"2.0\"};a.getVendorName=function(){return\"inmobi\"};a.openExternal=function(a,c){console.log(\"openExternal is deprecated, will be removed in future version\");mraidview.detectAndBlockFraud(\"imraid.openExternal\")||b.openExternal(a,c)};a.updateToPassbook=function(c){mraidview.detectAndBlockFraud(\"imraid.updateToPassbook\")||(\"string\"!=typeof c?a.broadcastEvent(\"error\",\"Request must specify a valid URL\",\"updateToPassbook\"):\nb.updateToPassbook(c))};a.postToSocial=function(a,c,e,g){mraidview.detectAndBlockFraud(\"imraid.postToSocial\")||b.postToSocial(a,c,e,g)};a.getPlatform=b.getPlatform;a.incentCompleted=b.incentCompleted;a.loadSKStore=b.loadSKStore;a.showSKStore=function(a){mraidview.detectAndBlockFraud(\"imraid.showSKStore\")||b.showSKStore(a)};a.pingV2=b.pingV2;a.enableHitTest=b.enableHitTest;a.enableNativeGestures=b.enableNativeGestures;a.enableTouchBeginCallback=b.enableTouchBeginCallback;a.enableTouchEndCallback=b.enableTouchEndCallback;\na.skoverlay=b.skoverlay;a.skoverlayWithSkan=b.skoverlayWithSkan;a.zoom=b.zoom;a.dismissSKOverlay=b.dismissSKOverlay;a.supports=function(a){return b.supports(a)};a.isDeviceMuted=function(){return!imIsObjValid(a.listeners.deviceMuted)?-1:b.isDeviceMuted()};a.isHeadPhonesPlugged=function(){return!imIsObjValid(a.listeners.headphones)?!1:b.isHeadPhonesPlugged()};a.getDeviceVolume=function(){return b.getDeviceVolume()};a.setDeviceVolume=function(a){b.setDeviceVolume(a)};a.hideStatusBar=function(){b.hideStatusBar()};\na.setOpaqueBackground=function(){b.setOpaqueBackground()};a.getRenderableAdIndexes=b.getRenderableAdIndexes;a.getCurrentRenderingIndex=b.getCurrentRenderingIndex;a.showAd=b.showAd;a.timeSinceShow=b.timeSinceShow;a.closeAll=b.closeAll;a.loadAd=b.loadAd;a.setAdContext=b.setAdContext;a.getAdContext=b.getAdContext;a.getShowTimeStamp=b.getShowTimeStamp;a.disableBackButton=b.disableBackButton;a.isBackButtonDisabled=b.isBackButtonDisabled;a.startDownloader=b.startDownloader;a.getDownloadProgress=b.getDownloadProgress;\na.getDownloadStatus=b.getDownloadStatus;a.fireEvent=b.fireEvent;a.saveBlob=b.saveBlob;a.getBlob=b.getBlob;a.setCloseEndCardTracker=b.setCloseEndCardTracker;a.openWithoutTracker=b.openWithoutTracker;a.openInlineInstaller=b.openInlineInstaller;a.impressionRendered=b.impressionRendered;a.onGestureDetected=b.onGestureDetected;a.onUserLandingCompleted=b.onUserLandingCompleted;a.customExpand=b.customExpand;a.closeCustomExpand=b.closeCustomExpand;a.customExpandInNative=b.customExpandInNative;a.impressionFired=\nb.impressionFired;a.getImraidVersion=b.getImraidVersion;a.getMaxDeviceVolume=b.getMaxDeviceVolume;a.onAudioStateChanged=b.onAudioStateChanged;a.onUserAudioMuteInteraction=b.onUserAudioMuteInteraction;a.submitAdReport=b.submitAdReport;a.enableFallbackViewabilityFunctionality=b.enableFallbackViewabilityFunctionality;a.logTelemetryEvent=b.logTelemetryEvent;a.getSafeArea=b.getSafeArea;a.onReceviedSKANCallback=b.onReceviedSKANCallback;a.getOpenMode=b.getOpenMode;a.loadWebView=b.loadWebView;a.showWebView=\nb.showWebView;a.sendMessage=b.sendMessage;a.destroyWebView=b.destroyWebView;a.createVideoPlayer=function(a){b.createVideoPlayer(a)};a.updateVideoPosition=function(a){b.updateVideoPosition(a)};a.executeVideoPlayerActions=function(a,c){b.executeVideoPlayerActions(a,c)};a.getPlaybackState=function(){return b.getPlaybackState()};a.destroyVideoPlayer=function(){b.destroyVideoPlayer()};try{a.addEventListener(\"onUserLandingCompleted\",function(){1080>b.getSdkVersionInt()&&a.broadcastEvent(\"onUserLandingInitialized\")})}catch(c){}try{a.addEventListener(\"orientationChange\",\nfunction(a){\"function\"===typeof b.fireSafeAreaChangeEventOnOrientationChange&&b.fireSafeAreaChangeEventOnOrientationChange(a)})}catch(e){b&&\"function\"===typeof b.log&&b.log(\"orientationChange listener registration failed: \"+e)}})();\n(function(){var a=window._im_imaiview={ios:{}};window.imaiview=a;a.broadcastEvent=function(){for(var a=Array(arguments.length),c=0;c<arguments.length;c++)a[c]=arguments[c];c=a.shift();try{window.mraid.broadcastEvent(c,a)}catch(e){}};a.getPlatform=function(){return\"android\"};a.getPlatformVersion=function(){return sdkController.getPlatformVersion(\"window.imaiview\")};a.log=function(a){sdkController.log(\"window.imaiview\",a)};a.openEmbedded=function(a){sdkController.openEmbedded(\"window.imaiview\",a)};\na.openExternal=function(a,c){600<=getSdkVersionInt()?sdkController.openExternal(\"window.imaiview\",a,c):sdkController.openExternal(\"window.imaiview\",a)};a.ping=function(a,c){sdkController.ping(\"window.imaiview\",a,c)};a.pingInWebView=function(a,c){sdkController.pingInWebView(\"window.imaiview\",a,c)};a.getSdkVersion=function(){try{var a=sdkController.getSdkVersion(\"window.imaiview\");if(\"string\"==typeof a&&null!=a)return a}catch(c){return\"3.7.0\"}};a.onUserInteraction=function(a){if(\"object\"!=typeof a||\nnull==a)sdkController.onUserInteraction(\"window.imaiview\",null);else try{sdkController.onUserInteraction(\"window.imaiview\",JSON.stringify(a))}catch(c){sdkController.onUserInteraction(\"window.imaiview\",null)}};a.fireAdReady=function(){sdkController.fireAdReady(\"window.imaiview\")};a.fireAdFailed=function(a){try{\"number\"===typeof a&&Number.isFinite(a)&&1120<=getSdkVersionInt()?sdkController.fireAdFailed(\"window.imaiview\",a):sdkController.fireAdFailed(\"window.imaiview\")}catch(c){sdkController.fireAdFailed(\"window.imaiview\")}};\na.broadcastEvent=function(){window.imai.broadcastEvent.apply(window.imai,arguments)}})();\n(function(){var a=window._im_imaiview;window._im_imai=new InmobiObj;window._im_imai.ios=new InmobiObj;var b=window._im_imai;window.imai=window._im_imai;b.matchString=function(a,b){if(\"string\"!=typeof a||null==a||null==b)return-1;var d=-1;try{d=a.indexOf(b)}catch(k){}return d};b.isHttpUrl=function(a){return\"string\"!=typeof a||null==a?!1:0==b.matchString(a,\"http://\")?!0:0==b.matchString(a,\"https://\")?!0:!1};b.appendTapParams=function(a,e,d){if(!imIsObjValid(e)||!imIsObjValid(d))return a;b.isHttpUrl(a)&&\n(a=-1==b.matchString(a,\"?\")?a+(\"?u-tap-o=\"+e+\",\"+d):a+(\"&u-tap-o=\"+e+\",\"+d));return a};b.performAdClick=function(a,e){e=e||event;if(imIsObjValid(a)){var d=a.clickConfig,k=a.landingConfig;if(!imIsObjValid(d)&&!imIsObjValid(k))b.log(\"click/landing config are invalid, Nothing to process .\"),this.broadcastEvent(\"error\",\"click/landing config are invalid, Nothing to process .\");else{var f=null,g=null,h=null,l=null,n=null,m=null,q=null,p=null;if(imIsObjValid(e))try{l=e.changedTouches[0].pageX,n=e.changedTouches[0].pageY}catch(s){n=\nl=0}imIsObjValid(k)?imIsObjValid(d)?(m=k.url,q=k.fallbackUrl,p=k.urlType,f=d.url,g=d.pingWV,h=d.fr):(m=k.url,p=k.urlType):(m=d.url,p=d.urlType);d=b.getPlatform();try{if(\"boolean\"!=typeof h&&\"number\"!=typeof h||null==h)h=!0;if(0>h||1<h)h=!0;if(\"boolean\"!=typeof g&&\"number\"!=typeof g||null==g)g=!0;if(0>g||1<g)g=!0;if(\"number\"!=typeof p||null==p)p=0;f=b.appendTapParams(f,l,n);imIsObjValid(f)?!0==g?b.pingInWebView(f,h):b.ping(f,h):b.log(\"clickurl provided is null.\");if(imIsObjValid(m))switch(imIsObjValid(f)||\n(m=b.appendTapParams(m,l,n)),p){case 1:b.openEmbedded(m);break;case 2:\"ios\"==d?b.ios.openItunesProductView(m):this.broadcastEvent(\"error\",\"Cannot process openItunesProductView for os\"+d);break;default:b.openExternal(m,q)}else b.log(\"Landing url provided is null.\")}catch(t){}}}else b.log(\" invalid config, nothing to process .\"),this.broadcastEvent(\"error\",\"invalid config, nothing to process .\")};b.performActionClick=function(a,e){e=e||event;if(imIsObjValid(a)){var d=a.clickConfig,k=a.landingConfig;\nif(!imIsObjValid(d)&&!imIsObjValid(k))b.log(\"click/landing config are invalid, Nothing to process .\"),this.broadcastEvent(\"error\",\"click/landing config are invalid, Nothing to process .\");else{var f=null,g=null,h=null,l=null,n=null;if(imIsObjValid(e))try{l=e.changedTouches[0].pageX,n=e.changedTouches[0].pageY}catch(m){n=l=0}imIsObjValid(d)&&(f=d.url,g=d.pingWV,h=d.fr);try{if(\"boolean\"!=typeof h&&\"number\"!=typeof h||null==h)h=!0;if(0>h||1<h)h=!0;if(\"boolean\"!=typeof g&&\"number\"!=typeof g||null==g)g=\n!0;if(0>g||1<g)g=!0;f=b.appendTapParams(f,l,n);imIsObjValid(f)?!0==g?b.pingInWebView(f,h):b.ping(f,h):b.log(\"clickurl provided is null.\");b.onUserInteraction(k)}catch(q){}}}else b.log(\" invalid config, nothing to process .\"),this.broadcastEvent(\"error\",\"invalid config, nothing to process .\")};b.getVersion=function(){return\"1.0\"};b.getPlatform=a.getPlatform;b.getPlatformVersion=a.getPlatformVersion;b.log=a.log;b.openEmbedded=function(b){console.log(\"openEmbedded is deprecated, will be removed in future version\");\nmraidview.detectAndBlockFraud(\"imai.openEmbedded\")||a.openEmbedded(b)};b.openExternal=function(b,e){console.log(\"openExternal is deprecated, will be removed in future version\");mraidview.detectAndBlockFraud(\"imai.openExternal\")||a.openExternal(b,e)};b.ping=a.ping;b.pingInWebView=a.pingInWebView;b.onUserInteraction=a.onUserInteraction;b.getSdkVersion=a.getSdkVersion;b.loadSKStore=a.loadSKStore;b.showSKStore=function(b){mraidview.detectAndBlockFraud(\"imai.showSKStore\")||a.showSKStore(b)};b.ios.openItunesProductView=\nfunction(b){mraidview.detectAndBlockFraud(\"imai.ios.openItunesProductView\")||a.ios.openItunesProductView(b)};b.fireAdReady=a.fireAdReady;b.fireAdFailed=a.fireAdFailed})();"

    if-eqz v1, :cond_1

    .line 7
    sget-object v2, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v1, Lcom/inmobi/media/bm;

    const-string v3, "Returning default Mraid Js string."

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-object v0

    :cond_2
    if-eqz v1, :cond_3

    .line 9
    sget-object v2, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v1, Lcom/inmobi/media/bm;

    const-string v3, "Returning fetched Mraid Js string."

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-object v0
.end method

.method public final getOrientationProperties()Lcom/inmobi/media/yz;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->I0:Lcom/inmobi/media/yz;

    return-object v0
.end method

.method public final getPlacementId()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/inmobi/media/b70;->b0:J

    return-wide v0
.end method

.method public getPlacementType()B
    .locals 1

    .line 1
    iget-byte v0, p0, Lcom/inmobi/media/b70;->b:B

    return v0
.end method

.method public final getPlaybackState()Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->b1:Lcom/inmobi/media/yj;

    const/4 v6, 0x0

    if-eqz v0, :cond_2

    .line 2
    sget-object v7, Lcom/inmobi/media/vj;->a:Lcom/inmobi/media/vj;

    const/4 v1, 0x7

    .line 8
    new-array v1, v1, [Lcom/inmobi/media/vj;

    const/4 v2, 0x0

    aput-object v7, v1, v2

    sget-object v2, Lcom/inmobi/media/vj;->b:Lcom/inmobi/media/vj;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    sget-object v2, Lcom/inmobi/media/vj;->c:Lcom/inmobi/media/vj;

    const/4 v3, 0x2

    aput-object v2, v1, v3

    sget-object v2, Lcom/inmobi/media/vj;->d:Lcom/inmobi/media/vj;

    const/4 v3, 0x3

    aput-object v2, v1, v3

    sget-object v2, Lcom/inmobi/media/vj;->e:Lcom/inmobi/media/vj;

    const/4 v3, 0x4

    aput-object v2, v1, v3

    sget-object v2, Lcom/inmobi/media/vj;->f:Lcom/inmobi/media/vj;

    const/4 v3, 0x5

    aput-object v2, v1, v3

    sget-object v2, Lcom/inmobi/media/vj;->g:Lcom/inmobi/media/vj;

    const/4 v3, 0x6

    aput-object v2, v1, v3

    .line 9
    sget-object v2, Lcom/inmobi/media/ej;->a:[Lcom/inmobi/media/ej;

    const/4 v4, 0x0

    const/16 v5, 0x8

    .line 10
    const-string v2, "getVideoPlayerState"

    const-string v3, "getPlaybackState"

    invoke-static/range {v0 .. v5}, Lcom/inmobi/media/yj;->a(Lcom/inmobi/media/yj;[Lcom/inmobi/media/vj;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/vj;I)Z

    move-result v1

    if-nez v1, :cond_0

    .line 22
    new-instance v0, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;

    invoke-direct {v0}, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;-><init>()V

    return-object v0

    .line 24
    :cond_0
    iget-object v1, v0, Lcom/inmobi/media/yj;->p:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v7, :cond_1

    .line 28
    iget-short v1, v0, Lcom/inmobi/media/yj;->q:S

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    .line 29
    const-string v2, "getVideoPlayerState"

    const-string v3, "Playback state requested before load"

    invoke-virtual {v0, v2, v3, v1, v6}, Lcom/inmobi/media/yj;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Short;Ljava/lang/String;)V

    .line 30
    :cond_1
    iget-object v0, v0, Lcom/inmobi/media/yj;->j:Lcom/inmobi/media/qi;

    invoke-virtual {v0}, Lcom/inmobi/media/qi;->b()Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlaybackState;

    move-result-object v0

    return-object v0

    :cond_2
    return-object v6
.end method

.method public getReferenceContainer()Lcom/inmobi/media/j0;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->m0:Lcom/inmobi/media/j0;

    return-object v0
.end method

.method public final getRenderViewTelemetry()Lcom/inmobi/media/l70;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->f0:Lcom/inmobi/media/l70;

    return-object v0
.end method

.method public final getRenderableAdIndexes()Lorg/json/JSONArray;
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->o0:Lcom/inmobi/media/c2;

    if-eqz v0, :cond_1

    check-cast v0, Lcom/inmobi/media/r3;

    .line 2
    const-string v1, "getRenderableAdIndexes"

    invoke-virtual {v0, v1}, Lcom/inmobi/media/r3;->b(Ljava/lang/String;)V

    .line 3
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 4
    iget-object v0, v0, Lcom/inmobi/media/r3;->s:Ljava/util/TreeSet;

    invoke-virtual {v0}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    .line 5
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    goto :goto_0

    :cond_0
    return-object v1

    .line 6
    :cond_1
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    return-object v0
.end method

.method public final getRenderingConfig()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getRendering()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v0

    return-object v0
.end method

.method public final getRoute()Lcom/inmobi/media/c80;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->j:Lcom/inmobi/media/c80;

    return-object v0
.end method

.method public final getSafeArea()Lorg/json/JSONObject;
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->Q0:Lcom/inmobi/media/in0;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 2
    invoke-static {}, Lcom/inmobi/media/ie;->f()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 3
    :cond_0
    sget-object v2, Lcom/inmobi/media/ie;->g:Ljava/lang/Integer;

    if-eqz v2, :cond_1

    .line 2
    :goto_0
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 4
    iget-object v0, v0, Lcom/inmobi/media/in0;->d:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/hn0;

    goto :goto_1

    :cond_1
    move-object v0, v1

    :goto_1
    if-eqz v0, :cond_2

    .line 5
    invoke-virtual {v0}, Lcom/inmobi/media/hn0;->a()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    :cond_2
    return-object v1
.end method

.method public final getShouldFireLandingPageBeacons()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->P0:Z

    return v0
.end method

.method public final getShowTimeStamp()J
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->o0:Lcom/inmobi/media/c2;

    if-eqz v0, :cond_0

    check-cast v0, Lcom/inmobi/media/r3;

    invoke-virtual {v0}, Lcom/inmobi/media/r3;->w()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final getSiblingWebviewManager()Lcom/inmobi/media/e90;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->t:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/e90;

    return-object v0
.end method

.method public getTelemetryManagerMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/inmobi/media/x3;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->S0:Ljava/util/Map;

    return-object v0
.end method

.method public getTelemetryOnAdImpression()Lcom/inmobi/media/qe0;
    .locals 6

    .line 1
    new-instance v0, Lcom/inmobi/media/qe0;

    .line 2
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getTelemetryManagerMap()Ljava/util/Map;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v2, "AdImpressionSuccessful"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inmobi/media/x3;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 3
    :goto_0
    iget-object v2, p0, Lcom/inmobi/media/b70;->H0:Ljava/lang/String;

    .line 4
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getCreativeId()Ljava/lang/String;

    move-result-object v3

    .line 5
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getImpressionId()Ljava/lang/String;

    move-result-object v4

    .line 6
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getMarkupType()Ljava/lang/String;

    move-result-object v5

    .line 7
    invoke-direct/range {v0 .. v5}, Lcom/inmobi/media/qe0;-><init>(Lcom/inmobi/media/x3;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public final getUnloaded()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->R0:Z

    return v0
.end method

.method public final getVISIBILITY_CHANGE_LISTENER()Lcom/inmobi/media/wl0;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->Y0:Lcom/inmobi/media/j60;

    return-object v0
.end method

.method public getVideoContainerView()Landroid/view/View;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getViewState()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->B:Ljava/lang/String;

    return-object v0
.end method

.method public getViewTouchTimestamp()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/inmobi/media/b70;->g:J

    return-wide v0
.end method

.method public getViewableAd()Lcom/inmobi/media/ql0;
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "viewableAd getter "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->p0:Lcom/inmobi/media/ql0;

    if-nez v0, :cond_3

    .line 3
    new-instance v1, Lcom/inmobi/media/sh;

    .line 4
    iget-byte v2, p0, Lcom/inmobi/media/b70;->r:B

    .line 5
    iget-object v3, p0, Lcom/inmobi/media/b70;->H0:Ljava/lang/String;

    .line 6
    iget v4, p0, Lcom/inmobi/media/b70;->y0:I

    .line 7
    iget v5, p0, Lcom/inmobi/media/b70;->z0:I

    .line 8
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getVisibilityTrackingMinPercentage()I

    move-result v6

    .line 9
    iget-object v7, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    .line 10
    invoke-direct/range {v1 .. v7}, Lcom/inmobi/media/sh;-><init>(BLjava/lang/String;IIILcom/inmobi/media/am;)V

    .line 19
    new-instance v0, Lcom/inmobi/media/pm;

    new-instance v2, Lcom/inmobi/media/rl0;

    invoke-direct {v2, p0}, Lcom/inmobi/media/rl0;-><init>(Lcom/inmobi/media/b70;)V

    iget-object v3, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    invoke-direct {v0, p0, v2, v1, v3}, Lcom/inmobi/media/pm;-><init>(Lcom/inmobi/media/b70;Lcom/inmobi/media/rl0;Lcom/inmobi/media/sh;Lcom/inmobi/media/am;)V

    iput-object v0, p0, Lcom/inmobi/media/b70;->p0:Lcom/inmobi/media/ql0;

    .line 21
    iget-object v0, p0, Lcom/inmobi/media/b70;->c:Ljava/util/Set;

    if-eqz v0, :cond_3

    .line 22
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/hf0;

    .line 23
    :try_start_0
    iget-byte v2, v0, Lcom/inmobi/media/hf0;->a:B

    const/4 v3, 0x3

    if-ne v2, v3, :cond_2

    .line 24
    invoke-direct {p0, v0}, Lcom/inmobi/media/b70;->setOmidViewableAd(Lcom/inmobi/media/hf0;)V

    :cond_2
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 28
    iget-object v2, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v2, :cond_1

    .line 29
    sget-object v3, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 30
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Exception occurred while creating the HTML viewable ad : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 31
    check-cast v2, Lcom/inmobi/media/bm;

    invoke-virtual {v2, v3, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_0

    .line 39
    :cond_3
    iget-object v0, p0, Lcom/inmobi/media/b70;->p0:Lcom/inmobi/media/ql0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object v0
.end method

.method public final getViewableFrameArray()[I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->t0:[I

    return-object v0
.end method

.method public final getVisibilityTrackingMinPercentage()I
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "audio"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getViewability()Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;->getAudioImpressionMinPercentageViewed()I

    move-result v0

    return v0

    .line 4
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getViewability()Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;->getWebImpressionMinPercentageViewed()I

    move-result v0

    return v0
.end method

.method public final getWebViewFactory()Lcom/inmobi/media/vm0;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->k:Lcom/inmobi/media/vm0;

    return-object v0
.end method

.method public final getWindowInsetListener()Lcom/inmobi/media/fn0;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->U0:Lcom/inmobi/media/a70;

    return-object v0
.end method

.method public final getWvStateMachine()Lcom/inmobi/media/s90;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->s:Lcom/inmobi/media/s90;

    return-object v0
.end method

.method public final h()V
    .locals 4

    .line 52
    iget-object v0, p0, Lcom/inmobi/media/b70;->z:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    .line 56
    iget-object v1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-nez v0, :cond_1

    if-eqz v1, :cond_0

    .line 57
    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v1, Lcom/inmobi/media/bm;

    const-string v2, "broadcastReadyEventToJsBridge skipped; already sent"

    invoke-virtual {v1, v0, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    if-eqz v1, :cond_2

    .line 60
    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "broadcastReadyEventToJsBridge "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v1, Lcom/inmobi/media/bm;

    invoke-virtual {v1, v0, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    :cond_2
    const-string v0, "window.imaiview.broadcastEvent(\'ready\');"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    .line 62
    const-string v0, "window.mraidview.broadcastEvent(\'ready\');"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void
.end method

.method public final h(Ljava/lang/String;)V
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "injectJavaScript "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3
    sget-object v0, Lcom/inmobi/media/pf;->a:Lkotlin/Lazy;

    .line 4
    sget-object v0, Lcom/inmobi/media/pf;->e:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/hs;

    .line 5
    new-instance v1, Lcom/inmobi/media/b70$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1}, Lcom/inmobi/media/b70$$ExternalSyntheticLambda6;-><init>(Lcom/inmobi/media/b70;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 51
    iget-object p1, v0, Lcom/inmobi/media/hs;->a:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->postAtFrontOfQueue(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final i()V
    .locals 3

    .line 6
    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "cancelHtmlUrlPrefetch "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 7
    iget-object v0, p0, Lcom/inmobi/media/b70;->A:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 8
    :cond_0
    iput-object v1, p0, Lcom/inmobi/media/b70;->A:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final i(Ljava/lang/String;)V
    .locals 7

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->f0:Lcom/inmobi/media/l70;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/inmobi/media/l70;->b()V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "loadDataInWebView "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 v0, 0x0

    .line 3
    iput-boolean v0, p0, Lcom/inmobi/media/b70;->R:Z

    .line 4
    iget-object v0, p0, Lcom/inmobi/media/b70;->O:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2

    .line 5
    const-string v5, "UTF-8"

    const/4 v6, 0x0

    const-string v2, ""

    const-string v4, "text/html"

    move-object v1, p0

    move-object v3, p1

    invoke-static/range {v1 .. v6}, Lcom/safedk/android/internal/partials/InMobiNetworkBridge;->webviewLoadDataWithBaseURL(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public final j()V
    .locals 4

    .line 3
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "closeAll "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getFullScreenActivity()Landroid/app/Activity;

    move-result-object v0

    .line 8
    iget-object v1, p0, Lcom/inmobi/media/b70;->o0:Lcom/inmobi/media/c2;

    if-eqz v1, :cond_1

    invoke-interface {v1}, Lcom/inmobi/media/c2;->b()V

    :cond_1
    if-eqz v0, :cond_5

    .line 9
    iget-object v1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v1, :cond_2

    sget-object v2, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v1, Lcom/inmobi/media/bm;

    const-string v3, "fullScreenActivity is not null and finishing"

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    :cond_2
    instance-of v1, v0, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    if-eqz v1, :cond_3

    move-object v1, v0

    check-cast v1, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_4

    .line 11
    invoke-virtual {v1}, Lcom/inmobi/ads/rendering/InMobiAdActivity;->b()V

    return-void

    .line 12
    :cond_4
    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    :cond_5
    return-void
.end method

.method public final j(Ljava/lang/String;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "loadScript "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-static {p0, p1}, Lcom/safedk/android/internal/partials/InMobiNetworkBridge;->webviewLoadUrl(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

.method public final k()V
    .locals 4

    .line 6
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "completeFromInterActive "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->a1:Lcom/inmobi/media/yb;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/inmobi/media/yb;->g()V

    .line 8
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_2

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "completeFromInterActive"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public final k(Ljava/lang/String;)V
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->f0:Lcom/inmobi/media/l70;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/inmobi/media/l70;->b()V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "loadUrlInWebView "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 v0, 0x0

    .line 3
    iput-boolean v0, p0, Lcom/inmobi/media/b70;->R:Z

    .line 4
    iget-object v0, p0, Lcom/inmobi/media/b70;->O:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2

    .line 5
    invoke-static {p0, p1}, Lcom/safedk/android/internal/partials/InMobiNetworkBridge;->webviewLoadUrl(Landroid/webkit/WebView;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public final l()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "deferredDestroy "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-super {p0}, Landroid/webkit/WebView;->destroy()V

    return-void
.end method

.method public final l(Ljava/lang/String;)V
    .locals 4

    .line 3
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "registerBackButtonPressedEventListener "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    :cond_0
    iput-object p1, p0, Lcom/inmobi/media/b70;->N:Ljava/lang/String;

    return-void
.end method

.method public final m()V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->O:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 4
    :cond_0
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->J:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 5
    iput-boolean v1, p0, Lcom/inmobi/media/b70;->J:Z

    return-void

    .line 8
    :cond_1
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->i()V

    .line 9
    iget-object v0, p0, Lcom/inmobi/media/b70;->e0:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 10
    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 11
    iput-object v2, p0, Lcom/inmobi/media/b70;->e0:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    .line 12
    :cond_2
    iget-object v0, p0, Lcom/inmobi/media/b70;->O:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 13
    iget-object v0, p0, Lcom/inmobi/media/b70;->k:Lcom/inmobi/media/vm0;

    iget-object v3, p0, Lcom/inmobi/media/b70;->j:Lcom/inmobi/media/c80;

    .line 14
    iget-object v3, v3, Lcom/inmobi/media/c80;->b:Ljava/lang/String;

    .line 15
    invoke-virtual {v0, v3}, Lcom/inmobi/media/vm0;->a(Ljava/lang/String;)V

    .line 16
    iget-object v0, p0, Lcom/inmobi/media/b70;->Q0:Lcom/inmobi/media/in0;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/inmobi/media/in0;->a()V

    .line 17
    :cond_3
    iget-object v0, p0, Lcom/inmobi/media/b70;->a1:Lcom/inmobi/media/yb;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/inmobi/media/yb;->b()V

    .line 18
    :cond_4
    iput-boolean v1, p0, Lcom/inmobi/media/b70;->R:Z

    const/4 v0, -0x1

    .line 19
    iput v0, p0, Lcom/inmobi/media/b70;->V:I

    .line 20
    iget-object v0, p0, Lcom/inmobi/media/b70;->b1:Lcom/inmobi/media/yj;

    if-eqz v0, :cond_b

    .line 21
    iget-object v3, v0, Lcom/inmobi/media/yj;->c:Lcom/inmobi/media/am;

    if-eqz v3, :cond_5

    check-cast v3, Lcom/inmobi/media/bm;

    const-string v4, "HybridVideoPlayerHandler"

    const-string v5, "destroy"

    invoke-virtual {v3, v4, v5}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    :cond_5
    invoke-virtual {v0}, Lcom/inmobi/media/yj;->a()V

    .line 23
    iput-object v2, v0, Lcom/inmobi/media/yj;->m:Lcom/inmobi/media/z60;

    .line 24
    iget-object v3, v0, Lcom/inmobi/media/yj;->o:Lcom/inmobi/media/pz;

    if-eqz v3, :cond_a

    .line 25
    iget-object v4, v3, Lcom/inmobi/media/pz;->g:Lcom/inmobi/media/am;

    if-eqz v4, :cond_6

    check-cast v4, Lcom/inmobi/media/bm;

    const-string v5, "pz"

    const-string v6, "stopOmidSession"

    invoke-virtual {v4, v5, v6}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    :cond_6
    iget-object v3, v3, Lcom/inmobi/media/pz;->e:Lcom/inmobi/media/px;

    if-eqz v3, :cond_a

    .line 27
    iget-object v4, v3, Lcom/inmobi/media/k3;->c:Lcom/iab/omid/library/inmobi/adsession/AdSession;

    .line 31
    iget-object v5, v3, Lcom/inmobi/media/k3;->b:Lcom/inmobi/media/am;

    const-string v6, "k3"

    if-nez v4, :cond_7

    if-eqz v5, :cond_a

    .line 32
    check-cast v5, Lcom/inmobi/media/bm;

    const-string v3, "Failed to stopAdSession. adSession is null"

    invoke-virtual {v5, v6, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_7
    if-eqz v5, :cond_8

    .line 35
    check-cast v5, Lcom/inmobi/media/bm;

    const-string v4, "stopAdSession"

    invoke-virtual {v5, v6, v4}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    :cond_8
    iget-object v4, v3, Lcom/inmobi/media/k3;->c:Lcom/iab/omid/library/inmobi/adsession/AdSession;

    if-eqz v4, :cond_9

    invoke-virtual {v4}, Lcom/iab/omid/library/inmobi/adsession/AdSession;->finish()V

    .line 37
    :cond_9
    iput-object v2, v3, Lcom/inmobi/media/k3;->c:Lcom/iab/omid/library/inmobi/adsession/AdSession;

    .line 38
    :cond_a
    :goto_0
    iput-object v2, v0, Lcom/inmobi/media/yj;->o:Lcom/inmobi/media/pz;

    .line 39
    iget-object v0, v0, Lcom/inmobi/media/yj;->d:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v0}, Lcom/inmobi/media/ba;->a(Lkotlinx/coroutines/CoroutineScope;)V

    .line 40
    :cond_b
    iput-object v2, p0, Lcom/inmobi/media/b70;->b1:Lcom/inmobi/media/yj;

    .line 41
    const-string v0, "sdkController"

    invoke-virtual {p0, v0}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V

    .line 43
    iget-object v0, p0, Lcom/inmobi/media/b70;->C:Lcom/inmobi/media/jt;

    if-eqz v0, :cond_f

    .line 44
    iget-object v3, v0, Lcom/inmobi/media/jt;->d:Lcom/inmobi/media/ms;

    if-eqz v3, :cond_c

    invoke-virtual {v3}, Lcom/inmobi/media/ms;->a()V

    .line 45
    :cond_c
    iput-object v2, v0, Lcom/inmobi/media/jt;->d:Lcom/inmobi/media/ms;

    .line 46
    iget-object v3, v0, Lcom/inmobi/media/jt;->e:Lcom/inmobi/media/ms;

    if-eqz v3, :cond_d

    invoke-virtual {v3}, Lcom/inmobi/media/ms;->a()V

    .line 47
    :cond_d
    iput-object v2, v0, Lcom/inmobi/media/jt;->e:Lcom/inmobi/media/ms;

    .line 48
    iget-object v3, v0, Lcom/inmobi/media/jt;->f:Lcom/inmobi/media/ms;

    if-eqz v3, :cond_e

    invoke-virtual {v3}, Lcom/inmobi/media/ms;->a()V

    .line 49
    :cond_e
    iput-object v2, v0, Lcom/inmobi/media/jt;->f:Lcom/inmobi/media/ms;

    .line 50
    :cond_f
    iget-object v0, p0, Lcom/inmobi/media/b70;->u:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->clear()V

    .line 51
    iget-object v0, p0, Lcom/inmobi/media/b70;->v:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->clear()V

    .line 53
    iget-object v0, p0, Lcom/inmobi/media/b70;->w:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->clear()V

    .line 54
    :cond_10
    iget-object v0, p0, Lcom/inmobi/media/b70;->p0:Lcom/inmobi/media/ql0;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Lcom/inmobi/media/ql0;->e()V

    .line 55
    :cond_11
    iget-object v0, p0, Lcom/inmobi/media/b70;->p0:Lcom/inmobi/media/ql0;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lcom/inmobi/media/ql0;->a()V

    .line 56
    :cond_12
    iget-object v0, p0, Lcom/inmobi/media/b70;->h0:Lcom/inmobi/media/d10;

    if-eqz v0, :cond_13

    .line 57
    sget-object v3, Lcom/inmobi/media/p00;->c:Lkotlin/Lazy;

    invoke-interface {v3}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/inmobi/media/nk;

    .line 58
    iget-object v4, v0, Lcom/inmobi/media/d10;->c:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 59
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 152
    iget-object v5, v3, Lcom/inmobi/media/i10;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v5, v4}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    invoke-virtual {v3}, Lcom/inmobi/media/i10;->a()V

    .line 154
    sget-object v3, Lcom/inmobi/media/p00;->d:Lkotlin/Lazy;

    invoke-interface {v3}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/inmobi/media/ld;

    .line 155
    iget-object v4, v0, Lcom/inmobi/media/d10;->c:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 156
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 249
    iget-object v5, v3, Lcom/inmobi/media/i10;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v5, v4}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 250
    invoke-virtual {v3}, Lcom/inmobi/media/i10;->a()V

    .line 251
    iget-object v0, v0, Lcom/inmobi/media/d10;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 252
    :cond_13
    iput-object v2, p0, Lcom/inmobi/media/b70;->h0:Lcom/inmobi/media/d10;

    .line 253
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->V()V

    .line 254
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->U()V

    .line 256
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getFriendlyViews()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_14

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 257
    :cond_14
    invoke-virtual {p0, v2}, Lcom/inmobi/media/b70;->setFriendlyViews(Ljava/util/Map;)V

    .line 258
    iput-object v2, p0, Lcom/inmobi/media/b70;->G0:Lcom/inmobi/media/re;

    .line 259
    iput-object v2, p0, Lcom/inmobi/media/b70;->x:Lcom/inmobi/media/d70;

    .line 260
    iput-object v2, p0, Lcom/inmobi/media/b70;->m0:Lcom/inmobi/media/j0;

    .line 261
    iput-object v2, p0, Lcom/inmobi/media/b70;->o0:Lcom/inmobi/media/c2;

    const/4 v0, 0x0

    .line 262
    iput-boolean v0, p0, Lcom/inmobi/media/b70;->D0:Z

    .line 263
    iput-object v2, p0, Lcom/inmobi/media/b70;->e1:Lcom/inmobi/media/sk;

    .line 267
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_15

    check-cast v0, Landroid/view/ViewGroup;

    goto :goto_1

    :cond_15
    move-object v0, v2

    :goto_1
    if-eqz v0, :cond_16

    .line 268
    sget-object v3, Lcom/inmobi/media/nm;->g:Lkotlinx/coroutines/CoroutineScope;

    .line 269
    new-instance v6, Lcom/inmobi/media/n60;

    invoke-direct {v6, v0, p0, v2}, Lcom/inmobi/media/n60;-><init>(Landroid/view/ViewGroup;Lcom/inmobi/media/b70;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_16
    :goto_2
    return-void
.end method

.method public final n()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "disableHardwareAcceleration called. "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 3
    :try_start_0
    invoke-virtual {p0, v0, v1}, Landroid/webkit/WebView;->setLayerType(ILandroid/graphics/Paint;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 5
    sget-object v1, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    .line 6
    invoke-static {v0}, Lcom/inmobi/media/wl;->a(Ljava/lang/Exception;)V

    return-void
.end method

.method public final n(Ljava/lang/String;)Z
    .locals 5

    .line 7
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "supports "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_10

    .line 8
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x1

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v1, "redirectFraudDetection"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :sswitch_1
    const-string v1, "saveContent"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f

    goto/16 :goto_0

    :sswitch_2
    const-string v1, "hybridVideo"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto/16 :goto_0

    .line 9
    :cond_1
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/AdConfig;->getHybridNative()Lcom/inmobi/media/core/config/models/AdConfig$HybridNativeConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/AdConfig$HybridNativeConfig;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 11
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/AdConfig;->getHybridNative()Lcom/inmobi/media/core/config/models/AdConfig$HybridNativeConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/AdConfig$HybridNativeConfig;->getMaxSupportedPlayerVersion()Ljava/lang/String;

    move-result-object p1

    .line 12
    iget-object v1, p0, Lcom/inmobi/media/b70;->f0:Lcom/inmobi/media/l70;

    .line 13
    :try_start_0
    invoke-static {p1}, Lcom/inmobi/media/dk0;->a(Ljava/lang/String;)V
    :try_end_0
    .catch Lcom/inmobi/media/y10; {:try_start_0 .. :try_end_0} :catch_0

    return v2

    :catch_0
    move-exception p1

    if-eqz v1, :cond_2

    .line 14
    iget p1, p1, Lcom/inmobi/media/y10;->a:I

    .line 15
    invoke-virtual {v1, p1}, Lcom/inmobi/media/l70;->a(I)V

    :cond_2
    return v0

    .line 16
    :sswitch_3
    const-string v1, "html5video"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    goto/16 :goto_0

    :sswitch_4
    const-string v1, "immersive"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto/16 :goto_0

    .line 17
    :cond_3
    iget-boolean p1, p0, Lcom/inmobi/media/b70;->Z0:Z

    return p1

    .line 18
    :sswitch_5
    const-string v1, "openInlineInstaller"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto/16 :goto_0

    :cond_4
    return v2

    :sswitch_6
    const-string v1, "edge-to-edge"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto/16 :goto_0

    .line 29
    :cond_5
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getPlacementType()B

    move-result p1

    if-eq p1, v2, :cond_7

    .line 30
    iget-object p1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p1, :cond_6

    .line 31
    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 32
    check-cast p1, Lcom/inmobi/media/bm;

    const-string v2, "EDGE_TO_EDGE is only supported for fullscreen ads. supports(edge-to-edge) = false"

    invoke-virtual {p1, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    return v0

    .line 38
    :cond_7
    iget-boolean p1, p0, Lcom/inmobi/media/b70;->Z0:Z

    if-eqz p1, :cond_9

    .line 39
    iget-object p1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p1, :cond_8

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v2, "Ad is in Immersive mode. supports(edge-to-edge) = false"

    invoke-virtual {p1, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    return v0

    .line 42
    :cond_9
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lcom/inmobi/media/ba;->a(Landroid/content/Context;)Z

    move-result p1

    return p1

    .line 43
    :sswitch_7
    const-string v1, "streaming"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :sswitch_8
    const-string v1, "pingV2"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    goto :goto_0

    .line 77
    :cond_a
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/AdConfig;->getPingsV2Config()Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;

    move-result-object p1

    .line 78
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_b

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;->getEnabled()Z

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "supports(pingV2) "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    :cond_b
    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/AdConfig$PingsV2Config;->getEnabled()Z

    move-result p1

    return p1

    .line 80
    :sswitch_9
    const-string v1, "inlineVideo"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    goto :goto_0

    .line 85
    :cond_c
    iget-boolean p1, p0, Lcom/inmobi/media/b70;->D:Z

    if-eqz p1, :cond_d

    iget-boolean p1, p0, Lcom/inmobi/media/b70;->S:Z

    if-eqz p1, :cond_d

    move v0, v2

    .line 86
    :cond_d
    iget-object p1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p1, :cond_e

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "HTML5 video supported:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_e
    return v0

    .line 87
    :sswitch_a
    const-string v1, "playVideo"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f

    goto :goto_0

    :cond_f
    return v2

    :cond_10
    :goto_0
    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x706c8659 -> :sswitch_a
        -0x6235c69e -> :sswitch_9
        -0x3ae60872 -> :sswitch_8
        -0x12cfe79e -> :sswitch_7
        -0xa0c6641 -> :sswitch_6
        0x34d28545 -> :sswitch_5
        0x43ceaabb -> :sswitch_4
        0x59fa48d1 -> :sswitch_3
        0x5a179fdf -> :sswitch_2
        0x61e1d43c -> :sswitch_1
        0x69ad837d -> :sswitch_0
    .end sparse-switch
.end method

.method public final o()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "dismissCurrentIntAdViewContainerInShowNextPodFlow "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->C:Lcom/inmobi/media/jt;

    if-eqz v0, :cond_2

    .line 3
    iget-object v1, v0, Lcom/inmobi/media/jt;->c:Lcom/inmobi/media/ts;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/inmobi/media/ts;->b()V

    :cond_1
    const/4 v1, 0x0

    .line 4
    iput-object v1, v0, Lcom/inmobi/media/jt;->c:Lcom/inmobi/media/ts;

    .line 5
    :cond_2
    iget-object v0, p0, Lcom/inmobi/media/b70;->B:Ljava/lang/String;

    const-string v1, "Default"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 6
    const-string v0, "Hidden"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/b70;->setAndUpdateViewState(Ljava/lang/String;)V

    .line 7
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 8
    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    .line 10
    iget-object v0, p0, Lcom/inmobi/media/b70;->k:Lcom/inmobi/media/vm0;

    new-instance v1, Lcom/inmobi/media/b70$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/inmobi/media/b70$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v1}, Lcom/inmobi/media/vm0;->b(Lkotlin/jvm/functions/Function1;)V

    .line 11
    :cond_3
    sget-object v0, Lcom/inmobi/ads/rendering/InMobiAdActivity;->t:Landroid/util/SparseArray;

    .line 12
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->remove(I)V

    :cond_4
    return-void
.end method

.method public onAttachedToWindow()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onAttachedToWindow "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-super {p0}, Landroid/webkit/WebView;->onAttachedToWindow()V

    .line 3
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->e:Z

    if-nez v0, :cond_2

    .line 4
    iget-object v0, p0, Lcom/inmobi/media/b70;->j:Lcom/inmobi/media/c80;

    .line 5
    iget-object v0, v0, Lcom/inmobi/media/c80;->b:Ljava/lang/String;

    .line 6
    const-string v1, "default"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 7
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getListener()Lcom/inmobi/media/d70;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/inmobi/media/d70;->d(Lcom/inmobi/media/b70;)V

    .line 9
    :cond_1
    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getRendering()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getEnableActivityContextOnBannerAttach()Z

    move-result v0

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getPlacementType()B

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "DEBUG enableActivityContextOnBannerAttach="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " placementType="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 10
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getRendering()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getEnableActivityContextOnBannerAttach()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 11
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->D()V

    .line 14
    :cond_2
    iget-object v0, p0, Lcom/inmobi/media/b70;->C:Lcom/inmobi/media/jt;

    if-eqz v0, :cond_5

    .line 15
    iget-object v1, v0, Lcom/inmobi/media/jt;->d:Lcom/inmobi/media/ms;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/inmobi/media/ms;->b()V

    .line 16
    :cond_3
    iget-object v1, v0, Lcom/inmobi/media/jt;->e:Lcom/inmobi/media/ms;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lcom/inmobi/media/ms;->b()V

    .line 17
    :cond_4
    iget-object v0, v0, Lcom/inmobi/media/jt;->f:Lcom/inmobi/media/ms;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/inmobi/media/ms;->b()V

    .line 18
    :cond_5
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->Q()V

    .line 19
    iget-object v0, p0, Lcom/inmobi/media/b70;->w:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_7

    .line 20
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_6

    check-cast v1, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_6
    const/4 v1, 0x0

    :goto_0
    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/inmobi/media/b70;->w:Ljava/lang/ref/WeakReference;

    .line 21
    :cond_7
    new-instance v0, Lcom/inmobi/media/u9;

    .line 23
    iget-boolean v1, p0, Lcom/inmobi/media/b70;->I:Z

    xor-int/lit8 v1, v1, 0x1

    .line 24
    iget-boolean v2, p0, Lcom/inmobi/media/b70;->L:Z

    xor-int/lit8 v2, v2, 0x1

    .line 25
    iget-object v3, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    .line 26
    invoke-direct {v0, p0, v1, v2, v3}, Lcom/inmobi/media/u9;-><init>(Lcom/inmobi/media/b70;ZZLcom/inmobi/media/am;)V

    .line 31
    iget-object v1, p0, Lcom/inmobi/media/b70;->h1:Lcom/inmobi/media/gn0;

    invoke-virtual {v0, v1}, Lcom/inmobi/media/u9;->a(Lcom/inmobi/media/gn0;)V

    .line 32
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->T()V

    .line 33
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->S()V

    .line 34
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_8

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "==== CHECKPOINT REACHED - VISIBLE ===="

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    :cond_8
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_9

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0}, Lcom/inmobi/media/bm;->b()V

    :cond_9
    return-void
.end method

.method public final onDetachedFromWindow()V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onDetachedFromWindow "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->F0:Lcom/inmobi/media/te;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_3

    const/16 v3, 0x8

    const/16 v4, 0xc

    .line 3
    invoke-static {v0, v3, v2, v1, v4}, Lcom/inmobi/media/te;->a(Lcom/inmobi/media/te;IZLjava/lang/String;I)V

    .line 4
    iget-object v0, v0, Lcom/inmobi/media/te;->m:Lcom/inmobi/media/b90;

    .line 5
    iget-boolean v3, v0, Lcom/inmobi/media/b90;->f:Z

    if-nez v3, :cond_2

    .line 6
    iget-wide v3, v0, Lcom/inmobi/media/b90;->a:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-gtz v3, :cond_1

    goto :goto_0

    .line 7
    :cond_1
    iput-boolean v2, v0, Lcom/inmobi/media/b90;->f:Z

    .line 8
    sget-object v3, Lcom/inmobi/media/z80;->f:Lcom/inmobi/media/z80;

    iput-object v3, v0, Lcom/inmobi/media/b90;->g:Lcom/inmobi/media/z80;

    .line 9
    invoke-virtual {v0}, Lcom/inmobi/media/b90;->a()V

    .line 10
    :cond_2
    :goto_0
    iget-object v0, v0, Lcom/inmobi/media/b90;->d:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 11
    :cond_3
    iget-object v0, p0, Lcom/inmobi/media/b70;->C:Lcom/inmobi/media/jt;

    if-eqz v0, :cond_6

    .line 12
    iget-object v3, v0, Lcom/inmobi/media/jt;->d:Lcom/inmobi/media/ms;

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Lcom/inmobi/media/ms;->a()V

    .line 13
    :cond_4
    iget-object v3, v0, Lcom/inmobi/media/jt;->e:Lcom/inmobi/media/ms;

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Lcom/inmobi/media/ms;->a()V

    .line 14
    :cond_5
    iget-object v0, v0, Lcom/inmobi/media/jt;->f:Lcom/inmobi/media/ms;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/inmobi/media/ms;->a()V

    .line 15
    :cond_6
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_7

    sget-object v3, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v4, "Detached from window"

    invoke-virtual {v0, v3, v4}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 16
    :cond_7
    iget-object v0, p0, Lcom/inmobi/media/b70;->K0:Lcom/inmobi/media/r2;

    if-nez v0, :cond_8

    const-string v0, "adQualityManager"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    .line 17
    :cond_8
    iget-object v3, v0, Lcom/inmobi/media/r2;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 18
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-eqz v3, :cond_9

    .line 19
    const-string v3, "session end is already triggered"

    invoke-virtual {v0, v3}, Lcom/inmobi/media/r2;->a(Ljava/lang/String;)V

    goto :goto_1

    .line 22
    :cond_9
    iget-object v3, v0, Lcom/inmobi/media/r2;->a:Lcom/inmobi/media/core/config/models/AdConfig$AdQualityConfig;

    invoke-virtual {v3}, Lcom/inmobi/media/core/config/models/AdConfig$AdQualityConfig;->getEnabled()Z

    move-result v3

    if-nez v3, :cond_a

    .line 23
    const-string v3, "config kill switch - false. ad quality will skip"

    invoke-virtual {v0, v3}, Lcom/inmobi/media/r2;->a(Ljava/lang/String;)V

    goto :goto_1

    .line 26
    :cond_a
    iget-object v3, v0, Lcom/inmobi/media/r2;->g:Lcom/inmobi/media/ads/network/common/model/AdQualityControl;

    if-nez v3, :cond_b

    .line 27
    const-string v3, "setup not done. ignore trigger"

    invoke-virtual {v0, v3}, Lcom/inmobi/media/r2;->a(Ljava/lang/String;)V

    goto :goto_1

    .line 30
    :cond_b
    iget-object v3, v0, Lcom/inmobi/media/r2;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const/4 v3, 0x0

    .line 31
    invoke-virtual {v0, v3}, Lcom/inmobi/media/r2;->a(Z)V

    .line 32
    :goto_1
    iget-object v0, p0, Lcom/inmobi/media/b70;->L0:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 33
    sget-object v3, Lcom/inmobi/media/nm;->d:Lkotlinx/coroutines/CoroutineScope;

    .line 34
    new-instance v6, Lcom/inmobi/media/v60;

    invoke-direct {v6, p0, v1}, Lcom/inmobi/media/v60;-><init>(Lcom/inmobi/media/b70;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 35
    :cond_c
    new-instance v0, Lcom/inmobi/media/u9;

    .line 37
    iget-boolean v1, p0, Lcom/inmobi/media/b70;->I:Z

    xor-int/2addr v1, v2

    .line 38
    iget-boolean v3, p0, Lcom/inmobi/media/b70;->L:Z

    xor-int/2addr v2, v3

    .line 39
    iget-object v3, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    .line 40
    invoke-direct {v0, p0, v1, v2, v3}, Lcom/inmobi/media/u9;-><init>(Lcom/inmobi/media/b70;ZZLcom/inmobi/media/am;)V

    .line 45
    iget-object v1, p0, Lcom/inmobi/media/b70;->h1:Lcom/inmobi/media/gn0;

    invoke-virtual {v0, v1}, Lcom/inmobi/media/u9;->a(Lcom/inmobi/media/gn0;)V

    .line 46
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->V()V

    .line 47
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->U()V

    .line 49
    :try_start_0
    invoke-super {p0}, Landroid/webkit/WebView;->onDetachedFromWindow()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 51
    iget-object v1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v1, :cond_d

    .line 52
    sget-object v2, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 53
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Detaching WebView from window encountered an error ( "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " )"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 54
    check-cast v1, Lcom/inmobi/media/bm;

    invoke-virtual {v1, v2, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    return-void
.end method

.method public final onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 5

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->n:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v2, "DoubleTap gesture is disabled via enableNativeGestures API"

    invoke-virtual {p1, v0, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return v1

    .line 5
    :cond_1
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->e:Z

    if-nez v0, :cond_6

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getRenderingConfig()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getSupportedGestures()Ljava/util/List;

    move-result-object v0

    const/4 v2, 0x1

    .line 6
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_1

    .line 11
    :cond_2
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_3

    sget-object v2, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onDoubleTapEvent detected \n "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v2, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Lcom/inmobi/media/b70;->setViewTouchTimestamp(J)V

    .line 13
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_5

    .line 14
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 16
    :try_start_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-static {v2}, Lcom/inmobi/media/ba;->c(F)I

    move-result v2

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    .line 17
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {p1}, Lcom/inmobi/media/ba;->c(F)I

    move-result p1

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 19
    iget-object v2, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v2, :cond_4

    sget-object v3, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v2, Lcom/inmobi/media/bm;

    const-string v4, "Exception in onDoubleTap"

    invoke-virtual {v2, v3, v4, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 21
    :cond_4
    :goto_0
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    .line 22
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 23
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "window.imraidview.onGestureDetected(\'1\', \'"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\');"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    :cond_5
    return v1

    .line 24
    :cond_6
    :goto_1
    iget-object p1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p1, :cond_7

    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v2, "Double tap gesture is disabled from config"

    invoke-virtual {p1, v0, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    return v1
.end method

.method public final onDoubleTapEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p1, 0x0

    return p1
.end method

.method public final onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p1, 0x0

    return p1
.end method

.method public final onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 7

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->n:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object p2, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string p3, "Fling gesture is disabled via enableNativeGestures API"

    invoke-virtual {p1, p2, p3}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return v1

    .line 5
    :cond_1
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->e:Z

    if-nez v0, :cond_5

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getRenderingConfig()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getSupportedGestures()Ljava/util/List;

    move-result-object v0

    const/4 v2, 0x6

    .line 6
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_2

    .line 11
    :cond_2
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-nez p1, :cond_3

    .line 15
    :try_start_0
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    goto :goto_0

    .line 17
    :cond_3
    new-instance v4, Lorg/json/JSONArray;

    .line 19
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    invoke-static {v5}, Lcom/inmobi/media/ba;->c(F)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 20
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {p1}, Lcom/inmobi/media/ba;->c(F)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v6, v3, [Ljava/lang/Integer;

    aput-object v5, v6, v1

    aput-object p1, v6, v2

    .line 21
    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 22
    invoke-direct {v4, p1}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    move-object p1, v4

    .line 23
    :goto_0
    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 35
    new-instance p1, Lorg/json/JSONArray;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-static {v4}, Lcom/inmobi/media/ba;->c(F)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    invoke-static {p2}, Lcom/inmobi/media/ba;->c(F)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-array v5, v3, [Ljava/lang/Integer;

    aput-object v4, v5, v1

    aput-object p2, v5, v2

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 36
    new-instance p1, Lorg/json/JSONArray;

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-static {p4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    new-array p4, v3, [Ljava/lang/Float;

    aput-object p2, p4, v1

    aput-object p3, p4, v2

    invoke-static {p4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 38
    iget-object p2, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p2, :cond_4

    sget-object p3, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p2, Lcom/inmobi/media/bm;

    const-string p4, "Exception in onFling"

    invoke-virtual {p2, p3, p4, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 40
    :cond_4
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "window.imraidview.onGestureDetected(\'6\', \'"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\');"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return v1

    .line 41
    :cond_5
    :goto_2
    iget-object p1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p1, :cond_6

    sget-object p2, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string p3, "fling gesture is disabled from config"

    invoke-virtual {p1, p2, p3}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    return v1
.end method

.method public final onLongPress(Landroid/view/MotionEvent;)V
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->n:Z

    if-nez v0, :cond_0

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p1, :cond_5

    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "Long Press gesture is disabled via enableNativeGestures API"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 5
    :cond_0
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->e:Z

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getRenderingConfig()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getSupportedGestures()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x5

    .line 6
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    .line 11
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_2

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onLongPress detected \n "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    :cond_2
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 14
    :try_start_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-static {v1}, Lcom/inmobi/media/ba;->c(F)I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    .line 15
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {p1}, Lcom/inmobi/media/ba;->c(F)I

    move-result p1

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 17
    iget-object v1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v1, :cond_3

    sget-object v2, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v1, Lcom/inmobi/media/bm;

    const-string v3, "Exception in onLongPress"

    invoke-virtual {v1, v2, v3, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 19
    :cond_3
    :goto_0
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    .line 20
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 21
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "window.imraidview.onGestureDetected(\'5\', \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\');"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void

    .line 22
    :cond_4
    :goto_1
    iget-object p1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p1, :cond_5

    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "LongPress gesture is disabled from config"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method protected onMeasure(II)V
    .locals 1
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    const-string v0, "com.inmobi"

    const/4 v0, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Lcom/inmobi/media/b70;->setMeasuredDimension(II)V

    return-void

    :cond_0
    invoke-super {p0, p1, p2}, Lcom/inmobi/media/r7;->onMeasure(II)V

    return-void
.end method

.method public final onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 7

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-boolean p3, p0, Lcom/inmobi/media/b70;->e:Z

    const/4 p4, 0x1

    const/4 v0, 0x0

    if-eqz p3, :cond_1

    iget-boolean p3, p0, Lcom/inmobi/media/b70;->a0:Z

    if-nez p3, :cond_1

    .line 2
    iput-boolean p4, p0, Lcom/inmobi/media/b70;->a0:Z

    .line 3
    sget-object p1, Lcom/inmobi/ads/rendering/InMobiAdActivity;->t:Landroid/util/SparseArray;

    .line 4
    sget-object p1, Lcom/inmobi/media/b70;->i1:Lcom/inmobi/media/h60;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 6
    const-string p2, "browser"

    const-string p3, "IN_CUSTOM_BROWSER"

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 7
    const-string p2, "event"

    const-string p3, "onScroll"

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 8
    sget-object p2, Lcom/inmobi/ads/rendering/InMobiAdActivity;->u:Lcom/inmobi/media/b70;

    if-eqz p2, :cond_0

    .line 9
    invoke-virtual {p2, p1}, Lcom/inmobi/media/b70;->c(Lorg/json/JSONObject;)V

    :cond_0
    return v0

    .line 10
    :cond_1
    iget-boolean p3, p0, Lcom/inmobi/media/b70;->n:Z

    .line 14
    iget-object v1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-nez p3, :cond_3

    if-eqz v1, :cond_2

    .line 15
    sget-object p1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v1, Lcom/inmobi/media/bm;

    const-string p2, "Scroll gesture is disabled via enableNativeGestures API"

    invoke-virtual {v1, p1, p2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return v0

    :cond_3
    if-eqz v1, :cond_4

    .line 18
    sget-object p3, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onScroll detected \n "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \n "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v1, Lcom/inmobi/media/bm;

    invoke-virtual {v1, p3, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    :cond_4
    iget-boolean p3, p0, Lcom/inmobi/media/b70;->e:Z

    if-nez p3, :cond_8

    invoke-direct {p0}, Lcom/inmobi/media/b70;->getScrollThrottler()Lcom/inmobi/media/ve0;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 22
    iget-wide v3, p3, Lcom/inmobi/media/ve0;->b:J

    sub-long v3, v1, v3

    iget-wide v5, p3, Lcom/inmobi/media/ve0;->a:J

    cmp-long v3, v3, v5

    if-gez v3, :cond_5

    .line 23
    iput-wide v1, p3, Lcom/inmobi/media/ve0;->b:J

    goto/16 :goto_2

    .line 26
    :cond_5
    iput-wide v1, p3, Lcom/inmobi/media/ve0;->b:J

    .line 27
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getRenderingConfig()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object p3

    invoke-virtual {p3}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getSupportedGestures()Ljava/util/List;

    move-result-object p3

    const/16 v1, 0x8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p3, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_8

    .line 29
    new-instance p3, Lorg/json/JSONArray;

    invoke-direct {p3}, Lorg/json/JSONArray;-><init>()V

    const/4 v1, 0x2

    if-nez p1, :cond_6

    .line 33
    :try_start_0
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    goto :goto_0

    .line 35
    :cond_6
    new-instance v2, Lorg/json/JSONArray;

    .line 37
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-static {v3}, Lcom/inmobi/media/ba;->c(F)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 38
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {p1}, Lcom/inmobi/media/ba;->c(F)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v4, v1, [Ljava/lang/Integer;

    aput-object v3, v4, v0

    aput-object p1, v4, p4

    .line 39
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 40
    invoke-direct {v2, p1}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    move-object p1, v2

    .line 41
    :goto_0
    invoke-virtual {p3, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 53
    new-instance p1, Lorg/json/JSONArray;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-static {v2}, Lcom/inmobi/media/ba;->c(F)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    invoke-static {p2}, Lcom/inmobi/media/ba;->c(F)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-array v1, v1, [Ljava/lang/Integer;

    aput-object v2, v1, v0

    aput-object p2, v1, p4

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p3, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 55
    iget-object p2, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p2, :cond_7

    sget-object p4, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p2, Lcom/inmobi/media/bm;

    const-string v1, "Exception in onScroll"

    invoke-virtual {p2, p4, v1, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 57
    :cond_7
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "window.imraidview.onGestureDetected(\'8\', \'"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\');"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    :cond_8
    :goto_2
    return v0
.end method

.method public final onShowPress(Landroid/view/MotionEvent;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 5

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->n:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v2, "SingleTapConfirmed gesture is disabled via enableNativeGestures API"

    invoke-virtual {p1, v0, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return v1

    .line 5
    :cond_1
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->e:Z

    if-nez v0, :cond_5

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getRenderingConfig()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getSupportedGestures()Ljava/util/List;

    move-result-object v0

    .line 6
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_1

    .line 11
    :cond_2
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_3

    sget-object v2, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onSingleTapConfirmed detected \n "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v2, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    :cond_3
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 14
    :try_start_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-static {v2}, Lcom/inmobi/media/ba;->c(F)I

    move-result v2

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    .line 15
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {p1}, Lcom/inmobi/media/ba;->c(F)I

    move-result p1

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 17
    iget-object v2, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v2, :cond_4

    sget-object v3, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v2, Lcom/inmobi/media/bm;

    const-string v4, "Exception in onSingleTapConfirmed"

    invoke-virtual {v2, v3, v4, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 19
    :cond_4
    :goto_0
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    .line 20
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 21
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "window.imraidview.onGestureDetected(\'0\', \'"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\');"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return v1

    .line 22
    :cond_5
    :goto_1
    iget-object p1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p1, :cond_6

    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v2, "Click gesture is disabled from config"

    invoke-virtual {p1, v0, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    return v1
.end method

.method public final onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onSingleTapUp detected \n "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/inmobi/media/b70;->setViewTouchTimestamp(J)V

    const/4 p1, 0x0

    return p1
.end method

.method public final onSizeChanged(IIII)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onSizeChanged "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    :cond_0
    invoke-super {p0, p1, p2, p3, p4}, Landroid/webkit/WebView;->onSizeChanged(IIII)V

    .line 5
    iget-object p3, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p3, :cond_1

    sget-object p4, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onSizeChanged ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast p3, Lcom/inmobi/media/bm;

    invoke-virtual {p3, p4, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    int-to-float p1, p1

    .line 6
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result p3

    div-float/2addr p1, p3

    invoke-static {p1}, Lcom/inmobi/media/ba;->b(F)I

    move-result p1

    int-to-float p2, p2

    .line 7
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result p3

    div-float/2addr p2, p3

    invoke-static {p2}, Lcom/inmobi/media/ba;->b(F)I

    move-result p2

    .line 8
    invoke-virtual {p0, p1, p2}, Lcom/inmobi/media/b70;->a(II)V

    :cond_2
    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 8
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onTouchEvent "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 9
    :cond_1
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getRendering()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getUseDispatchTouchEvent()Z

    move-result v0

    if-nez v0, :cond_2

    .line 10
    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->a(Landroid/view/MotionEvent;)V

    .line 12
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/inmobi/media/b70;->setViewTouchTimestamp(J)V

    .line 13
    invoke-super {p0, p1}, Landroid/webkit/WebView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 14
    :cond_3
    :goto_0
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->M0:Z

    if-nez v0, :cond_5

    .line 15
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_4

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onTouchEvent Invalid Coordinates "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    const/4 v0, 0x1

    .line 16
    iput-boolean v0, p0, Lcom/inmobi/media/b70;->M0:Z

    .line 18
    :cond_5
    invoke-super {p0, p1}, Landroid/webkit/WebView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public final onWindowFocusChanged(Z)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onWindowFocusChanged "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-super {p0, p1}, Landroid/webkit/WebView;->onWindowFocusChanged(Z)V

    const/4 v0, 0x1

    if-eqz p1, :cond_2

    .line 6
    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result p1

    if-eqz p1, :cond_1

    sget-object p1, Lcom/inmobi/media/sh;->k:Lcom/inmobi/media/ph;

    .line 9
    iget v1, p0, Lcom/inmobi/media/b70;->z0:I

    .line 10
    invoke-virtual {p1, p0, p0, v1}, Lcom/inmobi/media/ph;->b(Landroid/view/View;Landroid/view/View;I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 18
    iget v1, p0, Lcom/inmobi/media/b70;->z0:I

    .line 19
    invoke-virtual {p1, p0, p0, v1}, Lcom/inmobi/media/ph;->a(Landroid/view/View;Landroid/view/View;I)Z

    move-result p1

    if-eqz p1, :cond_1

    move p1, v0

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 20
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getFullScreenActivity()Landroid/app/Activity;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v1

    if-ne v1, v0, :cond_3

    return-void

    .line 23
    :cond_3
    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->d(Z)V

    return-void
.end method

.method public final onWindowVisibilityChanged(I)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onWindowVisibilityChanged "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-super {p0, p1}, Landroid/webkit/WebView;->onWindowVisibilityChanged(I)V

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_1

    move p1, v0

    goto :goto_0

    :cond_1
    move p1, v1

    :goto_0
    if-eqz p1, :cond_3

    .line 5
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getVisibilityTrackingMinPercentage()I

    move-result p1

    .line 6
    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result v2

    if-eqz v2, :cond_2

    sget-object v2, Lcom/inmobi/media/sh;->k:Lcom/inmobi/media/ph;

    invoke-virtual {v2, p0, p0, p1}, Lcom/inmobi/media/ph;->b(Landroid/view/View;Landroid/view/View;I)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 11
    invoke-virtual {v2, p0, p0, p1}, Lcom/inmobi/media/ph;->a(Landroid/view/View;Landroid/view/View;I)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    move v0, v1

    goto :goto_1

    :cond_3
    move v0, p1

    .line 17
    :goto_1
    invoke-virtual {p0, v0}, Lcom/inmobi/media/b70;->d(Z)V

    return-void
.end method

.method public p()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "dismissCurrentViewContainer "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->C:Lcom/inmobi/media/jt;

    if-eqz v0, :cond_2

    .line 3
    iget-object v1, v0, Lcom/inmobi/media/jt;->c:Lcom/inmobi/media/ts;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/inmobi/media/ts;->b()V

    :cond_1
    const/4 v1, 0x0

    .line 4
    iput-object v1, v0, Lcom/inmobi/media/jt;->c:Lcom/inmobi/media/ts;

    .line 5
    :cond_2
    iget-object v0, p0, Lcom/inmobi/media/b70;->B:Ljava/lang/String;

    const-string v1, "Default"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 6
    const-string v0, "Hidden"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/b70;->setAndUpdateViewState(Ljava/lang/String;)V

    .line 7
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 8
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    .line 10
    iget-object v2, p0, Lcom/inmobi/media/b70;->k:Lcom/inmobi/media/vm0;

    new-instance v3, Lcom/inmobi/media/b70$$ExternalSyntheticLambda5;

    invoke-direct {v3}, Lcom/inmobi/media/b70$$ExternalSyntheticLambda5;-><init>()V

    invoke-virtual {v2, v3}, Lcom/inmobi/media/vm0;->b(Lkotlin/jvm/functions/Function1;)V

    .line 14
    :cond_3
    iget-byte v2, p0, Lcom/inmobi/media/b70;->b:B

    const/4 v3, 0x1

    if-ne v3, v2, :cond_4

    .line 15
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->q()V

    goto :goto_0

    :cond_4
    if-eqz v1, :cond_5

    .line 17
    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 18
    :cond_5
    :goto_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->K:Lcom/inmobi/media/sl0;

    sget-object v1, Lcom/inmobi/media/sl0;->c:Lcom/inmobi/media/sl0;

    if-ne v0, v1, :cond_6

    .line 19
    iget-object v0, p0, Lcom/inmobi/media/b70;->o0:Lcom/inmobi/media/c2;

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getFullScreenActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-interface {v0, p0, v1}, Lcom/inmobi/media/c2;->a(Lcom/inmobi/media/b70;Landroid/app/Activity;)V

    :cond_6
    return-void
.end method

.method public final q()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "finishFullScreenActivity "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    sget-object v0, Lcom/inmobi/ads/rendering/InMobiAdActivity;->t:Landroid/util/SparseArray;

    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->remove(I)V

    .line 4
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getFullScreenActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 7
    iget-object v0, p0, Lcom/inmobi/media/b70;->o0:Lcom/inmobi/media/c2;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-interface {v0, p0}, Lcom/inmobi/media/c2;->a(Lcom/inmobi/media/b70;)Z

    move-result v0

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 8
    :cond_1
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getFullScreenActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    .line 9
    iput-boolean v1, v0, Lcom/inmobi/ads/rendering/InMobiAdActivity;->e:Z

    .line 10
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getFullScreenActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    .line 11
    :cond_2
    iget v0, p0, Lcom/inmobi/media/b70;->V:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_3

    .line 12
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getFullScreenActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 14
    iget v1, p0, Lcom/inmobi/media/b70;->V:I

    const/4 v2, 0x0

    .line 15
    invoke-virtual {v0, v2, v1}, Landroid/app/Activity;->overridePendingTransition(II)V

    :cond_3
    :goto_0
    return-void

    .line 22
    :cond_4
    iget-object v0, p0, Lcom/inmobi/media/b70;->B:Ljava/lang/String;

    const-string v1, "Default"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 23
    const-string v0, "Hidden"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/b70;->setAndUpdateViewState(Ljava/lang/String;)V

    .line 25
    :cond_5
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->X()V

    return-void
.end method

.method public final r()V
    .locals 13

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdType()Ljava/lang/String;

    move-result-object v2

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "fireAQSession - "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " type - sdk - "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "int"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/high16 v1, 0x447a0000    # 1000.0f

    const-string v2, "session state invalid"

    const-string v3, "session start trigger..."

    const/4 v4, 0x0

    const-string v5, "adQualityManager"

    const/4 v6, 0x1

    if-eqz v0, :cond_3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1d

    if-lt v0, v7, :cond_3

    .line 3
    iget-object v0, p0, Lcom/inmobi/media/b70;->u:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/app/Activity;

    if-eqz v8, :cond_3

    .line 4
    iget-object v0, p0, Lcom/inmobi/media/b70;->K0:Lcom/inmobi/media/r2;

    if-nez v0, :cond_1

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v7, v4

    goto :goto_0

    :cond_1
    move-object v7, v0

    :goto_0
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    invoke-virtual {v7}, Lcom/inmobi/media/r2;->a()Z

    move-result v0

    if-nez v0, :cond_2

    .line 6
    invoke-virtual {v7, v2}, Lcom/inmobi/media/r2;->a(Ljava/lang/String;)V

    return-void

    .line 9
    :cond_2
    invoke-virtual {v7, v3}, Lcom/inmobi/media/r2;->a(Ljava/lang/String;)V

    .line 10
    iget-object v0, v7, Lcom/inmobi/media/r2;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 11
    iget-object v0, v7, Lcom/inmobi/media/r2;->g:Lcom/inmobi/media/ads/network/common/model/AdQualityControl;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/common/model/AdQualityControl;->getTakeScreenshot()Z

    move-result v0

    if-ne v0, v6, :cond_6

    .line 12
    iget-object v0, v7, Lcom/inmobi/media/r2;->g:Lcom/inmobi/media/ads/network/common/model/AdQualityControl;

    if-eqz v0, :cond_6

    .line 13
    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/common/model/AdQualityControl;->getScreenshotDelayInSeconds()F

    move-result v0

    mul-float/2addr v0, v1

    float-to-long v9, v0

    const/4 v11, 0x0

    const/4 v12, 0x0

    .line 14
    invoke-virtual/range {v7 .. v12}, Lcom/inmobi/media/r2;->a(Landroid/app/Activity;JZLcom/inmobi/media/l60;)V

    return-void

    .line 15
    :cond_3
    iget-object v0, p0, Lcom/inmobi/media/b70;->K0:Lcom/inmobi/media/r2;

    if-nez v0, :cond_4

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v7, v4

    goto :goto_1

    :cond_4
    move-object v7, v0

    :goto_1
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    invoke-virtual {v7}, Lcom/inmobi/media/r2;->a()Z

    move-result v0

    if-nez v0, :cond_5

    .line 17
    invoke-virtual {v7, v2}, Lcom/inmobi/media/r2;->a(Ljava/lang/String;)V

    return-void

    .line 20
    :cond_5
    invoke-virtual {v7, v3}, Lcom/inmobi/media/r2;->a(Ljava/lang/String;)V

    .line 21
    iget-object v0, v7, Lcom/inmobi/media/r2;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 22
    iget-object v0, v7, Lcom/inmobi/media/r2;->g:Lcom/inmobi/media/ads/network/common/model/AdQualityControl;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/common/model/AdQualityControl;->getTakeScreenshot()Z

    move-result v0

    if-ne v0, v6, :cond_6

    .line 23
    iget-object v0, v7, Lcom/inmobi/media/r2;->g:Lcom/inmobi/media/ads/network/common/model/AdQualityControl;

    if-eqz v0, :cond_6

    .line 24
    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/common/model/AdQualityControl;->getScreenshotDelayInSeconds()F

    move-result v0

    mul-float/2addr v0, v1

    float-to-long v9, v0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v8, p0

    .line 25
    invoke-virtual/range {v7 .. v12}, Lcom/inmobi/media/r2;->a(Landroid/view/View;JZLcom/inmobi/media/l60;)V

    :cond_6
    return-void
.end method

.method public final s()V
    .locals 7

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->O:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "fireAdReady called on destroyed view"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 5
    :cond_0
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->R0:Z

    const-string v1, "fireAdReady "

    if-eqz v0, :cond_2

    .line 6
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    sget-object v2, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " - Ad is already unloaded"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void

    .line 9
    :cond_2
    iget-object v0, p0, Lcom/inmobi/media/b70;->f0:Lcom/inmobi/media/l70;

    if-eqz v0, :cond_3

    .line 10
    invoke-virtual {v0}, Lcom/inmobi/media/l70;->a()Ljava/util/Map;

    move-result-object v2

    .line 11
    iget-wide v3, v0, Lcom/inmobi/media/l70;->c:J

    sget-object v5, Lcom/inmobi/media/sg0;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 12
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    sub-long/2addr v5, v3

    .line 13
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const-string v4, "latency"

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    iput-wide v5, v0, Lcom/inmobi/media/l70;->h:J

    .line 16
    const-string v3, "FireAdReady"

    invoke-virtual {v0, v3}, Lcom/inmobi/media/l70;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 17
    :cond_3
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_4

    sget-object v2, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    const/4 v0, 0x1

    .line 18
    iput-boolean v0, p0, Lcom/inmobi/media/b70;->D0:Z

    .line 19
    iget-byte v0, p0, Lcom/inmobi/media/b70;->r:B

    if-nez v0, :cond_5

    .line 20
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->w()V

    .line 22
    :cond_5
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->h()V

    .line 23
    sget-object v1, Lcom/inmobi/media/nm;->d:Lkotlinx/coroutines/CoroutineScope;

    .line 24
    new-instance v4, Lcom/inmobi/media/y60;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lcom/inmobi/media/y60;-><init>(Lcom/inmobi/media/b70;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 25
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getListener()Lcom/inmobi/media/d70;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/inmobi/media/d70;->h(Lcom/inmobi/media/b70;)V

    return-void
.end method

.method public safedk_b70_dispatchTouchEvent_0c459042f52ed9d876b09ca1d8986e9d(Landroid/view/MotionEvent;)Z
    .locals 4
    .param p1, "p0"    # Landroid/view/MotionEvent;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 8
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "dispatchTouchEvent "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 9
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/b70;->C0:Lcom/inmobi/media/gf0;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/gf0;->a(Landroid/view/MotionEvent;)V

    .line 10
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getRendering()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getUseDispatchTouchEvent()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 11
    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->a(Landroid/view/MotionEvent;)V

    .line 13
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/inmobi/media/b70;->setViewTouchTimestamp(J)V

    .line 14
    invoke-super {p0, p1}, Landroid/webkit/WebView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 15
    :cond_3
    :goto_0
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->M0:Z

    if-nez v0, :cond_5

    .line 16
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_4

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "dispatchTouchEvent Invalid Coordinates "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    const/4 v0, 0x1

    .line 17
    iput-boolean v0, p0, Lcom/inmobi/media/b70;->M0:Z

    .line 19
    :cond_5
    invoke-super {p0, p1}, Landroid/webkit/WebView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public final setAdPodHandler(Lcom/inmobi/media/c2;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/b70;->o0:Lcom/inmobi/media/c2;

    return-void
.end method

.method public setAdType(Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/b70;->j0:Ljava/lang/String;

    return-void
.end method

.method public final setAllowAutoRedirection(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/inmobi/media/b70;->n0:Z

    return-void
.end method

.method public final setAndUpdateViewState(Ljava/lang/String;)V
    .locals 5

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setAndUpdateViewState "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iput-object p1, p0, Lcom/inmobi/media/b70;->B:Ljava/lang/String;

    .line 3
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p0, Lcom/inmobi/media/b70;->B:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "set state:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    :cond_1
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->f(Ljava/lang/String;)V

    return-void
.end method

.method public final setBackButtonDisabled(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/inmobi/media/b70;->M:Z

    return-void
.end method

.method public final setBannerHolderActivity(Ljava/lang/ref/WeakReference;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/b70;->v:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public final setBeaconUrl(Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/b70;->O0:Ljava/lang/String;

    return-void
.end method

.method public final setBlobProvider(Lcom/inmobi/media/x7;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setBlobProvider "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iput-object p1, p0, Lcom/inmobi/media/b70;->l0:Lcom/inmobi/media/x7;

    return-void
.end method

.method public final setCloseAssetArea(Lcom/inmobi/media/gn0;)V
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->Z0:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lcom/inmobi/media/ba;->a(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    return-void

    .line 2
    :cond_1
    :goto_0
    new-instance v0, Lcom/inmobi/media/gn0;

    .line 3
    iget v1, p1, Lcom/inmobi/media/gn0;->b:I

    .line 4
    iget p1, p1, Lcom/inmobi/media/gn0;->c:I

    const/4 v2, 0x0

    .line 5
    invoke-direct {v0, v2, v1, p1, v2}, Lcom/inmobi/media/gn0;-><init>(IIII)V

    iput-object v0, p0, Lcom/inmobi/media/b70;->h1:Lcom/inmobi/media/gn0;

    return-void
.end method

.method public final setConfiguredArea(J)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p1

    int-to-long p1, p1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-long v0, v0

    mul-long/2addr p1, v0

    iput-wide p1, p0, Lcom/inmobi/media/b70;->u0:J

    return-void
.end method

.method public final setContentURL(Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/b70;->s0:Ljava/lang/String;

    return-void
.end method

.method public final setContextualDataHandler(Lcom/inmobi/media/yb;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/b70;->a1:Lcom/inmobi/media/yb;

    return-void
.end method

.method public setCreativeId(Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/b70;->c0:Ljava/lang/String;

    return-void
.end method

.method public final setDisableBackButton(Z)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setDisableBackButton "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iput-boolean p1, p0, Lcom/inmobi/media/b70;->M:Z

    return-void
.end method

.method public final setEmbeddedBrowserJsCallbacks(Lcom/inmobi/media/re;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/b70;->G0:Lcom/inmobi/media/re;

    return-void
.end method

.method public final setEnableNativeGestures(Z)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "enableNativeGestures "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->n:Z

    .line 3
    iput-boolean p1, p0, Lcom/inmobi/media/b70;->n:Z

    if-eqz p1, :cond_1

    if-nez v0, :cond_1

    .line 4
    iget-object p1, p0, Lcom/inmobi/media/b70;->A0:Lcom/inmobi/media/at;

    if-nez p1, :cond_2

    .line 5
    new-instance p1, Lcom/inmobi/media/at;

    invoke-direct {p1, p0}, Lcom/inmobi/media/at;-><init>(Lcom/inmobi/media/b70;)V

    iput-object p1, p0, Lcom/inmobi/media/b70;->A0:Lcom/inmobi/media/at;

    return-void

    :cond_1
    if-nez p1, :cond_2

    if-eqz v0, :cond_2

    const/4 p1, 0x0

    .line 6
    iput-object p1, p0, Lcom/inmobi/media/b70;->A0:Lcom/inmobi/media/at;

    :cond_2
    return-void
.end method

.method public final setEnableTouchBeginCallback(Z)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setEnableTouchBeginCallback "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iput-boolean p1, p0, Lcom/inmobi/media/b70;->p:Z

    return-void
.end method

.method public final setEnableTouchEndCallback(Z)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setEnableTouchEndCallback "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iput-boolean p1, p0, Lcom/inmobi/media/b70;->o:Z

    return-void
.end method

.method public setExitAnimation(I)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setExitAnimation "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iput p1, p0, Lcom/inmobi/media/b70;->V:I

    return-void
.end method

.method public final setExposureTracker(Lcom/inmobi/media/a1;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/b70;->N0:Lcom/inmobi/media/a1;

    return-void
.end method

.method public setFriendlyViews(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Lcom/iab/omid/library/inmobi/adsession/FriendlyObstructionPurpose;",
            ">;)V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/b70;->k0:Ljava/util/Map;

    return-void
.end method

.method public setFullScreenActivityContext(Landroid/app/Activity;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setFullScreenActivityContext "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/inmobi/media/b70;->u:Ljava/lang/ref/WeakReference;

    .line 3
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getDeferOrientation()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->e()V

    goto :goto_0

    .line 6
    :cond_1
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->Z()V

    .line 7
    :goto_0
    iget-boolean v0, p0, Lcom/inmobi/media/b70;->e:Z

    if-nez v0, :cond_3

    if-eqz p1, :cond_3

    .line 9
    iget-object v0, p0, Lcom/inmobi/media/b70;->Q0:Lcom/inmobi/media/in0;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/inmobi/media/in0;->a()V

    .line 10
    :cond_2
    new-instance v0, Lcom/inmobi/media/in0;

    iget-object v1, p0, Lcom/inmobi/media/b70;->U0:Lcom/inmobi/media/a70;

    iget-object v2, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    invoke-direct {v0, p1, v1, v2}, Lcom/inmobi/media/in0;-><init>(Landroid/app/Activity;Lcom/inmobi/media/fn0;Lcom/inmobi/media/am;)V

    iput-object v0, p0, Lcom/inmobi/media/b70;->Q0:Lcom/inmobi/media/in0;

    :cond_3
    return-void
.end method

.method public final setImmersiveMode(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/inmobi/media/b70;->Z0:Z

    return-void
.end method

.method public setImpressionId(Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/b70;->d:Ljava/lang/String;

    return-void
.end method

.method public final setInAppActivityBrowserClientListener(Lcom/inmobi/media/sk;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/b70;->e1:Lcom/inmobi/media/sk;

    return-void
.end method

.method public final setLandingPageTelemetryControlInfoOnWebViewClient(Lcom/inmobi/media/gq;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->F0:Lcom/inmobi/media/te;

    if-eqz v0, :cond_0

    .line 2
    iput-object p1, v0, Lcom/inmobi/media/te;->k:Lcom/inmobi/media/gq;

    .line 4
    new-instance v1, Lcom/inmobi/media/eq;

    invoke-direct {v1, p1, v0}, Lcom/inmobi/media/eq;-><init>(Lcom/inmobi/media/gq;Lcom/inmobi/media/te;)V

    .line 5
    iput-object v1, v0, Lcom/inmobi/media/te;->l:Lcom/inmobi/media/eq;

    :cond_0
    return-void
.end method

.method public final setLandingScheme(Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/b70;->f:Ljava/lang/String;

    return-void
.end method

.method public final setMCreativeType(Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/b70;->H0:Ljava/lang/String;

    return-void
.end method

.method public final setMImpressionMinPercentageViewed(I)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/inmobi/media/b70;->z0:I

    return-void
.end method

.method public final setMImpressionMinTimeViewed(I)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/inmobi/media/b70;->y0:I

    return-void
.end method

.method public final setMViewableAd(Lcom/inmobi/media/ql0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/b70;->p0:Lcom/inmobi/media/ql0;

    return-void
.end method

.method public final setMarkupTypeAdUnit(Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/b70;->V0:Ljava/lang/String;

    return-void
.end method

.method public final setOrientationProperties(Lcom/inmobi/media/yz;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/b70;->I0:Lcom/inmobi/media/yz;

    return-void
.end method

.method public final setPingAckListener(Lcom/inmobi/media/a10;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/b70;->q:Lcom/inmobi/media/a10;

    return-void
.end method

.method public final setPingManager(Lcom/inmobi/media/d10;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/b70;->h0:Lcom/inmobi/media/d10;

    return-void
.end method

.method public final setPlacementId(J)V
    .locals 0

    .line 1
    iput-wide p1, p0, Lcom/inmobi/media/b70;->b0:J

    return-void
.end method

.method public final setPreloadView(Z)V
    .locals 0

    return-void
.end method

.method public setReferenceContainer(Lcom/inmobi/media/j0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/b70;->m0:Lcom/inmobi/media/j0;

    return-void
.end method

.method public final setRenderViewEventListener(Lcom/inmobi/media/d70;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setRenderViewEventListener "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iput-object p1, p0, Lcom/inmobi/media/b70;->x:Lcom/inmobi/media/d70;

    return-void
.end method

.method public final setRenderViewTelemetry(Lcom/inmobi/media/l70;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/b70;->f0:Lcom/inmobi/media/l70;

    return-void
.end method

.method public final setScrollable(Z)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setScrollable "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-virtual {p0, p1}, Landroid/webkit/WebView;->setScrollContainer(Z)V

    .line 3
    invoke-virtual {p0, p1}, Landroid/view/View;->setVerticalScrollBarEnabled(Z)V

    .line 4
    invoke-virtual {p0, p1}, Landroid/view/View;->setHorizontalScrollBarEnabled(Z)V

    return-void
.end method

.method public final setShouldFireLandingPageBeacons(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/inmobi/media/b70;->P0:Z

    return-void
.end method

.method public setTelemetryManagerMap(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/inmobi/media/x3;",
            ">;)V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/b70;->S0:Ljava/util/Map;

    return-void
.end method

.method public final setUnloaded(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/inmobi/media/b70;->R0:Z

    return-void
.end method

.method public final setUseCustomClose(Z)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setUseCustomClose "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iput-boolean p1, p0, Lcom/inmobi/media/b70;->I:Z

    return-void
.end method

.method public setViewTouchTimestamp(J)V
    .locals 0

    .line 1
    iput-wide p1, p0, Lcom/inmobi/media/b70;->g:J

    return-void
.end method

.method public final setWatermark(Lcom/inmobi/ads/WatermarkData;)V
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getWatermarkEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3
    invoke-virtual {p1}, Lcom/inmobi/ads/WatermarkData;->getWatermarkBase64EncodedString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 4
    invoke-static {v0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    iget-object v1, p0, Lcom/inmobi/media/b70;->d0:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_0

    .line 9
    iget-object v1, p0, Lcom/inmobi/media/b70;->d0:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 10
    new-instance v1, Lcom/inmobi/media/b70$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, v0, p1}, Lcom/inmobi/media/b70$$ExternalSyntheticLambda8;-><init>(Lcom/inmobi/media/b70;[BLcom/inmobi/ads/WatermarkData;)V

    iput-object v1, p0, Lcom/inmobi/media/b70;->e0:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    .line 21
    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    iget-object v0, p0, Lcom/inmobi/media/b70;->e0:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void

    .line 23
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p1, :cond_2

    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "Watermark layout listener already set; ignoring duplicate setWatermark call"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 26
    :cond_1
    iget-object p1, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz p1, :cond_2

    sget-object v0, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "Watermark disabled from config. ignoring..."

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public final stopLoading()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "stopLoading "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->O:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    .line 3
    invoke-super {p0}, Landroid/webkit/WebView;->stopLoading()V

    :cond_1
    return-void
.end method

.method public final t()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fireBackButtonPressedEvent "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->N:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 3
    const-string v1, "broadcastEvent(\'backButtonPressed\')"

    invoke-virtual {p0, v0, v1}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final u()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fireClickTrackers "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->a1:Lcom/inmobi/media/yb;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/inmobi/media/yb;->f()V

    .line 3
    :cond_1
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->y()V

    .line 4
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getListener()Lcom/inmobi/media/d70;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/inmobi/media/d70;->b(Lcom/inmobi/media/b70;)V

    return-void
.end method

.method public final v()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fireEvent "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " 2"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public w()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fireImpression "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/b70;->H0:Ljava/lang/String;

    const-string v1, "video"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/inmobi/media/b70;->H0:Ljava/lang/String;

    const-string v1, "audio"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 5
    :cond_1
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->H()V

    .line 6
    const-string v0, "window.imraidview.impressionRendered();"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    .line 7
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getListener()Lcom/inmobi/media/d70;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/inmobi/media/d70;->c(Lcom/inmobi/media/b70;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final x()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fireIncentCompleted "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "window.imraidview.broadcastEvent(\'incentCompleted\',"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ");"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4
    invoke-virtual {p0, v0}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void
.end method

.method public final y()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fireOnUserInteraction "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    const-string v0, "window.imraidview.onUserInteraction();"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void
.end method

.method public final z()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "firePopupBlockedEvent "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    const-string v0, "window.mraidview.popupBlocked(\'popupBlocked\')"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void
.end method
