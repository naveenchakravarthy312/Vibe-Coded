.class public final Lcom/inmobi/media/j5;
.super Lcom/inmobi/media/pd;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final b:Landroid/content/Context;

.field public final c:J

.field public final d:I

.field public final e:Ljava/lang/String;

.field public final f:Landroid/app/ActivityManager;

.field public final g:Lcom/inmobi/media/lp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/inmobi/media/qd;JI)V
    .locals 0

    .line 1
    invoke-direct {p0, p2}, Lcom/inmobi/media/pd;-><init>(Lcom/inmobi/media/qd;)V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/j5;->b:Landroid/content/Context;

    .line 4
    iput-wide p3, p0, Lcom/inmobi/media/j5;->c:J

    .line 5
    iput p5, p0, Lcom/inmobi/media/j5;->d:I

    .line 8
    const-string p2, "j5"

    iput-object p2, p0, Lcom/inmobi/media/j5;->e:Ljava/lang/String;

    .line 10
    const-string p2, "activity"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p2, Landroid/app/ActivityManager;

    iput-object p2, p0, Lcom/inmobi/media/j5;->f:Landroid/app/ActivityManager;

    .line 11
    sget-object p2, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string p2, "appClose"

    invoke-static {p1, p2}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p1

    iput-object p1, p0, Lcom/inmobi/media/j5;->g:Lcom/inmobi/media/lp;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    .line 1
    new-instance v0, Lcom/inmobi/media/i5;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/inmobi/media/i5;-><init>(Lcom/inmobi/media/j5;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0}, Lcom/inmobi/media/sg0;->a(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public final b()V
    .locals 0

    return-void
.end method
