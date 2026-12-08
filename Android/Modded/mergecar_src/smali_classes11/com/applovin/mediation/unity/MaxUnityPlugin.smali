.class public Lcom/applovin/mediation/unity/MaxUnityPlugin;
.super Ljava/lang/Object;
.source "MaxUnityPlugin.java"


# static fields
.field private static final KEY_SDK_KEY:Ljava/lang/String; = "sdk_key"

.field protected static final SDK_TAG:Ljava/lang/String; = "AppLovinSdk"

.field private static final TAG:Ljava/lang/String; = "MaxUnityPlugin"

.field private static final VERSION:Ljava/lang/String; = "8.6.6"

.field private static final adManager:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static disableAllLogs:Z

.field private static final initConfigurationBuilder:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static initializeSdkCalled:Z

.field private static isSdkInitialized:Z

.field private static final sdk:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    sput-object v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initConfigurationBuilder:Ljava/util/concurrent/atomic/AtomicReference;

    .line 39
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    sput-object v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->sdk:Ljava/util/concurrent/atomic/AtomicReference;

    .line 41
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    sput-object v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->adManager:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clearUserData()V
    .locals 2

    .line 121
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getSdk()Lcom/applovin/sdk/AppLovinSdk;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/applovin/sdk/AppLovinSdk;->setUserData(Lcom/applovin/sdk/AppLovinUserData;)V

    return-void
.end method

.method public static createBanner(Ljava/lang/String;FFZ)V
    .locals 1

    .line 240
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 242
    const-string p0, "CreateBannerXY"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 246
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->createBanner(Ljava/lang/String;FFZ)V

    return-void
.end method

