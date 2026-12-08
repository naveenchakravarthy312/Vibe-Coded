.class public final Lcom/moloco/sdk/internal/publisher/n;
.super Lcom/moloco/sdk/publisher/Banner;
.source "SourceFile"

# interfaces
.implements Lcom/moloco/sdk/internal/publisher/s;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moloco/sdk/internal/publisher/n$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<",
        "L::Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/x;",
        ">",
        "Lcom/moloco/sdk/publisher/Banner;",
        "Lcom/moloco/sdk/internal/publisher/s;"
    }
.end annotation


# static fields
.field public static final A:I

.field public static final B:I = 0xc

.field public static final C:Ljava/lang/String; = "BannerViewImpl"

.field public static final z:Lcom/moloco/sdk/internal/publisher/n$a;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lcom/moloco/sdk/internal/services/f;

.field public final c:Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;

.field public final d:Ljava/lang/String;

.field public final e:Z

.field public final f:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/r;

.field public final g:Lkotlin/jvm/functions/Function8;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function8<",
            "Landroid/content/Context;",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;",
            "Lcom/moloco/sdk/internal/ortb/model/e;",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/r;",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/z;",
            "Lcom/moloco/sdk/internal/C;",
            "Lcom/moloco/sdk/internal/services/s;",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/j;",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/C<",
            "T",
            "L;",
            ">;>;"
        }
    .end annotation
.end field

.field public final h:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/z;

.field public final i:Lcom/moloco/sdk/internal/publisher/a;

.field public final j:Lcom/moloco/sdk/internal/C;

.field public final k:Lcom/moloco/sdk/internal/i;

.field public final l:Lcom/moloco/sdk/internal/services/s;

.field public final m:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

.field public final n:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/S;

.field public final o:Lcom/moloco/sdk/publisher/AdFormatType;

.field public p:Z

.field public final q:Lcom/moloco/sdk/acm/TimerEvent;

.field public r:Lcom/moloco/sdk/acm/TimerEvent;

.field public final s:Lkotlinx/coroutines/CoroutineScope;

.field public final t:Lcom/moloco/sdk/internal/publisher/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/moloco/sdk/internal/publisher/l<",
            "T",
            "L;",
            ">;"
        }
    .end annotation
.end field

.field public final u:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/j;

.field public v:Lcom/moloco/sdk/internal/publisher/D;

.field public w:Lcom/moloco/sdk/publisher/BannerAdShowListener;

.field public final x:Lcom/moloco/sdk/publisher/AdLoad;

