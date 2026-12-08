.class public final Lcom/fyber/inneractive/sdk/util/viewtime/b;
.super Lcom/fyber/inneractive/sdk/util/viewtime/a;
.source "SourceFile"


# instance fields
.field public final b:Lcom/fyber/inneractive/sdk/external/InneractiveAdSpot;

.field public c:J

.field public d:J

.field public e:J


# direct methods
.method public constructor <init>(Lcom/fyber/inneractive/sdk/external/InneractiveAdSpot;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Lcom/fyber/inneractive/sdk/util/viewtime/a;-><init>()V

    const-wide/16 v0, 0x0

    .line 2
    iput-wide v0, p0, Lcom/fyber/inneractive/sdk/util/viewtime/b;->c:J

    .line 3
    iput-wide v0, p0, Lcom/fyber/inneractive/sdk/util/viewtime/b;->d:J

    .line 4
    iput-wide v0, p0, Lcom/fyber/inneractive/sdk/util/viewtime/b;->e:J

    .line 7
    iput-object p1, p0, Lcom/fyber/inneractive/sdk/util/viewtime/b;->b:Lcom/fyber/inneractive/sdk/external/InneractiveAdSpot;

    return-void
.end method
