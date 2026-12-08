.class public final Lcom/moloco/sdk/internal/publisher/n$a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moloco/sdk/internal/publisher/n;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moloco/sdk/internal/publisher/n$a$a;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/moloco/sdk/internal/publisher/n$a;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/moloco/sdk/internal/i;Ljava/lang/Integer;Ljava/lang/Integer;Z)Lcom/moloco/sdk/internal/publisher/n$a$a;
    .locals 3

    const-string v0, "bannerSize"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    instance-of v0, p1, Lcom/moloco/sdk/internal/i$c;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    instance-of v0, p1, Lcom/moloco/sdk/internal/i$a;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 5
    :goto_1
    new-instance v2, Lcom/moloco/sdk/internal/publisher/n$a$a;

    if-eqz v0, :cond_4

    if-eqz p4, :cond_2

    goto :goto_2

    :cond_2
    if-eqz p2, :cond_3

    .line 11
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {p2}, Lcom/moloco/sdk/internal/j;->a(I)I

    move-result p2

    goto :goto_3

    :cond_3
    :goto_2
    const/4 p2, -0x1

    goto :goto_3

    .line 12
    :cond_4
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/i;->b()I

    move-result p2

    invoke-static {p2}, Lcom/moloco/sdk/internal/j;->a(I)I

    move-result p2

    :goto_3
    if-eqz v0, :cond_5

    if-eqz p3, :cond_6

    .line 13
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_4

    :cond_5
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/i;->a()I

    move-result p1

    :goto_4
    invoke-static {p1}, Lcom/moloco/sdk/internal/j;->a(I)I

    move-result v1

    .line 14
    :cond_6
    invoke-direct {v2, p2, v1}, Lcom/moloco/sdk/internal/publisher/n$a$a;-><init>(II)V

    return-object v2
.end method

.method public final a(Lcom/moloco/sdk/publisher/AdFormatType;Z)Z
    .locals 3

    const-string v0, "adFormatType"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v0, Lcom/moloco/sdk/publisher/AdFormatType;->MREC:Lcom/moloco/sdk/publisher/AdFormatType;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p1, v0, :cond_0

    if-eqz p2, :cond_0

    move p2, v1

    goto :goto_0

    :cond_0
    move p2, v2

    .line 2
    :goto_0
    sget-object v0, Lcom/moloco/sdk/publisher/AdFormatType;->INLINE_ADAPTIVE_BANNER:Lcom/moloco/sdk/publisher/AdFormatType;

    if-eq p1, v0, :cond_2

    .line 3
    sget-object v0, Lcom/moloco/sdk/publisher/AdFormatType;->ANCHORED_ADAPTIVE_BANNER:Lcom/moloco/sdk/publisher/AdFormatType;

    if-ne p1, v0, :cond_1

    goto :goto_1

    :cond_1
    move p1, v2

    goto :goto_2

    :cond_2
    :goto_1
    move p1, v1

    :goto_2
    if-nez p2, :cond_4

    if-eqz p1, :cond_3

    goto :goto_3

    :cond_3
    return v2

    :cond_4
    :goto_3
    return v1
.end method
