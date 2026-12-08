.class Lcom/moloco/sdk/Init$SDKInitResponse$ILRDConfig$1;
.super Ljava/lang/Object;
.source "Init.java"

# interfaces
.implements Lcom/google/protobuf/Internal$ListAdapter$Converter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moloco/sdk/Init$SDKInitResponse$ILRDConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/protobuf/Internal$ListAdapter$Converter<",
        "Ljava/lang/Integer;",
        "Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 7220
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public convert(Ljava/lang/Integer;)Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;
    .locals 0

    .line 7223
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1}, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;->forNumber(I)Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    move-result-object p1

    if-nez p1, :cond_0

    .line 7224
    sget-object p1, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;->UNRECOGNIZED:Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    :cond_0
    return-object p1
.end method

.method public bridge synthetic convert(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 7220
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$ILRDConfig$1;->convert(Ljava/lang/Integer;)Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    move-result-object p1

    return-object p1
.end method
