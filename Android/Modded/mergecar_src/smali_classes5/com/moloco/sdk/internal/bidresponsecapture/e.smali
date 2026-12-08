.class public final Lcom/moloco/sdk/internal/bidresponsecapture/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/moloco/sdk/internal/bidresponsecapture/d;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moloco/sdk/internal/bidresponsecapture/e$a;,
        Lcom/moloco/sdk/internal/bidresponsecapture/e$b;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBidResponseUploader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BidResponseUploader.kt\ncom/moloco/sdk/internal/bidresponsecapture/BidResponseUploaderImpl\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 Json.kt\nkotlinx/serialization/json/Json\n+ 4 builders.kt\nio/ktor/client/request/BuildersKt\n+ 5 RequestBody.kt\nio/ktor/client/request/RequestBodyKt\n+ 6 Type.kt\nio/ktor/util/reflect/TypeKt\n*L\n1#1,135:1\n1#2:136\n205#3:137\n566#4:138\n369#4,3:139\n567#4,2:142\n569#4:167\n372#4,3:168\n43#4:171\n16#5,4:144\n21#5,10:157\n69#6:148\n84#6,8:149\n*S KotlinDebug\n*F\n+ 1 BidResponseUploader.kt\ncom/moloco/sdk/internal/bidresponsecapture/BidResponseUploaderImpl\n*L\n76#1:137\n90#1:138\n90#1:139,3\n90#1:142,2\n90#1:167\n90#1:168,3\n90#1:171\n91#1:144,4\n91#1:157,10\n91#1:148\n91#1:149,8\n*E\n"
.end annotation


# static fields
.field public static final e:Lcom/moloco/sdk/internal/bidresponsecapture/e$a;

.field public static final f:I

.field public static final g:Ljava/lang/String; = "BidResponseUploader"

.field public static final h:J = 0x1388L


# instance fields
.field public final a:Lio/ktor/client/HttpClient;

.field public final b:Lcom/moloco/sdk/internal/bidresponsecapture/b;

.field public final c:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/moloco/sdk/internal/bidresponsecapture/e$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/moloco/sdk/internal/bidresponsecapture/e$a;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/moloco/sdk/internal/bidresponsecapture/e;->e:Lcom/moloco/sdk/internal/bidresponsecapture/e$a;

    const/16 v0, 0x8

    sput v0, Lcom/moloco/sdk/internal/bidresponsecapture/e;->f:I

    return-void
.end method

.method public constructor <init>(Lio/ktor/client/HttpClient;Lcom/moloco/sdk/internal/bidresponsecapture/b;Lkotlin/jvm/functions/Function0;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/ktor/client/HttpClient;",
            "Lcom/moloco/sdk/internal/bidresponsecapture/b;",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlinx/coroutines/CoroutineScope;",
            ")V"
        }
    .end annotation

    const-string v0, "httpClient"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "gate"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "publisherIdProvider"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e;->a:Lio/ktor/client/HttpClient;

    .line 3
    iput-object p2, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e;->b:Lcom/moloco/sdk/internal/bidresponsecapture/b;

    .line 4
    iput-object p3, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e;->c:Lkotlin/jvm/functions/Function0;

    .line 5
    iput-object p4, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e;->d:Lkotlinx/coroutines/CoroutineScope;

    return-void
.end method

