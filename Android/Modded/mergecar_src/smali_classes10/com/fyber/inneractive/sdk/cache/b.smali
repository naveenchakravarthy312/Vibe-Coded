.class public final Lcom/fyber/inneractive/sdk/cache/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lcom/fyber/inneractive/sdk/cache/o;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Lcom/fyber/inneractive/sdk/cache/o;

    invoke-direct {v0, p1}, Lcom/fyber/inneractive/sdk/cache/o;-><init>(Landroid/content/Context;)V

    .line 3
    iput-object v0, p0, Lcom/fyber/inneractive/sdk/cache/b;->a:Lcom/fyber/inneractive/sdk/cache/o;

    return-void
.end method
