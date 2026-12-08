.class public final Lcom/moloco/sdk/internal/configs/d;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ljava/lang/String; = "https://sdkopmetrics-us.dsp-api.moloco.com/v1/sdk/send/metrics/operational"

.field public static final b:Lcom/moloco/sdk/internal/configs/c;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lcom/moloco/sdk/internal/configs/c;

    .line 2
    const-string v1, "https://sdkopmetrics-us.dsp-api.moloco.com/v1/sdk/send/metrics/operational"

    const/16 v2, 0x258

    invoke-direct {v0, v1, v2}, Lcom/moloco/sdk/internal/configs/c;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/moloco/sdk/internal/configs/d;->b:Lcom/moloco/sdk/internal/configs/c;

    return-void
.end method

.method public static final a()Ljava/lang/String;
    .locals 1

    .line 1
    sget-object v0, Lcom/moloco/sdk/internal/configs/d;->a:Ljava/lang/String;

    return-object v0
.end method

.method public static synthetic b()V
    .locals 0

    return-void
.end method

.method public static final c()Lcom/moloco/sdk/internal/configs/c;
    .locals 1

    .line 1
    sget-object v0, Lcom/moloco/sdk/internal/configs/d;->b:Lcom/moloco/sdk/internal/configs/c;

    return-object v0
.end method
