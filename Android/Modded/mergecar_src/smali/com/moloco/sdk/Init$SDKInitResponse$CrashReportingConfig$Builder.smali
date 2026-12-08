.class public final Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "Init.java"

# interfaces
.implements Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfigOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite$Builder<",
        "Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;",
        "Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;",
        ">;",
        "Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfigOrBuilder;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 6127
    invoke-static {}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/moloco/sdk/Init-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public clearEnabled()Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    .locals 1

    .line 6166
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->copyOnWrite()V

    .line 6167
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->-$$Nest$mclearEnabled(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)V

    return-object p0
.end method

.method public clearInitScanDeliveryDisabled()Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    .locals 1

    .line 6315
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->copyOnWrite()V

    .line 6316
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->-$$Nest$mclearInitScanDeliveryDisabled(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)V

    return-object p0
.end method

.method public clearMaxAnrsPerScan()Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    .locals 1

    .line 6527
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->copyOnWrite()V

    .line 6528
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->-$$Nest$mclearMaxAnrsPerScan(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)V

    return-object p0
.end method

.method public clearMaxCauseDepth()Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    .locals 1

    .line 6683
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->copyOnWrite()V

    .line 6684
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->-$$Nest$mclearMaxCauseDepth(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)V

    return-object p0
.end method

.method public clearMaxDeliveryAttempts()Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    .locals 1

    .line 6423
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->copyOnWrite()V

    .line 6424
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->-$$Nest$mclearMaxDeliveryAttempts(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)V

    return-object p0
.end method

.method public clearMaxFramesPerStack()Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    .locals 1

    .line 6631
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->copyOnWrite()V

    .line 6632
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->-$$Nest$mclearMaxFramesPerStack(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)V

    return-object p0
.end method

.method public clearMaxStoredReports()Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    .locals 1

    .line 6371
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->copyOnWrite()V

    .line 6372
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->-$$Nest$mclearMaxStoredReports(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)V

    return-object p0
.end method

.method public clearMaxThreadsPerAnr()Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    .locals 1

    .line 6579
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->copyOnWrite()V

    .line 6580
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->-$$Nest$mclearMaxThreadsPerAnr(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)V

    return-object p0
.end method

.method public clearReportTtlDays()Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    .locals 1

    .line 6475
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->copyOnWrite()V

    .line 6476
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->-$$Nest$mclearReportTtlDays(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)V

    return-object p0
.end method

.method public clearUrl()Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    .locals 1

    .line 6220
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->copyOnWrite()V

    .line 6221
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->-$$Nest$mclearUrl(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)V

    return-object p0
.end method

.method public clearWmDeliveryDisabled()Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    .locals 1

    .line 6275
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->copyOnWrite()V

    .line 6276
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->-$$Nest$mclearWmDeliveryDisabled(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)V

    return-object p0
.end method

.method public getEnabled()Z
    .locals 1

    .line 6141
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->getEnabled()Z

    move-result v0

    return v0
.end method

.method public getInitScanDeliveryDisabled()Z
    .locals 1

    .line 6290
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->getInitScanDeliveryDisabled()Z

    move-result v0

    return v0
.end method

.method public getMaxAnrsPerScan()I
    .locals 1

    .line 6502
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->getMaxAnrsPerScan()I

    move-result v0

    return v0
.end method

.method public getMaxCauseDepth()I
    .locals 1

    .line 6658
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->getMaxCauseDepth()I

    move-result v0

    return v0
.end method

.method public getMaxDeliveryAttempts()I
    .locals 1

    .line 6398
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->getMaxDeliveryAttempts()I

    move-result v0

    return v0
.end method

.method public getMaxFramesPerStack()I
    .locals 1

    .line 6606
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->getMaxFramesPerStack()I

    move-result v0

    return v0
.end method

.method public getMaxStoredReports()I
    .locals 1

    .line 6344
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->getMaxStoredReports()I

    move-result v0

    return v0
.end method

.method public getMaxThreadsPerAnr()I
    .locals 1

    .line 6554
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->getMaxThreadsPerAnr()I

    move-result v0

    return v0
.end method

