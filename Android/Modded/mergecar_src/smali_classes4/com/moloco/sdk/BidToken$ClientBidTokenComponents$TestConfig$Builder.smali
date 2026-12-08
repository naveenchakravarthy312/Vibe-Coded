.class public final Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "BidToken.java"

# interfaces
.implements Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfigOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite$Builder<",
        "Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig;",
        "Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig$Builder;",
        ">;",
        "Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfigOrBuilder;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 8607
    invoke-static {}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/moloco/sdk/BidToken-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public clearJsonConfig()Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig$Builder;
    .locals 1

    .line 8672
    invoke-virtual {p0}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig$Builder;->copyOnWrite()V

    .line 8673
    iget-object v0, p0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig;

    invoke-static {v0}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig;->-$$Nest$mclearJsonConfig(Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig;)V

    return-object p0
.end method

.method public getJsonConfig()Ljava/lang/String;
    .locals 1

    .line 8633
    iget-object v0, p0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig;->getJsonConfig()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getJsonConfigBytes()Lcom/google/protobuf/ByteString;
    .locals 1

    .line 8646
    iget-object v0, p0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig;->getJsonConfigBytes()Lcom/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public hasJsonConfig()Z
    .locals 1

    .line 8621
    iget-object v0, p0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig;->hasJsonConfig()Z

    move-result v0

    return v0
.end method

.method public setJsonConfig(Ljava/lang/String;)Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig$Builder;
    .locals 1

    .line 8659
    invoke-virtual {p0}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig$Builder;->copyOnWrite()V

    .line 8660
    iget-object v0, p0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig;->-$$Nest$msetJsonConfig(Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig;Ljava/lang/String;)V

    return-object p0
.end method

.method public setJsonConfigBytes(Lcom/google/protobuf/ByteString;)Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig$Builder;
    .locals 1

    .line 8687
    invoke-virtual {p0}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig$Builder;->copyOnWrite()V

    .line 8688
    iget-object v0, p0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig;->-$$Nest$msetJsonConfigBytes(Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$TestConfig;Lcom/google/protobuf/ByteString;)V

    return-object p0
.end method
