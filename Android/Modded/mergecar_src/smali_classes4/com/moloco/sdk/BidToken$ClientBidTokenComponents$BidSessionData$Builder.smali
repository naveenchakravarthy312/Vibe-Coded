.class public final Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "BidToken.java"

# interfaces
.implements Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionDataOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite$Builder<",
        "Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;",
        "Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;",
        ">;",
        "Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionDataOrBuilder;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 14930
    invoke-static {}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/moloco/sdk/BidToken-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public clearBidSessionId()Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;
    .locals 1

    .line 14983
    invoke-virtual {p0}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;->copyOnWrite()V

    .line 14984
    iget-object v0, p0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;

    invoke-static {v0}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;->-$$Nest$mclearBidSessionId(Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;)V

    return-object p0
.end method

.method public clearCreatedAt()Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;
    .locals 1

    .line 15038
    invoke-virtual {p0}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;->copyOnWrite()V

    .line 15039
    iget-object v0, p0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;

    invoke-static {v0}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;->-$$Nest$mclearCreatedAt(Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;)V

    return-object p0
.end method

.method public clearUpdatedAt()Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;
    .locals 1

    .line 15078
    invoke-virtual {p0}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;->copyOnWrite()V

    .line 15079
    iget-object v0, p0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;

    invoke-static {v0}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;->-$$Nest$mclearUpdatedAt(Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;)V

    return-object p0
.end method

.method public getBidSessionId()Ljava/lang/String;
    .locals 1

    .line 14944
    iget-object v0, p0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;

    invoke-virtual {v0}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;->getBidSessionId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getBidSessionIdBytes()Lcom/google/protobuf/ByteString;
    .locals 1

    .line 14957
    iget-object v0, p0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;

    invoke-virtual {v0}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;->getBidSessionIdBytes()Lcom/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public getCreatedAt()J
    .locals 2

    .line 15013
    iget-object v0, p0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;

    invoke-virtual {v0}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;->getCreatedAt()J

    move-result-wide v0

    return-wide v0
.end method

.method public getUpdatedAt()J
    .locals 2

    .line 15053
    iget-object v0, p0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;

    invoke-virtual {v0}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;->getUpdatedAt()J

    move-result-wide v0

    return-wide v0
.end method

.method public setBidSessionId(Ljava/lang/String;)Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;
    .locals 1

    .line 14970
    invoke-virtual {p0}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;->copyOnWrite()V

    .line 14971
    iget-object v0, p0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;

    invoke-static {v0, p1}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;->-$$Nest$msetBidSessionId(Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;Ljava/lang/String;)V

    return-object p0
.end method

.method public setBidSessionIdBytes(Lcom/google/protobuf/ByteString;)Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;
    .locals 1

    .line 14998
    invoke-virtual {p0}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;->copyOnWrite()V

    .line 14999
    iget-object v0, p0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;

    invoke-static {v0, p1}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;->-$$Nest$msetBidSessionIdBytes(Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;Lcom/google/protobuf/ByteString;)V

    return-object p0
.end method

.method public setCreatedAt(J)Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;
    .locals 1

    .line 15025
    invoke-virtual {p0}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;->copyOnWrite()V

    .line 15026
    iget-object v0, p0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;

    invoke-static {v0, p1, p2}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;->-$$Nest$msetCreatedAt(Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;J)V

    return-object p0
.end method

.method public setUpdatedAt(J)Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;
    .locals 1

    .line 15065
    invoke-virtual {p0}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;->copyOnWrite()V

    .line 15066
    iget-object v0, p0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;

    invoke-static {v0, p1, p2}, Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;->-$$Nest$msetUpdatedAt(Lcom/moloco/sdk/BidToken$ClientBidTokenComponents$BidSessionData;J)V

    return-object p0
.end method
