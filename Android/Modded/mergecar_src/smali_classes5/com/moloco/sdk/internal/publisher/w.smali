.class public final Lcom/moloco/sdk/internal/publisher/w;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/moloco/sdk/publisher/FullscreenAd;
.implements Lcom/moloco/sdk/internal/publisher/s;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moloco/sdk/internal/publisher/w$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lcom/moloco/sdk/publisher/AdShowListener;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/moloco/sdk/publisher/FullscreenAd<",
        "TT;>;",
        "Lcom/moloco/sdk/internal/publisher/s;"
    }
.end annotation


# static fields
.field public static final v:Lcom/moloco/sdk/internal/publisher/w$a;

.field public static final w:I

.field public static final x:Ljava/lang/String; = "FullscreenAdImpl"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lcom/moloco/sdk/internal/services/f;

.field public final c:Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;

.field public final d:Ljava/lang/String;

.field public final e:Lcom/moloco/sdk/xenoss/sdkdevkit/android/persistenttransport/i;

.field public final f:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/r;

.field public final g:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/moloco/sdk/internal/ortb/model/e;",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;",
            ">;"
        }
    .end annotation
.end field

.field public final h:Lcom/moloco/sdk/internal/publisher/v;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/moloco/sdk/internal/publisher/v<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final i:Lcom/moloco/sdk/publisher/AdFormatType;

.field public final j:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/z;

.field public final k:Lcom/moloco/sdk/internal/publisher/a;

.field public final l:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

.field public final m:Lkotlinx/coroutines/CoroutineScope;

.field public final n:Lcom/moloco/sdk/acm/TimerEvent;

.field public o:Lcom/moloco/sdk/acm/TimerEvent;

.field public final p:Lcom/moloco/sdk/publisher/AdLoad;

.field public q:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;

.field public r:Lcom/moloco/sdk/internal/ortb/model/c;

