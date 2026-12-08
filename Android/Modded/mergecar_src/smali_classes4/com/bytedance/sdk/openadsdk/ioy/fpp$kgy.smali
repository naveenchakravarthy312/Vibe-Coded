.class public final Lcom/bytedance/sdk/openadsdk/ioy/fpp$kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/ioy/fpp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "kgy"
.end annotation


# instance fields
.field private final ahm:I

.field private final kgy:I


# direct methods
.method constructor <init>(II)V
    .locals 0

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/ioy/fpp$kgy;->kgy:I

    .line 116
    iput p2, p0, Lcom/bytedance/sdk/openadsdk/ioy/fpp$kgy;->ahm:I

    return-void
.end method


# virtual methods
.method public ahm()I
    .locals 1

    .line 124
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/ioy/fpp$kgy;->ahm:I

    return v0
.end method

.method public kgy()I
    .locals 1

    .line 120
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/ioy/fpp$kgy;->kgy:I

    return v0
.end method
