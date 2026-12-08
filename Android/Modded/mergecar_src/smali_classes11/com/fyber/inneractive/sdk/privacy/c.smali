.class public final Lcom/fyber/inneractive/sdk/privacy/c;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final g:Ljava/lang/Object;


# instance fields
.field public final a:Lcom/fyber/inneractive/sdk/privacy/d;

.field public final b:Ljava/util/concurrent/atomic/AtomicReference;

.field public c:Z

.field public final d:Lcom/fyber/inneractive/sdk/privacy/a;

.field public e:Landroid/content/SharedPreferences;

.field public final f:Lcom/fyber/inneractive/sdk/privacy/b;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/fyber/inneractive/sdk/privacy/c;->g:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lcom/fyber/inneractive/sdk/privacy/d;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lcom/fyber/inneractive/sdk/privacy/c;->b:Ljava/util/concurrent/atomic/AtomicReference;

    .line 5
    new-instance v0, Lcom/fyber/inneractive/sdk/privacy/a;

    invoke-direct {v0, p0}, Lcom/fyber/inneractive/sdk/privacy/a;-><init>(Lcom/fyber/inneractive/sdk/privacy/c;)V

    iput-object v0, p0, Lcom/fyber/inneractive/sdk/privacy/c;->d:Lcom/fyber/inneractive/sdk/privacy/a;

    .line 22
    new-instance v0, Lcom/fyber/inneractive/sdk/privacy/b;

    invoke-direct {v0, p0}, Lcom/fyber/inneractive/sdk/privacy/b;-><init>(Lcom/fyber/inneractive/sdk/privacy/c;)V

    iput-object v0, p0, Lcom/fyber/inneractive/sdk/privacy/c;->f:Lcom/fyber/inneractive/sdk/privacy/b;

    .line 35
    iput-object p1, p0, Lcom/fyber/inneractive/sdk/privacy/c;->a:Lcom/fyber/inneractive/sdk/privacy/d;

    return-void
.end method
