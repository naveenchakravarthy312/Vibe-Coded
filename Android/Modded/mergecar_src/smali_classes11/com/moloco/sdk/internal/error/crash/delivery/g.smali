.class public final Lcom/moloco/sdk/internal/error/crash/delivery/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/moloco/sdk/internal/error/crash/delivery/f;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moloco/sdk/internal/error/crash/delivery/g$b;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSendPendingCrashReportsUseCase.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SendPendingCrashReportsUseCase.kt\ncom/moloco/sdk/internal/error/crash/delivery/SendPendingCrashReportsUseCaseImpl\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,198:1\n1#2:199\n*E\n"
.end annotation


# static fields
.field public static final k:Lcom/moloco/sdk/internal/error/crash/delivery/g$b;

.field public static final l:I = 0x0

.field public static final m:Ljava/lang/String; = "SendPendingCrashReports"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final n:J = 0xea60L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final o:J = 0x64L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final p:Ljava/lang/String; = "tags"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final q:Ljava/lang/String; = "extra"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field public final d:Lcom/moloco/sdk/internal/error/crash/data/a;

.field public final e:Lcom/moloco/sdk/internal/error/crash/data/network/a;

.field public final f:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final g:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public final h:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public final i:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lcom/moloco/sdk/internal/error/crash/m;",
            ">;"
        }
    .end annotation
.end field

.field public final j:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Lcom/moloco/sdk/internal/error/crash/delivery/e;",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/moloco/sdk/internal/error/crash/delivery/g$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/moloco/sdk/internal/error/crash/delivery/g$b;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/moloco/sdk/internal/error/crash/delivery/g;->k:Lcom/moloco/sdk/internal/error/crash/delivery/g$b;

    return-void
.end method

