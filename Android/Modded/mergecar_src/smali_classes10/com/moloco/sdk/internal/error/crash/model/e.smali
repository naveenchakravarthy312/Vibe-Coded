.class public final Lcom/moloco/sdk/internal/error/crash/model/e;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lcom/moloco/sdk/internal/error/crash/model/e;

.field public static final b:Lkotlinx/serialization/json/Json;

.field public static final c:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/moloco/sdk/internal/error/crash/model/e;

    invoke-direct {v0}, Lcom/moloco/sdk/internal/error/crash/model/e;-><init>()V

    sput-object v0, Lcom/moloco/sdk/internal/error/crash/model/e;->a:Lcom/moloco/sdk/internal/error/crash/model/e;

    .line 1
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/model/e$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/moloco/sdk/internal/error/crash/model/e$$ExternalSyntheticLambda0;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v1, v0, v2, v1}, Lkotlinx/serialization/json/JsonKt;->Json$default(Lkotlinx/serialization/json/Json;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lkotlinx/serialization/json/Json;

    move-result-object v0

    sput-object v0, Lcom/moloco/sdk/internal/error/crash/model/e;->b:Lkotlinx/serialization/json/Json;

    const/16 v0, 0x8

    sput v0, Lcom/moloco/sdk/internal/error/crash/model/e;->c:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final a(Lkotlinx/serialization/json/JsonBuilder;)Lkotlin/Unit;
    .locals 2

    const-string v0, "$this$Json"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 2
    invoke-virtual {p0, v0}, Lkotlinx/serialization/json/JsonBuilder;->setEncodeDefaults(Z)V

    const/4 v1, 0x0

    .line 3
    invoke-virtual {p0, v1}, Lkotlinx/serialization/json/JsonBuilder;->setExplicitNulls(Z)V

    .line 4
    invoke-virtual {p0, v0}, Lkotlinx/serialization/json/JsonBuilder;->setIgnoreUnknownKeys(Z)V

    .line 5
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static synthetic a()V
    .locals 0

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Lcom/moloco/sdk/internal/error/crash/model/d;
    .locals 2

    const-string v0, "raw"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    sget-object v0, Lcom/moloco/sdk/internal/error/crash/model/e;->b:Lkotlinx/serialization/json/Json;

    sget-object v1, Lcom/moloco/sdk/internal/error/crash/model/d;->Companion:Lcom/moloco/sdk/internal/error/crash/model/d$b;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/error/crash/model/d$b;->serializer()Lkotlinx/serialization/KSerializer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lkotlinx/serialization/json/Json;->decodeFromString(Lkotlinx/serialization/DeserializationStrategy;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/moloco/sdk/internal/error/crash/model/d;

    return-object p1
.end method

.method public final a(Lcom/moloco/sdk/internal/error/crash/model/d;)Ljava/lang/String;
    .locals 2

    const-string v0, "report"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    sget-object v0, Lcom/moloco/sdk/internal/error/crash/model/e;->b:Lkotlinx/serialization/json/Json;

    sget-object v1, Lcom/moloco/sdk/internal/error/crash/model/d;->Companion:Lcom/moloco/sdk/internal/error/crash/model/d$b;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/error/crash/model/d$b;->serializer()Lkotlinx/serialization/KSerializer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lkotlinx/serialization/json/Json;->encodeToString(Lkotlinx/serialization/SerializationStrategy;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
