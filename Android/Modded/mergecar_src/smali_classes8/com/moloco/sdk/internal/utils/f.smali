.class public final Lcom/moloco/sdk/internal/utils/f;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lcom/moloco/sdk/internal/utils/f;

.field public static final b:I = 0x32

.field public static final c:I = 0x4b

.field public static final d:I = 0x21

.field public static final e:I = 0x42

.field public static final f:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/moloco/sdk/internal/utils/f;

    invoke-direct {v0}, Lcom/moloco/sdk/internal/utils/f;-><init>()V

    sput-object v0, Lcom/moloco/sdk/internal/utils/f;->a:Lcom/moloco/sdk/internal/utils/f;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/io/File;)Lcom/moloco/sdk/internal/utils/e;
    .locals 5

    const-string v0, "file"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    :try_start_0
    new-instance v0, Landroid/os/StatFs;

    invoke-virtual {p1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    .line 2
    :cond_0
    invoke-direct {v0, v1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 3
    new-instance p1, Lcom/moloco/sdk/internal/utils/e;

    .line 4
    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v1

    .line 5
    invoke-virtual {v0}, Landroid/os/StatFs;->getTotalBytes()J

    move-result-wide v3

    .line 6
    invoke-direct {p1, v1, v2, v3, v4}, Lcom/moloco/sdk/internal/utils/e;-><init>(JJ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final a(I)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x21

    if-gt p1, v0, :cond_0

    .line 13
    const-string p1, "0-33"

    return-object p1

    :cond_0
    const/16 v0, 0x42

    if-gt p1, v0, :cond_1

    .line 14
    const-string p1, "34-66"

    return-object p1

    :cond_1
    const/16 v0, 0x64

    if-ge p1, v0, :cond_2

    .line 15
    const-string p1, "67-99"

    return-object p1

    .line 16
    :cond_2
    const-string p1, "100"

    return-object p1
.end method

.method public final a(Ljava/io/File;Landroid/content/Context;)Ljava/lang/String;
    .locals 5

    const-string v0, "file"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    invoke-virtual {p2}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    move-result-object v0

    .line 8
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x2

    const/4 v2, 0x0

    const-string v3, "getAbsolutePath(...)"

    const/4 v4, 0x0

    if-eqz v0, :cond_0

    .line 11
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v0, v2, v1, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "external"

    return-object p1

    .line 12
    :cond_0
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p2}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, p2, v2, v1, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "internal"

    return-object p1

    :cond_1
    return-object v4
.end method

.method public final b(I)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x32

    if-ge p1, v0, :cond_0

    .line 1
    const-string p1, "low"

    return-object p1

    :cond_0
    const/16 v0, 0x4b

    if-ge p1, v0, :cond_1

    .line 2
    const-string p1, "medium"

    return-object p1

    .line 3
    :cond_1
    const-string p1, "high"

    return-object p1
.end method
