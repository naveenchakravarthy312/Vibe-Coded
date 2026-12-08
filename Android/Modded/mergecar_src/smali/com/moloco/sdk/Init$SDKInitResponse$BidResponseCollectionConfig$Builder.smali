.class public final Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "Init.java"

# interfaces
.implements Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfigOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite$Builder<",
        "Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;",
        "Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;",
        ">;",
        "Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfigOrBuilder;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 8679
    invoke-static {}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/moloco/sdk/Init-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public clearEnabled()Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;
    .locals 1

    .line 8706
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;->copyOnWrite()V

    .line 8707
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->-$$Nest$mclearEnabled(Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;)V

    return-object p0
.end method

.method public clearMaxUploadsPerSession()Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;
    .locals 1

    .line 8855
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;->copyOnWrite()V

    .line 8856
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->-$$Nest$mclearMaxUploadsPerSession(Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;)V

    return-object p0
.end method

.method public clearSampleRate()Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;
    .locals 1

    .line 8815
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;->copyOnWrite()V

    .line 8816
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->-$$Nest$mclearSampleRate(Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;)V

    return-object p0
.end method

.method public clearUploadUrl()Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;
    .locals 1

    .line 8760
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;->copyOnWrite()V

    .line 8761
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->-$$Nest$mclearUploadUrl(Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;)V

    return-object p0
.end method

.method public getEnabled()Z
    .locals 1

    .line 8689
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->getEnabled()Z

    move-result v0

    return v0
.end method

.method public getMaxUploadsPerSession()I
    .locals 1

    .line 8830
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->getMaxUploadsPerSession()I

    move-result v0

    return v0
.end method

.method public getSampleRate()D
    .locals 2

    .line 8790
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->getSampleRate()D

    move-result-wide v0

    return-wide v0
.end method

.method public getUploadUrl()Ljava/lang/String;
    .locals 1

    .line 8721
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->getUploadUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getUploadUrlBytes()Lcom/google/protobuf/ByteString;
    .locals 1

    .line 8734
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->getUploadUrlBytes()Lcom/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public setEnabled(Z)Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;
    .locals 1

    .line 8697
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;->copyOnWrite()V

    .line 8698
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->-$$Nest$msetEnabled(Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;Z)V

    return-object p0
.end method

.method public setMaxUploadsPerSession(I)Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;
    .locals 1

    .line 8842
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;->copyOnWrite()V

    .line 8843
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->-$$Nest$msetMaxUploadsPerSession(Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;I)V

    return-object p0
.end method

.method public setSampleRate(D)Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;
    .locals 1

    .line 8802
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;->copyOnWrite()V

    .line 8803
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-static {v0, p1, p2}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->-$$Nest$msetSampleRate(Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;D)V

    return-object p0
.end method

.method public setUploadUrl(Ljava/lang/String;)Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;
    .locals 1

    .line 8747
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;->copyOnWrite()V

    .line 8748
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->-$$Nest$msetUploadUrl(Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;Ljava/lang/String;)V

    return-object p0
.end method

.method public setUploadUrlBytes(Lcom/google/protobuf/ByteString;)Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;
    .locals 1

    .line 8775
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;->copyOnWrite()V

    .line 8776
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->-$$Nest$msetUploadUrlBytes(Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;Lcom/google/protobuf/ByteString;)V

    return-object p0
.end method
