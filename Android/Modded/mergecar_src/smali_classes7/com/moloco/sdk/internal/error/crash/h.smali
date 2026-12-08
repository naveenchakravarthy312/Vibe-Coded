.class public final Lcom/moloco/sdk/internal/error/crash/h;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Lcom/moloco/sdk/internal/services/config/a;)Lcom/moloco/sdk/internal/configs/a;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-static {}, Lcom/moloco/sdk/internal/configs/b;->a()Lcom/moloco/sdk/internal/configs/a;

    move-result-object v0

    const-class v1, Lcom/moloco/sdk/internal/configs/a;

    invoke-interface {p0, v1, v0}, Lcom/moloco/sdk/internal/services/config/a;->a(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/internal/configs/a;

    return-object p0
.end method

.method public static final b(Lcom/moloco/sdk/internal/services/config/a;)Z
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-static {p0}, Lcom/moloco/sdk/internal/error/crash/h;->a(Lcom/moloco/sdk/internal/services/config/a;)Lcom/moloco/sdk/internal/configs/a;

    move-result-object p0

    invoke-virtual {p0}, Lcom/moloco/sdk/internal/configs/a;->g()Z

    move-result p0

    return p0
.end method

.method public static final c(Lcom/moloco/sdk/internal/services/config/a;)Z
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-static {p0}, Lcom/moloco/sdk/internal/error/crash/h;->a(Lcom/moloco/sdk/internal/services/config/a;)Lcom/moloco/sdk/internal/configs/a;

    move-result-object p0

    invoke-virtual {p0}, Lcom/moloco/sdk/internal/configs/a;->j()Z

    move-result p0

    return p0
.end method
