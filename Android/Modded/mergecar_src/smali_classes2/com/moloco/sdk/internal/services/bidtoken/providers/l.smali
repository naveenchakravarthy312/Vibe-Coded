.class public final Lcom/moloco/sdk/internal/services/bidtoken/providers/l;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final synthetic a(Lcom/moloco/sdk/internal/bidsession/d;)Lcom/moloco/sdk/internal/services/bidtoken/providers/j;
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/moloco/sdk/internal/services/bidtoken/providers/l;->b(Lcom/moloco/sdk/internal/bidsession/d;)Lcom/moloco/sdk/internal/services/bidtoken/providers/j;

    move-result-object p0

    return-object p0
.end method

.method public static final b(Lcom/moloco/sdk/internal/bidsession/d;)Lcom/moloco/sdk/internal/services/bidtoken/providers/j;
    .locals 6

    .line 1
    new-instance v0, Lcom/moloco/sdk/internal/services/bidtoken/providers/j;

    .line 2
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/bidsession/d;->e()Ljava/lang/String;

    move-result-object v1

    .line 3
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/bidsession/d;->d()J

    move-result-wide v2

    .line 4
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/bidsession/d;->f()J

    move-result-wide v4

    .line 5
    invoke-direct/range {v0 .. v5}, Lcom/moloco/sdk/internal/services/bidtoken/providers/j;-><init>(Ljava/lang/String;JJ)V

    return-object v0
.end method