.method public synthetic constructor <init>(Lio/ktor/client/HttpClient;Lcom/moloco/sdk/internal/bidresponsecapture/b;Lkotlin/jvm/functions/Function0;Lkotlinx/coroutines/CoroutineScope;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    .line 6
    sget-object p4, Lcom/moloco/sdk/internal/bidresponsecapture/c;->a:Lcom/moloco/sdk/internal/bidresponsecapture/c;

    invoke-virtual {p4}, Lcom/moloco/sdk/internal/bidresponsecapture/c;->a()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p4

    .line 7
    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/moloco/sdk/internal/bidresponsecapture/e;-><init>(Lio/ktor/client/HttpClient;Lcom/moloco/sdk/internal/bidresponsecapture/b;Lkotlin/jvm/functions/Function0;Lkotlinx/coroutines/CoroutineScope;)V

    return-void
.end method

.method public static final synthetic a(Lcom/moloco/sdk/internal/bidresponsecapture/e;Lcom/moloco/sdk/internal/bidresponsecapture/a;Ljava/lang/String;ILcom/moloco/sdk/publisher/AdFormatType;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual/range {p0 .. p6}, Lcom/moloco/sdk/internal/bidresponsecapture/e;->a(Lcom/moloco/sdk/internal/bidresponsecapture/a;Ljava/lang/String;ILcom/moloco/sdk/publisher/AdFormatType;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a(Lcom/moloco/sdk/internal/bidresponsecapture/a;Ljava/lang/String;ILcom/moloco/sdk/publisher/AdFormatType;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/moloco/sdk/internal/bidresponsecapture/a;",
            "Ljava/lang/String;",
            "I",
            "Lcom/moloco/sdk/publisher/AdFormatType;",
            "Lcom/moloco/sdk/acm/recorder/MetricsRecorder;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v1, p0

    move/from16 v0, p3

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    const-string v5, "POST bid response \u2192 "

    const-string v6, "Bid response upload response: "

    instance-of v7, v4, Lcom/moloco/sdk/internal/bidresponsecapture/e$c;

    if-eqz v7, :cond_0

    move-object v7, v4

    check-cast v7, Lcom/moloco/sdk/internal/bidresponsecapture/e$c;

    iget v8, v7, Lcom/moloco/sdk/internal/bidresponsecapture/e$c;->f:I

    const/high16 v9, -0x80000000

    and-int v10, v8, v9

    if-eqz v10, :cond_0

    sub-int/2addr v8, v9

    iput v8, v7, Lcom/moloco/sdk/internal/bidresponsecapture/e$c;->f:I

    goto :goto_0

    :cond_0
    new-instance v7, Lcom/moloco/sdk/internal/bidresponsecapture/e$c;

    invoke-direct {v7, v1, v4}, Lcom/moloco/sdk/internal/bidresponsecapture/e$c;-><init>(Lcom/moloco/sdk/internal/bidresponsecapture/e;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v4, v7, Lcom/moloco/sdk/internal/bidresponsecapture/e$c;->d:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v8

    .line 8
    iget v9, v7, Lcom/moloco/sdk/internal/bidresponsecapture/e$c;->f:I

    const/4 v10, 0x1

    if-eqz v9, :cond_2

    if-ne v9, v10, :cond_1

    iget-object v0, v7, Lcom/moloco/sdk/internal/bidresponsecapture/e$c;->c:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    iget-object v0, v7, Lcom/moloco/sdk/internal/bidresponsecapture/e$c;->b:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lcom/moloco/sdk/publisher/AdFormatType;

    iget-object v0, v7, Lcom/moloco/sdk/internal/bidresponsecapture/e$c;->a:Ljava/lang/Object;

    move-object v5, v0

    check-cast v5, Lcom/moloco/sdk/internal/bidresponsecapture/e;

    :try_start_0
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v18, v3

    move-object v3, v2

    move-object/from16 v2, v18

    goto/16 :goto_4

    :catch_0
    move-exception v0

    move-object v7, v3

    move-object v3, v2

    move-object v2, v7

    :goto_1
    move-object v7, v0

    move-object v0, v5

    goto/16 :goto_5

    .line 9
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 16
    sget-object v4, Lcom/moloco/sdk/internal/client_metrics_data/b;->n0:Lcom/moloco/sdk/internal/client_metrics_data/b;

    invoke-virtual {v1, v3, v4, v2}, Lcom/moloco/sdk/internal/bidresponsecapture/e;->a(Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lcom/moloco/sdk/internal/client_metrics_data/b;Lcom/moloco/sdk/publisher/AdFormatType;)V

    .line 18
    :try_start_1
    iget-object v4, v1, Lcom/moloco/sdk/internal/bidresponsecapture/e;->c:Lkotlin/jvm/functions/Function0;

    invoke-interface {v4}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const/4 v9, 0x0

    if-eqz v4, :cond_3

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_3

    goto :goto_2

    :cond_3
    move-object v4, v9

    .line 19
    :goto_2
    sget-object v11, Lkotlinx/serialization/json/Json;->Default:Lkotlinx/serialization/json/Json$Default;

    .line 20
    new-instance v12, Lcom/moloco/sdk/internal/bidresponsecapture/e$b;

    move-object/from16 v13, p2

    invoke-direct {v12, v13, v0, v4}, Lcom/moloco/sdk/internal/bidresponsecapture/e$b;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 80
    invoke-virtual {v11}, Lkotlinx/serialization/json/Json;->getSerializersModule()Lkotlinx/serialization/modules/SerializersModule;

    sget-object v4, Lcom/moloco/sdk/internal/bidresponsecapture/e$b;->Companion:Lcom/moloco/sdk/internal/bidresponsecapture/e$b$b;

    invoke-virtual {v4}, Lcom/moloco/sdk/internal/bidresponsecapture/e$b$b;->serializer()Lkotlinx/serialization/KSerializer;

    move-result-object v4

    invoke-virtual {v11, v4, v12}, Lkotlinx/serialization/json/Json;->encodeToString(Lkotlinx/serialization/SerializationStrategy;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 81
    sget-object v11, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    .line 82
    const-string v12, "BidResponseUploader"

    .line 83
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lcom/moloco/sdk/internal/bidresponsecapture/a;->i()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v14, " ("

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v13

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v13, " chars, error_code="

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v5, 0x29

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const/16 v16, 0xc

    const/16 v17, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    .line 84
    invoke-static/range {v11 .. v17}, Lcom/moloco/sdk/internal/MolocoLogger;->info$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V

    .line 89
    iget-object v0, v1, Lcom/moloco/sdk/internal/bidresponsecapture/e;->a:Lio/ktor/client/HttpClient;

    invoke-virtual/range {p1 .. p1}, Lcom/moloco/sdk/internal/bidresponsecapture/a;->i()Ljava/lang/String;

    move-result-object v5

    .line 138
    new-instance v11, Lio/ktor/client/request/HttpRequestBuilder;

    invoke-direct {v11}, Lio/ktor/client/request/HttpRequestBuilder;-><init>()V

    .line 139
    sget-object v12, Lio/ktor/http/HttpMethod;->Companion:Lio/ktor/http/HttpMethod$Companion;

    invoke-virtual {v12}, Lio/ktor/http/HttpMethod$Companion;->getPost()Lio/ktor/http/HttpMethod;

    move-result-object v12

    invoke-virtual {v11, v12}, Lio/ktor/client/request/HttpRequestBuilder;->setMethod(Lio/ktor/http/HttpMethod;)V

    .line 141
    invoke-static {v11, v5}, Lio/ktor/client/request/HttpRequestKt;->url(Lio/ktor/client/request/HttpRequestBuilder;Ljava/lang/String;)V

    if-nez v4, :cond_4

    .line 145
    sget-object v4, Lio/ktor/http/content/NullBody;->INSTANCE:Lio/ktor/http/content/NullBody;

    invoke-virtual {v11, v4}, Lio/ktor/client/request/HttpRequestBuilder;->setBody(Ljava/lang/Object;)V

    .line 147
    const-class v4, Ljava/lang/String;

    invoke-static {v4}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v4
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    .line 152
    :try_start_2
    const-class v5, Ljava/lang/String;

    invoke-static {v5}, Lkotlin/jvm/internal/Reflection;->typeOf(Ljava/lang/Class;)Lkotlin/reflect/KType;

    move-result-object v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 153
    :catchall_0
    :try_start_3
    new-instance v5, Lio/ktor/util/reflect/TypeInfo;

    invoke-direct {v5, v4, v9}, Lio/ktor/util/reflect/TypeInfo;-><init>(Lkotlin/reflect/KClass;Lkotlin/reflect/KType;)V

    .line 154
    invoke-virtual {v11, v5}, Lio/ktor/client/request/HttpRequestBuilder;->setBodyType(Lio/ktor/util/reflect/TypeInfo;)V

    goto :goto_3

    .line 164
    :cond_4
    instance-of v5, v4, Lio/ktor/http/content/OutgoingContent;

    if-eqz v5, :cond_5

    .line 165
    invoke-virtual {v11, v4}, Lio/ktor/client/request/HttpRequestBuilder;->setBody(Ljava/lang/Object;)V

    .line 166
    invoke-virtual {v11, v9}, Lio/ktor/client/request/HttpRequestBuilder;->setBodyType(Lio/ktor/util/reflect/TypeInfo;)V

    goto :goto_3

    .line 169
    :cond_5
    invoke-virtual {v11, v4}, Lio/ktor/client/request/HttpRequestBuilder;->setBody(Ljava/lang/Object;)V

    .line 170
    const-class v4, Ljava/lang/String;

    invoke-static {v4}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v4
    :try_end_3
    .catch Ljava/util/concurrent/CancellationException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    .line 175
    :try_start_4
    const-class v5, Ljava/lang/String;

    invoke-static {v5}, Lkotlin/jvm/internal/Reflection;->typeOf(Ljava/lang/Class;)Lkotlin/reflect/KType;

    move-result-object v9
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 176
    :catchall_1
    :try_start_5
    new-instance v5, Lio/ktor/util/reflect/TypeInfo;

    invoke-direct {v5, v4, v9}, Lio/ktor/util/reflect/TypeInfo;-><init>(Lkotlin/reflect/KClass;Lkotlin/reflect/KType;)V

    .line 191
    invoke-virtual {v11, v5}, Lio/ktor/client/request/HttpRequestBuilder;->setBodyType(Lio/ktor/util/reflect/TypeInfo;)V

    .line 192
    :goto_3
    sget-object v4, Lio/ktor/http/ContentType$Application;->INSTANCE:Lio/ktor/http/ContentType$Application;

    invoke-virtual {v4}, Lio/ktor/http/ContentType$Application;->getJson()Lio/ktor/http/ContentType;

    move-result-object v4

    invoke-static {v11, v4}, Lio/ktor/http/HttpMessagePropertiesKt;->contentType(Lio/ktor/http/HttpMessageBuilder;Lio/ktor/http/ContentType;)V

    const-wide/16 v4, 0x1388

    .line 193
    invoke-static {v11, v4, v5}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/a;->a(Lio/ktor/client/request/HttpRequestBuilder;J)V

    .line 268
    sget-object v4, Lio/ktor/http/HttpMethod;->Companion:Lio/ktor/http/HttpMethod$Companion;

    invoke-virtual {v4}, Lio/ktor/http/HttpMethod$Companion;->getPost()Lio/ktor/http/HttpMethod;

    move-result-object v4

    invoke-virtual {v11, v4}, Lio/ktor/client/request/HttpRequestBuilder;->setMethod(Lio/ktor/http/HttpMethod;)V

    .line 271
    new-instance v4, Lio/ktor/client/statement/HttpStatement;

    invoke-direct {v4, v11, v0}, Lio/ktor/client/statement/HttpStatement;-><init>(Lio/ktor/client/request/HttpRequestBuilder;Lio/ktor/client/HttpClient;)V

    iput-object v1, v7, Lcom/moloco/sdk/internal/bidresponsecapture/e$c;->a:Ljava/lang/Object;

    iput-object v2, v7, Lcom/moloco/sdk/internal/bidresponsecapture/e$c;->b:Ljava/lang/Object;

    iput-object v3, v7, Lcom/moloco/sdk/internal/bidresponsecapture/e$c;->c:Ljava/lang/Object;

    iput v10, v7, Lcom/moloco/sdk/internal/bidresponsecapture/e$c;->f:I

    invoke-virtual {v4, v7}, Lio/ktor/client/statement/HttpStatement;->execute(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4
    :try_end_5
    .catch Ljava/util/concurrent/CancellationException; {:try_start_5 .. :try_end_5} :catch_3
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    if-ne v4, v8, :cond_6

    return-object v8

    :cond_6
    move-object v5, v1

    .line 272
    :goto_4
    :try_start_6
    check-cast v4, Lio/ktor/client/statement/HttpResponse;

    .line 278
    invoke-virtual {v4}, Lio/ktor/client/statement/HttpResponse;->getStatus()Lio/ktor/http/HttpStatusCode;

    move-result-object v0

    invoke-virtual {v0}, Lio/ktor/http/HttpStatusCode;->getValue()I

    move-result v0

    .line 279
    sget-object v7, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const-string v8, "BidResponseUploader"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/16 v12, 0xc

    const/4 v13, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v7 .. v13}, Lcom/moloco/sdk/internal/MolocoLogger;->info$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V

    const/16 v4, 0xc8

    if-gt v4, v0, :cond_7

    const/16 v4, 0x12c

    if-ge v0, v4, :cond_7

    .line 281
    sget-object v0, Lcom/moloco/sdk/internal/client_metrics_data/b;->o0:Lcom/moloco/sdk/internal/client_metrics_data/b;

    invoke-virtual {v5, v3, v0, v2}, Lcom/moloco/sdk/internal/bidresponsecapture/e;->a(Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lcom/moloco/sdk/internal/client_metrics_data/b;Lcom/moloco/sdk/publisher/AdFormatType;)V

    goto :goto_6

    .line 283
    :cond_7
    sget-object v0, Lcom/moloco/sdk/internal/client_metrics_data/b;->p0:Lcom/moloco/sdk/internal/client_metrics_data/b;

    invoke-virtual {v5, v3, v0, v2}, Lcom/moloco/sdk/internal/bidresponsecapture/e;->a(Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lcom/moloco/sdk/internal/client_metrics_data/b;Lcom/moloco/sdk/publisher/AdFormatType;)V
    :try_end_6
    .catch Ljava/util/concurrent/CancellationException; {:try_start_6 .. :try_end_6} :catch_3
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    goto :goto_6

    :catch_1
    move-exception v0

    goto/16 :goto_1

    :catch_2
    move-exception v0

    move-object v7, v0

    move-object v0, v1

    .line 288
    :goto_5
    sget-object v4, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const/16 v9, 0x8

    const/4 v10, 0x0

    const-string v5, "BidResponseUploader"

    const-string v6, "Bid response upload failed"

    const/4 v8, 0x0

    invoke-static/range {v4 .. v10}, Lcom/moloco/sdk/internal/MolocoLogger;->error$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V

    .line 289
    sget-object v4, Lcom/moloco/sdk/internal/client_metrics_data/b;->p0:Lcom/moloco/sdk/internal/client_metrics_data/b;

    invoke-virtual {v0, v3, v4, v2}, Lcom/moloco/sdk/internal/bidresponsecapture/e;->a(Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lcom/moloco/sdk/internal/client_metrics_data/b;Lcom/moloco/sdk/publisher/AdFormatType;)V

    .line 291
    :goto_6
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :catch_3
    move-exception v0

    .line 292
    throw v0
.end method

.method public a(Ljava/lang/String;ILcom/moloco/sdk/publisher/AdFormatType;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;)Lkotlinx/coroutines/Job;
    .locals 11

    const-string v0, "adFormatType"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "metricsRecorder"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e;->b:Lcom/moloco/sdk/internal/bidresponsecapture/b;

    invoke-virtual {v0, p1}, Lcom/moloco/sdk/internal/bidresponsecapture/b;->a(Ljava/lang/String;)Lcom/moloco/sdk/internal/bidresponsecapture/a;

    move-result-object v4

    if-nez v4, :cond_0

    return-object v1

    :cond_0
    if-nez p1, :cond_1

    return-object v1

    .line 5
    :cond_1
    iget-object v0, p0, Lcom/moloco/sdk/internal/bidresponsecapture/e;->d:Lkotlinx/coroutines/CoroutineScope;

    new-instance v2, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;

    const/4 v9, 0x0

    move-object v3, p0

    move-object v5, p1

    move v6, p2

    move-object v7, p3

    move-object v8, p4

    invoke-direct/range {v2 .. v9}, Lcom/moloco/sdk/internal/bidresponsecapture/e$d;-><init>(Lcom/moloco/sdk/internal/bidresponsecapture/e;Lcom/moloco/sdk/internal/bidresponsecapture/a;Ljava/lang/String;ILcom/moloco/sdk/publisher/AdFormatType;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v5, v0

    move-object v8, v2

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception v0

    move-object p1, v0

    move-object v5, p1

    .line 7
    sget-object v2, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const/16 v7, 0x8

    const/4 v8, 0x0

    const-string v3, "BidResponseUploader"

    const-string v4, "Failed to schedule bid response upload"

    const/4 v6, 0x0

    invoke-static/range {v2 .. v8}, Lcom/moloco/sdk/internal/MolocoLogger;->error$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V

    return-object v1
.end method

.method public final a(Lcom/moloco/sdk/acm/recorder/MetricsRecorder;Lcom/moloco/sdk/internal/client_metrics_data/b;Lcom/moloco/sdk/publisher/AdFormatType;)V
    .locals 2

    .line 293
    new-instance v0, Lcom/moloco/sdk/acm/CountEvent;

    invoke-virtual {p2}, Lcom/moloco/sdk/internal/client_metrics_data/b;->c()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p2}, Lcom/moloco/sdk/acm/CountEvent;-><init>(Ljava/lang/String;)V

    .line 294
    sget-object p2, Lcom/moloco/sdk/internal/client_metrics_data/d;->c:Lcom/moloco/sdk/internal/client_metrics_data/d;

    invoke-virtual {p2}, Lcom/moloco/sdk/internal/client_metrics_data/d;->c()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p3

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p3, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    const-string v1, "toLowerCase(...)"

    invoke-static {p3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p2, p3}, Lcom/moloco/sdk/acm/CountEvent;->withTag(Ljava/lang/String;Ljava/lang/String;)Lcom/moloco/sdk/acm/CountEvent;

    move-result-object p2

    .line 295
    invoke-interface {p1, p2}, Lcom/moloco/sdk/acm/recorder/MetricsRecorder;->recordCountEvent(Lcom/moloco/sdk/acm/CountEvent;)V

    return-void
.end method
