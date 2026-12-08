.class public final Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "Init.java"

# interfaces
.implements Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfigOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite$Builder<",
        "Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;",
        "Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;",
        ">;",
        "Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfigOrBuilder;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 9151
    invoke-static {}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/moloco/sdk/Init-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public clearBidSessionInactivityTimeoutMinutes()Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;
    .locals 1

    .line 9230
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;->copyOnWrite()V

    .line 9231
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->-$$Nest$mclearBidSessionInactivityTimeoutMinutes(Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;)V

    return-object p0
.end method

.method public clearEnabled()Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;
    .locals 1

    .line 9190
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;->copyOnWrite()V

    .line 9191
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->-$$Nest$mclearEnabled(Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;)V

    return-object p0
.end method

.method public getBidSessionInactivityTimeoutMinutes()I
    .locals 1

    .line 9205
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->getBidSessionInactivityTimeoutMinutes()I

    move-result v0

    return v0
.end method

.method public getEnabled()Z
    .locals 1

    .line 9165
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->getEnabled()Z

    move-result v0

    return v0
.end method

.method public setBidSessionInactivityTimeoutMinutes(I)Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;
    .locals 1

    .line 9217
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;->copyOnWrite()V

    .line 9218
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->-$$Nest$msetBidSessionInactivityTimeoutMinutes(Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;I)V

    return-object p0
.end method

.method public setEnabled(Z)Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;
    .locals 1

    .line 9177
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;->copyOnWrite()V

    .line 9178
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->-$$Nest$msetEnabled(Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;Z)V

    return-object p0
.end method
