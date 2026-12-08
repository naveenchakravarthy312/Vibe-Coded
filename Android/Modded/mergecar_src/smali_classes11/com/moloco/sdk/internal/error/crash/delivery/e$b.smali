.class public final Lcom/moloco/sdk/internal/error/crash/delivery/e$b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/moloco/sdk/internal/error/crash/delivery/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moloco/sdk/internal/error/crash/delivery/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moloco/sdk/internal/error/crash/delivery/e$b$a;
    }
.end annotation


# static fields
.field public static final b:Lcom/moloco/sdk/internal/error/crash/delivery/e$b$a;

.field public static final c:I = 0x0

.field public static final d:Ljava/lang/String; = "missing"

.field public static final e:Ljava/lang/String; = "expired"

.field public static final f:Ljava/lang/String; = "max_attempts"

.field public static final g:Ljava/lang/String; = "api_error"

.field public static final h:Ljava/lang/String; = "bad_url"


# instance fields
.field public final a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/moloco/sdk/internal/error/crash/delivery/e$b$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/moloco/sdk/internal/error/crash/delivery/e$b$a;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/moloco/sdk/internal/error/crash/delivery/e$b;->b:Lcom/moloco/sdk/internal/error/crash/delivery/e$b$a;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const-string v0, "reason"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/moloco/sdk/internal/error/crash/delivery/e$b;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/delivery/e$b;->a:Ljava/lang/String;

    return-object v0
.end method
