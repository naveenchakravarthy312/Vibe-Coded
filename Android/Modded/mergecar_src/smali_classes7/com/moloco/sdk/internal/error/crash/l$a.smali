.class public final synthetic Lcom/moloco/sdk/internal/error/crash/l$a;
.super Lkotlin/jvm/internal/FunctionReferenceImpl;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moloco/sdk/internal/error/crash/l;-><init>(Landroid/content/Context;Lcom/moloco/sdk/internal/error/crash/e;Lcom/moloco/sdk/internal/error/crash/data/a;Lcom/moloco/sdk/internal/error/crash/delivery/a;Lcom/moloco/sdk/internal/error/crash/delivery/f;Lcom/moloco/sdk/internal/services/config/a;Lcom/moloco/sdk/internal/services/k;Lcom/moloco/sdk/internal/services/y;Lcom/moloco/sdk/internal/services/F;Lcom/moloco/sdk/internal/services/d;Lcom/moloco/sdk/internal/error/crash/i;Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function0;Ljava/lang/String;Lcom/moloco/sdk/internal/error/crash/anr/d;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/FunctionReferenceImpl;",
        "Lkotlin/jvm/functions/Function0<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# static fields
.field public static final a:Lcom/moloco/sdk/internal/error/crash/l$a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/moloco/sdk/internal/error/crash/l$a;

    invoke-direct {v0}, Lcom/moloco/sdk/internal/error/crash/l$a;-><init>()V

    sput-object v0, Lcom/moloco/sdk/internal/error/crash/l$a;->a:Lcom/moloco/sdk/internal/error/crash/l$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 6

    const-class v2, Ljava/lang/System;

    const-string v4, "currentTimeMillis()J"

    const/4 v5, 0x0

    const/4 v1, 0x0

    const-string v3, "currentTimeMillis"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/FunctionReferenceImpl;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Long;
    .locals 2

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/error/crash/l$a;->a()Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method
