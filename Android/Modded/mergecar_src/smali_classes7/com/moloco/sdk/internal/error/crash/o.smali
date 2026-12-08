.class public final Lcom/moloco/sdk/internal/error/crash/o;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMolocoStackPrefixes.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MolocoStackPrefixes.kt\ncom/moloco/sdk/internal/error/crash/MolocoStackPrefixes\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,36:1\n1761#2,3:37\n*S KotlinDebug\n*F\n+ 1 MolocoStackPrefixes.kt\ncom/moloco/sdk/internal/error/crash/MolocoStackPrefixes\n*L\n32#1:37,3\n*E\n"
.end annotation


# static fields
.field public static final a:Lcom/moloco/sdk/internal/error/crash/o;

.field public static final b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final c:Ljava/lang/String; = "com.moloco.sdk.internal.error.crash"

.field public static final d:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/moloco/sdk/internal/error/crash/o;

    invoke-direct {v0}, Lcom/moloco/sdk/internal/error/crash/o;-><init>()V

    sput-object v0, Lcom/moloco/sdk/internal/error/crash/o;->a:Lcom/moloco/sdk/internal/error/crash/o;

    const/4 v0, 0x4

    .line 1
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "com.moloco.sdk."

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "com.google.ads.mediation.moloco"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "com.ironsource.adapters.moloco"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "com.applovin.mediation.adapters.Moloco"

    aput-object v2, v0, v1

    .line 2
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/moloco/sdk/internal/error/crash/o;->b:Ljava/util/List;

    const/16 v0, 0x8

    sput v0, Lcom/moloco/sdk/internal/error/crash/o;->d:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Z
    .locals 4

    const-string v0, "className"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 1
    const-string v2, "com.moloco.sdk.internal.error.crash"

    const/4 v3, 0x0

    invoke-static {p1, v2, v3, v0, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final b(Ljava/lang/String;)Z
    .locals 5

    const-string v0, "className"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v0, Lcom/moloco/sdk/internal/error/crash/o;->b:Ljava/util/List;

    .line 6
    instance-of v1, v0, Ljava/util/Collection;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 7
    :cond_0
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v3, 0x2

    const/4 v4, 0x0

    .line 8
    invoke-static {p1, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_2
    :goto_0
    return v2
.end method
