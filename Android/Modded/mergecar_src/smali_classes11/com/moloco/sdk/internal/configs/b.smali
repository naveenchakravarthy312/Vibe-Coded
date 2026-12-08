.class public final Lcom/moloco/sdk/internal/configs/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lcom/moloco/sdk/internal/configs/a;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 1
    new-instance v0, Lcom/moloco/sdk/internal/configs/a;

    const/16 v6, 0x1c

    const/4 v7, 0x0

    const/4 v1, 0x0

    .line 2
    const-string v2, ""

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v7}, Lcom/moloco/sdk/internal/configs/a;-><init>(ZLjava/lang/String;ZZLcom/moloco/sdk/internal/error/crash/m;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/moloco/sdk/internal/configs/b;->a:Lcom/moloco/sdk/internal/configs/a;

    return-void
.end method

.method public static final a()Lcom/moloco/sdk/internal/configs/a;
    .locals 1

    .line 1
    sget-object v0, Lcom/moloco/sdk/internal/configs/b;->a:Lcom/moloco/sdk/internal/configs/a;

    return-object v0
.end method
