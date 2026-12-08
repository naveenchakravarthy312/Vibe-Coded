.class public final Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "Init.java"

# interfaces
.implements Lcom/moloco/sdk/Init$SDKInitResponseOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moloco/sdk/Init$SDKInitResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite$Builder<",
        "Lcom/moloco/sdk/Init$SDKInitResponse;",
        "Lcom/moloco/sdk/Init$SDKInitResponse$Builder;",
        ">;",
        "Lcom/moloco/sdk/Init$SDKInitResponseOrBuilder;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 10819
    invoke-static {}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/moloco/sdk/Init$SDKInitResponse;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/moloco/sdk/Init-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addAdUnits(ILcom/moloco/sdk/Init$SDKInitResponse$AdUnit$Builder;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11151
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11152
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    .line 11153
    invoke-virtual {p2}, Lcom/moloco/sdk/Init$SDKInitResponse$AdUnit$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p2

    check-cast p2, Lcom/moloco/sdk/Init$SDKInitResponse$AdUnit;

    .line 11152
    invoke-static {v0, p1, p2}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$maddAdUnits(Lcom/moloco/sdk/Init$SDKInitResponse;ILcom/moloco/sdk/Init$SDKInitResponse$AdUnit;)V

    return-object p0
.end method

.method public addAdUnits(ILcom/moloco/sdk/Init$SDKInitResponse$AdUnit;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11123
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11124
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1, p2}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$maddAdUnits(Lcom/moloco/sdk/Init$SDKInitResponse;ILcom/moloco/sdk/Init$SDKInitResponse$AdUnit;)V

    return-object p0
.end method

.method public addAdUnits(Lcom/moloco/sdk/Init$SDKInitResponse$AdUnit$Builder;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11137
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11138
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {p1}, Lcom/moloco/sdk/Init$SDKInitResponse$AdUnit$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/moloco/sdk/Init$SDKInitResponse$AdUnit;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$maddAdUnits(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$AdUnit;)V

    return-object p0
.end method

.method public addAdUnits(Lcom/moloco/sdk/Init$SDKInitResponse$AdUnit;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11109
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11110
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$maddAdUnits(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$AdUnit;)V

    return-object p0
.end method

.method public addAllAdUnits(Ljava/lang/Iterable;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/moloco/sdk/Init$SDKInitResponse$AdUnit;",
            ">;)",
            "Lcom/moloco/sdk/Init$SDKInitResponse$Builder;"
        }
    .end annotation

    .line 11166
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11167
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$maddAllAdUnits(Lcom/moloco/sdk/Init$SDKInitResponse;Ljava/lang/Iterable;)V

    return-object p0
.end method

.method public addAllExperimentalFeatureFlags(Ljava/lang/Iterable;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/moloco/sdk/Init$SDKInitResponse$ExperimentalFeatureFlag;",
            ">;)",
            "Lcom/moloco/sdk/Init$SDKInitResponse$Builder;"
        }
    .end annotation

    .line 11838
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11839
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$maddAllExperimentalFeatureFlags(Lcom/moloco/sdk/Init$SDKInitResponse;Ljava/lang/Iterable;)V

    return-object p0
.end method

.method public addExperimentalFeatureFlags(ILcom/moloco/sdk/Init$SDKInitResponse$ExperimentalFeatureFlag$Builder;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11824
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11825
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    .line 11826
    invoke-virtual {p2}, Lcom/moloco/sdk/Init$SDKInitResponse$ExperimentalFeatureFlag$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p2

    check-cast p2, Lcom/moloco/sdk/Init$SDKInitResponse$ExperimentalFeatureFlag;

    .line 11825
    invoke-static {v0, p1, p2}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$maddExperimentalFeatureFlags(Lcom/moloco/sdk/Init$SDKInitResponse;ILcom/moloco/sdk/Init$SDKInitResponse$ExperimentalFeatureFlag;)V

    return-object p0
.end method

.method public addExperimentalFeatureFlags(ILcom/moloco/sdk/Init$SDKInitResponse$ExperimentalFeatureFlag;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11798
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11799
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1, p2}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$maddExperimentalFeatureFlags(Lcom/moloco/sdk/Init$SDKInitResponse;ILcom/moloco/sdk/Init$SDKInitResponse$ExperimentalFeatureFlag;)V

    return-object p0
.end method

.method public addExperimentalFeatureFlags(Lcom/moloco/sdk/Init$SDKInitResponse$ExperimentalFeatureFlag$Builder;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11811
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11812
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {p1}, Lcom/moloco/sdk/Init$SDKInitResponse$ExperimentalFeatureFlag$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/moloco/sdk/Init$SDKInitResponse$ExperimentalFeatureFlag;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$maddExperimentalFeatureFlags(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$ExperimentalFeatureFlag;)V

    return-object p0
.end method

.method public addExperimentalFeatureFlags(Lcom/moloco/sdk/Init$SDKInitResponse$ExperimentalFeatureFlag;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11785
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11786
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$maddExperimentalFeatureFlags(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$ExperimentalFeatureFlag;)V

    return-object p0
.end method

.method public clearAdServerUrl()Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11292
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11293
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mclearAdServerUrl(Lcom/moloco/sdk/Init$SDKInitResponse;)V

    return-object p0
.end method

.method public clearAdUnits()Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11179
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11180
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mclearAdUnits(Lcom/moloco/sdk/Init$SDKInitResponse;)V

    return-object p0
.end method

.method public clearAppId()Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 10872
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 10873
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mclearAppId(Lcom/moloco/sdk/Init$SDKInitResponse;)V

    return-object p0
.end method

.method public clearBidResponseCollectionConfig()Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 12240
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 12241
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mclearBidResponseCollectionConfig(Lcom/moloco/sdk/Init$SDKInitResponse;)V

    return-object p0
.end method

.method public clearBidSessionConfig()Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 12317
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 12318
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mclearBidSessionConfig(Lcom/moloco/sdk/Init$SDKInitResponse;)V

    return-object p0
.end method

.method public clearBidTokenConfig()Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11712
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11713
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mclearBidTokenConfig(Lcom/moloco/sdk/Init$SDKInitResponse;)V

    return-object p0
.end method

.method public clearConfigs()Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 12027
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 12028
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mclearConfigs(Lcom/moloco/sdk/Init$SDKInitResponse;)V

    return-object p0
.end method

.method public clearCountryIso2Code()Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11365
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11366
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mclearCountryIso2Code(Lcom/moloco/sdk/Init$SDKInitResponse;)V

    return-object p0
.end method

.method public clearCountryIso3Code()Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11014
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11015
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mclearCountryIso3Code(Lcom/moloco/sdk/Init$SDKInitResponse;)V

    return-object p0
.end method

.method public clearCrashReportingConfig()Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11980
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11981
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mclearCrashReportingConfig(Lcom/moloco/sdk/Init$SDKInitResponse;)V

    return-object p0
.end method

.method public clearDirectAdsConfig()Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 12169
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 12170
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mclearDirectAdsConfig(Lcom/moloco/sdk/Init$SDKInitResponse;)V

    return-object p0
.end method

.method public clearEventCollectionConfig()Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11641
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11642
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mclearEventCollectionConfig(Lcom/moloco/sdk/Init$SDKInitResponse;)V

    return-object p0
.end method

.method public clearExperimentalFeatureFlags()Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11850
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11851
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mclearExperimentalFeatureFlags(Lcom/moloco/sdk/Init$SDKInitResponse;)V

    return-object p0
.end method

.method public clearGeo()Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11564
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11565
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mclearGeo(Lcom/moloco/sdk/Init$SDKInitResponse;)V

    return-object p0
.end method

.method public clearIlrdConfig()Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 12098
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 12099
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mclearIlrdConfig(Lcom/moloco/sdk/Init$SDKInitResponse;)V

    return-object p0
.end method

.method public clearOperationalMetricsConfig()Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11909
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11910
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mclearOperationalMetricsConfig(Lcom/moloco/sdk/Init$SDKInitResponse;)V

    return-object p0
.end method

.method public clearPlatformId()Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11435
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11436
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mclearPlatformId(Lcom/moloco/sdk/Init$SDKInitResponse;)V

    return-object p0
.end method

.method public clearPublisherId()Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 10941
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 10942
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mclearPublisherId(Lcom/moloco/sdk/Init$SDKInitResponse;)V

    return-object p0
.end method

.method public clearResolvedRegion()Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11238
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11239
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mclearResolvedRegion(Lcom/moloco/sdk/Init$SDKInitResponse;)V

    return-object p0
.end method

.method public clearVerifyBannerVisible()Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11493
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11494
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mclearVerifyBannerVisible(Lcom/moloco/sdk/Init$SDKInitResponse;)V

    return-object p0
.end method

.method public getAdServerUrl()Ljava/lang/String;
    .locals 1

    .line 11253
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getAdServerUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAdServerUrlBytes()Lcom/google/protobuf/ByteString;
    .locals 1

    .line 11266
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getAdServerUrlBytes()Lcom/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public getAdUnits(I)Lcom/moloco/sdk/Init$SDKInitResponse$AdUnit;
    .locals 1

    .line 11069
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->getAdUnits(I)Lcom/moloco/sdk/Init$SDKInitResponse$AdUnit;

    move-result-object p1

    return-object p1
.end method

.method public getAdUnitsCount()I
    .locals 1

    .line 11058
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getAdUnitsCount()I

    move-result v0

    return v0
.end method

.method public getAdUnitsList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/moloco/sdk/Init$SDKInitResponse$AdUnit;",
            ">;"
        }
    .end annotation

    .line 11045
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    .line 11046
    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getAdUnitsList()Ljava/util/List;

    move-result-object v0

    .line 11045
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getAppId()Ljava/lang/String;
    .locals 1

    .line 10833
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getAppId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAppIdBytes()Lcom/google/protobuf/ByteString;
    .locals 1

    .line 10846
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getAppIdBytes()Lcom/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public getBidResponseCollectionConfig()Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;
    .locals 1

    .line 12194
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getBidResponseCollectionConfig()Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    move-result-object v0

    return-object v0
.end method

.method public getBidSessionConfig()Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;
    .locals 1

    .line 12267
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getBidSessionConfig()Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    move-result-object v0

    return-object v0
.end method

.method public getBidTokenConfig()Lcom/moloco/sdk/Init$SDKInitResponse$BidTokenConfig;
    .locals 1

    .line 11666
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getBidTokenConfig()Lcom/moloco/sdk/Init$SDKInitResponse$BidTokenConfig;

    move-result-object v0

    return-object v0
.end method

.method public getConfigs()Lcom/moloco/sdk/ConfigsOuterClass$Configs;
    .locals 1

    .line 11997
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getConfigs()Lcom/moloco/sdk/ConfigsOuterClass$Configs;

    move-result-object v0

    return-object v0
.end method

.method public getCountryIso2Code()Ljava/lang/String;
    .locals 1

    .line 11323
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getCountryIso2Code()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCountryIso2CodeBytes()Lcom/google/protobuf/ByteString;
    .locals 1

    .line 11337
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getCountryIso2CodeBytes()Lcom/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public getCountryIso3Code()Ljava/lang/String;
    .locals 1

    .line 10972
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getCountryIso3Code()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCountryIso3CodeBytes()Lcom/google/protobuf/ByteString;
    .locals 1

    .line 10986
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getCountryIso3CodeBytes()Lcom/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public getCrashReportingConfig()Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;
    .locals 1

    .line 11934
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getCrashReportingConfig()Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    move-result-object v0

    return-object v0
.end method

.method public getDirectAdsConfig()Lcom/moloco/sdk/Init$SDKInitResponse$DirectAdsConfig;
    .locals 1

    .line 12123
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getDirectAdsConfig()Lcom/moloco/sdk/Init$SDKInitResponse$DirectAdsConfig;

    move-result-object v0

    return-object v0
.end method

.method public getEventCollectionConfig()Lcom/moloco/sdk/Init$SDKInitResponse$EventCollectionConfig;
    .locals 1

    .line 11591
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getEventCollectionConfig()Lcom/moloco/sdk/Init$SDKInitResponse$EventCollectionConfig;

    move-result-object v0

    return-object v0
.end method

.method public getExperimentalFeatureFlags(I)Lcom/moloco/sdk/Init$SDKInitResponse$ExperimentalFeatureFlag;
    .locals 1

    .line 11748
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->getExperimentalFeatureFlags(I)Lcom/moloco/sdk/Init$SDKInitResponse$ExperimentalFeatureFlag;

    move-result-object p1

    return-object p1
.end method

.method public getExperimentalFeatureFlagsCount()I
    .locals 1

    .line 11738
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getExperimentalFeatureFlagsCount()I

    move-result v0

    return v0
.end method

.method public getExperimentalFeatureFlagsList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/moloco/sdk/Init$SDKInitResponse$ExperimentalFeatureFlag;",
            ">;"
        }
    .end annotation

    .line 11726
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    .line 11727
    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getExperimentalFeatureFlagsList()Ljava/util/List;

    move-result-object v0

    .line 11726
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getGeo()Lcom/moloco/sdk/Init$SDKInitResponse$Geo;
    .locals 1

    .line 11518
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getGeo()Lcom/moloco/sdk/Init$SDKInitResponse$Geo;

    move-result-object v0

    return-object v0
.end method

.method public getIlrdConfig()Lcom/moloco/sdk/Init$SDKInitResponse$ILRDConfig;
    .locals 1

    .line 12052
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getIlrdConfig()Lcom/moloco/sdk/Init$SDKInitResponse$ILRDConfig;

    move-result-object v0

    return-object v0
.end method

.method public getOperationalMetricsConfig()Lcom/moloco/sdk/Init$SDKInitResponse$OperationalMetricsConfig;
    .locals 1

    .line 11879
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getOperationalMetricsConfig()Lcom/moloco/sdk/Init$SDKInitResponse$OperationalMetricsConfig;

    move-result-object v0

    return-object v0
.end method

.method public getPlatformId()Ljava/lang/String;
    .locals 1

    .line 11396
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getPlatformId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPlatformIdBytes()Lcom/google/protobuf/ByteString;
    .locals 1

    .line 11409
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getPlatformIdBytes()Lcom/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public getPublisherId()Ljava/lang/String;
    .locals 1

    .line 10902
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getPublisherId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPublisherIdBytes()Lcom/google/protobuf/ByteString;
    .locals 1

    .line 10915
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getPublisherIdBytes()Lcom/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public getResolvedRegion()Lcom/moloco/sdk/Init$SDKInitResponse$Region;
    .locals 1

    .line 11221
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getResolvedRegion()Lcom/moloco/sdk/Init$SDKInitResponse$Region;

    move-result-object v0

    return-object v0
.end method

.method public getResolvedRegionValue()I
    .locals 1

    .line 11203
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getResolvedRegionValue()I

    move-result v0

    return v0
.end method

.method public getVerifyBannerVisible()Z
    .locals 1

    .line 11466
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getVerifyBannerVisible()Z

    move-result v0

    return v0
.end method

.method public hasBidResponseCollectionConfig()Z
    .locals 1

    .line 12183
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->hasBidResponseCollectionConfig()Z

    move-result v0

    return v0
.end method

.method public hasBidSessionConfig()Z
    .locals 1

    .line 12255
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->hasBidSessionConfig()Z

    move-result v0

    return v0
.end method

.method public hasBidTokenConfig()Z
    .locals 1

    .line 11655
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->hasBidTokenConfig()Z

    move-result v0

    return v0
.end method

.method public hasConfigs()Z
    .locals 1

    .line 11990
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->hasConfigs()Z

    move-result v0

    return v0
.end method

.method public hasCrashReportingConfig()Z
    .locals 1

    .line 11923
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->hasCrashReportingConfig()Z

    move-result v0

    return v0
.end method

.method public hasDirectAdsConfig()Z
    .locals 1

    .line 12112
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->hasDirectAdsConfig()Z

    move-result v0

    return v0
.end method

.method public hasEventCollectionConfig()Z
    .locals 1

    .line 11579
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->hasEventCollectionConfig()Z

    move-result v0

    return v0
.end method

.method public hasGeo()Z
    .locals 1

    .line 11507
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->hasGeo()Z

    move-result v0

    return v0
.end method

.method public hasIlrdConfig()Z
    .locals 1

    .line 12041
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->hasIlrdConfig()Z

    move-result v0

    return v0
.end method

.method public hasOperationalMetricsConfig()Z
    .locals 1

    .line 11872
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->hasOperationalMetricsConfig()Z

    move-result v0

    return v0
.end method

.method public mergeBidResponseCollectionConfig(Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 12229
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 12230
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mmergeBidResponseCollectionConfig(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;)V

    return-object p0
.end method

.method public mergeBidSessionConfig(Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 12305
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 12306
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mmergeBidSessionConfig(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;)V

    return-object p0
.end method

.method public mergeBidTokenConfig(Lcom/moloco/sdk/Init$SDKInitResponse$BidTokenConfig;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11701
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11702
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mmergeBidTokenConfig(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$BidTokenConfig;)V

    return-object p0
.end method

.method public mergeConfigs(Lcom/moloco/sdk/ConfigsOuterClass$Configs;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 12020
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 12021
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mmergeConfigs(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/ConfigsOuterClass$Configs;)V

    return-object p0
.end method

.method public mergeCrashReportingConfig(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11969
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11970
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mmergeCrashReportingConfig(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)V

    return-object p0
.end method

.method public mergeDirectAdsConfig(Lcom/moloco/sdk/Init$SDKInitResponse$DirectAdsConfig;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 12158
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 12159
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mmergeDirectAdsConfig(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$DirectAdsConfig;)V

    return-object p0
.end method

.method public mergeEventCollectionConfig(Lcom/moloco/sdk/Init$SDKInitResponse$EventCollectionConfig;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11629
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11630
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mmergeEventCollectionConfig(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$EventCollectionConfig;)V

    return-object p0
.end method

.method public mergeGeo(Lcom/moloco/sdk/Init$SDKInitResponse$Geo;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11553
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11554
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mmergeGeo(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$Geo;)V

    return-object p0
.end method

.method public mergeIlrdConfig(Lcom/moloco/sdk/Init$SDKInitResponse$ILRDConfig;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 12087
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 12088
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mmergeIlrdConfig(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$ILRDConfig;)V

    return-object p0
.end method

.method public mergeOperationalMetricsConfig(Lcom/moloco/sdk/Init$SDKInitResponse$OperationalMetricsConfig;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11902
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11903
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mmergeOperationalMetricsConfig(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$OperationalMetricsConfig;)V

    return-object p0
.end method

.method public removeAdUnits(I)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11192
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11193
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mremoveAdUnits(Lcom/moloco/sdk/Init$SDKInitResponse;I)V

    return-object p0
.end method

.method public removeExperimentalFeatureFlags(I)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11862
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11863
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$mremoveExperimentalFeatureFlags(Lcom/moloco/sdk/Init$SDKInitResponse;I)V

    return-object p0
.end method

.method public setAdServerUrl(Ljava/lang/String;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11279
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11280
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetAdServerUrl(Lcom/moloco/sdk/Init$SDKInitResponse;Ljava/lang/String;)V

    return-object p0
.end method

.method public setAdServerUrlBytes(Lcom/google/protobuf/ByteString;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11307
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11308
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetAdServerUrlBytes(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/google/protobuf/ByteString;)V

    return-object p0
.end method

.method public setAdUnits(ILcom/moloco/sdk/Init$SDKInitResponse$AdUnit$Builder;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11095
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11096
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    .line 11097
    invoke-virtual {p2}, Lcom/moloco/sdk/Init$SDKInitResponse$AdUnit$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p2

    check-cast p2, Lcom/moloco/sdk/Init$SDKInitResponse$AdUnit;

    .line 11096
    invoke-static {v0, p1, p2}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetAdUnits(Lcom/moloco/sdk/Init$SDKInitResponse;ILcom/moloco/sdk/Init$SDKInitResponse$AdUnit;)V

    return-object p0
.end method

.method public setAdUnits(ILcom/moloco/sdk/Init$SDKInitResponse$AdUnit;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11081
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11082
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1, p2}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetAdUnits(Lcom/moloco/sdk/Init$SDKInitResponse;ILcom/moloco/sdk/Init$SDKInitResponse$AdUnit;)V

    return-object p0
.end method

.method public setAppId(Ljava/lang/String;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 10859
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 10860
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetAppId(Lcom/moloco/sdk/Init$SDKInitResponse;Ljava/lang/String;)V

    return-object p0
.end method

.method public setAppIdBytes(Lcom/google/protobuf/ByteString;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 10887
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 10888
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetAppIdBytes(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/google/protobuf/ByteString;)V

    return-object p0
.end method

.method public setBidResponseCollectionConfig(Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 12217
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 12218
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetBidResponseCollectionConfig(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;)V

    return-object p0
.end method

.method public setBidResponseCollectionConfig(Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 12204
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 12205
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetBidResponseCollectionConfig(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;)V

    return-object p0
.end method

.method public setBidSessionConfig(Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 12292
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 12293
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetBidSessionConfig(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;)V

    return-object p0
.end method

.method public setBidSessionConfig(Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 12278
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 12279
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetBidSessionConfig(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;)V

    return-object p0
.end method

.method public setBidTokenConfig(Lcom/moloco/sdk/Init$SDKInitResponse$BidTokenConfig$Builder;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11689
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11690
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidTokenConfig$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/moloco/sdk/Init$SDKInitResponse$BidTokenConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetBidTokenConfig(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$BidTokenConfig;)V

    return-object p0
.end method

.method public setBidTokenConfig(Lcom/moloco/sdk/Init$SDKInitResponse$BidTokenConfig;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11676
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11677
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetBidTokenConfig(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$BidTokenConfig;)V

    return-object p0
.end method

.method public setConfigs(Lcom/moloco/sdk/ConfigsOuterClass$Configs$Builder;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 12012
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 12013
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {p1}, Lcom/moloco/sdk/ConfigsOuterClass$Configs$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/moloco/sdk/ConfigsOuterClass$Configs;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetConfigs(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/ConfigsOuterClass$Configs;)V

    return-object p0
.end method

.method public setConfigs(Lcom/moloco/sdk/ConfigsOuterClass$Configs;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 12003
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 12004
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetConfigs(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/ConfigsOuterClass$Configs;)V

    return-object p0
.end method

.method public setCountryIso2Code(Ljava/lang/String;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11351
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11352
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetCountryIso2Code(Lcom/moloco/sdk/Init$SDKInitResponse;Ljava/lang/String;)V

    return-object p0
.end method

.method public setCountryIso2CodeBytes(Lcom/google/protobuf/ByteString;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11381
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11382
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetCountryIso2CodeBytes(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/google/protobuf/ByteString;)V

    return-object p0
.end method

.method public setCountryIso3Code(Ljava/lang/String;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11000
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11001
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetCountryIso3Code(Lcom/moloco/sdk/Init$SDKInitResponse;Ljava/lang/String;)V

    return-object p0
.end method

.method public setCountryIso3CodeBytes(Lcom/google/protobuf/ByteString;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11030
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11031
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetCountryIso3CodeBytes(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/google/protobuf/ByteString;)V

    return-object p0
.end method

.method public setCrashReportingConfig(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11957
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11958
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetCrashReportingConfig(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)V

    return-object p0
.end method

.method public setCrashReportingConfig(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11944
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11945
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetCrashReportingConfig(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)V

    return-object p0
.end method

.method public setDirectAdsConfig(Lcom/moloco/sdk/Init$SDKInitResponse$DirectAdsConfig$Builder;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 12146
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 12147
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {p1}, Lcom/moloco/sdk/Init$SDKInitResponse$DirectAdsConfig$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/moloco/sdk/Init$SDKInitResponse$DirectAdsConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetDirectAdsConfig(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$DirectAdsConfig;)V

    return-object p0
.end method

.method public setDirectAdsConfig(Lcom/moloco/sdk/Init$SDKInitResponse$DirectAdsConfig;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 12133
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 12134
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetDirectAdsConfig(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$DirectAdsConfig;)V

    return-object p0
.end method

.method public setEventCollectionConfig(Lcom/moloco/sdk/Init$SDKInitResponse$EventCollectionConfig$Builder;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11616
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11617
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {p1}, Lcom/moloco/sdk/Init$SDKInitResponse$EventCollectionConfig$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/moloco/sdk/Init$SDKInitResponse$EventCollectionConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetEventCollectionConfig(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$EventCollectionConfig;)V

    return-object p0
.end method

.method public setEventCollectionConfig(Lcom/moloco/sdk/Init$SDKInitResponse$EventCollectionConfig;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11602
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11603
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetEventCollectionConfig(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$EventCollectionConfig;)V

    return-object p0
.end method

.method public setExperimentalFeatureFlags(ILcom/moloco/sdk/Init$SDKInitResponse$ExperimentalFeatureFlag$Builder;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11772
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11773
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    .line 11774
    invoke-virtual {p2}, Lcom/moloco/sdk/Init$SDKInitResponse$ExperimentalFeatureFlag$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p2

    check-cast p2, Lcom/moloco/sdk/Init$SDKInitResponse$ExperimentalFeatureFlag;

    .line 11773
    invoke-static {v0, p1, p2}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetExperimentalFeatureFlags(Lcom/moloco/sdk/Init$SDKInitResponse;ILcom/moloco/sdk/Init$SDKInitResponse$ExperimentalFeatureFlag;)V

    return-object p0
.end method

.method public setExperimentalFeatureFlags(ILcom/moloco/sdk/Init$SDKInitResponse$ExperimentalFeatureFlag;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11759
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11760
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1, p2}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetExperimentalFeatureFlags(Lcom/moloco/sdk/Init$SDKInitResponse;ILcom/moloco/sdk/Init$SDKInitResponse$ExperimentalFeatureFlag;)V

    return-object p0
.end method

.method public setGeo(Lcom/moloco/sdk/Init$SDKInitResponse$Geo$Builder;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11541
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11542
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {p1}, Lcom/moloco/sdk/Init$SDKInitResponse$Geo$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/moloco/sdk/Init$SDKInitResponse$Geo;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetGeo(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$Geo;)V

    return-object p0
.end method

.method public setGeo(Lcom/moloco/sdk/Init$SDKInitResponse$Geo;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11528
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11529
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetGeo(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$Geo;)V

    return-object p0
.end method

.method public setIlrdConfig(Lcom/moloco/sdk/Init$SDKInitResponse$ILRDConfig$Builder;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 12075
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 12076
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {p1}, Lcom/moloco/sdk/Init$SDKInitResponse$ILRDConfig$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/moloco/sdk/Init$SDKInitResponse$ILRDConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetIlrdConfig(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$ILRDConfig;)V

    return-object p0
.end method

.method public setIlrdConfig(Lcom/moloco/sdk/Init$SDKInitResponse$ILRDConfig;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 12062
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 12063
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetIlrdConfig(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$ILRDConfig;)V

    return-object p0
.end method

.method public setOperationalMetricsConfig(Lcom/moloco/sdk/Init$SDKInitResponse$OperationalMetricsConfig$Builder;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11894
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11895
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-virtual {p1}, Lcom/moloco/sdk/Init$SDKInitResponse$OperationalMetricsConfig$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/moloco/sdk/Init$SDKInitResponse$OperationalMetricsConfig;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetOperationalMetricsConfig(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$OperationalMetricsConfig;)V

    return-object p0
.end method

.method public setOperationalMetricsConfig(Lcom/moloco/sdk/Init$SDKInitResponse$OperationalMetricsConfig;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11885
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11886
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetOperationalMetricsConfig(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$OperationalMetricsConfig;)V

    return-object p0
.end method

.method public setPlatformId(Ljava/lang/String;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11422
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11423
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetPlatformId(Lcom/moloco/sdk/Init$SDKInitResponse;Ljava/lang/String;)V

    return-object p0
.end method

.method public setPlatformIdBytes(Lcom/google/protobuf/ByteString;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11450
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11451
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetPlatformIdBytes(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/google/protobuf/ByteString;)V

    return-object p0
.end method

.method public setPublisherId(Ljava/lang/String;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 10928
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 10929
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetPublisherId(Lcom/moloco/sdk/Init$SDKInitResponse;Ljava/lang/String;)V

    return-object p0
.end method

.method public setPublisherIdBytes(Lcom/google/protobuf/ByteString;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 10956
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 10957
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetPublisherIdBytes(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/google/protobuf/ByteString;)V

    return-object p0
.end method

.method public setResolvedRegion(Lcom/moloco/sdk/Init$SDKInitResponse$Region;)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11229
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11230
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetResolvedRegion(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/Init$SDKInitResponse$Region;)V

    return-object p0
.end method

.method public setResolvedRegionValue(I)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11211
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11212
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetResolvedRegionValue(Lcom/moloco/sdk/Init$SDKInitResponse;I)V

    return-object p0
.end method

.method public setVerifyBannerVisible(Z)Lcom/moloco/sdk/Init$SDKInitResponse$Builder;
    .locals 1

    .line 11479
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->copyOnWrite()V

    .line 11480
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse;

    invoke-static {v0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->-$$Nest$msetVerifyBannerVisible(Lcom/moloco/sdk/Init$SDKInitResponse;Z)V

    return-object p0
.end method
