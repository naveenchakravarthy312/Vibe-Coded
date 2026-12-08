.class public final Lcom/fyber/inneractive/sdk/util/z0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lcom/fyber/inneractive/sdk/flow/x;

.field public b:J

.field public c:Z


# direct methods
.method public constructor <init>(Lcom/fyber/inneractive/sdk/flow/x;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 2
    iput-wide v0, p0, Lcom/fyber/inneractive/sdk/util/z0;->b:J

    const/4 v0, 0x0

    .line 4
    iput-boolean v0, p0, Lcom/fyber/inneractive/sdk/util/z0;->c:Z

    .line 7
    iput-object p1, p0, Lcom/fyber/inneractive/sdk/util/z0;->a:Lcom/fyber/inneractive/sdk/flow/x;

    return-void
.end method