.method public constructor <init>(Lcom/moloco/sdk/internal/error/crash/data/a;Lcom/moloco/sdk/internal/error/crash/data/network/a;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/moloco/sdk/internal/error/crash/data/a;",
            "Lcom/moloco/sdk/internal/error/crash/data/network/a;",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lcom/moloco/sdk/internal/error/crash/m;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Lcom/moloco/sdk/internal/error/crash/delivery/e;",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "repository"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "networkDataSource"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "currentAppVersionProvider"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "nowMillis"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "isNetworkAvailable"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tunables"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "outcomeListener"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/moloco/sdk/internal/error/crash/delivery/g;->d:Lcom/moloco/sdk/internal/error/crash/data/a;

    .line 3
    iput-object p2, p0, Lcom/moloco/sdk/internal/error/crash/delivery/g;->e:Lcom/moloco/sdk/internal/error/crash/data/network/a;

    .line 4
    iput-object p3, p0, Lcom/moloco/sdk/internal/error/crash/delivery/g;->f:Lkotlin/jvm/functions/Function0;

    .line 5
    iput-object p4, p0, Lcom/moloco/sdk/internal/error/crash/delivery/g;->g:Lkotlin/jvm/functions/Function0;

    .line 12
    iput-object p5, p0, Lcom/moloco/sdk/internal/error/crash/delivery/g;->h:Lkotlin/jvm/functions/Function0;

    .line 14
    iput-object p6, p0, Lcom/moloco/sdk/internal/error/crash/delivery/g;->i:Lkotlin/jvm/functions/Function0;

    .line 16
    iput-object p7, p0, Lcom/moloco/sdk/internal/error/crash/delivery/g;->j:Lkotlin/jvm/functions/Function2;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/moloco/sdk/internal/error/crash/data/a;Lcom/moloco/sdk/internal/error/crash/data/network/a;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 8

    and-int/lit8 v0, p8, 0x8

    if-eqz v0, :cond_0

    .line 17
    sget-object p4, Lcom/moloco/sdk/internal/error/crash/delivery/g$a;->a:Lcom/moloco/sdk/internal/error/crash/delivery/g$a;

    :cond_0
    move-object v4, p4

    and-int/lit8 p4, p8, 0x10

    if-eqz p4, :cond_1

    .line 24
    new-instance p5, Lcom/moloco/sdk/internal/error/crash/delivery/g$$ExternalSyntheticLambda0;

    invoke-direct {p5}, Lcom/moloco/sdk/internal/error/crash/delivery/g$$ExternalSyntheticLambda0;-><init>()V

    :cond_1
    move-object v5, p5

    and-int/lit8 p4, p8, 0x20

    if-eqz p4, :cond_2

    .line 26
    new-instance p6, Lcom/moloco/sdk/internal/error/crash/delivery/g$$ExternalSyntheticLambda1;

    invoke-direct {p6}, Lcom/moloco/sdk/internal/error/crash/delivery/g$$ExternalSyntheticLambda1;-><init>()V

    :cond_2
    move-object v6, p6

    and-int/lit8 p4, p8, 0x40

    if-eqz p4, :cond_3

    .line 28
    new-instance p4, Lcom/moloco/sdk/internal/error/crash/delivery/g$$ExternalSyntheticLambda2;

    invoke-direct {p4}, Lcom/moloco/sdk/internal/error/crash/delivery/g$$ExternalSyntheticLambda2;-><init>()V

    move-object v7, p4

    goto :goto_0

    :cond_3
    move-object v7, p7

    :goto_0
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 29
    invoke-direct/range {v0 .. v7}, Lcom/moloco/sdk/internal/error/crash/delivery/g;-><init>(Lcom/moloco/sdk/internal/error/crash/data/a;Lcom/moloco/sdk/internal/error/crash/data/network/a;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;)V

    return-void
.end method

.method public static final synthetic a(Lcom/moloco/sdk/internal/error/crash/delivery/g;JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 2
    invoke-virtual {p0, p1, p2, p3}, Lcom/moloco/sdk/internal/error/crash/delivery/g;->a(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final a(Lcom/moloco/sdk/internal/error/crash/delivery/e;Ljava/lang/String;)Lkotlin/Unit;
    .locals 1

    const-string v0, "<unused var>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static final b()Lcom/moloco/sdk/internal/error/crash/m;
    .locals 1

    .line 1
    sget-object v0, Lcom/moloco/sdk/internal/error/crash/m;->h:Lcom/moloco/sdk/internal/error/crash/m$a;

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/error/crash/m$a;->a()Lcom/moloco/sdk/internal/error/crash/m;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public a(JLjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/moloco/sdk/internal/error/crash/delivery/e;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p4, Lcom/moloco/sdk/internal/error/crash/delivery/g$e;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Lcom/moloco/sdk/internal/error/crash/delivery/g$e;

    iget v1, v0, Lcom/moloco/sdk/internal/error/crash/delivery/g$e;->e:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/moloco/sdk/internal/error/crash/delivery/g$e;->e:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/delivery/g$e;

    invoke-direct {v0, p0, p4}, Lcom/moloco/sdk/internal/error/crash/delivery/g$e;-><init>(Lcom/moloco/sdk/internal/error/crash/delivery/g;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p4, v0, Lcom/moloco/sdk/internal/error/crash/delivery/g$e;->c:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 4
    iget v2, v0, Lcom/moloco/sdk/internal/error/crash/delivery/g$e;->e:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p1, v0, Lcom/moloco/sdk/internal/error/crash/delivery/g$e;->b:Ljava/lang/Object;

    move-object p3, p1

    check-cast p3, Ljava/lang/String;

    iget-object p1, v0, Lcom/moloco/sdk/internal/error/crash/delivery/g$e;->a:Ljava/lang/Object;

    check-cast p1, Lcom/moloco/sdk/internal/error/crash/delivery/g;

    invoke-static {p4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 5
    iput-object p0, v0, Lcom/moloco/sdk/internal/error/crash/delivery/g$e;->a:Ljava/lang/Object;

    iput-object p3, v0, Lcom/moloco/sdk/internal/error/crash/delivery/g$e;->b:Ljava/lang/Object;

    iput v3, v0, Lcom/moloco/sdk/internal/error/crash/delivery/g$e;->e:I

    invoke-virtual {p0, p1, p2, v0}, Lcom/moloco/sdk/internal/error/crash/delivery/g;->a(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p4

    if-ne p4, v1, :cond_3

    return-object v1

    :cond_3
    move-object p1, p0

    .line 6
    :goto_1
    move-object p2, p4

    check-cast p2, Lcom/moloco/sdk/internal/error/crash/delivery/e;

    .line 7
    iget-object p1, p1, Lcom/moloco/sdk/internal/error/crash/delivery/g;->j:Lkotlin/jvm/functions/Function2;

    invoke-interface {p1, p2, p3}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p4
.end method

.method public final a(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/moloco/sdk/internal/error/crash/delivery/e;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p3

    instance-of v2, v0, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;

    if-eqz v2, :cond_0

    move-object v2, v0

    check-cast v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;

    iget v3, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->f:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->f:I

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;

    invoke-direct {v2, v1, v0}, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;-><init>(Lcom/moloco/sdk/internal/error/crash/delivery/g;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v8, v2

    iget-object v0, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->d:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    .line 8
    iget v3, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->f:I

    const/4 v4, 0x1

    const/4 v5, 0x0

    packed-switch v3, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_a

    :pswitch_1
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_8

    :pswitch_2
    iget-wide v2, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->c:J

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_7

    :pswitch_3
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_5

    :pswitch_4
    iget-wide v3, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->c:J

    iget-object v6, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->b:Ljava/lang/Object;

    check-cast v6, Lcom/moloco/sdk/internal/error/crash/model/k;

    iget-object v7, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->a:Ljava/lang/Object;

    check-cast v7, Lcom/moloco/sdk/internal/error/crash/delivery/g;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    :pswitch_5
    iget-object v2, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_2

    :pswitch_6
    iget-wide v6, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->c:J

    iget-object v3, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->a:Ljava/lang/Object;

    check-cast v3, Lcom/moloco/sdk/internal/error/crash/delivery/g;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :pswitch_7
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 9
    iget-object v0, v1, Lcom/moloco/sdk/internal/error/crash/delivery/g;->g:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    .line 10
    iget-object v0, v1, Lcom/moloco/sdk/internal/error/crash/delivery/g;->d:Lcom/moloco/sdk/internal/error/crash/data/a;

    iput-object v1, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->a:Ljava/lang/Object;

    iput-wide v6, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->c:J

    iput v4, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->f:I

    move-wide/from16 v9, p1

    invoke-interface {v0, v9, v10, v8}, Lcom/moloco/sdk/internal/error/crash/data/a;->f(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_1

    goto/16 :goto_9

    :cond_1
    move-object v3, v1

    .line 11
    :goto_1
    move-object v9, v0

    check-cast v9, Lcom/moloco/sdk/internal/error/crash/model/k;

    if-nez v9, :cond_2

    .line 12
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/delivery/e$b;

    const-string v2, "missing"

    invoke-direct {v0, v2}, Lcom/moloco/sdk/internal/error/crash/delivery/e$b;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 14
    :cond_2
    invoke-virtual {v3, v9, v6, v7}, Lcom/moloco/sdk/internal/error/crash/delivery/g;->a(Lcom/moloco/sdk/internal/error/crash/model/k;J)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 15
    iget-object v3, v3, Lcom/moloco/sdk/internal/error/crash/delivery/g;->d:Lcom/moloco/sdk/internal/error/crash/data/a;

    invoke-virtual {v9}, Lcom/moloco/sdk/internal/error/crash/model/k;->f()J

    move-result-wide v4

    iput-object v0, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->a:Ljava/lang/Object;

    const/4 v6, 0x2

    iput v6, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->f:I

    invoke-interface {v3, v4, v5, v8}, Lcom/moloco/sdk/internal/error/crash/data/a;->c(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_3

    goto/16 :goto_9

    :cond_3
    move-object v2, v0

    .line 16
    :goto_2
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/delivery/e$b;

    invoke-direct {v0, v2}, Lcom/moloco/sdk/internal/error/crash/delivery/e$b;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 18
    :cond_4
    invoke-virtual {v9}, Lcom/moloco/sdk/internal/error/crash/model/k;->g()J

    move-result-wide v10

    cmp-long v0, v10, v6

    if-lez v0, :cond_5

    .line 20
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/delivery/e$c;

    invoke-virtual {v9}, Lcom/moloco/sdk/internal/error/crash/model/k;->g()J

    move-result-wide v2

    invoke-static {v2, v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/moloco/sdk/internal/error/crash/delivery/e$c;-><init>(Ljava/lang/Long;)V

    return-object v0

    .line 22
    :cond_5
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    iget-object v0, v3, Lcom/moloco/sdk/internal/error/crash/delivery/g;->h:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    sget-object v10, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_3
    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    move-object v0, v4

    :cond_6
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_7

    .line 24
    sget-object v10, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const/16 v15, 0xc

    const/16 v16, 0x0

    const-string v11, "SendPendingCrashReports"

    const-string v12, "Offline \u2014 deferring crash report delivery (no attempt consumed)"

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v10 .. v16}, Lcom/moloco/sdk/internal/MolocoLogger;->info$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V

    .line 25
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/delivery/e$c;

    invoke-direct {v0, v5}, Lcom/moloco/sdk/internal/error/crash/delivery/e$c;-><init>(Ljava/lang/Long;)V

    return-object v0

    .line 28
    :cond_7
    sget-object v0, Lcom/moloco/sdk/internal/error/crash/model/n;->a:Lcom/moloco/sdk/internal/error/crash/model/n;

    .line 29
    invoke-virtual {v9}, Lcom/moloco/sdk/internal/error/crash/model/k;->e()Ljava/lang/String;

    move-result-object v4

    .line 30
    invoke-virtual {v0, v6, v7}, Lcom/moloco/sdk/internal/error/crash/model/n;->a(J)Ljava/lang/String;

    move-result-object v10

    .line 31
    invoke-virtual {v3, v9}, Lcom/moloco/sdk/internal/error/crash/delivery/g;->a(Lcom/moloco/sdk/internal/error/crash/model/k;)Ljava/lang/String;

    move-result-object v11

    .line 32
    invoke-virtual {v0, v4, v10, v11}, Lcom/moloco/sdk/internal/error/crash/model/n;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v0

    .line 38
    iget-object v4, v3, Lcom/moloco/sdk/internal/error/crash/delivery/g;->e:Lcom/moloco/sdk/internal/error/crash/data/network/a;

    invoke-virtual {v9}, Lcom/moloco/sdk/internal/error/crash/model/k;->i()Ljava/lang/String;

    move-result-object v10

    iput-object v3, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->a:Ljava/lang/Object;

    iput-object v9, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->b:Ljava/lang/Object;

    iput-wide v6, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->c:J

    const/4 v11, 0x3

    iput v11, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->f:I

    invoke-interface {v4, v10, v0, v8}, Lcom/moloco/sdk/internal/error/crash/data/network/a;->a(Ljava/lang/String;[BLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_8

    goto/16 :goto_9

    :cond_8
    move-wide/from16 v17, v6

    move-object v7, v3

    move-wide/from16 v3, v17

    move-object v6, v9

    .line 39
    :goto_4
    check-cast v0, Lcom/moloco/sdk/internal/error/crash/data/network/c;

    .line 65
    instance-of v9, v0, Lcom/moloco/sdk/internal/error/crash/data/network/c$d;

    if-eqz v9, :cond_a

    .line 66
    iget-object v0, v7, Lcom/moloco/sdk/internal/error/crash/delivery/g;->d:Lcom/moloco/sdk/internal/error/crash/data/a;

    invoke-virtual {v6}, Lcom/moloco/sdk/internal/error/crash/model/k;->f()J

    move-result-wide v3

    iput-object v5, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->a:Ljava/lang/Object;

    iput-object v5, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->b:Ljava/lang/Object;

    const/4 v5, 0x4

    iput v5, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->f:I

    invoke-interface {v0, v3, v4, v8}, Lcom/moloco/sdk/internal/error/crash/data/a;->c(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_9

    goto/16 :goto_9

    .line 67
    :cond_9
    :goto_5
    sget-object v0, Lcom/moloco/sdk/internal/error/crash/delivery/e$a;->a:Lcom/moloco/sdk/internal/error/crash/delivery/e$a;

    goto/16 :goto_b

    .line 69
    :cond_a
    instance-of v9, v0, Lcom/moloco/sdk/internal/error/crash/data/network/c$b;

    if-eqz v9, :cond_d

    .line 73
    check-cast v0, Lcom/moloco/sdk/internal/error/crash/data/network/c$b;

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/error/crash/data/network/c$b;->a()Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    goto :goto_6

    :cond_b
    const-wide/32 v9, 0xea60

    :goto_6
    add-long/2addr v3, v9

    .line 74
    iget-object v0, v7, Lcom/moloco/sdk/internal/error/crash/delivery/g;->d:Lcom/moloco/sdk/internal/error/crash/data/a;

    invoke-virtual {v6}, Lcom/moloco/sdk/internal/error/crash/model/k;->f()J

    move-result-wide v6

    iput-object v5, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->a:Ljava/lang/Object;

    iput-object v5, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->b:Ljava/lang/Object;

    iput-wide v3, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->c:J

    const/4 v5, 0x5

    iput v5, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->f:I

    move-wide/from16 v17, v6

    move-wide v6, v3

    move-wide/from16 v4, v17

    move-object v3, v0

    invoke-interface/range {v3 .. v8}, Lcom/moloco/sdk/internal/error/crash/data/a;->a(JJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_c

    goto :goto_9

    :cond_c
    move-wide v2, v6

    .line 75
    :goto_7
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/delivery/e$c;

    invoke-static {v2, v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/moloco/sdk/internal/error/crash/delivery/e$c;-><init>(Ljava/lang/Long;)V

    goto :goto_b

    .line 77
    :cond_d
    instance-of v3, v0, Lcom/moloco/sdk/internal/error/crash/data/network/c$a;

    if-eqz v3, :cond_f

    .line 78
    iget-object v0, v7, Lcom/moloco/sdk/internal/error/crash/delivery/g;->d:Lcom/moloco/sdk/internal/error/crash/data/a;

    invoke-virtual {v6}, Lcom/moloco/sdk/internal/error/crash/model/k;->f()J

    move-result-wide v3

    iput-object v5, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->a:Ljava/lang/Object;

    iput-object v5, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->b:Ljava/lang/Object;

    const/4 v5, 0x6

    iput v5, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->f:I

    invoke-interface {v0, v3, v4, v8}, Lcom/moloco/sdk/internal/error/crash/data/a;->c(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_e

    goto :goto_9

    .line 79
    :cond_e
    :goto_8
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/delivery/e$b;

    const-string v2, "api_error"

    invoke-direct {v0, v2}, Lcom/moloco/sdk/internal/error/crash/delivery/e$b;-><init>(Ljava/lang/String;)V

    goto :goto_b

    .line 81
    :cond_f
    instance-of v0, v0, Lcom/moloco/sdk/internal/error/crash/data/network/c$c;

    if-eqz v0, :cond_11

    .line 84
    iget-object v0, v7, Lcom/moloco/sdk/internal/error/crash/delivery/g;->d:Lcom/moloco/sdk/internal/error/crash/data/a;

    invoke-virtual {v6}, Lcom/moloco/sdk/internal/error/crash/model/k;->f()J

    move-result-wide v3

    iput-object v5, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->a:Ljava/lang/Object;

    iput-object v5, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->b:Ljava/lang/Object;

    const/4 v6, 0x7

    iput v6, v8, Lcom/moloco/sdk/internal/error/crash/delivery/g$c;->f:I

    invoke-interface {v0, v3, v4, v8}, Lcom/moloco/sdk/internal/error/crash/data/a;->e(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_10

    :goto_9
    return-object v2

    .line 85
    :cond_10
    :goto_a
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/delivery/e$c;

    invoke-direct {v0, v5}, Lcom/moloco/sdk/internal/error/crash/delivery/e$c;-><init>(Ljava/lang/Long;)V

    :goto_b
    return-object v0

    .line 86
    :cond_11
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public a(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "+",
            "Lcom/moloco/sdk/internal/error/crash/delivery/e;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    instance-of v2, v1, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;

    iget v3, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->j:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->j:I

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;

    invoke-direct {v2, v0, v1}, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;-><init>(Lcom/moloco/sdk/internal/error/crash/delivery/g;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v1, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 87
    iget v4, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->j:I

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v4, :cond_4

    if-eq v4, v7, :cond_3

    if-eq v4, v6, :cond_2

    if-ne v4, v5, :cond_1

    iget v4, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->f:I

    iget-object v7, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->e:Ljava/lang/Object;

    check-cast v7, Ljava/util/Iterator;

    iget-object v8, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->d:Ljava/lang/Object;

    check-cast v8, Ljava/util/List;

    iget-object v9, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->c:Ljava/lang/Object;

    check-cast v9, Ljava/util/List;

    iget-object v10, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->b:Ljava/lang/Object;

    check-cast v10, Ljava/lang/String;

    iget-object v11, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->a:Ljava/lang/Object;

    check-cast v11, Lcom/moloco/sdk/internal/error/crash/delivery/g;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, v10

    move-object v10, v7

    move-object v7, v1

    move-object v1, v9

    move-object v9, v8

    move-object v8, v11

    goto/16 :goto_2

    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2
    iget v4, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->g:I

    iget v7, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->f:I

    iget-object v8, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->e:Ljava/lang/Object;

    check-cast v8, Ljava/util/Iterator;

    iget-object v9, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->d:Ljava/lang/Object;

    check-cast v9, Ljava/util/List;

    iget-object v10, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->c:Ljava/lang/Object;

    check-cast v10, Ljava/util/List;

    iget-object v11, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->b:Ljava/lang/Object;

    check-cast v11, Ljava/lang/String;

    iget-object v12, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->a:Ljava/lang/Object;

    check-cast v12, Lcom/moloco/sdk/internal/error/crash/delivery/g;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move/from16 v21, v7

    move v7, v4

    move/from16 v4, v21

    move-object/from16 v21, v12

    move-object v12, v8

    move-object/from16 v8, v21

    goto/16 :goto_3

    :cond_3
    iget-object v4, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->b:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v7, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->a:Ljava/lang/Object;

    check-cast v7, Lcom/moloco/sdk/internal/error/crash/delivery/g;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_4
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 88
    iget-object v1, v0, Lcom/moloco/sdk/internal/error/crash/delivery/g;->d:Lcom/moloco/sdk/internal/error/crash/data/a;

    iget-object v4, v0, Lcom/moloco/sdk/internal/error/crash/delivery/g;->g:Lkotlin/jvm/functions/Function0;

    invoke-interface {v4}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v8

    iput-object v0, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->a:Ljava/lang/Object;

    move-object/from16 v4, p1

    iput-object v4, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->b:Ljava/lang/Object;

    iput v7, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->j:I

    invoke-interface {v1, v8, v9, v2}, Lcom/moloco/sdk/internal/error/crash/data/a;->d(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v3, :cond_5

    goto/16 :goto_4

    :cond_5
    move-object v7, v0

    .line 89
    :goto_1
    check-cast v1, Ljava/util/List;

    .line 91
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 92
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    const/4 v10, 0x0

    move-object/from16 v21, v7

    move-object v7, v4

    move v4, v10

    move-object v10, v9

    move-object v9, v8

    move-object/from16 v8, v21

    :goto_2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_9

    add-int/lit8 v11, v4, 0x1

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/moloco/sdk/internal/error/crash/model/k;

    .line 93
    invoke-virtual {v12}, Lcom/moloco/sdk/internal/error/crash/model/k;->f()J

    move-result-wide v12

    iput-object v8, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->a:Ljava/lang/Object;

    iput-object v7, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->b:Ljava/lang/Object;

    iput-object v1, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->c:Ljava/lang/Object;

    iput-object v9, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->d:Ljava/lang/Object;

    iput-object v10, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->e:Ljava/lang/Object;

    iput v11, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->f:I

    iput v4, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->g:I

    iput v6, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->j:I

    invoke-virtual {v8, v12, v13, v7, v2}, Lcom/moloco/sdk/internal/error/crash/delivery/g;->a(JLjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v12

    if-ne v12, v3, :cond_6

    goto :goto_4

    :cond_6
    move-object/from16 v21, v10

    move-object v10, v1

    move-object v1, v12

    move-object/from16 v12, v21

    move-object/from16 v21, v7

    move v7, v4

    move v4, v11

    move-object/from16 v11, v21

    .line 94
    :goto_3
    check-cast v1, Lcom/moloco/sdk/internal/error/crash/delivery/e;

    .line 99
    invoke-interface {v9, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 100
    instance-of v13, v1, Lcom/moloco/sdk/internal/error/crash/delivery/e$c;

    if-eqz v13, :cond_7

    check-cast v1, Lcom/moloco/sdk/internal/error/crash/delivery/e$c;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/error/crash/delivery/e$c;->a()Ljava/lang/Long;

    move-result-object v13

    if-eqz v13, :cond_7

    .line 104
    sget-object v14, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "sendAllPending stopped early \u2014 rate limited (notBeforeMs="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/error/crash/delivery/e$c;->a()Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x29

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    const/16 v19, 0xc

    const/16 v20, 0x0

    const-string v15, "SendPendingCrashReports"

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v14 .. v20}, Lcom/moloco/sdk/internal/MolocoLogger;->info$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V

    return-object v9

    .line 107
    :cond_7
    invoke-static {v10}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v1

    if-ge v7, v1, :cond_8

    .line 109
    iput-object v8, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->a:Ljava/lang/Object;

    iput-object v11, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->b:Ljava/lang/Object;

    iput-object v10, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->c:Ljava/lang/Object;

    iput-object v9, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->d:Ljava/lang/Object;

    iput-object v12, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->e:Ljava/lang/Object;

    iput v4, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->f:I

    iput v5, v2, Lcom/moloco/sdk/internal/error/crash/delivery/g$d;->j:I

    const-wide/16 v13, 0x64

    invoke-static {v13, v14, v2}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v3, :cond_8

    :goto_4
    return-object v3

    :cond_8
    move-object v1, v10

    move-object v7, v11

    move-object v10, v12

    goto/16 :goto_2

    :cond_9
    return-object v9
.end method

.method public final a(Lcom/moloco/sdk/internal/error/crash/model/k;)Ljava/lang/String;
    .locals 8

    const-string v0, "extra"

    const-string v1, "tags"

    .line 117
    iget-object v2, p0, Lcom/moloco/sdk/internal/error/crash/delivery/g;->f:Lkotlin/jvm/functions/Function0;

    invoke-interface {v2}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 118
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/error/crash/model/k;->b()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 119
    :goto_0
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/error/crash/model/k;->h()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 122
    :cond_1
    :try_start_0
    sget-object v2, Lkotlinx/serialization/json/Json;->Default:Lkotlinx/serialization/json/Json$Default;

    invoke-virtual {p1}, Lcom/moloco/sdk/internal/error/crash/model/k;->h()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lkotlinx/serialization/json/Json$Default;->parseToJsonElement(Ljava/lang/String;)Lkotlinx/serialization/json/JsonElement;

    move-result-object v2

    invoke-static {v2}, Lkotlinx/serialization/json/JsonElementKt;->getJsonObject(Lkotlinx/serialization/json/JsonElement;)Lkotlinx/serialization/json/JsonObject;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/MapsKt;->toMutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v2

    .line 123
    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlinx/serialization/json/JsonElement;

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    invoke-static {v3}, Lkotlinx/serialization/json/JsonElementKt;->getJsonObject(Lkotlinx/serialization/json/JsonElement;)Lkotlinx/serialization/json/JsonObject;

    move-result-object v3

    goto :goto_1

    :cond_2
    move-object v3, v4

    .line 124
    :goto_1
    invoke-virtual {p0, v3}, Lcom/moloco/sdk/internal/error/crash/delivery/g;->a(Lkotlinx/serialization/json/JsonObject;)Lkotlinx/serialization/json/JsonObject;

    move-result-object v3

    invoke-static {v3}, Lkotlin/collections/MapsKt;->toMutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v3

    .line 125
    const-string v5, "appVersionMismatch"

    const-string v6, "true"

    invoke-static {v6}, Lkotlinx/serialization/json/JsonElementKt;->JsonPrimitive(Ljava/lang/String;)Lkotlinx/serialization/json/JsonPrimitive;

    move-result-object v6

    invoke-interface {v3, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    new-instance v5, Lkotlinx/serialization/json/JsonObject;

    invoke-direct {v5, v3}, Lkotlinx/serialization/json/JsonObject;-><init>(Ljava/util/Map;)V

    invoke-interface {v2, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/serialization/json/JsonElement;

    if-eqz v1, :cond_3

    invoke-static {v1}, Lkotlinx/serialization/json/JsonElementKt;->getJsonObject(Lkotlinx/serialization/json/JsonElement;)Lkotlinx/serialization/json/JsonObject;

    move-result-object v4

    .line 128
    :cond_3
    invoke-virtual {p0, v4}, Lcom/moloco/sdk/internal/error/crash/delivery/g;->a(Lkotlinx/serialization/json/JsonObject;)Lkotlinx/serialization/json/JsonObject;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/MapsKt;->toMutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    .line 129
    const-string v3, "crashFromOlderAppVersion"

    invoke-virtual {p1}, Lcom/moloco/sdk/internal/error/crash/model/k;->b()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lkotlinx/serialization/json/JsonElementKt;->JsonPrimitive(Ljava/lang/String;)Lkotlinx/serialization/json/JsonPrimitive;

    move-result-object v4

    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    new-instance v3, Lkotlinx/serialization/json/JsonObject;

    invoke-direct {v3, v1}, Lkotlinx/serialization/json/JsonObject;-><init>(Ljava/util/Map;)V

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    new-instance v0, Lkotlinx/serialization/json/JsonObject;

    invoke-direct {v0, v2}, Lkotlinx/serialization/json/JsonObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v0}, Lkotlinx/serialization/json/JsonObject;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception v0

    move-object v4, v0

    .line 133
    sget-object v1, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const/16 v6, 0x8

    const/4 v7, 0x0

    const-string v2, "SendPendingCrashReports"

    const-string v3, "appVersionMismatch patch failed, sending unpatched report"

    const/4 v5, 0x0

    invoke-static/range {v1 .. v7}, Lcom/moloco/sdk/internal/MolocoLogger;->error$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V

    .line 134
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/error/crash/model/k;->h()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final a(Lcom/moloco/sdk/internal/error/crash/model/k;J)Ljava/lang/String;
    .locals 5

    .line 110
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/delivery/g;->i:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/moloco/sdk/internal/error/crash/m;

    .line 112
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/error/crash/model/k;->i()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p1, "bad_url"

    return-object p1

    .line 113
    :cond_0
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/error/crash/model/k;->a()I

    move-result v1

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/error/crash/m;->k()I

    move-result v2

    if-lt v1, v2, :cond_1

    .line 114
    const-string p1, "max_attempts"

    return-object p1

    .line 115
    :cond_1
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/error/crash/model/k;->d()J

    move-result-wide v1

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/error/crash/m;->o()J

    move-result-wide v3

    sub-long/2addr p2, v3

    cmp-long p1, v1, p2

    if-gez p1, :cond_2

    .line 116
    const-string p1, "expired"

    return-object p1

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method public final a(Lkotlinx/serialization/json/JsonObject;)Lkotlinx/serialization/json/JsonObject;
    .locals 1

    if-nez p1, :cond_0

    .line 135
    new-instance p1, Lkotlinx/serialization/json/JsonObject;

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    invoke-direct {p1, v0}, Lkotlinx/serialization/json/JsonObject;-><init>(Ljava/util/Map;)V

    :cond_0
    return-object p1
.end method
