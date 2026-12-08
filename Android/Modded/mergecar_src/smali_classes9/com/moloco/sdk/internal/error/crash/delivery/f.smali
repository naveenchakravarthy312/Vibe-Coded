.class public interface abstract Lcom/moloco/sdk/internal/error/crash/delivery/f;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moloco/sdk/internal/error/crash/delivery/f$a;
    }
.end annotation


# static fields
.field public static final a:Lcom/moloco/sdk/internal/error/crash/delivery/f$a;

.field public static final b:Ljava/lang/String; = "workmanager"

.field public static final c:Ljava/lang/String; = "app_start_scan"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/moloco/sdk/internal/error/crash/delivery/f$a;->a:Lcom/moloco/sdk/internal/error/crash/delivery/f$a;

    sput-object v0, Lcom/moloco/sdk/internal/error/crash/delivery/f;->a:Lcom/moloco/sdk/internal/error/crash/delivery/f$a;

    return-void
.end method


# virtual methods
.method public abstract a(JLjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/moloco/sdk/internal/error/crash/delivery/e;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation
.end method

.method public abstract a(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "+",
            "Lcom/moloco/sdk/internal/error/crash/delivery/e;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation
.end method