.method public getReportTtlDays()I
    .locals 1

    .line 6450
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->getReportTtlDays()I

    move-result v0

    return v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    .line 6181
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->getUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getUrlBytes()Lcom/google/protobuf/ByteString;
    .locals 1

    .line 6194
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->getUrlBytes()Lcom/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public getWmDeliveryDisabled()Z
    .locals 1

    .line 6250
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->getWmDeliveryDisabled()Z

    move-result v0

    return v0
.end method

.method public hasMaxAnrsPerScan()Z
    .locals 1

    .line 6490
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->hasMaxAnrsPerScan()Z

    move-result v0

    return v0
.end method

.method public hasMaxCauseDepth()Z
    .locals 1

    .line 6646
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->hasMaxCauseDepth()Z

    move-result v0

    return v0
.end method

.method public hasMaxDeliveryAttempts()Z
    .locals 1

    .line 6386
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->hasMaxDeliveryAttempts()Z

    move-result v0

    return v0
.end method

.method public hasMaxFramesPerStack()Z
    .locals 1

    .line 6594
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->hasMaxFramesPerStack()Z

    move-result v0

    return v0
.end method

.method public hasMaxStoredReports()Z
    .locals 1

    .line 6331
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->hasMaxStoredReports()Z

    move-result v0

    return v0
.end method

.method public hasMaxThreadsPerAnr()Z
    .locals 1

    .line 6542
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->hasMaxThreadsPerAnr()Z

    move-result v0

    return v0
.end method

.method public hasReportTtlDays()Z
    .locals 1

    .line 6438
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->hasReportTtlDays()Z

    move-result v0

    return v0
.end method

.method public setEnabled(Z)Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    .locals 1

    .line 6153
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->copyOnWrite()V

    .line 6154
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->-$$Nest$msetEnabled(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;Z)V

    return-object p0
.end method

.method public setInitScanDeliveryDisabled(Z)Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    .locals 1

    .line 6302
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->copyOnWrite()V

    .line 6303
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->-$$Nest$msetInitScanDeliveryDisabled(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;Z)V

    return-object p0
.end method

.method public setMaxAnrsPerScan(I)Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    .locals 1

    .line 6514
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->copyOnWrite()V

    .line 6515
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->-$$Nest$msetMaxAnrsPerScan(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;I)V

    return-object p0
.end method

.method public setMaxCauseDepth(I)Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    .locals 1

    .line 6670
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->copyOnWrite()V

    .line 6671
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->-$$Nest$msetMaxCauseDepth(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;I)V

    return-object p0
.end method

.method public setMaxDeliveryAttempts(I)Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    .locals 1

    .line 6410
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->copyOnWrite()V

    .line 6411
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->-$$Nest$msetMaxDeliveryAttempts(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;I)V

    return-object p0
.end method

.method public setMaxFramesPerStack(I)Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    .locals 1

    .line 6618
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->copyOnWrite()V

    .line 6619
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->-$$Nest$msetMaxFramesPerStack(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;I)V

    return-object p0
.end method

.method public setMaxStoredReports(I)Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    .locals 1

    .line 6357
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->copyOnWrite()V

    .line 6358
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->-$$Nest$msetMaxStoredReports(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;I)V

    return-object p0
.end method

.method public setMaxThreadsPerAnr(I)Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    .locals 1

    .line 6566
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->copyOnWrite()V

    .line 6567
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->-$$Nest$msetMaxThreadsPerAnr(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;I)V

    return-object p0
.end method

.method public setReportTtlDays(I)Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    .locals 1

    .line 6462
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->copyOnWrite()V

    .line 6463
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->-$$Nest$msetReportTtlDays(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;I)V

    return-object p0
.end method

.method public setUrl(Ljava/lang/String;)Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    .locals 1

    .line 6207
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->copyOnWrite()V

    .line 6208
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->-$$Nest$msetUrl(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;Ljava/lang/String;)V

    return-object p0
.end method

.method public setUrlBytes(Lcom/google/protobuf/ByteString;)Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    .locals 1

    .line 6235
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->copyOnWrite()V

    .line 6236
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->-$$Nest$msetUrlBytes(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;Lcom/google/protobuf/ByteString;)V

    return-object p0
.end method

.method public setWmDeliveryDisabled(Z)Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    .locals 1

    .line 6262
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->copyOnWrite()V

    .line 6263
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->-$$Nest$msetWmDeliveryDisabled(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;Z)V

    return-object p0
.end method