.field public final y:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/x;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "T",
            "L;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/moloco/sdk/internal/publisher/n$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/moloco/sdk/internal/publisher/n$a;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/moloco/sdk/internal/publisher/n;->z:Lcom/moloco/sdk/internal/publisher/n$a;

    const/16 v0, 0x8

    sput v0, Lcom/moloco/sdk/internal/publisher/n;->A:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/moloco/sdk/internal/services/f;Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;Ljava/lang/String;ZLcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/r;Lkotlin/jvm/functions/Function8;Lkotlin/jvm/functions/Function1;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/z;Lcom/moloco/sdk/internal/publisher/a;Lcom/moloco/sdk/internal/C;Lcom/moloco/sdk/internal/i;Lcom/moloco/sdk/internal/services/s;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/S;Lcom/moloco/sdk/publisher/AdFormatType;)V
    .locals 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/moloco/sdk/internal/services/f;",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;",
            "Ljava/lang/String;",
            "Z",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/r;",
            "Lkotlin/jvm/functions/Function8<",
            "-",
            "Landroid/content/Context;",
            "-",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;",
            "-",
            "Lcom/moloco/sdk/internal/ortb/model/e;",
            "-",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/r;",
            "-",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/z;",
            "-",
            "Lcom/moloco/sdk/internal/C;",
            "-",
            "Lcom/moloco/sdk/internal/services/s;",
            "-",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/j;",
            "+",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/C<",
            "T",
            "L;",
            ">;>;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/x;",
            "+T",
            "L;",
            ">;",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/z;",
            "Lcom/moloco/sdk/internal/publisher/a;",
            "Lcom/moloco/sdk/internal/C;",
            "Lcom/moloco/sdk/internal/i;",
            "Lcom/moloco/sdk/internal/services/s;",
            "Lcom/moloco/sdk/acm/recorder/MetricsRecorder;",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/S;",
            "Lcom/moloco/sdk/publisher/AdFormatType;",
            ")V"
        }
    .end annotation

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move-object/from16 v9, p8

    move-object/from16 v7, p9

    move-object/from16 v8, p10

    move-object/from16 v10, p11

    move-object/from16 v11, p12

    move-object/from16 v12, p13

    move-object/from16 v13, p14

    move-object/from16 v14, p15

    move-object/from16 v15, p16

    const-string v0, "context"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appLifecycleTrackerService"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "customUserEventBuilderService"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adUnitId"

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "externalLinkHandler"

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "createXenossBannerView"

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "createXenossBannerAdShowListener"

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "watermark"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adCreateLoadTimeoutManager"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "viewLifecycleOwner"

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bannerSize"

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "clickthroughService"

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "metricsRecorder"

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "viewVisibilityTracker"

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adFormatType"

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    invoke-direct/range {p0 .. p1}, Lcom/moloco/sdk/publisher/Banner;-><init>(Landroid/content/Context;)V

    move-object/from16 v0, p0

    .line 4
    iput-object v1, v0, Lcom/moloco/sdk/internal/publisher/n;->a:Landroid/content/Context;

    .line 5
    iput-object v2, v0, Lcom/moloco/sdk/internal/publisher/n;->b:Lcom/moloco/sdk/internal/services/f;

    .line 6
    iput-object v3, v0, Lcom/moloco/sdk/internal/publisher/n;->c:Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;

    .line 7
    iput-object v4, v0, Lcom/moloco/sdk/internal/publisher/n;->d:Ljava/lang/String;

    move/from16 v1, p5

    .line 8
    iput-boolean v1, v0, Lcom/moloco/sdk/internal/publisher/n;->e:Z

    .line 9
    iput-object v5, v0, Lcom/moloco/sdk/internal/publisher/n;->f:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/r;

    .line 10
    iput-object v6, v0, Lcom/moloco/sdk/internal/publisher/n;->g:Lkotlin/jvm/functions/Function8;

    .line 21
    iput-object v7, v0, Lcom/moloco/sdk/internal/publisher/n;->h:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/z;

    .line 22
    iput-object v8, v0, Lcom/moloco/sdk/internal/publisher/n;->i:Lcom/moloco/sdk/internal/publisher/a;

    .line 23
    iput-object v10, v0, Lcom/moloco/sdk/internal/publisher/n;->j:Lcom/moloco/sdk/internal/C;

    .line 24
    iput-object v11, v0, Lcom/moloco/sdk/internal/publisher/n;->k:Lcom/moloco/sdk/internal/i;

    .line 25
    iput-object v12, v0, Lcom/moloco/sdk/internal/publisher/n;->l:Lcom/moloco/sdk/internal/services/s;

    .line 26
    iput-object v13, v0, Lcom/moloco/sdk/internal/publisher/n;->m:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    .line 27
    iput-object v14, v0, Lcom/moloco/sdk/internal/publisher/n;->n:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/S;

    .line 28
    iput-object v15, v0, Lcom/moloco/sdk/internal/publisher/n;->o:Lcom/moloco/sdk/publisher/AdFormatType;

    .line 37
    sget-object v1, Lcom/moloco/sdk/internal/client_metrics_data/e;->q:Lcom/moloco/sdk/internal/client_metrics_data/e;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/client_metrics_data/e;->c()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v13, v1}, Lcom/moloco/sdk/acm/recorder/MetricsRecorder;->startTimerEvent(Ljava/lang/String;)Lcom/moloco/sdk/acm/TimerEvent;

    move-result-object v1

    .line 39
    sget-object v2, Lcom/moloco/sdk/internal/client_metrics_data/d;->c:Lcom/moloco/sdk/internal/client_metrics_data/d;

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/client_metrics_data/d;->c()Ljava/lang/String;

    move-result-object v2

    .line 40
    invoke-virtual {v15}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v3

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "toLowerCase(...)"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    invoke-virtual {v1, v2, v3}, Lcom/moloco/sdk/acm/TimerEvent;->withTag(Ljava/lang/String;Ljava/lang/String;)Lcom/moloco/sdk/acm/TimerEvent;

    move-result-object v1

    iput-object v1, v0, Lcom/moloco/sdk/internal/publisher/n;->q:Lcom/moloco/sdk/acm/TimerEvent;

    .line 46
    invoke-static {}, Lcom/moloco/sdk/internal/scheduling/b;->a()Lcom/moloco/sdk/internal/scheduling/DispatcherProvider;

    move-result-object v1

    invoke-interface {v1}, Lcom/moloco/sdk/internal/scheduling/DispatcherProvider;->getMain()Lkotlin/coroutines/CoroutineContext;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    iput-object v1, v0, Lcom/moloco/sdk/internal/publisher/n;->s:Lkotlinx/coroutines/CoroutineScope;

    .line 48
    new-instance v16, Lcom/moloco/sdk/internal/publisher/l;

    const/16 v25, 0xff

    const/16 v26, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    invoke-direct/range {v16 .. v26}, Lcom/moloco/sdk/internal/publisher/l;-><init>(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/C;Lcom/moloco/sdk/internal/ortb/model/D;Lcom/moloco/sdk/internal/publisher/k;Lkotlinx/coroutines/Job;ZLjava/lang/String;Ljava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v2, v16

    iput-object v2, v0, Lcom/moloco/sdk/internal/publisher/n;->t:Lcom/moloco/sdk/internal/publisher/l;

    .line 49
    invoke-static {}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/l;->a()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/j;

    move-result-object v2

    iput-object v2, v0, Lcom/moloco/sdk/internal/publisher/n;->u:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/j;

    .line 117
    new-instance v2, Lcom/moloco/sdk/internal/publisher/n$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0}, Lcom/moloco/sdk/internal/publisher/n$$ExternalSyntheticLambda2;-><init>(Lcom/moloco/sdk/internal/publisher/n;)V

    .line 121
    new-instance v4, Lcom/moloco/sdk/internal/publisher/n$b;

    invoke-direct {v4, v0}, Lcom/moloco/sdk/internal/publisher/n$b;-><init>(Ljava/lang/Object;)V

    .line 123
    sget-object v3, Lcom/moloco/sdk/service_locator/a$a;->a:Lcom/moloco/sdk/service_locator/a$a;

    invoke-virtual {v3}, Lcom/moloco/sdk/service_locator/a$a;->b()Lcom/moloco/sdk/internal/services/K;

    move-result-object v6

    .line 124
    new-instance v8, Lcom/moloco/sdk/internal/publisher/n$$ExternalSyntheticLambda3;

    invoke-direct {v8, v0}, Lcom/moloco/sdk/internal/publisher/n$$ExternalSyntheticLambda3;-><init>(Lcom/moloco/sdk/internal/publisher/n;)V

    move-object/from16 v3, p4

    move-object v7, v13

    move-object v5, v15

    invoke-static/range {v1 .. v8}, Lcom/moloco/sdk/internal/publisher/e;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function1;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lcom/moloco/sdk/publisher/AdFormatType;Lcom/moloco/sdk/internal/services/K;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lkotlin/jvm/functions/Function0;)Lcom/moloco/sdk/publisher/AdLoad;

    move-result-object v1

    iput-object v1, v0, Lcom/moloco/sdk/internal/publisher/n;->x:Lcom/moloco/sdk/publisher/AdLoad;

    .line 361
    new-instance v1, Lcom/moloco/sdk/internal/publisher/n$k;

    invoke-direct {v1, v0}, Lcom/moloco/sdk/internal/publisher/n$k;-><init>(Lcom/moloco/sdk/internal/publisher/n;)V

    .line 362
    invoke-interface {v9, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/x;

    iput-object v1, v0, Lcom/moloco/sdk/internal/publisher/n;->y:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/x;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lcom/moloco/sdk/internal/services/f;Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;Ljava/lang/String;ZLcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/r;Lkotlin/jvm/functions/Function8;Lkotlin/jvm/functions/Function1;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/z;Lcom/moloco/sdk/internal/publisher/a;Lcom/moloco/sdk/internal/C;Lcom/moloco/sdk/internal/i;Lcom/moloco/sdk/internal/services/s;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/S;Lcom/moloco/sdk/publisher/AdFormatType;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 18

    const v0, 0x8000

    and-int v0, p17, v0

    if-eqz v0, :cond_0

    .line 1
    sget-object v0, Lcom/moloco/sdk/publisher/AdFormatType;->BANNER:Lcom/moloco/sdk/publisher/AdFormatType;

    move-object/from16 v17, v0

    goto :goto_0

    :cond_0
    move-object/from16 v17, p16

    :goto_0
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    move-object/from16 v13, p12

    move-object/from16 v14, p13

    move-object/from16 v15, p14

    move-object/from16 v16, p15

    .line 2
    invoke-direct/range {v1 .. v17}, Lcom/moloco/sdk/internal/publisher/n;-><init>(Landroid/content/Context;Lcom/moloco/sdk/internal/services/f;Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;Ljava/lang/String;ZLcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/r;Lkotlin/jvm/functions/Function8;Lkotlin/jvm/functions/Function1;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/z;Lcom/moloco/sdk/internal/publisher/a;Lcom/moloco/sdk/internal/C;Lcom/moloco/sdk/internal/i;Lcom/moloco/sdk/internal/services/s;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/S;Lcom/moloco/sdk/publisher/AdFormatType;)V

    return-void
.end method

.method public static final synthetic a(Lcom/moloco/sdk/internal/publisher/n;)Lcom/moloco/sdk/internal/publisher/l;
    .locals 0

    .line 3
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/n;->t:Lcom/moloco/sdk/internal/publisher/l;

    return-object p0
.end method

.method public static final synthetic a(Lcom/moloco/sdk/internal/publisher/n;Lcom/moloco/sdk/internal/ortb/model/e;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/b;
    .locals 0

    .line 4
    invoke-virtual {p0, p1}, Lcom/moloco/sdk/internal/publisher/n;->a(Lcom/moloco/sdk/internal/ortb/model/e;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/b;

    move-result-object p0

    return-object p0
.end method

.method public static final a(Lcom/moloco/sdk/internal/publisher/n;Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a$a$c;)Lkotlin/Unit;
    .locals 1

    const-string v0, "button"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 180
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/n;->u:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/j;

    invoke-interface {p0, p1}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/i;->a(Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a$a$c;)V

    .line 181
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a(Lcom/moloco/sdk/internal/publisher/n;J)Lkotlin/time/Duration;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/n;->i:Lcom/moloco/sdk/internal/publisher/a;

    invoke-virtual {p0}, Lcom/moloco/sdk/internal/publisher/a;->a()J

    move-result-wide p0

    invoke-static {p0, p1}, Lkotlin/time/Duration;->box-impl(J)Lkotlin/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic a(Lcom/moloco/sdk/internal/publisher/n;Lcom/moloco/sdk/internal/t;)V
    .locals 0

    .line 2
    invoke-virtual {p0, p1}, Lcom/moloco/sdk/internal/publisher/n;->a(Lcom/moloco/sdk/internal/t;)V

    return-void
.end method

.method public static synthetic a(Lcom/moloco/sdk/internal/publisher/n;Lcom/moloco/sdk/internal/t;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 15
    :cond_0
    invoke-virtual {p0, p1}, Lcom/moloco/sdk/internal/publisher/n;->a(Lcom/moloco/sdk/internal/t;)V

    return-void
.end method

.method public static final a(Lcom/moloco/sdk/internal/publisher/n;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/I;Lkotlinx/coroutines/flow/MutableSharedFlow;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 7

    .line 179
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/n;->s:Lkotlinx/coroutines/CoroutineScope;

    new-instance v1, Lcom/moloco/sdk/internal/publisher/n$j;

    const/4 v6, 0x0

    move-object v4, p0

    move-object v3, p1

    move-object v5, p2

    move-object v2, p4

    invoke-direct/range {v1 .. v6}, Lcom/moloco/sdk/internal/publisher/n$j;-><init>(Landroid/view/MotionEvent;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/I;Lcom/moloco/sdk/internal/publisher/n;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    move-object v3, v1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    const/4 p0, 0x0

    return p0
.end method

.method public static final synthetic b(Lcom/moloco/sdk/internal/publisher/n;)Lcom/moloco/sdk/publisher/AdFormatType;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/n;->o:Lcom/moloco/sdk/publisher/AdFormatType;

    return-object p0
.end method

.method public static final synthetic c(Lcom/moloco/sdk/internal/publisher/n;)Lcom/moloco/sdk/publisher/AdLoad;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/n;->x:Lcom/moloco/sdk/publisher/AdLoad;

    return-object p0
.end method

.method public static final synthetic d(Lcom/moloco/sdk/internal/publisher/n;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/n;->d:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic e(Lcom/moloco/sdk/internal/publisher/n;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/j;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/n;->u:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/j;

    return-object p0
.end method

.method public static final synthetic f(Lcom/moloco/sdk/internal/publisher/n;)Lcom/moloco/sdk/internal/services/s;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/n;->l:Lcom/moloco/sdk/internal/services/s;

    return-object p0
.end method

.method public static final synthetic g(Lcom/moloco/sdk/internal/publisher/n;)Lcom/moloco/sdk/internal/publisher/D;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/n;->v:Lcom/moloco/sdk/internal/publisher/D;

    return-object p0
.end method

.method public static final synthetic h(Lcom/moloco/sdk/internal/publisher/n;)Lcom/moloco/sdk/acm/TimerEvent;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/n;->r:Lcom/moloco/sdk/acm/TimerEvent;

    return-object p0
.end method

.method public static final synthetic i(Lcom/moloco/sdk/internal/publisher/n;)Lcom/moloco/sdk/acm/recorder/MetricsRecorder;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/n;->m:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    return-object p0
.end method

.method public static final synthetic j(Lcom/moloco/sdk/internal/publisher/n;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/x;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/n;->y:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/x;

    return-object p0
.end method

.method public static final synthetic k(Lcom/moloco/sdk/internal/publisher/n;)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/publisher/n;->b()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final l(Lcom/moloco/sdk/internal/publisher/n;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/j;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/n;->t:Lcom/moloco/sdk/internal/publisher/l;

    invoke-virtual {p0}, Lcom/moloco/sdk/internal/publisher/l;->f()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/C;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/k;->getCreativeType()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/j;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static final m(Lcom/moloco/sdk/internal/publisher/n;)Lcom/moloco/sdk/internal/ortb/model/D;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/n;->t:Lcom/moloco/sdk/internal/publisher/l;

    invoke-virtual {p0}, Lcom/moloco/sdk/internal/publisher/l;->e()Lcom/moloco/sdk/internal/ortb/model/D;

    move-result-object p0

    return-object p0
.end method

.method public static final n(Lcom/moloco/sdk/internal/publisher/n;)Lcom/moloco/sdk/internal/publisher/k;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/n;->t:Lcom/moloco/sdk/internal/publisher/l;

    invoke-virtual {p0}, Lcom/moloco/sdk/internal/publisher/l;->b()Lcom/moloco/sdk/internal/publisher/k;

    move-result-object p0

    return-object p0
.end method

.method public static final o(Lcom/moloco/sdk/internal/publisher/n;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/j;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/n;->t:Lcom/moloco/sdk/internal/publisher/l;

    invoke-virtual {p0}, Lcom/moloco/sdk/internal/publisher/l;->f()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/C;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/k;->getCreativeType()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/j;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public final a(Lcom/moloco/sdk/publisher/BannerAdShowListener;)Lcom/moloco/sdk/internal/publisher/D;
    .locals 9

    .line 5
    new-instance v0, Lcom/moloco/sdk/internal/publisher/D;

    .line 7
    iget-object v2, p0, Lcom/moloco/sdk/internal/publisher/n;->b:Lcom/moloco/sdk/internal/services/f;

    .line 8
    iget-object v3, p0, Lcom/moloco/sdk/internal/publisher/n;->c:Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;

    .line 9
    new-instance v4, Lcom/moloco/sdk/internal/publisher/n$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0}, Lcom/moloco/sdk/internal/publisher/n$$ExternalSyntheticLambda4;-><init>(Lcom/moloco/sdk/internal/publisher/n;)V

    .line 10
    new-instance v5, Lcom/moloco/sdk/internal/publisher/n$$ExternalSyntheticLambda5;

    invoke-direct {v5, p0}, Lcom/moloco/sdk/internal/publisher/n$$ExternalSyntheticLambda5;-><init>(Lcom/moloco/sdk/internal/publisher/n;)V

    .line 11
    iget-object v6, p0, Lcom/moloco/sdk/internal/publisher/n;->o:Lcom/moloco/sdk/publisher/AdFormatType;

    .line 12
    iget-object v7, p0, Lcom/moloco/sdk/internal/publisher/n;->m:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    .line 13
    new-instance v8, Lcom/moloco/sdk/internal/publisher/n$$ExternalSyntheticLambda6;

    invoke-direct {v8, p0}, Lcom/moloco/sdk/internal/publisher/n$$ExternalSyntheticLambda6;-><init>(Lcom/moloco/sdk/internal/publisher/n;)V

    move-object v1, p1

    .line 14
    invoke-direct/range {v0 .. v8}, Lcom/moloco/sdk/internal/publisher/D;-><init>(Lcom/moloco/sdk/publisher/BannerAdShowListener;Lcom/moloco/sdk/internal/services/f;Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lcom/moloco/sdk/publisher/AdFormatType;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lkotlin/jvm/functions/Function0;)V

    return-object v0
.end method

.method public final a(Lcom/moloco/sdk/internal/ortb/model/e;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/b;
    .locals 14

    .line 49
    sget-object v0, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/h;->a:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/h;

    invoke-virtual {p1}, Lcom/moloco/sdk/internal/ortb/model/e;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/h;->c(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/moloco/sdk/internal/publisher/n;->p:Z

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 51
    invoke-static {p0, v0, v1, v0}, Lcom/moloco/sdk/internal/publisher/n;->a(Lcom/moloco/sdk/internal/publisher/n;Lcom/moloco/sdk/internal/t;ILjava/lang/Object;)V

    .line 53
    iget-object v2, p0, Lcom/moloco/sdk/internal/publisher/n;->g:Lkotlin/jvm/functions/Function8;

    .line 54
    iget-object v3, p0, Lcom/moloco/sdk/internal/publisher/n;->a:Landroid/content/Context;

    .line 55
    iget-object v4, p0, Lcom/moloco/sdk/internal/publisher/n;->c:Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;

    .line 57
    iget-object v6, p0, Lcom/moloco/sdk/internal/publisher/n;->f:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/r;

    .line 58
    iget-object v7, p0, Lcom/moloco/sdk/internal/publisher/n;->h:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/z;

    .line 59
    iget-object v8, p0, Lcom/moloco/sdk/internal/publisher/n;->j:Lcom/moloco/sdk/internal/C;

    .line 60
    iget-object v9, p0, Lcom/moloco/sdk/internal/publisher/n;->l:Lcom/moloco/sdk/internal/services/s;

    .line 61
    iget-object v10, p0, Lcom/moloco/sdk/internal/publisher/n;->u:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/j;

    move-object v5, p1

    .line 62
    invoke-interface/range {v2 .. v10}, Lkotlin/jvm/functions/Function8;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/C;

    .line 73
    iget-object v2, p0, Lcom/moloco/sdk/internal/publisher/n;->t:Lcom/moloco/sdk/internal/publisher/l;

    .line 74
    invoke-virtual {v2, p1}, Lcom/moloco/sdk/internal/publisher/l;->a(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/C;)V

    .line 75
    invoke-virtual {v5}, Lcom/moloco/sdk/internal/ortb/model/e;->i()Lcom/moloco/sdk/internal/ortb/model/f;

    move-result-object v3

    invoke-virtual {v3}, Lcom/moloco/sdk/internal/ortb/model/f;->i()Lcom/moloco/sdk/internal/ortb/model/D;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/moloco/sdk/internal/publisher/l;->a(Lcom/moloco/sdk/internal/ortb/model/D;)V

    .line 76
    invoke-virtual {v5}, Lcom/moloco/sdk/internal/ortb/model/e;->e()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    new-instance v3, Lcom/moloco/sdk/internal/publisher/k;

    invoke-virtual {v5}, Lcom/moloco/sdk/internal/ortb/model/e;->e()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5}, Lcom/moloco/sdk/internal/ortb/model/e;->m()F

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-direct {v3, v4, v6}, Lcom/moloco/sdk/internal/publisher/k;-><init>(Ljava/lang/String;Ljava/lang/Float;)V

    goto :goto_0

    :cond_0
    move-object v3, v0

    :goto_0
    invoke-virtual {v2, v3}, Lcom/moloco/sdk/internal/publisher/l;->a(Lcom/moloco/sdk/internal/publisher/k;)V

    .line 77
    invoke-virtual {v5}, Lcom/moloco/sdk/internal/ortb/model/e;->i()Lcom/moloco/sdk/internal/ortb/model/f;

    move-result-object v3

    invoke-virtual {v3}, Lcom/moloco/sdk/internal/ortb/model/f;->c()Lcom/moloco/sdk/internal/ortb/model/y;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lcom/moloco/sdk/internal/ortb/model/y;->a()Lcom/moloco/sdk/internal/ortb/model/d;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lcom/moloco/sdk/internal/ortb/model/d;->a()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_1
    move-object v3, v0

    :goto_1
    invoke-virtual {v2, v3}, Lcom/moloco/sdk/internal/publisher/l;->b(Ljava/lang/String;)V

    .line 78
    invoke-virtual {v5}, Lcom/moloco/sdk/internal/ortb/model/e;->i()Lcom/moloco/sdk/internal/ortb/model/f;

    move-result-object v3

    invoke-virtual {v3}, Lcom/moloco/sdk/internal/ortb/model/f;->c()Lcom/moloco/sdk/internal/ortb/model/y;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lcom/moloco/sdk/internal/ortb/model/y;->a()Lcom/moloco/sdk/internal/ortb/model/d;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lcom/moloco/sdk/internal/ortb/model/d;->c()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_2
    move-object v3, v0

    :goto_2
    invoke-virtual {v2, v3}, Lcom/moloco/sdk/internal/publisher/l;->a(Ljava/lang/String;)V

    .line 79
    invoke-virtual {v5}, Lcom/moloco/sdk/internal/ortb/model/e;->i()Lcom/moloco/sdk/internal/ortb/model/f;

    move-result-object v3

    invoke-virtual {v3}, Lcom/moloco/sdk/internal/ortb/model/f;->c()Lcom/moloco/sdk/internal/ortb/model/y;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Lcom/moloco/sdk/internal/ortb/model/y;->a()Lcom/moloco/sdk/internal/ortb/model/d;

    move-result-object v3

    goto :goto_3

    :cond_3
    move-object v3, v0

    :goto_3
    const/4 v4, 0x0

    if-eqz v3, :cond_4

    move v3, v1

    goto :goto_4

    :cond_4
    move v3, v4

    :goto_4
    invoke-virtual {v2, v3}, Lcom/moloco/sdk/internal/publisher/l;->a(Z)V

    .line 83
    iget-object v2, p0, Lcom/moloco/sdk/internal/publisher/n;->y:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/x;

    invoke-virtual {p1, v2}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/C;->setAdShowListener(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/e;)V

    .line 84
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/publisher/n;->a()V

    .line 86
    sget-object v2, Lcom/moloco/sdk/internal/publisher/n;->z:Lcom/moloco/sdk/internal/publisher/n$a;

    iget-object v3, p0, Lcom/moloco/sdk/internal/publisher/n;->k:Lcom/moloco/sdk/internal/i;

    invoke-virtual {v5}, Lcom/moloco/sdk/internal/ortb/model/e;->o()Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5}, Lcom/moloco/sdk/internal/ortb/model/e;->k()Ljava/lang/Integer;

    move-result-object v5

    iget-boolean v7, p0, Lcom/moloco/sdk/internal/publisher/n;->p:Z

    invoke-virtual {v2, v3, v6, v5, v7}, Lcom/moloco/sdk/internal/publisher/n$a;->a(Lcom/moloco/sdk/internal/i;Ljava/lang/Integer;Ljava/lang/Integer;Z)Lcom/moloco/sdk/internal/publisher/n$a$a;

    move-result-object v2

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/publisher/n$a$a;->a()I

    move-result v3

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/publisher/n$a$a;->b()I

    move-result v2

    .line 87
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 88
    iput v1, v5, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 90
    invoke-virtual {p0, p1, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    iget-object v1, p0, Lcom/moloco/sdk/internal/publisher/n;->k:Lcom/moloco/sdk/internal/i;

    instance-of v3, v1, Lcom/moloco/sdk/internal/i$c;

    const/4 v5, -0x1

    const/4 v6, -0x2

    if-nez v3, :cond_5

    instance-of v7, v1, Lcom/moloco/sdk/internal/i$a;

    if-eqz v7, :cond_9

    :cond_5
    if-eqz v3, :cond_6

    .line 103
    check-cast v1, Lcom/moloco/sdk/internal/i$c;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/i$c;->d()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Lcom/moloco/sdk/internal/j;->a(I)I

    move-result v1

    goto :goto_5

    .line 104
    :cond_6
    instance-of v3, v1, Lcom/moloco/sdk/internal/i$a;

    if-eqz v3, :cond_7

    check-cast v1, Lcom/moloco/sdk/internal/i$a;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/i$a;->d()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Lcom/moloco/sdk/internal/j;->a(I)I

    move-result v1

    goto :goto_5

    :cond_7
    move v1, v5

    :goto_5
    if-lez v2, :cond_8

    move v3, v2

    goto :goto_6

    :cond_8
    move v3, v6

    .line 108
    :goto_6
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v1, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 112
    :cond_9
    iget-object v1, p0, Lcom/moloco/sdk/internal/publisher/n;->t:Lcom/moloco/sdk/internal/publisher/l;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/publisher/l;->g()Z

    move-result v1

    if-eqz v1, :cond_a

    .line 113
    new-instance v1, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/I;

    iget-object v3, p0, Lcom/moloco/sdk/internal/publisher/n;->a:Landroid/content/Context;

    invoke-direct {v1, v3}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/I;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x7

    .line 114
    invoke-static {v4, v4, v0, v3, v0}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v3

    .line 117
    iget-object v7, p0, Lcom/moloco/sdk/internal/publisher/n;->s:Lkotlinx/coroutines/CoroutineScope;

    new-instance v10, Lcom/moloco/sdk/internal/publisher/n$i;

    invoke-direct {v10, v3, p0, v0}, Lcom/moloco/sdk/internal/publisher/n$i;-><init>(Lkotlinx/coroutines/flow/SharedFlow;Lcom/moloco/sdk/internal/publisher/n;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 123
    new-instance v0, Lcom/moloco/sdk/internal/publisher/n$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, v1, v3}, Lcom/moloco/sdk/internal/publisher/n$$ExternalSyntheticLambda0;-><init>(Lcom/moloco/sdk/internal/publisher/n;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/I;Lkotlinx/coroutines/flow/MutableSharedFlow;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 144
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 145
    invoke-direct {v0, v5, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 146
    invoke-virtual {p0, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    :cond_a
    new-instance v7, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/b;

    iget-object v8, p0, Lcom/moloco/sdk/internal/publisher/n;->f:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/r;

    iget-object v9, p0, Lcom/moloco/sdk/internal/publisher/n;->a:Landroid/content/Context;

    const/16 v12, 0xc

    const/4 v13, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v7 .. v13}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/b;-><init>(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/r;Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 157
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 158
    invoke-direct {v0, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const v1, 0x800053

    .line 162
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/16 v1, 0xc

    .line 163
    invoke-virtual {v7, v1, v4, v4, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 164
    const-string v1, "https://cdn-f.adsmoloco.com/moloco-cdn/advertising-policy.html"

    invoke-virtual {v7, v1}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/b;->setPrivacyUrl(Ljava/lang/String;)V

    .line 165
    new-instance v1, Lcom/moloco/sdk/internal/publisher/n$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/moloco/sdk/internal/publisher/n$$ExternalSyntheticLambda1;-><init>(Lcom/moloco/sdk/internal/publisher/n;)V

    invoke-virtual {v7, v1}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/b;->setOnButtonRenderedListener(Lkotlin/jvm/functions/Function1;)V

    .line 166
    invoke-virtual {v7, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    invoke-virtual {p0, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-object p1
.end method

.method public final a(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/C;)Lkotlinx/coroutines/flow/StateFlow;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/C<",
            "T",
            "L;",
            ">;)",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 182
    iget-boolean v0, p0, Lcom/moloco/sdk/internal/publisher/n;->e:Z

    if-nez v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 185
    :cond_0
    invoke-virtual {p1}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/C;->l()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    return-object p1

    .line 186
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/moloco/sdk/publisher/Banner;->isViewShown()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    return-object p1
.end method

.method public final a()V
    .locals 10

    .line 187
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/n;->t:Lcom/moloco/sdk/internal/publisher/l;

    .line 188
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/publisher/n;->c()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_3

    .line 189
    sget-object v4, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const/4 v8, 0x4

    const/4 v9, 0x0

    const-string v5, "BannerViewImpl"

    const-string v6, "Using ImpressionViewVisibilityTracker to track ad display state (MREC video / adaptive banner)."

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lcom/moloco/sdk/internal/MolocoLogger;->debug$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)V

    .line 190
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/publisher/l;->a()Lkotlinx/coroutines/Job;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-static {v1, v3, v2, v3}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 191
    :cond_0
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/publisher/l;->f()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/C;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/C;->isLoaded()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 194
    :cond_1
    iget-object v2, p0, Lcom/moloco/sdk/internal/publisher/n;->n:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/S;

    invoke-interface {v2, p0}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/S;->a(Landroid/view/View;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    .line 195
    new-instance v4, Lcom/moloco/sdk/internal/publisher/n$c;

    invoke-direct {v4, v3}, Lcom/moloco/sdk/internal/publisher/n$c;-><init>(Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v2, v4}, Lkotlinx/coroutines/flow/FlowKt;->combine(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lkotlin/jvm/functions/Function3;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    .line 202
    new-instance v2, Lcom/moloco/sdk/internal/publisher/n$d;

    invoke-direct {v2, v3}, Lcom/moloco/sdk/internal/publisher/n$d;-><init>(Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v2}, Lkotlinx/coroutines/flow/FlowKt;->dropWhile(Lkotlinx/coroutines/flow/Flow;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    .line 203
    new-instance v2, Lcom/moloco/sdk/internal/publisher/n$e;

    invoke-direct {v2, p0, v0, v3}, Lcom/moloco/sdk/internal/publisher/n$e;-><init>(Lcom/moloco/sdk/internal/publisher/n;Lcom/moloco/sdk/internal/publisher/l;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    .line 227
    iget-object v2, p0, Lcom/moloco/sdk/internal/publisher/n;->s:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v1, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    move-result-object v1

    .line 228
    invoke-virtual {v0, v1}, Lcom/moloco/sdk/internal/publisher/l;->a(Lkotlinx/coroutines/Job;)V

    :cond_2
    :goto_0
    return-void

    .line 262
    :cond_3
    sget-object v4, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const/4 v8, 0x4

    const/4 v9, 0x0

    const-string v5, "BannerViewImpl"

    const-string v6, "Banner: Using isAdShowing function to track ad display state."

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lcom/moloco/sdk/internal/MolocoLogger;->debug$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)V

    .line 263
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/publisher/l;->a()Lkotlinx/coroutines/Job;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-static {v1, v3, v2, v3}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 264
    :cond_4
    iget-object v1, p0, Lcom/moloco/sdk/internal/publisher/n;->t:Lcom/moloco/sdk/internal/publisher/l;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/publisher/l;->f()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/C;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/moloco/sdk/internal/publisher/n;->a(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/C;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    .line 267
    new-instance v2, Lcom/moloco/sdk/internal/publisher/n$f;

    invoke-direct {v2, v3}, Lcom/moloco/sdk/internal/publisher/n$f;-><init>(Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v2}, Lkotlinx/coroutines/flow/FlowKt;->dropWhile(Lkotlinx/coroutines/flow/Flow;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    .line 269
    new-instance v2, Lcom/moloco/sdk/internal/publisher/n$g;

    invoke-direct {v2, p0, v0, v3}, Lcom/moloco/sdk/internal/publisher/n$g;-><init>(Lcom/moloco/sdk/internal/publisher/n;Lcom/moloco/sdk/internal/publisher/l;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    .line 291
    iget-object v2, p0, Lcom/moloco/sdk/internal/publisher/n;->s:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v1, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    move-result-object v1

    .line 292
    invoke-virtual {v0, v1}, Lcom/moloco/sdk/internal/publisher/l;->a(Lkotlinx/coroutines/Job;)V

    return-void
.end method

.method public a(JJ)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/n;->i:Lcom/moloco/sdk/internal/publisher/a;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/moloco/sdk/internal/publisher/a;->a(JJ)V

    return-void
.end method

.method public final a(Lcom/moloco/sdk/internal/t;)V
    .locals 9

    .line 16
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/n;->t:Lcom/moloco/sdk/internal/publisher/l;

    .line 17
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/publisher/l;->a()Lkotlinx/coroutines/Job;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const/4 v3, 0x1

    invoke-static {v1, v2, v3, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 18
    :cond_0
    invoke-virtual {v0, v2}, Lcom/moloco/sdk/internal/publisher/l;->a(Lkotlinx/coroutines/Job;)V

    .line 22
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/publisher/n;->c()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 23
    sget-object v3, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const/4 v7, 0x4

    const/4 v8, 0x0

    const-string v4, "BannerViewImpl"

    const-string v5, "isAdShowing state set from ImpressionViewVisibilityTracker (MREC video / adaptive banner)."

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Lcom/moloco/sdk/internal/MolocoLogger;->debug$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)V

    .line 24
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/n;->t:Lcom/moloco/sdk/internal/publisher/l;

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/publisher/l;->h()Z

    move-result v0

    goto :goto_0

    .line 26
    :cond_1
    sget-object v3, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const/4 v7, 0x4

    const/4 v8, 0x0

    const-string v4, "BannerViewImpl"

    const-string v5, "Banner: isAdShowing state set from isAdShowing function."

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Lcom/moloco/sdk/internal/MolocoLogger;->debug$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)V

    .line 27
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/n;->t:Lcom/moloco/sdk/internal/publisher/l;

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/publisher/l;->f()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/C;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/moloco/sdk/internal/publisher/n;->a(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/C;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 30
    :goto_0
    iget-object v1, p0, Lcom/moloco/sdk/internal/publisher/n;->t:Lcom/moloco/sdk/internal/publisher/l;

    .line 31
    invoke-virtual {v1}, Lcom/moloco/sdk/internal/publisher/l;->f()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/C;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/C;->destroy()V

    .line 32
    :cond_2
    invoke-virtual {v1, v2}, Lcom/moloco/sdk/internal/publisher/l;->a(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/C;)V

    if-eqz p1, :cond_3

    .line 37
    iget-object v1, p0, Lcom/moloco/sdk/internal/publisher/n;->v:Lcom/moloco/sdk/internal/publisher/D;

    if-eqz v1, :cond_3

    invoke-virtual {v1, p1}, Lcom/moloco/sdk/internal/publisher/D;->a(Lcom/moloco/sdk/internal/t;)V

    :cond_3
    if-eqz v0, :cond_4

    .line 40
    iget-object p1, p0, Lcom/moloco/sdk/internal/publisher/n;->v:Lcom/moloco/sdk/internal/publisher/D;

    if-eqz p1, :cond_4

    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/n;->d:Ljava/lang/String;

    const/4 v1, 0x6

    invoke-static {v0, v2, v2, v1, v2}, Lcom/moloco/sdk/publisher/MolocoAdKt;->createAdInfo$default(Ljava/lang/String;Ljava/lang/Float;Ljava/lang/String;ILjava/lang/Object;)Lcom/moloco/sdk/publisher/MolocoAd;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/moloco/sdk/internal/publisher/D;->onAdHidden(Lcom/moloco/sdk/publisher/MolocoAd;)V

    .line 45
    :cond_4
    iget-object p1, p0, Lcom/moloco/sdk/internal/publisher/n;->t:Lcom/moloco/sdk/internal/publisher/l;

    invoke-virtual {p1, v2}, Lcom/moloco/sdk/internal/publisher/l;->a(Lcom/moloco/sdk/internal/ortb/model/D;)V

    .line 46
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/publisher/n;->c()Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/moloco/sdk/internal/publisher/n;->t:Lcom/moloco/sdk/internal/publisher/l;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/moloco/sdk/internal/publisher/l;->b(Z)V

    .line 47
    :cond_5
    iget-object p1, p0, Lcom/moloco/sdk/internal/publisher/n;->t:Lcom/moloco/sdk/internal/publisher/l;

    invoke-virtual {p1, v2}, Lcom/moloco/sdk/internal/publisher/l;->a(Lcom/moloco/sdk/internal/publisher/k;)V

    return-void
.end method

.method public final b()Ljava/lang/String;
    .locals 6

    .line 2
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_4

    .line 4
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 5
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v2, "RecyclerView"

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 6
    const-string v2, "ScrollView"

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 7
    const-string v2, "ListView"

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 8
    const-string v2, "ViewPager"

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 9
    const-string v2, "HorizontalScrollView"

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 10
    const-string v2, "AndroidComposeView"

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_2

    .line 12
    :cond_0
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_1

    check-cast v0, Landroid/view/View;

    goto :goto_1

    :cond_1
    move-object v0, v5

    :goto_1
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    goto :goto_0

    :cond_2
    move-object v0, v5

    goto :goto_0

    :cond_3
    :goto_2
    return-object v1

    .line 14
    :cond_4
    const-string v0, "none"

    return-object v0
.end method

.method public final c()Z
    .locals 3

    .line 2
    sget-object v0, Lcom/moloco/sdk/internal/publisher/n;->z:Lcom/moloco/sdk/internal/publisher/n$a;

    iget-object v1, p0, Lcom/moloco/sdk/internal/publisher/n;->o:Lcom/moloco/sdk/publisher/AdFormatType;

    iget-boolean v2, p0, Lcom/moloco/sdk/internal/publisher/n;->p:Z

    invoke-virtual {v0, v1, v2}, Lcom/moloco/sdk/internal/publisher/n$a;->a(Lcom/moloco/sdk/publisher/AdFormatType;Z)Z

    move-result v0

    return v0
.end method

.method public destroy()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/n;->s:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 2
    invoke-static {p0, v1, v2, v1}, Lcom/moloco/sdk/internal/publisher/n;->a(Lcom/moloco/sdk/internal/publisher/n;Lcom/moloco/sdk/internal/t;ILjava/lang/Object;)V

    .line 3
    invoke-virtual {p0, v1}, Lcom/moloco/sdk/internal/publisher/n;->setAdShowListener(Lcom/moloco/sdk/publisher/BannerAdShowListener;)V

    .line 4
    iput-object v1, p0, Lcom/moloco/sdk/internal/publisher/n;->v:Lcom/moloco/sdk/internal/publisher/D;

    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "me"    # Landroid/view/MotionEvent;

    const-string v0, "com.moloco"

    invoke-static {v0, p0, p1}, Lcom/safedk/android/analytics/brandsafety/DetectTouchUtils;->viewOnTouch(Ljava/lang/String;Landroid/view/View;Landroid/view/MotionEvent;)V

    invoke-super {p0, p1}, Lcom/moloco/sdk/publisher/Banner;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public getAdShowListener()Lcom/moloco/sdk/publisher/BannerAdShowListener;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/n;->w:Lcom/moloco/sdk/publisher/BannerAdShowListener;

    return-object v0
.end method

.method public getCreateAdObjectDuration-UwyO8pc()J
    .locals 2

    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/n;->i:Lcom/moloco/sdk/internal/publisher/a;

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/publisher/a;->getCreateAdObjectDuration-UwyO8pc()J

    move-result-wide v0

    return-wide v0
.end method

.method public isLoaded()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/n;->x:Lcom/moloco/sdk/publisher/AdLoad;

    invoke-interface {v0}, Lcom/moloco/sdk/publisher/AdLoad;->isLoaded()Z

    move-result v0

    return v0
.end method

.method public load(Ljava/lang/String;Lcom/moloco/sdk/publisher/AdLoad$Listener;)V
    .locals 7

    const-string v0, "bidResponseJson"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/n;->m:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    iget-object v1, p0, Lcom/moloco/sdk/internal/publisher/n;->q:Lcom/moloco/sdk/acm/TimerEvent;

    invoke-interface {v0, v1}, Lcom/moloco/sdk/acm/recorder/MetricsRecorder;->recordTimerEvent(Lcom/moloco/sdk/acm/TimerEvent;)V

    .line 2
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/n;->m:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    sget-object v1, Lcom/moloco/sdk/internal/client_metrics_data/e;->p:Lcom/moloco/sdk/internal/client_metrics_data/e;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/client_metrics_data/e;->c()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/moloco/sdk/acm/recorder/MetricsRecorder;->startTimerEvent(Ljava/lang/String;)Lcom/moloco/sdk/acm/TimerEvent;

    move-result-object v0

    iput-object v0, p0, Lcom/moloco/sdk/internal/publisher/n;->r:Lcom/moloco/sdk/acm/TimerEvent;

    .line 4
    iget-object v1, p0, Lcom/moloco/sdk/internal/publisher/n;->s:Lkotlinx/coroutines/CoroutineScope;

    new-instance v4, Lcom/moloco/sdk/internal/publisher/n$h;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, p2, v0}, Lcom/moloco/sdk/internal/publisher/n$h;-><init>(Lcom/moloco/sdk/internal/publisher/n;Ljava/lang/String;Lcom/moloco/sdk/publisher/AdLoad$Listener;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    const-string v0, "com.moloco"

    const/4 v0, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Lcom/moloco/sdk/internal/publisher/n;->setMeasuredDimension(II)V

    return-void

    :cond_0
    invoke-super {p0, p1, p2}, Lcom/moloco/sdk/publisher/Banner;->onMeasure(II)V

    return-void
.end method

.method public setAdShowListener(Lcom/moloco/sdk/publisher/BannerAdShowListener;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/moloco/sdk/internal/publisher/n;->a(Lcom/moloco/sdk/publisher/BannerAdShowListener;)Lcom/moloco/sdk/internal/publisher/D;

    move-result-object p1

    .line 2
    iput-object p1, p0, Lcom/moloco/sdk/internal/publisher/n;->v:Lcom/moloco/sdk/internal/publisher/D;

    .line 3
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/publisher/D;->c()Lcom/moloco/sdk/publisher/BannerAdShowListener;

    move-result-object p1

    iput-object p1, p0, Lcom/moloco/sdk/internal/publisher/n;->w:Lcom/moloco/sdk/publisher/BannerAdShowListener;

    return-void
.end method

.method public setCreateAdObjectDuration-LRDsOJo(J)V
    .locals 1

    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/n;->i:Lcom/moloco/sdk/internal/publisher/a;

    invoke-virtual {v0, p1, p2}, Lcom/moloco/sdk/internal/publisher/a;->setCreateAdObjectDuration-LRDsOJo(J)V

    return-void
.end method
