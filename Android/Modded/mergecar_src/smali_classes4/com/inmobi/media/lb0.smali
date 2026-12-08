.class public final Lcom/inmobi/media/lb0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final a:Lcom/inmobi/media/lb0;

.field public static final b:Lcom/inmobi/media/wc0;

.field public static final c:Lkotlinx/coroutines/CoroutineScope;

.field public static final d:Lkotlin/Lazy;

.field public static final e:Lkotlin/Lazy;

.field public static final f:Lcom/inmobi/media/jb0;

.field public static final g:Lkotlin/Lazy;

.field public static final h:Lkotlin/Lazy;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/inmobi/media/lb0;

    invoke-direct {v0}, Lcom/inmobi/media/lb0;-><init>()V

    sput-object v0, Lcom/inmobi/media/lb0;->a:Lcom/inmobi/media/lb0;

    .line 1
    new-instance v0, Lcom/inmobi/media/wc0;

    invoke-direct {v0}, Lcom/inmobi/media/wc0;-><init>()V

    sput-object v0, Lcom/inmobi/media/lb0;->b:Lcom/inmobi/media/wc0;

    .line 2
    sget-object v0, Lcom/inmobi/media/nm;->d:Lkotlinx/coroutines/CoroutineScope;

    .line 3
    sput-object v0, Lcom/inmobi/media/lb0;->c:Lkotlinx/coroutines/CoroutineScope;

    .line 4
    new-instance v0, Lcom/inmobi/media/lb0$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/inmobi/media/lb0$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/inmobi/media/lb0;->d:Lkotlin/Lazy;

    .line 5
    new-instance v0, Lcom/inmobi/media/lb0$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/inmobi/media/lb0$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/inmobi/media/lb0;->e:Lkotlin/Lazy;

    .line 8
    new-instance v0, Lcom/inmobi/media/jb0;

    invoke-direct {v0}, Lcom/inmobi/media/jb0;-><init>()V

    sput-object v0, Lcom/inmobi/media/lb0;->f:Lcom/inmobi/media/jb0;

    .line 12
    new-instance v0, Lcom/inmobi/media/lb0$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/inmobi/media/lb0$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/inmobi/media/lb0;->g:Lkotlin/Lazy;

    .line 32
    new-instance v0, Lcom/inmobi/media/lb0$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/inmobi/media/lb0$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/inmobi/media/lb0;->h:Lkotlin/Lazy;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final a()Lcom/inmobi/media/cc0;
    .locals 2

    .line 1
    new-instance v0, Lcom/inmobi/media/cc0;

    new-instance v1, Lcom/inmobi/media/nb0;

    invoke-direct {v1}, Lcom/inmobi/media/nb0;-><init>()V

    invoke-direct {v0, v1}, Lcom/inmobi/media/cc0;-><init>(Lcom/inmobi/media/nb0;)V

    return-object v0
.end method

.method public static final b()Lcom/inmobi/media/sb0;
    .locals 2

    .line 1
    new-instance v0, Lcom/inmobi/media/sb0;

    invoke-direct {v0}, Lcom/inmobi/media/sb0;-><init>()V

    .line 2
    new-instance v1, Lcom/inmobi/media/eo;

    invoke-direct {v1}, Lcom/inmobi/media/eo;-><init>()V

    invoke-virtual {v0, v1}, Lcom/inmobi/media/sb0;->a(Lcom/inmobi/media/qb0;)V

    .line 3
    new-instance v1, Lcom/inmobi/media/y4;

    invoke-direct {v1}, Lcom/inmobi/media/y4;-><init>()V

    invoke-virtual {v0, v1}, Lcom/inmobi/media/sb0;->a(Lcom/inmobi/media/qb0;)V

    .line 4
    new-instance v1, Lcom/inmobi/media/uk;

    invoke-direct {v1}, Lcom/inmobi/media/uk;-><init>()V

    invoke-virtual {v0, v1}, Lcom/inmobi/media/sb0;->a(Lcom/inmobi/media/qb0;)V

    .line 5
    new-instance v1, Lcom/inmobi/media/k30;

    invoke-direct {v1}, Lcom/inmobi/media/k30;-><init>()V

    invoke-virtual {v0, v1}, Lcom/inmobi/media/sb0;->a(Lcom/inmobi/media/qb0;)V

    .line 6
    new-instance v1, Lcom/inmobi/media/fo;

    invoke-direct {v1}, Lcom/inmobi/media/fo;-><init>()V

    invoke-virtual {v0, v1}, Lcom/inmobi/media/sb0;->a(Lcom/inmobi/media/qb0;)V

    .line 7
    new-instance v1, Lcom/inmobi/media/q5;

    invoke-direct {v1}, Lcom/inmobi/media/q5;-><init>()V

    invoke-virtual {v0, v1}, Lcom/inmobi/media/sb0;->a(Lcom/inmobi/media/qb0;)V

    return-object v0
.end method

.method public static final c()Lcom/inmobi/media/pd0;
    .locals 2

    .line 1
    new-instance v0, Lcom/inmobi/media/pd0;

    .line 2
    sget-object v1, Lcom/inmobi/media/lb0;->c:Lkotlinx/coroutines/CoroutineScope;

    .line 3
    invoke-direct {v0, v1}, Lcom/inmobi/media/pd0;-><init>(Lkotlinx/coroutines/CoroutineScope;)V

    return-object v0
.end method

.method public static final d()Lcom/inmobi/media/core/config/models/SignalsConfig;
    .locals 2

    .line 1
    sget-object v0, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v1, Lcom/inmobi/media/core/config/models/SignalsConfig;

    invoke-virtual {v0, v1}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v0

    .line 2
    check-cast v0, Lcom/inmobi/media/core/config/models/SignalsConfig;

    return-object v0
.end method
