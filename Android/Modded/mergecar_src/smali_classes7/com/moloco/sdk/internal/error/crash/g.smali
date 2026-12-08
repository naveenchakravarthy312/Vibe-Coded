.class public final Lcom/moloco/sdk/internal/error/crash/g;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCrashReportingEnableDecision.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CrashReportingEnableDecision.kt\ncom/moloco/sdk/internal/error/crash/CrashReportingEnableDecisionKt\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,27:1\n1#2:28\n*E\n"
.end annotation


# direct methods
.method public static final a(ZLcom/moloco/sdk/internal/configs/a;Ljava/lang/String;Ljava/lang/String;)Lcom/moloco/sdk/internal/configs/a;
    .locals 9

    const-string v0, "config"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    .line 2
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/configs/a;->f()Z

    move-result p0

    if-eqz p0, :cond_5

    invoke-virtual {p1}, Lcom/moloco/sdk/internal/configs/a;->i()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_5

    return-object p1

    :cond_0
    if-eqz p2, :cond_3

    .line 3
    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    move-object p2, v0

    :goto_0
    if-nez p2, :cond_2

    goto :goto_1

    :cond_2
    move-object v3, p2

    goto :goto_2

    :cond_3
    :goto_1
    if-eqz p3, :cond_4

    invoke-static {p3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_4

    move-object v3, p3

    goto :goto_2

    :cond_4
    move-object v3, v0

    :goto_2
    if-eqz v3, :cond_5

    .line 4
    new-instance v1, Lcom/moloco/sdk/internal/configs/a;

    const/16 v7, 0x1c

    const/4 v8, 0x0

    const/4 v2, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v1 .. v8}, Lcom/moloco/sdk/internal/configs/a;-><init>(ZLjava/lang/String;ZZLcom/moloco/sdk/internal/error/crash/m;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v1

    :cond_5
    return-object v0
.end method

.method public static synthetic a(ZLcom/moloco/sdk/internal/configs/a;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/moloco/sdk/internal/configs/a;
    .locals 1

    and-int/lit8 p5, p4, 0x4

    const/4 v0, 0x0

    if-eqz p5, :cond_0

    move-object p2, v0

    :cond_0
    and-int/lit8 p4, p4, 0x8

    if-eqz p4, :cond_1

    move-object p3, v0

    .line 1
    :cond_1
    invoke-static {p0, p1, p2, p3}, Lcom/moloco/sdk/internal/error/crash/g;->a(ZLcom/moloco/sdk/internal/configs/a;Ljava/lang/String;Ljava/lang/String;)Lcom/moloco/sdk/internal/configs/a;

    move-result-object p0

    return-object p0
.end method