.method public static createBanner(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    .line 229
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 231
    const-string p0, "CreateBanner"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 235
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->createBanner(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method private static createInitConfigurationBuilder()Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;
    .locals 2

    .line 1016
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getSdk()Lcom/applovin/sdk/AppLovinSdk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/sdk/AppLovinSdk;->getSettings()Lcom/applovin/sdk/AppLovinSdkSettings;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/sdk/AppLovinSdkSettings;->getExtraParameters()Ljava/util/Map;

    move-result-object v0

    .line 1017
    const-string v1, "sdk_key"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1018
    invoke-static {v0}, Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration;->builder(Ljava/lang/String;)Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;

    move-result-object v0

    return-object v0
.end method

.method public static createMRec(Ljava/lang/String;FF)V
    .locals 1

    .line 440
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 442
    const-string p0, "CreateMRecXY"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 446
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->createMRec(Ljava/lang/String;FF)V

    return-void
.end method

.method public static createMRec(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 429
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 431
    const-string p0, "CreateMRec"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 435
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->createMRec(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static d(Ljava/lang/String;)V
    .locals 2

    .line 1028
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->isDisableAllLogs()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1030
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[MaxUnityPlugin] "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1031
    const-string v0, "AppLovinSdk"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static destroyBanner(Ljava/lang/String;)V
    .locals 1

    .line 385
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 387
    const-string p0, "DestroyBanner"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 391
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->destroyBanner(Ljava/lang/String;)V

    return-void
.end method

.method public static destroyMRec(Ljava/lang/String;)V
    .locals 1

    .line 528
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 530
    const-string p0, "DestroyMRec"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 534
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->destroyMRec(Ljava/lang/String;)V

    return-void
.end method

.method private static e(Ljava/lang/String;)V
    .locals 2

    .line 1036
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->isDisableAllLogs()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1038
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[MaxUnityPlugin] "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1039
    const-string v0, "AppLovinSdk"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;
    .locals 2

    .line 40
    sget-object v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->adManager:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_1

    monitor-enter v0

    :try_start_0
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    new-instance v1, Lcom/applovin/mediation/unity/MaxUnityAdManager;

    invoke-direct {v1}, Lcom/applovin/mediation/unity/MaxUnityAdManager;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    if-ne v1, v0, :cond_2

    const/4 v1, 0x0

    :cond_2
    check-cast v1, Lcom/applovin/mediation/unity/MaxUnityAdManager;

    return-object v1
.end method

.method public static getAdValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 871
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->getAdValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getAdaptiveBannerHeight(F)F
    .locals 0

    .line 956
    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->getAdaptiveBannerHeight(F)F

    move-result p0

    return p0
.end method

.method public static getAdditionalConsentStatus(I)I
    .locals 0

    .line 838
    invoke-static {p0}, Lcom/applovin/sdk/AppLovinPrivacySettings;->getAdditionalConsentStatus(I)Ljava/lang/Boolean;

    move-result-object p0

    .line 839
    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getConsentStatusValue(Ljava/lang/Boolean;)I

    move-result p0

    return p0
.end method

.method public static getAvailableMediatedNetworks()Ljava/lang/String;
    .locals 6

    .line 137
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getSdk()Lcom/applovin/sdk/AppLovinSdk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/sdk/AppLovinSdk;->getAvailableMediatedNetworks()Ljava/util/List;

    move-result-object v0

    .line 140
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 141
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/applovin/mediation/MaxMediatedNetworkInfo;

    .line 143
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 144
    const-string v4, "name"

    invoke-interface {v2}, Lcom/applovin/mediation/MaxMediatedNetworkInfo;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    const-string v4, "adapterClassName"

    invoke-interface {v2}, Lcom/applovin/mediation/MaxMediatedNetworkInfo;->getAdapterClassName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    const-string v4, "adapterVersion"

    invoke-interface {v2}, Lcom/applovin/mediation/MaxMediatedNetworkInfo;->getAdapterVersion()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    const-string v4, "sdkVersion"

    invoke-interface {v2}, Lcom/applovin/mediation/MaxMediatedNetworkInfo;->getSdkVersion()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    invoke-interface {v2}, Lcom/applovin/mediation/MaxMediatedNetworkInfo;->getInitializationStatus()Lcom/applovin/mediation/MaxMediatedNetworkInfo$InitializationStatus;

    move-result-object v2

    invoke-virtual {v2}, Lcom/applovin/mediation/MaxMediatedNetworkInfo$InitializationStatus;->getCode()I

    move-result v2

    const-string v4, "initializationStatus"

    invoke-static {v3, v4, v2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putInt(Lorg/json/JSONObject;Ljava/lang/String;I)V

    .line 150
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 153
    :cond_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getBannerLayout(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 407
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 409
    const-string p0, "GetBannerLayout"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    .line 410
    const-string p0, ""

    return-object p0

    .line 413
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->getBannerLayout(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getConsentStatusValue(Ljava/lang/Boolean;)I
    .locals 0

    if-eqz p0, :cond_0

    .line 986
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public static getInitConfigurationBuilder()Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;
    .locals 2

    .line 36
    sget-object v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initConfigurationBuilder:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_2

    monitor-enter v0

    :try_start_0
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_1

    .line 37
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->createInitConfigurationBuilder()Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;

    move-result-object v1

    if-nez v1, :cond_0

    move-object v1, v0

    .line 36
    :cond_0
    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    :cond_1
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_2
    :goto_0
    if-ne v1, v0, :cond_3

    const/4 v1, 0x0

    :cond_3
    check-cast v1, Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;

    return-object v1
.end method

.method private static getLocalExtraParameterValue(Lorg/json/JSONObject;)Ljava/lang/Object;
    .locals 4

    .line 961
    const-string v0, "value"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getObject(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 962
    instance-of v2, v0, Lorg/json/JSONArray;

    if-eqz v2, :cond_0

    .line 964
    check-cast v0, Lorg/json/JSONArray;

    invoke-static {v0, v1}, Lcom/applovin/impl/sdk/utils/JsonUtils;->optList(Lorg/json/JSONArray;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 966
    :cond_0
    instance-of v2, v0, Lorg/json/JSONObject;

    if-eqz v2, :cond_1

    .line 970
    :try_start_0
    check-cast v0, Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/applovin/impl/sdk/utils/JsonUtils;->toStringObjectMap(Lorg/json/JSONObject;)Ljava/util/Map;

    move-result-object p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    .line 974
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to create map from local extra parameter data: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "Exception: "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->e(Ljava/lang/String;)V

    return-object v1

    :cond_1
    return-object v0
.end method

.method public static getMRecLayout(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 596
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 598
    const-string p0, "GetMRecLayout"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    .line 599
    const-string p0, ""

    return-object p0

    .line 602
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->getMRecLayout(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getMaxSegmentCollection(Ljava/lang/String;)Lcom/applovin/mediation/MaxSegmentCollection;
    .locals 6

    .line 996
    invoke-static {}, Lcom/applovin/mediation/MaxSegmentCollection;->builder()Lcom/applovin/mediation/MaxSegmentCollection$Builder;

    move-result-object v0

    .line 998
    invoke-static {p0}, Lcom/applovin/impl/sdk/utils/JsonUtils;->deserialize(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 999
    const-string v1, "segments"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getJSONArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONArray;

    move-result-object p0

    const/4 v1, 0x0

    .line 1000
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_0

    .line 1002
    invoke-static {p0, v1, v2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getJSONObject(Lorg/json/JSONArray;ILorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v3

    .line 1003
    const-string v4, "key"

    const/4 v5, -0x1

    invoke-static {v3, v4, v5}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getInt(Lorg/json/JSONObject;Ljava/lang/String;I)I

    move-result v4

    .line 1004
    const-string v5, "values"

    invoke-static {v3, v5, v2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getJSONArray(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONArray;

    move-result-object v3

    .line 1005
    invoke-static {v3}, Lcom/applovin/impl/sdk/utils/JsonUtils;->toIntegerList(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v3

    .line 1007
    new-instance v5, Lcom/applovin/mediation/MaxSegment;

    invoke-direct {v5, v4, v3}, Lcom/applovin/mediation/MaxSegment;-><init>(ILjava/util/List;)V

    .line 1008
    invoke-interface {v0, v5}, Lcom/applovin/mediation/MaxSegmentCollection$Builder;->addSegment(Lcom/applovin/mediation/MaxSegment;)Lcom/applovin/mediation/MaxSegmentCollection$Builder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1011
    :cond_0
    invoke-interface {v0}, Lcom/applovin/mediation/MaxSegmentCollection$Builder;->build()Lcom/applovin/mediation/MaxSegmentCollection;

    move-result-object p0

    return-object p0
.end method

.method public static getPurposeConsentStatus(I)I
    .locals 0

    .line 844
    invoke-static {p0}, Lcom/applovin/sdk/AppLovinPrivacySettings;->getPurposeConsentStatus(I)Ljava/lang/Boolean;

    move-result-object p0

    .line 845
    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getConsentStatusValue(Ljava/lang/Boolean;)I

    move-result p0

    return p0
.end method

.method public static getSafeAreaInsets()[I
    .locals 4

    .line 917
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->getSafeInsets()Lcom/applovin/mediation/unity/MaxUnityAdManager$Insets;

    move-result-object v0

    .line 918
    iget v1, v0, Lcom/applovin/mediation/unity/MaxUnityAdManager$Insets;->left:I

    iget v2, v0, Lcom/applovin/mediation/unity/MaxUnityAdManager$Insets;->top:I

    iget v3, v0, Lcom/applovin/mediation/unity/MaxUnityAdManager$Insets;->right:I

    iget v0, v0, Lcom/applovin/mediation/unity/MaxUnityAdManager$Insets;->bottom:I

    filled-new-array {v1, v2, v3, v0}, [I

    move-result-object v0

    return-object v0
.end method

.method public static getScreenDensity()F
    .locals 1

    .line 866
    invoke-static {}, Lcom/applovin/mediation/unity/Utils;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    return v0
.end method

.method public static getSdk()Lcom/applovin/sdk/AppLovinSdk;
    .locals 2

    .line 38
    sget-object v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->sdk:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_2

    monitor-enter v0

    :try_start_0
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_1

    .line 39
    invoke-static {}, Lcom/applovin/mediation/unity/Utils;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-static {v1}, Lcom/applovin/sdk/AppLovinSdk;->getInstance(Landroid/content/Context;)Lcom/applovin/sdk/AppLovinSdk;

    move-result-object v1

    if-nez v1, :cond_0

    move-object v1, v0

    .line 38
    :cond_0
    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    :cond_1
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_2
    :goto_0
    if-ne v1, v0, :cond_3

    const/4 v1, 0x0

    :cond_3
    check-cast v1, Lcom/applovin/sdk/AppLovinSdk;

    return-object v1
.end method

.method public static getSdkConfiguration()Ljava/lang/String;
    .locals 4

    .line 180
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 182
    const-string v0, "Failed to get SDK configuration - please ensure the AppLovin MAX Unity Plugin has been initialized by calling \'MaxSdk.InitializeSdk();\'!"

    invoke-static {v0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->e(Ljava/lang/String;)V

    .line 183
    const-string v0, ""

    return-object v0

    .line 186
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 187
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getSdk()Lcom/applovin/sdk/AppLovinSdk;

    move-result-object v1

    invoke-virtual {v1}, Lcom/applovin/sdk/AppLovinSdk;->getConfiguration()Lcom/applovin/sdk/AppLovinSdkConfiguration;

    move-result-object v1

    .line 188
    invoke-interface {v1}, Lcom/applovin/sdk/AppLovinSdkConfiguration;->getConsentFlowUserGeography()Lcom/applovin/sdk/AppLovinSdkConfiguration$ConsentFlowUserGeography;

    move-result-object v2

    invoke-virtual {v2}, Lcom/applovin/sdk/AppLovinSdkConfiguration$ConsentFlowUserGeography;->ordinal()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "consentFlowUserGeography"

    invoke-static {v0, v3, v2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    .line 189
    invoke-interface {v1}, Lcom/applovin/sdk/AppLovinSdkConfiguration;->getConsentDialogState()Lcom/applovin/sdk/AppLovinSdkConfiguration$ConsentDialogState;

    move-result-object v2

    invoke-virtual {v2}, Lcom/applovin/sdk/AppLovinSdkConfiguration$ConsentDialogState;->ordinal()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "consentDialogState"

    invoke-static {v0, v3, v2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    const-string v2, "countryCode"

    invoke-interface {v1}, Lcom/applovin/sdk/AppLovinSdkConfiguration;->getCountryCode()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v2, v3}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    .line 191
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getSdk()Lcom/applovin/sdk/AppLovinSdk;

    move-result-object v2

    invoke-virtual {v2}, Lcom/applovin/sdk/AppLovinSdk;->isInitialized()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    const-string v3, "isSuccessfullyInitialized"

    invoke-static {v0, v3, v2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    .line 192
    const-string v2, "isTestModeEnabled"

    invoke-interface {v1}, Lcom/applovin/sdk/AppLovinSdkConfiguration;->isTestModeEnabled()Z

    move-result v1

    invoke-static {v0, v2, v1}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putBoolean(Lorg/json/JSONObject;Ljava/lang/String;Z)V

    .line 194
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getSpecialFeatureOptInStatus(I)I
    .locals 0

    .line 850
    invoke-static {p0}, Lcom/applovin/sdk/AppLovinPrivacySettings;->getSpecialFeatureOptInStatus(I)Ljava/lang/Boolean;

    move-result-object p0

    .line 851
    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getConsentStatusValue(Ljava/lang/Boolean;)I

    move-result p0

    return p0
.end method

.method public static getTcfVendorConsentStatus(I)I
    .locals 0

    .line 832
    invoke-static {p0}, Lcom/applovin/sdk/AppLovinPrivacySettings;->getTcfVendorConsentStatus(I)Ljava/lang/Boolean;

    move-result-object p0

    .line 833
    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getConsentStatusValue(Ljava/lang/Boolean;)I

    move-result p0

    return p0
.end method

.method public static hasSupportedCmp()Z
    .locals 1

    .line 934
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 936
    const-string v0, "hasSupportedCmp"

    invoke-static {v0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0

    .line 940
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getSdk()Lcom/applovin/sdk/AppLovinSdk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/sdk/AppLovinSdk;->getCmpService()Lcom/applovin/sdk/AppLovinCmpService;

    move-result-object v0

    invoke-interface {v0}, Lcom/applovin/sdk/AppLovinCmpService;->hasSupportedCmp()Z

    move-result v0

    return v0
.end method

.method public static hasUserConsent()Z
    .locals 1

    .line 204
    invoke-static {}, Lcom/applovin/sdk/AppLovinPrivacySettings;->hasUserConsent()Z

    move-result v0

    return v0
.end method

.method public static hideBanner(Ljava/lang/String;)V
    .locals 1

    .line 396
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 398
    const-string p0, "HideBanner"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 402
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->hideBanner(Ljava/lang/String;)V

    return-void
.end method

.method public static hideMRec(Ljava/lang/String;)V
    .locals 1

    .line 539
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 541
    const-string p0, "HideMRec"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 545
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->hideMRec(Ljava/lang/String;)V

    return-void
.end method

.method public static initializeSdk(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 68
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getInitConfigurationBuilder()Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;

    move-result-object v0

    .line 69
    const-string v1, "Max-Unity-8.6.6"

    invoke-interface {v0, v1}, Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;->setPluginVersion(Ljava/lang/String;)Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;

    .line 70
    const-string v1, "max"

    invoke-interface {v0, v1}, Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;->setMediationProvider(Ljava/lang/String;)Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;

    .line 72
    const-string v1, ","

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    .line 73
    invoke-interface {v0, p0}, Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;->setAdUnitIds(Ljava/util/List;)Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;

    .line 75
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getSdk()Lcom/applovin/sdk/AppLovinSdk;

    move-result-object p0

    invoke-virtual {p0}, Lcom/applovin/sdk/AppLovinSdk;->getSettings()Lcom/applovin/sdk/AppLovinSdkSettings;

    move-result-object p0

    const-string v0, "applovin_unity_metadata"

    invoke-virtual {p0, v0, p1}, Lcom/applovin/sdk/AppLovinSdkSettings;->setExtraParameter(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getInitConfigurationBuilder()Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;

    move-result-object p0

    invoke-interface {p0}, Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;->build()Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration;

    move-result-object p0

    .line 79
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object p1

    new-instance v0, Lcom/applovin/mediation/unity/MaxUnityPlugin$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/applovin/mediation/unity/MaxUnityPlugin$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p1, p0, v0}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->initializeSdkWithCompletionHandler(Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration;Lcom/applovin/mediation/unity/MaxUnityAdManager$Listener;)V

    const/4 p0, 0x1

    .line 83
    sput-boolean p0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    return-void
.end method

.method public static isAppOpenAdReady(Ljava/lang/String;)Z
    .locals 1

    .line 686
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 688
    const-string p0, "IsAppOpenAdReady"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 692
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->isAppOpenAdReady(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isDisableAllLogs()Z
    .locals 1

    .line 46
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->disableAllLogs:Z

    return v0
.end method

.method public static isDoNotSell()Z
    .locals 1

    .line 219
    invoke-static {}, Lcom/applovin/sdk/AppLovinPrivacySettings;->isDoNotSell()Z

    move-result v0

    return v0
.end method

.method public static isDoNotSellSet()Z
    .locals 1

    .line 224
    invoke-static {}, Lcom/applovin/sdk/AppLovinPrivacySettings;->isDoNotSellSet()Z

    move-result v0

    return v0
.end method

.method public static isInitialized()Z
    .locals 1

    .line 88
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->isSdkInitialized:Z

    return v0
.end method

.method public static isInterstitialReady(Ljava/lang/String;)Z
    .locals 1

    .line 618
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 620
    const-string p0, "IsInterstitialReady"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 624
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->isInterstitialReady(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isMuted()Z
    .locals 1

    .line 856
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getSdk()Lcom/applovin/sdk/AppLovinSdk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/sdk/AppLovinSdk;->getSettings()Lcom/applovin/sdk/AppLovinSdkSettings;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/sdk/AppLovinSdkSettings;->isMuted()Z

    move-result v0

    return v0
.end method

.method public static isPhysicalDevice()Z
    .locals 1

    .line 827
    invoke-static {}, Lcom/applovin/sdk/AppLovinSdkUtils;->isEmulator()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public static isRewardedAdReady(Ljava/lang/String;)Z
    .locals 1

    .line 754
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 756
    const-string p0, "IsRewardedAdReady"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 760
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->isRewardedAdReady(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isTablet()Z
    .locals 1

    .line 822
    invoke-static {}, Lcom/applovin/mediation/unity/Utils;->getCurrentActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/applovin/sdk/AppLovinSdkUtils;->isTablet(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public static isUserConsentSet()Z
    .locals 1

    .line 209
    invoke-static {}, Lcom/applovin/sdk/AppLovinPrivacySettings;->isUserConsentSet()Z

    move-result v0

    return v0
.end method

.method public static isVerboseLoggingEnabled()Z
    .locals 1

    .line 881
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getSdk()Lcom/applovin/sdk/AppLovinSdk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/sdk/AppLovinSdk;->getSettings()Lcom/applovin/sdk/AppLovinSdkSettings;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/sdk/AppLovinSdkSettings;->isVerboseLoggingEnabled()Z

    move-result v0

    return v0
.end method

.method static synthetic lambda$initializeSdk$0(Lcom/applovin/sdk/AppLovinSdkConfiguration;)V
    .locals 0

    const/4 p0, 0x1

    .line 80
    sput-boolean p0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->isSdkInitialized:Z

    return-void
.end method

.method public static loadAppOpenAd(Ljava/lang/String;)V
    .locals 1

    .line 675
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 677
    const-string p0, "LoadAppOpenAd"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 681
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->loadAppOpenAd(Ljava/lang/String;)V

    return-void
.end method

.method public static loadBanner(Ljava/lang/String;)V
    .locals 1

    .line 251
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 253
    const-string p0, "LoadBanner"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 257
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->loadBanner(Ljava/lang/String;)V

    return-void
.end method

.method public static loadInterstitial(Ljava/lang/String;)V
    .locals 1

    .line 607
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 609
    const-string p0, "LoadInterstitial"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 613
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->loadInterstitial(Ljava/lang/String;)V

    return-void
.end method

.method public static loadMRec(Ljava/lang/String;)V
    .locals 1

    .line 451
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 453
    const-string p0, "LoadMRec"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 457
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->loadMRec(Ljava/lang/String;)V

    return-void
.end method

.method public static loadRewardedAd(Ljava/lang/String;)V
    .locals 1

    .line 743
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 745
    const-string p0, "LoadRewardedAd"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 749
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->loadRewardedAd(Ljava/lang/String;)V

    return-void
.end method

.method private static logUninitializedAccessError(Ljava/lang/String;)V
    .locals 2

    .line 1023
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[MaxUnityPlugin] ERROR: Failed to execute "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "() - please ensure the AppLovin MAX Unity Plugin has been initialized by calling \'MaxSdk.InitializeSdk();\'!"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->e(Ljava/lang/String;)V

    return-void
.end method

.method public static setAppOpenAdExtraParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 708
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 710
    const-string p0, "SetAppOpenAdExtraParameter"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 714
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->setAppOpenAdExtraParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setAppOpenAdLocalExtraParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 719
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 721
    const-string p0, "SetAppOpenAdLocalExtraParameter"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 725
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->setAppOpenAdLocalExtraParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public static setAppOpenAdLocalExtraParameterJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 730
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 732
    const-string p0, "SetAppOpenAdLocalExtraParameter"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 736
    :cond_0
    invoke-static {p2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->deserialize(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    .line 737
    invoke-static {p2}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getLocalExtraParameterValue(Lorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object p2

    .line 738
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->setAppOpenAdLocalExtraParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public static setBackgroundCallback(Lcom/applovin/mediation/unity/MaxUnityAdManager$BackgroundCallback;)V
    .locals 3

    .line 52
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 53
    const-string v1, "name"

    const-string v2, "OnInitialCallbackEvent"

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->putString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/applovin/mediation/unity/MaxUnityAdManager$BackgroundCallback;->onEvent(Ljava/lang/String;)V

    .line 56
    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->setBackgroundCallback(Lcom/applovin/mediation/unity/MaxUnityAdManager$BackgroundCallback;)V

    return-void
.end method

.method public static setBannerBackgroundColor(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 418
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 420
    const-string p0, "SetBannerBackgroundColor"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 424
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->setBannerBackgroundColor(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setBannerCustomData(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 297
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 299
    const-string p0, "setBannerCustomData"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 303
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->setBannerCustomData(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setBannerExtraParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 262
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 264
    const-string p0, "SetBannerExtraParameter"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 268
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->setBannerExtraParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setBannerLocalExtraParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 273
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 275
    const-string p0, "SetBannerLocalExtraParameter"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 279
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->setBannerLocalExtraParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public static setBannerLocalExtraParameterJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 284
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 286
    const-string p0, "SetBannerLocalExtraParameter"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 290
    :cond_0
    invoke-static {p2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->deserialize(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    .line 291
    invoke-static {p2}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getLocalExtraParameterValue(Lorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object p2

    .line 292
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->setBannerLocalExtraParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public static setBannerPlacement(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 308
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 310
    const-string p0, "SetBannerPlacement"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 314
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->setBannerPlacement(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setBannerWidth(Ljava/lang/String;F)V
    .locals 1

    .line 341
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 343
    const-string p0, "SetBannerWidth"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 347
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    float-to-int p1, p1

    invoke-virtual {v0, p0, p1}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->setBannerWidth(Ljava/lang/String;I)V

    return-void
.end method

.method public static setCreativeDebuggerEnabled(Z)V
    .locals 1

    .line 886
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getSdk()Lcom/applovin/sdk/AppLovinSdk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/sdk/AppLovinSdk;->getSettings()Lcom/applovin/sdk/AppLovinSdkSettings;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/applovin/sdk/AppLovinSdkSettings;->setCreativeDebuggerEnabled(Z)V

    return-void
.end method

.method public static setDoNotSell(Z)V
    .locals 0

    .line 214
    invoke-static {p0}, Lcom/applovin/sdk/AppLovinPrivacySettings;->setDoNotSell(Z)V

    return-void
.end method

.method public static setExceptionHandlerEnabled(Z)V
    .locals 1

    .line 891
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-eqz v0, :cond_0

    .line 893
    const-string p0, "Exception handler must be enabled/disabled before MAX SDK is initialized"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->e(Ljava/lang/String;)V

    return-void

    .line 897
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getInitConfigurationBuilder()Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;->setExceptionHandlerEnabled(Z)Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;

    return-void
.end method

.method public static setExtraParameter(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 902
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 904
    const-string p0, "ERROR: Failed to set extra parameter for null or empty key: \" + key"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->e(Ljava/lang/String;)V

    return-void

    .line 908
    :cond_0
    const-string v0, "disable_all_logs"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 910
    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->disableAllLogs:Z

    .line 912
    :cond_1
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getSdk()Lcom/applovin/sdk/AppLovinSdk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/sdk/AppLovinSdk;->getSettings()Lcom/applovin/sdk/AppLovinSdkSettings;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/applovin/sdk/AppLovinSdkSettings;->setExtraParameter(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setHasUserConsent(Z)V
    .locals 0

    .line 199
    invoke-static {p0}, Lcom/applovin/sdk/AppLovinPrivacySettings;->setHasUserConsent(Z)V

    return-void
.end method

.method public static setInterstitialExtraParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 640
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 642
    const-string p0, "SetInterstitialExtraParameter"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 646
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->setInterstitialExtraParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setInterstitialLocalExtraParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 651
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 653
    const-string p0, "SetInterstitialLocalExtraParameter"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 657
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->setInterstitialLocalExtraParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public static setInterstitialLocalExtraParameterJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 662
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 664
    const-string p0, "SetInterstitialLocalExtraParameter"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 668
    :cond_0
    invoke-static {p2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->deserialize(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    .line 669
    invoke-static {p2}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getLocalExtraParameterValue(Lorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object p2

    .line 670
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->setInterstitialLocalExtraParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public static setMRecCustomData(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 585
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 587
    const-string p0, "setMRecCustomData"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 591
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->setMRecCustomData(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setMRecExtraParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 550
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 552
    const-string p0, "SetMRecExtraParameter"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 556
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->setMRecExtraParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setMRecLocalExtraParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 561
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 563
    const-string p0, "SetMRecLocalExtraParameter"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 567
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->setMRecLocalExtraParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public static setMRecLocalExtraParameterJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 572
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 574
    const-string p0, "SetMRecLocalExtraParameter"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 578
    :cond_0
    invoke-static {p2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->deserialize(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    .line 579
    invoke-static {p2}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getLocalExtraParameterValue(Lorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object p2

    .line 580
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->setMRecLocalExtraParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public static setMRecPlacement(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 462
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 464
    const-string p0, "SetMRecPlacement"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 468
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->setMRecPlacement(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setMuted(Z)V
    .locals 1

    .line 861
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getSdk()Lcom/applovin/sdk/AppLovinSdk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/sdk/AppLovinSdk;->getSettings()Lcom/applovin/sdk/AppLovinSdkSettings;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/applovin/sdk/AppLovinSdkSettings;->setMuted(Z)V

    return-void
.end method

.method public static setRewardedAdExtraParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 776
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 778
    const-string p0, "SetRewardedAdExtraParameter"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 782
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->setRewardedAdExtraParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setRewardedAdLocalExtraParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 787
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 789
    const-string p0, "SetRewardedAdLocalExtraParameter"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 793
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->setRewardedAdLocalExtraParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public static setRewardedAdLocalExtraParameterJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 798
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 800
    const-string p0, "SetRewardedAdLocalExtraParameter"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 804
    :cond_0
    invoke-static {p2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->deserialize(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    .line 805
    invoke-static {p2}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getLocalExtraParameterValue(Lorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object p2

    .line 806
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->setRewardedAdLocalExtraParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public static setSdkKey(Ljava/lang/String;)V
    .locals 1

    .line 61
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 63
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getInitConfigurationBuilder()Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;

    move-result-object v0

    check-cast v0, Lcom/applovin/impl/sdk/AppLovinSdkInitializationConfigurationImpl$BuilderImpl;

    invoke-virtual {v0, p0}, Lcom/applovin/impl/sdk/AppLovinSdkInitializationConfigurationImpl$BuilderImpl;->setSdkKey(Ljava/lang/String;)Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;

    return-void
.end method

.method public static setSegmentCollection(Ljava/lang/String;)V
    .locals 1

    .line 126
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-eqz v0, :cond_0

    .line 128
    const-string p0, "Segment collection must be set before MAX SDK is initialized"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->e(Ljava/lang/String;)V

    return-void

    .line 132
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getInitConfigurationBuilder()Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;

    move-result-object v0

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getMaxSegmentCollection(Ljava/lang/String;)Lcom/applovin/mediation/MaxSegmentCollection;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;->setSegmentCollection(Lcom/applovin/mediation/MaxSegmentCollection;)Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;

    return-void
.end method

.method public static setTestDeviceAdvertisingIds([Ljava/lang/String;)V
    .locals 1

    .line 945
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-eqz v0, :cond_0

    .line 947
    const-string p0, "Test device advertising IDs must be set before MAX SDK is initialized"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->e(Ljava/lang/String;)V

    return-void

    .line 951
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getInitConfigurationBuilder()Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;

    move-result-object v0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;->setTestDeviceAdvertisingIds(Ljava/util/List;)Lcom/applovin/sdk/AppLovinSdkInitializationConfiguration$Builder;

    return-void
.end method

.method public static setUserData(Ljava/lang/String;)V
    .locals 3

    if-nez p0, :cond_0

    .line 100
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->clearUserData()V

    return-void

    .line 106
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 107
    new-instance p0, Lcom/applovin/sdk/AppLovinUserData;

    invoke-direct {p0}, Lcom/applovin/sdk/AppLovinUserData;-><init>()V

    .line 108
    const-string v1, "email"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/applovin/sdk/AppLovinUserData;->setEmail(Ljava/lang/String;)V

    .line 109
    const-string v1, "phone"

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/applovin/sdk/AppLovinUserData;->setPhone(Ljava/lang/String;)V

    .line 110
    const-string v1, "userId"

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/sdk/utils/JsonUtils;->getString(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/applovin/sdk/AppLovinUserData;->setUserId(Ljava/lang/String;)V

    .line 111
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getSdk()Lcom/applovin/sdk/AppLovinSdk;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/applovin/sdk/AppLovinSdk;->setUserData(Lcom/applovin/sdk/AppLovinUserData;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to set user data due to invalid JSON: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->e(Ljava/lang/String;)V

    return-void
.end method

.method public static setUserId(Ljava/lang/String;)V
    .locals 1

    .line 93
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getSdk()Lcom/applovin/sdk/AppLovinSdk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/sdk/AppLovinSdk;->getSettings()Lcom/applovin/sdk/AppLovinSdkSettings;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/applovin/sdk/AppLovinSdkSettings;->setUserIdentifier(Ljava/lang/String;)V

    return-void
.end method

.method public static setVerboseLogging(Z)V
    .locals 1

    .line 876
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getSdk()Lcom/applovin/sdk/AppLovinSdk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/sdk/AppLovinSdk;->getSettings()Lcom/applovin/sdk/AppLovinSdkSettings;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/applovin/sdk/AppLovinSdkSettings;->setVerboseLogging(Z)V

    return-void
.end method

.method public static showAppOpenAd(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 697
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 699
    const-string p0, "ShowAppOpenAd"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 703
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->showAppOpenAd(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static showBanner(Ljava/lang/String;)V
    .locals 1

    .line 374
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 376
    const-string p0, "ShowBanner"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 380
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->showBanner(Ljava/lang/String;)V

    return-void
.end method

.method public static showCmpForExistingUser()V
    .locals 1

    .line 923
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 925
    const-string v0, "showCmpForExistingUser"

    invoke-static {v0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 929
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->showCmpForExistingUser()V

    return-void
.end method

.method public static showCreativeDebugger()V
    .locals 1

    .line 169
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 171
    const-string v0, "Failed to show creative debugger - please ensure the AppLovin MAX Unity Plugin has been initialized by calling \'MaxSdk.InitializeSdk();\'!"

    invoke-static {v0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->d(Ljava/lang/String;)V

    return-void

    .line 175
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getSdk()Lcom/applovin/sdk/AppLovinSdk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/sdk/AppLovinSdk;->showCreativeDebugger()V

    return-void
.end method

.method public static showInterstitial(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 629
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 631
    const-string p0, "ShowInterstitial"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 635
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->showInterstitial(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static showMRec(Ljava/lang/String;)V
    .locals 1

    .line 517
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 519
    const-string p0, "ShowMRec"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 523
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->showMRec(Ljava/lang/String;)V

    return-void
.end method

.method public static showMediationDebugger()V
    .locals 1

    .line 158
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 160
    const-string v0, "Failed to show mediation debugger - please ensure the AppLovin MAX Unity Plugin has been initialized by calling \'MaxSdk.InitializeSdk();\'!"

    invoke-static {v0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->d(Ljava/lang/String;)V

    return-void

    .line 164
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getSdk()Lcom/applovin/sdk/AppLovinSdk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/sdk/AppLovinSdk;->showMediationDebugger()V

    return-void
.end method

.method public static showRewardedAd(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 765
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 767
    const-string p0, "ShowRewardedAd"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 771
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->showRewardedAd(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static startBannerAutoRefresh(Ljava/lang/String;)V
    .locals 1

    .line 319
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 321
    const-string p0, "StartBannerAutoRefresh"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 325
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->startBannerAutoRefresh(Ljava/lang/String;)V

    return-void
.end method

.method public static startMRecAutoRefresh(Ljava/lang/String;)V
    .locals 1

    .line 473
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 475
    const-string p0, "StartMRecAutoRefresh"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 479
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->startMRecAutoRefresh(Ljava/lang/String;)V

    return-void
.end method

.method public static stopBannerAutoRefresh(Ljava/lang/String;)V
    .locals 1

    .line 330
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 332
    const-string p0, "StopBannerAutoRefresh"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 336
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->stopBannerAutoRefresh(Ljava/lang/String;)V

    return-void
.end method

.method public static stopMRecAutoRefresh(Ljava/lang/String;)V
    .locals 1

    .line 484
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 486
    const-string p0, "StopMRecAutoRefresh"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 490
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->stopMRecAutoRefresh(Ljava/lang/String;)V

    return-void
.end method

.method public static trackEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 811
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 813
    const-string p0, "TrackEvent"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 817
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->trackEvent(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static updateBannerPosition(Ljava/lang/String;FF)V
    .locals 1

    .line 363
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 365
    const-string p0, "UpdateBannerPositionXY"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 369
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->updateBannerPosition(Ljava/lang/String;FF)V

    return-void
.end method

.method public static updateBannerPosition(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 352
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 354
    const-string p0, "UpdateBannerPosition"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 358
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->updateBannerPosition(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static updateMRecPosition(Ljava/lang/String;FF)V
    .locals 1

    .line 506
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 508
    const-string p0, "UpdateMRecPositionXY"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 512
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1, p2}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->updateMRecPosition(Ljava/lang/String;FF)V

    return-void
.end method

.method public static updateMRecPosition(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 495
    sget-boolean v0, Lcom/applovin/mediation/unity/MaxUnityPlugin;->initializeSdkCalled:Z

    if-nez v0, :cond_0

    .line 497
    const-string p0, "UpdateMRecPosition"

    invoke-static {p0}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->logUninitializedAccessError(Ljava/lang/String;)V

    return-void

    .line 501
    :cond_0
    invoke-static {}, Lcom/applovin/mediation/unity/MaxUnityPlugin;->getAdManager()Lcom/applovin/mediation/unity/MaxUnityAdManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lcom/applovin/mediation/unity/MaxUnityAdManager;->updateMRecPosition(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
