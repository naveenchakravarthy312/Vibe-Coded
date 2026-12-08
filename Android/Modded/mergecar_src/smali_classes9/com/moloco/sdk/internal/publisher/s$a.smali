.class public final Lcom/moloco/sdk/internal/publisher/s$a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moloco/sdk/internal/publisher/s;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Lcom/moloco/sdk/internal/publisher/s;JJ)V
    .locals 0

    sub-long/2addr p3, p1

    .line 1
    sget-object p1, Lkotlin/time/DurationUnit;->MILLISECONDS:Lkotlin/time/DurationUnit;

    invoke-static {p3, p4, p1}, Lkotlin/time/DurationKt;->toDuration(JLkotlin/time/DurationUnit;)J

    move-result-wide p1

    invoke-interface {p0, p1, p2}, Lcom/moloco/sdk/internal/publisher/s;->setCreateAdObjectDuration-LRDsOJo(J)V

    return-void
.end method
