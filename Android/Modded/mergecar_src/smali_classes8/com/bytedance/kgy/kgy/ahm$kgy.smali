.class abstract Lcom/bytedance/kgy/kgy/ahm$kgy;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Comparable;
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/kgy/kgy/ahm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "kgy"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/bytedance/kgy/kgy/ahm$kgy;",
        ">;",
        "Ljava/lang/Runnable;"
    }
.end annotation


# instance fields
.field private final kgy:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 357
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 358
    iput p1, p0, Lcom/bytedance/kgy/kgy/ahm$kgy;->kgy:I

    return-void
.end method


# virtual methods
.method public synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 352
    check-cast p1, Lcom/bytedance/kgy/kgy/ahm$kgy;

    invoke-virtual {p0, p1}, Lcom/bytedance/kgy/kgy/ahm$kgy;->kgy(Lcom/bytedance/kgy/kgy/ahm$kgy;)I

    move-result p1

    return p1
.end method

.method public kgy(Lcom/bytedance/kgy/kgy/ahm$kgy;)I
    .locals 1

    .line 377
    iget p1, p1, Lcom/bytedance/kgy/kgy/ahm$kgy;->kgy:I

    iget v0, p0, Lcom/bytedance/kgy/kgy/ahm$kgy;->kgy:I

    sub-int/2addr p1, v0

    return p1
.end method

.method protected abstract kgy()V
.end method

.method public final run()V
    .locals 0

    .line 370
    invoke-virtual {p0}, Lcom/bytedance/kgy/kgy/ahm$kgy;->kgy()V

    return-void
.end method
