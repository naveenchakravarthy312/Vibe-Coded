.class public final Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/videoplayer/e;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J = 0x64L


# direct methods
.method public static final a(ZJJ)J
    .locals 2

    if-eqz p0, :cond_0

    const-wide/16 v0, 0x0

    cmp-long p0, p3, v0

    if-lez p0, :cond_0

    const-wide/16 p0, 0x64

    sub-long/2addr p3, p0

    .line 1
    invoke-static {p3, p4, v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide p0

    return-wide p0

    :cond_0
    return-wide p1
.end method
