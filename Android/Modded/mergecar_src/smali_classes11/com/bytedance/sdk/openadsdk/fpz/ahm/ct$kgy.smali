.class public Lcom/bytedance/sdk/openadsdk/fpz/ahm/ct$kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/fpz/ahm/ct;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "kgy"
.end annotation


# instance fields
.field public ahm:I

.field public kgy:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 134
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/fpz/ahm/ct$kgy;->ahm:I

    .line 137
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/fpz/ahm/ct$kgy;->kgy:I

    return-void
.end method