.field public s:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field public t:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field public u:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/moloco/sdk/internal/publisher/w$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/moloco/sdk/internal/publisher/w$a;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/moloco/sdk/internal/publisher/w;->v:Lcom/moloco/sdk/internal/publisher/w$a;

    const/16 v0, 0x8

    sput v0, Lcom/moloco/sdk/internal/publisher/w;->w:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/moloco/sdk/internal/services/f;Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;Ljava/lang/String;Lcom/moloco/sdk/xenoss/sdkdevkit/android/persistenttransport/i;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/r;Lkotlin/jvm/functions/Function1;Lcom/moloco/sdk/internal/publisher/v;Lcom/moloco/sdk/publisher/AdFormatType;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/z;Lcom/moloco/sdk/internal/publisher/a;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/moloco/sdk/internal/services/f;",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;",
            "Ljava/lang/String;",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/persistenttransport/i;",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/r;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/moloco/sdk/internal/ortb/model/e;",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;",
            ">;",
            "Lcom/moloco/sdk/internal/publisher/v<",
            "TT;>;",
            "Lcom/moloco/sdk/publisher/AdFormatType;",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/z;",
            "Lcom/moloco/sdk/internal/publisher/a;",
            "Lcom/moloco/sdk/acm/recorder/MetricsRecorder;",
            ")V"
        }
    .end annotation

    move-object/from16 v1, p5

    move-object/from16 v3, p6

    move-object/from16 v8, p7

    move-object/from16 v4, p8

    move-object/from16 v5, p9

    move-object/from16 v6, p10

    move-object/from16 v7, p11

    move-object/from16 v9, p12

    const-string v10, "context"

    invoke-static {p1, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "appLifecycleTrackerService"

    invoke-static {p2, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "customUserEventBuilderService"

    invoke-static {p3, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "adUnitId"

    invoke-static {p4, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "persistentHttpRequest"

    invoke-static {v1, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "externalLinkHandler"

    invoke-static {v3, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "generateAggregatedOptions"

    invoke-static {v8, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "adDataHolder"

    invoke-static {v4, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "adFormatType"

    invoke-static {v5, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "watermark"

    invoke-static {v6, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "adCreateLoadTimeoutManager"

    invoke-static {v7, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "metricsRecorder"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/moloco/sdk/internal/publisher/w;->a:Landroid/content/Context;

    .line 3
    iput-object p2, p0, Lcom/moloco/sdk/internal/publisher/w;->b:Lcom/moloco/sdk/internal/services/f;

    .line 4
    iput-object p3, p0, Lcom/moloco/sdk/internal/publisher/w;->c:Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;

    .line 5
    iput-object p4, p0, Lcom/moloco/sdk/internal/publisher/w;->d:Ljava/lang/String;

    .line 6
    iput-object v1, p0, Lcom/moloco/sdk/internal/publisher/w;->e:Lcom/moloco/sdk/xenoss/sdkdevkit/android/persistenttransport/i;

    .line 7
    iput-object v3, p0, Lcom/moloco/sdk/internal/publisher/w;->f:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/r;

    .line 8
    iput-object v8, p0, Lcom/moloco/sdk/internal/publisher/w;->g:Lkotlin/jvm/functions/Function1;

    .line 9
    iput-object v4, p0, Lcom/moloco/sdk/internal/publisher/w;->h:Lcom/moloco/sdk/internal/publisher/v;

    .line 10
    iput-object v5, p0, Lcom/moloco/sdk/internal/publisher/w;->i:Lcom/moloco/sdk/publisher/AdFormatType;

    .line 11
    iput-object v6, p0, Lcom/moloco/sdk/internal/publisher/w;->j:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/z;

    .line 12
    iput-object v7, p0, Lcom/moloco/sdk/internal/publisher/w;->k:Lcom/moloco/sdk/internal/publisher/a;

    .line 13
    iput-object v9, p0, Lcom/moloco/sdk/internal/publisher/w;->l:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    .line 15
    invoke-static {}, Lcom/moloco/sdk/internal/scheduling/b;->a()Lcom/moloco/sdk/internal/scheduling/DispatcherProvider;

    move-result-object p1

    invoke-interface {p1}, Lcom/moloco/sdk/internal/scheduling/DispatcherProvider;->getMain()Lkotlin/coroutines/CoroutineContext;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iput-object v0, p0, Lcom/moloco/sdk/internal/publisher/w;->m:Lkotlinx/coroutines/CoroutineScope;

    .line 16
    sget-object p1, Lcom/moloco/sdk/internal/client_metrics_data/e;->q:Lcom/moloco/sdk/internal/client_metrics_data/e;

    invoke-virtual {p1}, Lcom/moloco/sdk/internal/client_metrics_data/e;->c()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v9, p1}, Lcom/moloco/sdk/acm/recorder/MetricsRecorder;->startTimerEvent(Ljava/lang/String;)Lcom/moloco/sdk/acm/TimerEvent;

    move-result-object p1

    sget-object p2, Lcom/moloco/sdk/internal/client_metrics_data/d;->c:Lcom/moloco/sdk/internal/client_metrics_data/d;

    invoke-virtual {p2}, Lcom/moloco/sdk/internal/client_metrics_data/d;->c()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v1

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "toLowerCase(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2, v1}, Lcom/moloco/sdk/acm/TimerEvent;->withTag(Ljava/lang/String;Ljava/lang/String;)Lcom/moloco/sdk/acm/TimerEvent;

    move-result-object p1

    iput-object p1, p0, Lcom/moloco/sdk/internal/publisher/w;->n:Lcom/moloco/sdk/acm/TimerEvent;

    .line 79
    new-instance v1, Lcom/moloco/sdk/internal/publisher/w$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/moloco/sdk/internal/publisher/w$$ExternalSyntheticLambda0;-><init>(Lcom/moloco/sdk/internal/publisher/w;)V

    .line 83
    new-instance v3, Lcom/moloco/sdk/internal/publisher/w$b;

    invoke-direct {v3, p0}, Lcom/moloco/sdk/internal/publisher/w$b;-><init>(Ljava/lang/Object;)V

    .line 85
    sget-object p1, Lcom/moloco/sdk/service_locator/a$a;->a:Lcom/moloco/sdk/service_locator/a$a;

    invoke-virtual {p1}, Lcom/moloco/sdk/service_locator/a$a;->b()Lcom/moloco/sdk/internal/services/K;

    move-result-object p1

    .line 86
    new-instance v7, Lcom/moloco/sdk/internal/publisher/w$$ExternalSyntheticLambda1;

    invoke-direct {v7, p0}, Lcom/moloco/sdk/internal/publisher/w$$ExternalSyntheticLambda1;-><init>(Lcom/moloco/sdk/internal/publisher/w;)V

    move-object v2, p4

    move-object v4, v5

    move-object v6, v9

    move-object v5, p1

    invoke-static/range {v0 .. v7}, Lcom/moloco/sdk/internal/publisher/e;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function1;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lcom/moloco/sdk/publisher/AdFormatType;Lcom/moloco/sdk/internal/services/K;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lkotlin/jvm/functions/Function0;)Lcom/moloco/sdk/publisher/AdLoad;

    move-result-object p1

    iput-object p1, p0, Lcom/moloco/sdk/internal/publisher/w;->p:Lcom/moloco/sdk/publisher/AdLoad;

    const/4 p1, 0x0

    .line 161
    invoke-interface {v8, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;

    iput-object p1, p0, Lcom/moloco/sdk/internal/publisher/w;->q:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lcom/moloco/sdk/internal/services/f;Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;Ljava/lang/String;Lcom/moloco/sdk/xenoss/sdkdevkit/android/persistenttransport/i;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/r;Lkotlin/jvm/functions/Function1;Lcom/moloco/sdk/internal/publisher/v;Lcom/moloco/sdk/publisher/AdFormatType;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/z;Lcom/moloco/sdk/internal/publisher/a;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 15

    move/from16 v0, p13

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_0

    .line 162
    new-instance v1, Lcom/moloco/sdk/internal/publisher/v;

    const/16 v7, 0x1f

    const/4 v8, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v1 .. v8}, Lcom/moloco/sdk/internal/publisher/v;-><init>(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/m;Lcom/moloco/sdk/internal/ortb/model/D;Lcom/moloco/sdk/internal/publisher/k;Lkotlinx/coroutines/Job;Lcom/moloco/sdk/internal/publisher/A;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v10, v1

    goto :goto_0

    :cond_0
    move-object/from16 v10, p8

    :goto_0
    move-object v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v11, p9

    move-object/from16 v12, p10

    move-object/from16 v13, p11

    move-object/from16 v14, p12

    .line 163
    invoke-direct/range {v2 .. v14}, Lcom/moloco/sdk/internal/publisher/w;-><init>(Landroid/content/Context;Lcom/moloco/sdk/internal/services/f;Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;Ljava/lang/String;Lcom/moloco/sdk/xenoss/sdkdevkit/android/persistenttransport/i;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/r;Lkotlin/jvm/functions/Function1;Lcom/moloco/sdk/internal/publisher/v;Lcom/moloco/sdk/publisher/AdFormatType;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/z;Lcom/moloco/sdk/internal/publisher/a;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;)V

    return-void
.end method

.method public static final synthetic a(Lcom/moloco/sdk/internal/publisher/w;)Lcom/moloco/sdk/internal/publisher/v;
    .locals 0

    .line 3
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/w;->h:Lcom/moloco/sdk/internal/publisher/v;

    return-object p0
.end method

.method public static final synthetic a(Lcom/moloco/sdk/internal/publisher/w;Lcom/moloco/sdk/internal/publisher/A;)Lcom/moloco/sdk/internal/publisher/w$e;
    .locals 0

    .line 5
    invoke-virtual {p0, p1}, Lcom/moloco/sdk/internal/publisher/w;->a(Lcom/moloco/sdk/internal/publisher/A;)Lcom/moloco/sdk/internal/publisher/w$e;

    move-result-object p0

    return-object p0
.end method

.method private final a(Lcom/moloco/sdk/internal/ortb/model/e;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/b;
    .locals 11

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 43
    invoke-static {p0, v0, v1, v0}, Lcom/moloco/sdk/internal/publisher/w;->a(Lcom/moloco/sdk/internal/publisher/w;Lcom/moloco/sdk/internal/t;ILjava/lang/Object;)V

    .line 45
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/ortb/model/e;->i()Lcom/moloco/sdk/internal/ortb/model/f;

    move-result-object v2

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/ortb/model/f;->a()Lcom/moloco/sdk/internal/ortb/model/z;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/ortb/model/z;->c()Ljava/lang/Boolean;

    move-result-object v2

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_4

    .line 48
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/ortb/model/e;->i()Lcom/moloco/sdk/internal/ortb/model/f;

    move-result-object v2

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/ortb/model/f;->a()Lcom/moloco/sdk/internal/ortb/model/z;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/ortb/model/z;->a()Lcom/moloco/sdk/internal/ortb/model/u;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/ortb/model/u;->i()Ljava/lang/Boolean;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    :cond_1
    move v7, v1

    .line 49
    sget-object v1, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/h;->a:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/h;

    invoke-virtual {p1}, Lcom/moloco/sdk/internal/ortb/model/e;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/h;->d(Ljava/lang/String;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/j;

    move-result-object v1

    .line 51
    iget-object v2, p0, Lcom/moloco/sdk/internal/publisher/w;->a:Landroid/content/Context;

    .line 52
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/ortb/model/e;->a()Ljava/lang/String;

    move-result-object v3

    .line 53
    new-instance v4, Lcom/moloco/sdk/internal/services/t;

    iget-object v5, p0, Lcom/moloco/sdk/internal/publisher/w;->f:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/r;

    iget-object v6, p0, Lcom/moloco/sdk/internal/publisher/w;->c:Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;

    invoke-direct {v4, v5, v6}, Lcom/moloco/sdk/internal/services/t;-><init>(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/r;Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;)V

    .line 54
    iget-object v5, p0, Lcom/moloco/sdk/internal/publisher/w;->j:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/z;

    .line 55
    iget-object v6, p0, Lcom/moloco/sdk/internal/publisher/w;->l:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    .line 57
    invoke-static {p1, v1}, Lcom/moloco/sdk/internal/publisher/u;->a(Lcom/moloco/sdk/internal/ortb/model/e;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/j;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/templates/renderer/a;

    move-result-object v8

    .line 58
    invoke-static/range {v2 .. v8}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/o;->a(Landroid/content/Context;Ljava/lang/String;Lcom/moloco/sdk/internal/services/s;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/z;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;ZLcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/templates/renderer/a;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/m;

    move-result-object v1

    .line 68
    iget-object v2, p0, Lcom/moloco/sdk/internal/publisher/w;->h:Lcom/moloco/sdk/internal/publisher/v;

    .line 69
    invoke-virtual {v2, v1}, Lcom/moloco/sdk/internal/publisher/v;->a(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/m;)V

    .line 70
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/ortb/model/e;->i()Lcom/moloco/sdk/internal/ortb/model/f;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lcom/moloco/sdk/internal/ortb/model/f;->i()Lcom/moloco/sdk/internal/ortb/model/D;

    move-result-object v3

    goto :goto_1

    :cond_2
    move-object v3, v0

    :goto_1
    invoke-virtual {v2, v3}, Lcom/moloco/sdk/internal/publisher/v;->a(Lcom/moloco/sdk/internal/ortb/model/D;)V

    .line 71
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/ortb/model/e;->e()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    new-instance v0, Lcom/moloco/sdk/internal/publisher/k;

    invoke-virtual {p1}, Lcom/moloco/sdk/internal/ortb/model/e;->e()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/moloco/sdk/internal/ortb/model/e;->m()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-direct {v0, v3, p1}, Lcom/moloco/sdk/internal/publisher/k;-><init>(Ljava/lang/String;Ljava/lang/Float;)V

    :cond_3
    invoke-virtual {v2, v0}, Lcom/moloco/sdk/internal/publisher/v;->a(Lcom/moloco/sdk/internal/publisher/k;)V

    return-object v1

    .line 76
    :cond_4
    iget-object v1, p0, Lcom/moloco/sdk/internal/publisher/w;->g:Lkotlin/jvm/functions/Function1;

    invoke-interface {v1, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;

    iput-object v1, p0, Lcom/moloco/sdk/internal/publisher/w;->q:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;

    .line 77
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/ortb/model/e;->i()Lcom/moloco/sdk/internal/ortb/model/f;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/ortb/model/f;->g()Lcom/moloco/sdk/internal/ortb/model/B;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/ortb/model/B;->e()Lcom/moloco/sdk/internal/ortb/model/c;

    move-result-object v1

    goto :goto_2

    :cond_5
    move-object v1, v0

    :goto_2
    iput-object v1, p0, Lcom/moloco/sdk/internal/publisher/w;->r:Lcom/moloco/sdk/internal/ortb/model/c;

    .line 80
    iget-object v2, p0, Lcom/moloco/sdk/internal/publisher/w;->a:Landroid/content/Context;

    .line 81
    iget-object v3, p0, Lcom/moloco/sdk/internal/publisher/w;->c:Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;

    .line 83
    iget-object v6, p0, Lcom/moloco/sdk/internal/publisher/w;->f:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/r;

    .line 84
    iget-object v7, p0, Lcom/moloco/sdk/internal/publisher/w;->j:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/z;

    .line 85
    iget-object v8, p0, Lcom/moloco/sdk/internal/publisher/w;->l:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/4 v4, 0x0

    move-object v5, p1

    .line 86
    invoke-static/range {v2 .. v10}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/o;->a(Landroid/content/Context;Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/j;Lcom/moloco/sdk/internal/ortb/model/e;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/r;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/z;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;ILjava/lang/Object;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/m;

    move-result-object p1

    .line 95
    iget-object v1, p0, Lcom/moloco/sdk/internal/publisher/w;->h:Lcom/moloco/sdk/internal/publisher/v;

    .line 96
    invoke-virtual {v1, p1}, Lcom/moloco/sdk/internal/publisher/v;->a(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/m;)V

    .line 97
    invoke-virtual {v5}, Lcom/moloco/sdk/internal/ortb/model/e;->i()Lcom/moloco/sdk/internal/ortb/model/f;

    move-result-object v2

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/ortb/model/f;->i()Lcom/moloco/sdk/internal/ortb/model/D;

    move-result-object v2

    goto :goto_3

    :cond_6
    move-object v2, v0

    :goto_3
    invoke-virtual {v1, v2}, Lcom/moloco/sdk/internal/publisher/v;->a(Lcom/moloco/sdk/internal/ortb/model/D;)V

    .line 98
    invoke-virtual {v5}, Lcom/moloco/sdk/internal/ortb/model/e;->e()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_7

    new-instance v0, Lcom/moloco/sdk/internal/publisher/k;

    invoke-virtual {v5}, Lcom/moloco/sdk/internal/ortb/model/e;->e()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5}, Lcom/moloco/sdk/internal/ortb/model/e;->m()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Lcom/moloco/sdk/internal/publisher/k;-><init>(Ljava/lang/String;Ljava/lang/Float;)V

    :cond_7
    invoke-virtual {v1, v0}, Lcom/moloco/sdk/internal/publisher/v;->a(Lcom/moloco/sdk/internal/publisher/k;)V

    return-object p1
.end method

.method public static final synthetic a(Lcom/moloco/sdk/internal/publisher/w;Lcom/moloco/sdk/internal/ortb/model/e;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/b;
    .locals 0

    .line 6
    invoke-direct {p0, p1}, Lcom/moloco/sdk/internal/publisher/w;->a(Lcom/moloco/sdk/internal/ortb/model/e;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/b;

    move-result-object p0

    return-object p0
.end method

.method public static final a(Lcom/moloco/sdk/internal/publisher/w;J)Lkotlin/time/Duration;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/w;->k:Lcom/moloco/sdk/internal/publisher/a;

    invoke-virtual {p0}, Lcom/moloco/sdk/internal/publisher/a;->a()J

    move-result-wide p0

    invoke-static {p0, p1}, Lkotlin/time/Duration;->box-impl(J)Lkotlin/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic a(Lcom/moloco/sdk/internal/publisher/w;Lcom/moloco/sdk/internal/t;)V
    .locals 0

    .line 2
    invoke-direct {p0, p1}, Lcom/moloco/sdk/internal/publisher/w;->a(Lcom/moloco/sdk/internal/t;)V

    return-void
.end method

.method public static synthetic a(Lcom/moloco/sdk/internal/publisher/w;Lcom/moloco/sdk/internal/t;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 8
    :cond_0
    invoke-direct {p0, p1}, Lcom/moloco/sdk/internal/publisher/w;->a(Lcom/moloco/sdk/internal/t;)V

    return-void
.end method

.method public static final synthetic a(Lcom/moloco/sdk/internal/publisher/w;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/a;Lcom/moloco/sdk/internal/publisher/A;)V
    .locals 0

    .line 4
    invoke-virtual {p0, p1, p2}, Lcom/moloco/sdk/internal/publisher/w;->a(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/a;Lcom/moloco/sdk/internal/publisher/A;)V

    return-void
.end method

.method private final a(Lcom/moloco/sdk/internal/t;)V
    .locals 4

    .line 9
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/w;->h:Lcom/moloco/sdk/internal/publisher/v;

    .line 10
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/publisher/v;->b()Lkotlinx/coroutines/Job;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    invoke-static {v1, v3, v2, v3}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 11
    :cond_0
    invoke-virtual {v0, v3}, Lcom/moloco/sdk/internal/publisher/v;->a(Lkotlinx/coroutines/Job;)V

    .line 14
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/w;->h:Lcom/moloco/sdk/internal/publisher/v;

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/publisher/v;->a()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/m;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/a;->l()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-ne v0, v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 16
    :goto_0
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/w;->h:Lcom/moloco/sdk/internal/publisher/v;

    .line 17
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/publisher/v;->a()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/m;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-interface {v1}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/l;->destroy()V

    .line 18
    :cond_2
    invoke-virtual {v0, v3}, Lcom/moloco/sdk/internal/publisher/v;->a(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/m;)V

    .line 21
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/w;->h:Lcom/moloco/sdk/internal/publisher/v;

    .line 22
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/publisher/v;->d()Lcom/moloco/sdk/internal/publisher/A;

    move-result-object v1

    .line 23
    invoke-virtual {v0, v3}, Lcom/moloco/sdk/internal/publisher/v;->a(Lcom/moloco/sdk/internal/publisher/A;)V

    if-eqz p1, :cond_3

    if-eqz v1, :cond_3

    .line 30
    invoke-interface {v1, p1}, Lcom/moloco/sdk/internal/publisher/A;->a(Lcom/moloco/sdk/internal/t;)V

    :cond_3
    if-eqz v2, :cond_4

    if-eqz v1, :cond_4

    .line 34
    iget-object p1, p0, Lcom/moloco/sdk/internal/publisher/w;->d:Ljava/lang/String;

    const/4 v0, 0x6

    invoke-static {p1, v3, v3, v0, v3}, Lcom/moloco/sdk/publisher/MolocoAdKt;->createAdInfo$default(Ljava/lang/String;Ljava/lang/Float;Ljava/lang/String;ILjava/lang/Object;)Lcom/moloco/sdk/publisher/MolocoAd;

    move-result-object p1

    invoke-interface {v1, p1}, Lcom/moloco/sdk/internal/publisher/A;->onAdHidden(Lcom/moloco/sdk/publisher/MolocoAd;)V

    .line 39
    :cond_4
    iget-object p1, p0, Lcom/moloco/sdk/internal/publisher/w;->h:Lcom/moloco/sdk/internal/publisher/v;

    invoke-virtual {p1, v3}, Lcom/moloco/sdk/internal/publisher/v;->a(Lcom/moloco/sdk/internal/ortb/model/D;)V

    .line 41
    iget-object p1, p0, Lcom/moloco/sdk/internal/publisher/w;->h:Lcom/moloco/sdk/internal/publisher/v;

    invoke-virtual {p1, v3}, Lcom/moloco/sdk/internal/publisher/v;->a(Lcom/moloco/sdk/internal/publisher/k;)V

    return-void
.end method

.method public static final synthetic b(Lcom/moloco/sdk/internal/publisher/w;Lcom/moloco/sdk/internal/publisher/A;)Lcom/moloco/sdk/internal/publisher/w$f;
    .locals 0

    .line 2
    invoke-virtual {p0, p1}, Lcom/moloco/sdk/internal/publisher/w;->b(Lcom/moloco/sdk/internal/publisher/A;)Lcom/moloco/sdk/internal/publisher/w$f;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic b(Lcom/moloco/sdk/internal/publisher/w;)Lcom/moloco/sdk/publisher/AdFormatType;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/w;->i:Lcom/moloco/sdk/publisher/AdFormatType;

    return-object p0
.end method

.method public static final synthetic c(Lcom/moloco/sdk/internal/publisher/w;)Lcom/moloco/sdk/publisher/AdLoad;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/w;->p:Lcom/moloco/sdk/publisher/AdLoad;

    return-object p0
.end method

.method public static final synthetic d(Lcom/moloco/sdk/internal/publisher/w;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/w;->d:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic e(Lcom/moloco/sdk/internal/publisher/w;)Lcom/moloco/sdk/internal/services/f;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/w;->b:Lcom/moloco/sdk/internal/services/f;

    return-object p0
.end method

.method public static final synthetic f(Lcom/moloco/sdk/internal/publisher/w;)Lcom/moloco/sdk/internal/ortb/model/c;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/w;->r:Lcom/moloco/sdk/internal/ortb/model/c;

    return-object p0
.end method

.method public static final synthetic g(Lcom/moloco/sdk/internal/publisher/w;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/w;->c:Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a;

    return-object p0
.end method

.method public static final synthetic h(Lcom/moloco/sdk/internal/publisher/w;)Lcom/moloco/sdk/acm/recorder/MetricsRecorder;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/w;->l:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    return-object p0
.end method

.method public static final synthetic i(Lcom/moloco/sdk/internal/publisher/w;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/w;->q:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;

    return-object p0
.end method

.method public static final synthetic j(Lcom/moloco/sdk/internal/publisher/w;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/persistenttransport/i;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/w;->e:Lcom/moloco/sdk/xenoss/sdkdevkit/android/persistenttransport/i;

    return-object p0
.end method

.method public static final k(Lcom/moloco/sdk/internal/publisher/w;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/j;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/publisher/w;->b()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/j;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a()Lcom/moloco/sdk/internal/publisher/k;
    .locals 1

    .line 7
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/w;->h:Lcom/moloco/sdk/internal/publisher/v;

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/publisher/v;->c()Lcom/moloco/sdk/internal/publisher/k;

    move-result-object v0

    return-object v0
.end method

.method public final a(Lcom/moloco/sdk/internal/publisher/A;)Lcom/moloco/sdk/internal/publisher/w$e;
    .locals 1

    .line 104
    new-instance v0, Lcom/moloco/sdk/internal/publisher/w$e;

    invoke-direct {v0, p0, p1}, Lcom/moloco/sdk/internal/publisher/w$e;-><init>(Lcom/moloco/sdk/internal/publisher/w;Lcom/moloco/sdk/internal/publisher/A;)V

    return-object v0
.end method

.method public a(JJ)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/w;->k:Lcom/moloco/sdk/internal/publisher/a;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/moloco/sdk/internal/publisher/a;->a(JJ)V

    return-void
.end method

.method public final a(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/a;Lcom/moloco/sdk/internal/publisher/A;)V
    .locals 10

    .line 99
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/w;->h:Lcom/moloco/sdk/internal/publisher/v;

    .line 100
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/publisher/v;->b()Lkotlinx/coroutines/Job;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const/4 v3, 0x1

    invoke-static {v1, v2, v3, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 101
    :cond_0
    iget-object v4, p0, Lcom/moloco/sdk/internal/publisher/w;->m:Lkotlinx/coroutines/CoroutineScope;

    new-instance v7, Lcom/moloco/sdk/internal/publisher/w$c;

    invoke-direct {v7, p1, p2, p0, v2}, Lcom/moloco/sdk/internal/publisher/w$c;-><init>(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/a;Lcom/moloco/sdk/internal/publisher/A;Lcom/moloco/sdk/internal/publisher/w;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/moloco/sdk/internal/publisher/v;->a(Lkotlinx/coroutines/Job;)V

    return-void
.end method

.method public final a(Lkotlin/jvm/functions/Function0;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 103
    iput-object p1, p0, Lcom/moloco/sdk/internal/publisher/w;->t:Lkotlin/jvm/functions/Function0;

    return-void
.end method

.method public final a(Lkotlin/jvm/functions/Function1;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 102
    iput-object p1, p0, Lcom/moloco/sdk/internal/publisher/w;->s:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method public final b(Lcom/moloco/sdk/internal/publisher/A;)Lcom/moloco/sdk/internal/publisher/w$f;
    .locals 1

    .line 5
    new-instance v0, Lcom/moloco/sdk/internal/publisher/w$f;

    invoke-direct {v0, p0, p1}, Lcom/moloco/sdk/internal/publisher/w$f;-><init>(Lcom/moloco/sdk/internal/publisher/w;Lcom/moloco/sdk/internal/publisher/A;)V

    return-object v0
.end method

.method public final b()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/j;
    .locals 1

    .line 3
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/w;->h:Lcom/moloco/sdk/internal/publisher/v;

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/publisher/v;->a()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/m;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/k;->getCreativeType()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/j;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final b(Lkotlin/jvm/functions/Function0;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 4
    iput-object p1, p0, Lcom/moloco/sdk/internal/publisher/w;->u:Lkotlin/jvm/functions/Function0;

    return-void
.end method

.method public final c()Lkotlin/jvm/functions/Function0;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 2
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/w;->t:Lkotlin/jvm/functions/Function0;

    return-object v0
.end method

.method public final d()Lkotlin/jvm/functions/Function0;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 2
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/w;->u:Lkotlin/jvm/functions/Function0;

    return-object v0
.end method

.method public destroy()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/w;->m:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 2
    invoke-static {p0, v1, v2, v1}, Lcom/moloco/sdk/internal/publisher/w;->a(Lcom/moloco/sdk/internal/publisher/w;Lcom/moloco/sdk/internal/t;ILjava/lang/Object;)V

    .line 3
    iput-object v1, p0, Lcom/moloco/sdk/internal/publisher/w;->s:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method public final e()Lcom/moloco/sdk/internal/ortb/model/D;
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/w;->h:Lcom/moloco/sdk/internal/publisher/v;

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/publisher/v;->e()Lcom/moloco/sdk/internal/ortb/model/D;

    move-result-object v0

    return-object v0
.end method

.method public final f()Lkotlin/jvm/functions/Function1;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 2
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/w;->s:Lkotlin/jvm/functions/Function1;

    return-object v0
.end method

.method public final g()Ljava/lang/Boolean;
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/w;->h:Lcom/moloco/sdk/internal/publisher/v;

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/publisher/v;->a()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/m;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/n;->k()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getCreateAdObjectDuration-UwyO8pc()J
    .locals 2

    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/w;->k:Lcom/moloco/sdk/internal/publisher/a;

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/publisher/a;->getCreateAdObjectDuration-UwyO8pc()J

    move-result-wide v0

    return-wide v0
.end method

.method public isLoaded()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/w;->p:Lcom/moloco/sdk/publisher/AdLoad;

    invoke-interface {v0}, Lcom/moloco/sdk/publisher/AdLoad;->isLoaded()Z

    move-result v0

    return v0
.end method

.method public load(Ljava/lang/String;Lcom/moloco/sdk/publisher/AdLoad$Listener;)V
    .locals 7

    const-string v0, "bidResponseJson"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/w;->l:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    iget-object v1, p0, Lcom/moloco/sdk/internal/publisher/w;->n:Lcom/moloco/sdk/acm/TimerEvent;

    invoke-interface {v0, v1}, Lcom/moloco/sdk/acm/recorder/MetricsRecorder;->recordTimerEvent(Lcom/moloco/sdk/acm/TimerEvent;)V

    .line 3
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/w;->l:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    sget-object v1, Lcom/moloco/sdk/internal/client_metrics_data/e;->p:Lcom/moloco/sdk/internal/client_metrics_data/e;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/client_metrics_data/e;->c()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/moloco/sdk/acm/recorder/MetricsRecorder;->startTimerEvent(Ljava/lang/String;)Lcom/moloco/sdk/acm/TimerEvent;

    move-result-object v0

    iput-object v0, p0, Lcom/moloco/sdk/internal/publisher/w;->o:Lcom/moloco/sdk/acm/TimerEvent;

    .line 4
    iget-object v1, p0, Lcom/moloco/sdk/internal/publisher/w;->m:Lkotlinx/coroutines/CoroutineScope;

    new-instance v4, Lcom/moloco/sdk/internal/publisher/w$d;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, p2, v0}, Lcom/moloco/sdk/internal/publisher/w$d;-><init>(Lcom/moloco/sdk/internal/publisher/w;Ljava/lang/String;Lcom/moloco/sdk/publisher/AdLoad$Listener;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public setCreateAdObjectDuration-LRDsOJo(J)V
    .locals 1

    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/w;->k:Lcom/moloco/sdk/internal/publisher/a;

    invoke-virtual {v0, p1, p2}, Lcom/moloco/sdk/internal/publisher/a;->setCreateAdObjectDuration-LRDsOJo(J)V

    return-void
.end method

.method public show(Lcom/moloco/sdk/publisher/AdShowListener;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/w;->o:Lcom/moloco/sdk/acm/TimerEvent;

    const-string v1, "toLowerCase(...)"

    if-eqz v0, :cond_2

    .line 2
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/publisher/w;->b()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/j;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez v2, :cond_1

    :cond_0
    sget-object v2, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/j;->g:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/j;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    :cond_1
    iget-object v3, p0, Lcom/moloco/sdk/internal/publisher/w;->l:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    .line 5
    sget-object v4, Lcom/moloco/sdk/internal/client_metrics_data/d;->c:Lcom/moloco/sdk/internal/client_metrics_data/d;

    invoke-virtual {v4}, Lcom/moloco/sdk/internal/client_metrics_data/d;->c()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/moloco/sdk/internal/publisher/w;->i:Lcom/moloco/sdk/publisher/AdFormatType;

    invoke-virtual {v5}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v4, v5}, Lcom/moloco/sdk/acm/TimerEvent;->withTag(Ljava/lang/String;Ljava/lang/String;)Lcom/moloco/sdk/acm/TimerEvent;

    move-result-object v0

    .line 6
    sget-object v4, Lcom/moloco/sdk/internal/client_metrics_data/d;->j:Lcom/moloco/sdk/internal/client_metrics_data/d;

    invoke-virtual {v4}, Lcom/moloco/sdk/internal/client_metrics_data/d;->c()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4, v2}, Lcom/moloco/sdk/acm/TimerEvent;->withTag(Ljava/lang/String;Ljava/lang/String;)Lcom/moloco/sdk/acm/TimerEvent;

    move-result-object v0

    .line 7
    invoke-interface {v3, v0}, Lcom/moloco/sdk/acm/recorder/MetricsRecorder;->recordTimerEvent(Lcom/moloco/sdk/acm/TimerEvent;)V

    .line 13
    :cond_2
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/w;->l:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    new-instance v2, Lcom/moloco/sdk/acm/CountEvent;

    sget-object v3, Lcom/moloco/sdk/internal/client_metrics_data/b;->A:Lcom/moloco/sdk/internal/client_metrics_data/b;

    invoke-virtual {v3}, Lcom/moloco/sdk/internal/client_metrics_data/b;->c()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/moloco/sdk/acm/CountEvent;-><init>(Ljava/lang/String;)V

    .line 14
    sget-object v3, Lcom/moloco/sdk/internal/client_metrics_data/d;->c:Lcom/moloco/sdk/internal/client_metrics_data/d;

    invoke-virtual {v3}, Lcom/moloco/sdk/internal/client_metrics_data/d;->c()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/moloco/sdk/internal/publisher/w;->i:Lcom/moloco/sdk/publisher/AdFormatType;

    invoke-virtual {v4}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v3, v4}, Lcom/moloco/sdk/acm/CountEvent;->withTag(Ljava/lang/String;Ljava/lang/String;)Lcom/moloco/sdk/acm/CountEvent;

    move-result-object v1

    .line 15
    invoke-interface {v0, v1}, Lcom/moloco/sdk/acm/recorder/MetricsRecorder;->recordCountEvent(Lcom/moloco/sdk/acm/CountEvent;)V

    .line 18
    iget-object v2, p0, Lcom/moloco/sdk/internal/publisher/w;->m:Lkotlinx/coroutines/CoroutineScope;

    new-instance v5, Lcom/moloco/sdk/internal/publisher/w$g;

    const/4 v0, 0x0

    invoke-direct {v5, p1, p0, v0}, Lcom/moloco/sdk/internal/publisher/w$g;-><init>(Lcom/moloco/sdk/publisher/AdShowListener;Lcom/moloco/sdk/internal/publisher/w;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
