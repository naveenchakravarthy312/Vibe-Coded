.class public Lcom/safedk/android/analytics/AppLovinBridge;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final A:Ljava/lang/String; = "ad_review_creative_id"

.field private static B:Ljava/lang/String; = null

.field private static C:Ljava/lang/String; = null

.field private static D:Ljava/lang/String; = null

.field private static E:Ljava/lang/String; = null

.field private static F:Ljava/lang/String; = null

.field private static G:Ljava/lang/String; = null

.field private static H:Ljava/lang/String; = null

.field private static I:Ljava/lang/String; = null

.field private static J:Ljava/lang/String; = null

.field private static K:Ljava/lang/String; = null

.field private static final L:[Ljava/lang/String;

.field private static final M:[Ljava/lang/String;

.field private static final N:[Ljava/lang/String;

.field private static final O:[Ljava/lang/String;

.field private static final P:[Ljava/lang/String;

.field private static final Q:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Lcom/safedk/android/analytics/b;",
            ">;>;"
        }
    .end annotation
.end field

.field private static R:Landroid/content/Context; = null

.field private static S:Lcom/applovin/communicator/AppLovinCommunicator; = null

.field public static final a:Ljava/lang/String; = "SafeDK"

.field public static final b:Ljava/lang/String; = "v1/events"

.field public static final c:Ljava/lang/String; = "v1/image_uploaded"

.field public static final d:Ljava/lang/String; = "v1/resolved"

.field public static final e:Ljava/lang/String; = "v1/file_uploaded"

.field public static final f:Ljava/lang/String; = "v1/vf_uploaded"

.field public static final g:Ljava/lang/String; = "platform"

.field public static final h:Ljava/lang/String; = "package"

.field public static final i:Ljava/lang/String; = "android"

.field public static final j:Ljava/lang/String; = "body"

.field static k:Lcom/applovin/communicator/AppLovinCommunicatorSubscriber; = null

.field private static final l:Ljava/lang/String; = "AppLovinBridge"

.field private static final m:Ljava/lang/String; = "max_ad_events"

.field private static final n:Ljava/lang/String; = "safedk_init"

.field private static final o:Ljava/lang/String; = "send_http_request"

.field private static final p:Ljava/lang/String; = "receive_http_response"

.field private static final q:Ljava/lang/String; = "safedk_ad_info"

.field private static final r:Ljava/lang/String; = "max_revenue_events"

.field private static final s:Ljava/lang/String; = "url"

.field private static final t:Ljava/lang/String; = "backup_url"

.field private static final u:Ljava/lang/String; = "post_body"

.field private static final v:Ljava/lang/String; = "report"

.field private static final w:Ljava/lang/String; = "metadata"

.field private static final x:Ljava/lang/String; = "events"

.field private static final y:Ljava/lang/String; = "public"

.field private static final z:Ljava/lang/String; = "private"


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 75
    const-string v0, "https://edge.safedk.com/v1/events"

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->B:Ljava/lang/String;

    .line 76
    const-string v0, "https://edge.safedk.com/v1/events"

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->C:Ljava/lang/String;

    .line 78
    const-string v0, "https://edge.safedk.com/v1/image_uploaded"

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->D:Ljava/lang/String;

    .line 79
    const-string v0, "https://edge.safedk.com/v1/image_uploaded"

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->E:Ljava/lang/String;

    .line 81
    const-string v0, "https://edge.safedk.com/v1/vf_uploaded"

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->F:Ljava/lang/String;

    .line 82
    const-string v0, "https://edge.safedk.com/v1/vf_uploaded"

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->G:Ljava/lang/String;

    .line 84
    const-string v0, "https://edge.safedk.com/v1/resolved"

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->H:Ljava/lang/String;

    .line 85
    const-string v0, "https://edge.safedk.com/v1/resolved"

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->I:Ljava/lang/String;

    .line 87
    const-string v0, "https://edge.safedk.com/v1/file_uploaded"

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->J:Ljava/lang/String;

    .line 88
    const-string v0, "https://edge.safedk.com/v1/file_uploaded"

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->K:Ljava/lang/String;

    .line 93
    const-string v0, "platform"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->L:[Ljava/lang/String;

    .line 94
    const-string v0, "sdk_uuid"

    const-string v1, "impression_id"

    const-string v2, "ad_format_type"

    const-string v3, "timestamp"

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->M:[Ljava/lang/String;

    .line 95
    const-string v0, "fingerprint"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->N:[Ljava/lang/String;

    .line 96
    const-string v0, "file"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->O:[Ljava/lang/String;

    .line 97
    const-string v0, "resolved_url"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->P:[Ljava/lang/String;

    .line 100
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->Q:Ljava/util/HashMap;

    .line 103
    const/4 v0, 0x0

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->S:Lcom/applovin/communicator/AppLovinCommunicator;

    .line 105
    new-instance v0, Lcom/safedk/android/analytics/AppLovinBridge$1;

    invoke-direct {v0}, Lcom/safedk/android/analytics/AppLovinBridge$1;-><init>()V

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->k:Lcom/applovin/communicator/AppLovinCommunicatorSubscriber;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Lcom/applovin/communicator/AppLovinCommunicatorSubscriber;Ljava/lang/String;)V
    .locals 2

    .line 533
    invoke-static {}, Lcom/safedk/android/analytics/AppLovinBridge;->getApplovinCommunicator()Lcom/applovin/communicator/AppLovinCommunicator;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 535
    invoke-static {}, Lcom/safedk/android/analytics/AppLovinBridge;->getApplovinCommunicator()Lcom/applovin/communicator/AppLovinCommunicator;

    move-result-object v0

    .line 536
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 535
    invoke-virtual {v0, p0, p1}, Lcom/applovin/communicator/AppLovinCommunicator;->subscribe(Lcom/applovin/communicator/AppLovinCommunicatorSubscriber;Ljava/util/List;)V

    .line 537
    return-void

    .line 539
    :cond_0
    const-string p0, "AppLovinBridge"

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "could not register - communicator is null"

    aput-object v1, p1, v0

    invoke-static {p0, p1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 540
    return-void
.end method

.method static synthetic a(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 0

    .line 34
    invoke-static {p0, p1}, Lcom/safedk/android/analytics/AppLovinBridge;->b(Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method static a(Ljava/util/ArrayList;Lcom/applovin/communicator/AppLovinCommunicatorPublisher;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/os/Bundle;",
            ">;",
            "Lcom/applovin/communicator/AppLovinCommunicatorPublisher;",
            ")V"
        }
    .end annotation

    .line 224
    const-string v0, "AppLovinBridge"

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "report stats events start "

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, " events. edgeUrl="

    const/4 v5, 0x2

    aput-object v2, v1, v5

    sget-object v2, Lcom/safedk/android/analytics/AppLovinBridge;->B:Ljava/lang/String;

    const/4 v6, 0x3

    aput-object v2, v1, v6

    const-string v2, ", events : "

    const/4 v7, 0x4

    aput-object v2, v1, v7

    const/4 v2, 0x5

    aput-object p0, v1, v2

    invoke-static {v0, v1}, Lcom/safedk/android/utils/Logger;->printFullVerboseLog(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 226
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 227
    const-string v1, "url"

    sget-object v2, Lcom/safedk/android/analytics/AppLovinBridge;->B:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 228
    const-string v1, "backup_url"

    sget-object v2, Lcom/safedk/android/analytics/AppLovinBridge;->C:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 230
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 231
    invoke-static {}, Lcom/safedk/android/SafeDK;->getInstance()Lcom/safedk/android/SafeDK;

    move-result-object v2

    invoke-virtual {v2}, Lcom/safedk/android/SafeDK;->x()Lcom/safedk/android/internal/DeviceData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/safedk/android/internal/DeviceData;->b()Landroid/os/Bundle;

    move-result-object v2

    .line 233
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 234
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/os/Bundle;

    .line 236
    const-string v10, "impression"

    const-string v11, "event_type"

    invoke-virtual {v9, v11}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_0

    sget-object v10, Lcom/safedk/android/analytics/AppLovinBridge;->M:[Ljava/lang/String;

    const-string v11, "stats event"

    .line 237
    invoke-static {v9, v10, v11}, Lcom/safedk/android/analytics/AppLovinBridge;->a(Landroid/os/Bundle;[Ljava/lang/String;Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_1

    :cond_0
    invoke-static {v9}, Lcom/safedk/android/analytics/AppLovinBridge;->a(Landroid/os/Bundle;)Z

    move-result v10

    if-nez v10, :cond_2

    .line 239
    :cond_1
    const-string v9, "AppLovinBridge"

    new-array v10, v4, [Ljava/lang/Object;

    const-string v11, "report stats events, skipping event with missing fields."

    aput-object v11, v10, v3

    invoke-static {v9, v10}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_1

    .line 243
    :cond_2
    new-instance v10, Landroid/os/Bundle;

    invoke-direct {v10, v9}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    .line 244
    const-string v9, "event_id"

    invoke-virtual {v10, v9}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    .line 245
    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 247
    :goto_1
    goto :goto_0

    .line 249
    :cond_3
    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_6

    sget-object v8, Lcom/safedk/android/analytics/AppLovinBridge;->L:[Ljava/lang/String;

    const-string v9, "metadata"

    invoke-static {v2, v8, v9}, Lcom/safedk/android/analytics/AppLovinBridge;->a(Landroid/os/Bundle;[Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    goto :goto_2

    .line 255
    :cond_4
    const-string v8, "metadata"

    invoke-virtual {v1, v8, v2}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 256
    const-string v2, "events"

    invoke-virtual {v1, v2, v7}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 258
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 259
    const-string v7, "report"

    invoke-virtual {v2, v7, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 261
    const-string v1, "post_body"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 263
    new-instance v1, Lcom/applovin/communicator/AppLovinCommunicatorMessage;

    const-string v2, "send_http_request"

    invoke-direct {v1, v0, v2, p1}, Lcom/applovin/communicator/AppLovinCommunicatorMessage;-><init>(Landroid/os/Bundle;Ljava/lang/String;Lcom/applovin/communicator/AppLovinCommunicatorPublisher;)V

    .line 266
    invoke-static {}, Lcom/safedk/android/analytics/AppLovinBridge;->getApplovinCommunicator()Lcom/applovin/communicator/AppLovinCommunicator;

    move-result-object p1

    .line 267
    if-nez p1, :cond_5

    .line 269
    const-string p0, "AppLovinBridge"

    new-array p1, v4, [Ljava/lang/Object;

    const-string v0, "could not get communicator"

    aput-object v0, p1, v3

    invoke-static {p0, p1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 270
    return-void

    .line 273
    :cond_5
    const-string v0, "AppLovinBridge"

    new-array v2, v6, [Ljava/lang/Object;

    const-string v6, "publishing message with "

    aput-object v6, v2, v3

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v2, v4

    const-string p0, " events"

    aput-object p0, v2, v5

    invoke-static {v0, v2}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 275
    invoke-virtual {p1}, Lcom/applovin/communicator/AppLovinCommunicator;->getMessagingService()Lcom/applovin/communicator/AppLovinCommunicatorMessagingService;

    move-result-object p0

    invoke-interface {p0, v1}, Lcom/applovin/communicator/AppLovinCommunicatorMessagingService;->publish(Lcom/applovin/communicator/AppLovinCommunicatorMessage;)V

    .line 276
    return-void

    .line 251
    :cond_6
    :goto_2
    const-string p0, "AppLovinBridge"

    new-array p1, v4, [Ljava/lang/Object;

    const-string v0, "report stats events not completed. there are missing fields."

    aput-object v0, p1, v3

    invoke-static {p0, p1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 252
    return-void
.end method

.method private static a(Landroid/os/Bundle;)Z
    .locals 1

    .line 452
    const-string v0, "sdk_uuid"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 453
    invoke-static {p0}, Lcom/safedk/android/utils/SdksMapping;->getSdkPackageByPackageUUID(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static a(Landroid/os/Bundle;[Ljava/lang/String;Ljava/lang/String;)Z
    .locals 7

    .line 458
    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 460
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 461
    array-length v2, p1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, p1, v3

    .line 463
    invoke-virtual {p0, v4}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 465
    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 469
    :cond_0
    invoke-virtual {p0, v4}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 470
    instance-of v6, v5, Ljava/lang/String;

    if-eqz v6, :cond_1

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 472
    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 461
    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 477
    :cond_2
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_3

    .line 479
    const-string p0, "AppLovinBridge"

    const/4 p1, 0x4

    new-array p1, p1, [Ljava/lang/Object;

    const-string v2, "missing fields in "

    aput-object v2, p1, v0

    const/4 v0, 0x1

    aput-object p2, p1, v0

    const/4 p2, 0x2

    const-string v2, " data: "

    aput-object v2, p1, p2

    const/4 p2, 0x3

    aput-object v1, p1, p2

    invoke-static {p0, p1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 480
    return v0

    .line 483
    :cond_3
    return v0
.end method

.method private static b(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 10

    .line 578
    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_0
    const-string v3, "AppLovinBridge"

    const/4 v4, 0x4

    new-array v5, v4, [Ljava/lang/Object;

    const-string v6, "notify listeners started, request name="

    aput-object v6, v5, v2

    aput-object p0, v5, v1

    const-string v6, ", data="

    aput-object v6, v5, v0

    const/4 v6, 0x3

    aput-object p1, v5, v6

    invoke-static {v3, v5}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 579
    sget-object v3, Lcom/safedk/android/analytics/AppLovinBridge;->Q:Ljava/util/HashMap;

    invoke-virtual {v3, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/ArrayList;

    .line 580
    if-eqz v3, :cond_0

    .line 582
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/safedk/android/analytics/b;

    .line 584
    const-string v7, "AppLovinBridge"

    new-array v8, v4, [Ljava/lang/Object;

    const-string v9, "Invoking handler for request name \'"

    aput-object v9, v8, v2

    aput-object p0, v8, v1

    const-string v9, "\', Bundle : "

    aput-object v9, v8, v0

    aput-object p1, v8, v6

    invoke-static {v7, v8}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 585
    invoke-interface {v5, p0, p1}, Lcom/safedk/android/analytics/b;->a(Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 586
    goto :goto_0

    .line 592
    :cond_0
    goto :goto_1

    .line 589
    :catch_0
    move-exception p0

    .line 591
    const-string p1, "AppLovinBridge"

    new-array v0, v0, [Ljava/lang/Object;

    const-string v3, "Failed to read response"

    aput-object v3, v0, v2

    aput-object p0, v0, v1

    invoke-static {p1, v0}, Lcom/safedk/android/utils/Logger;->e(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 593
    :goto_1
    return-void
.end method

.method public static getApplovinCommunicator()Lcom/applovin/communicator/AppLovinCommunicator;
    .locals 8

    .line 182
    sget-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->S:Lcom/applovin/communicator/AppLovinCommunicator;

    if-eqz v0, :cond_0

    .line 183
    sget-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->S:Lcom/applovin/communicator/AppLovinCommunicator;

    return-object v0

    .line 185
    :cond_0
    nop

    .line 188
    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    :try_start_0
    const-string v4, "AppLovinBridge"

    new-array v5, v0, [Ljava/lang/Object;

    const-string v6, "get communicator: current applovin sdk is: "

    aput-object v6, v5, v3

    sget-object v6, Lcom/applovin/sdk/AppLovinSdk;->VERSION:Ljava/lang/String;

    aput-object v6, v5, v2

    invoke-static {v4, v5}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 189
    const-string v4, "com.applovin.communicator.AppLovinCommunicator"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    .line 195
    :try_start_1
    const-string v5, "getInstance"

    new-array v6, v2, [Ljava/lang/Class;

    const-class v7, Landroid/content/Context;

    aput-object v7, v6, v3

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 196
    new-array v6, v2, [Ljava/lang/Object;

    sget-object v7, Lcom/safedk/android/analytics/AppLovinBridge;->R:Landroid/content/Context;

    aput-object v7, v6, v3

    invoke-virtual {v5, v1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/applovin/communicator/AppLovinCommunicator;

    sput-object v5, Lcom/safedk/android/analytics/AppLovinBridge;->S:Lcom/applovin/communicator/AppLovinCommunicator;

    .line 197
    const-string v5, "Context"
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    .line 205
    nop

    .line 210
    move-object v1, v5

    goto :goto_0

    .line 199
    :catch_0
    move-exception v5

    .line 202
    :try_start_2
    const-string v5, "getInstance"

    new-array v6, v3, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 203
    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v4, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/applovin/communicator/AppLovinCommunicator;

    sput-object v4, Lcom/safedk/android/analytics/AppLovinBridge;->S:Lcom/applovin/communicator/AppLovinCommunicator;

    .line 204
    const-string v4, "empty"
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    .line 210
    move-object v1, v4

    :goto_0
    goto :goto_1

    .line 207
    :catch_1
    move-exception v4

    .line 209
    const-string v5, "AppLovinBridge"

    new-array v6, v0, [Ljava/lang/Object;

    const-string v7, "Failed to initialize AppLovinCommunicator"

    aput-object v7, v6, v3

    aput-object v4, v6, v2

    invoke-static {v5, v6}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 212
    :goto_1
    const-string v4, "AppLovinBridge"

    const/4 v5, 0x4

    new-array v5, v5, [Ljava/lang/Object;

    const-string v6, "get communicator: returned: "

    aput-object v6, v5, v3

    sget-object v3, Lcom/safedk/android/analytics/AppLovinBridge;->S:Lcom/applovin/communicator/AppLovinCommunicator;

    aput-object v3, v5, v2

    const-string v2, " with overload: "

    aput-object v2, v5, v0

    const/4 v0, 0x3

    aput-object v1, v5, v0

    invoke-static {v4, v5}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 213
    sget-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->S:Lcom/applovin/communicator/AppLovinCommunicator;

    return-object v0
.end method

.method public static init(Landroid/content/Context;)V
    .locals 1
    .param p0, "context"    # Landroid/content/Context;

    .line 141
    sput-object p0, Lcom/safedk/android/analytics/AppLovinBridge;->R:Landroid/content/Context;

    .line 142
    sget-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->k:Lcom/applovin/communicator/AppLovinCommunicatorSubscriber;

    invoke-static {v0}, Lcom/safedk/android/analytics/AppLovinBridge;->registerToReceiveResponse(Lcom/applovin/communicator/AppLovinCommunicatorSubscriber;)V

    .line 143
    return-void
.end method

.method public static initHttpRequestBundle(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 2
    .param p0, "httpRequestUrl"    # Ljava/lang/String;
    .param p1, "httpRequestBackupUrl"    # Ljava/lang/String;
    .param p2, "data"    # Landroid/os/Bundle;

    .line 280
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 281
    const-string v1, "url"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 282
    const-string v1, "backup_url"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 283
    const-string v1, "post_body"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 284
    return-object v0
.end method

.method public static receiveEdgeUrls(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p0, "url"    # Ljava/lang/String;
    .param p1, "backupUrl"    # Ljava/lang/String;

    .line 150
    const-string v0, "AppLovinBridge"

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "receive edge urls, url="

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object p0, v1, v2

    const-string v4, ", backupUrl="

    const/4 v5, 0x2

    aput-object v4, v1, v5

    const/4 v4, 0x3

    aput-object p1, v1, v4

    invoke-static {v0, v1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 151
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 153
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "v1/events"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->B:Ljava/lang/String;

    .line 154
    const-string v0, "AppLovinBridge"

    new-array v1, v5, [Ljava/lang/Object;

    const-string v4, "receive edge urls, BrandSafetyReportUrl updated to "

    aput-object v4, v1, v3

    sget-object v4, Lcom/safedk/android/analytics/AppLovinBridge;->B:Ljava/lang/String;

    aput-object v4, v1, v2

    invoke-static {v0, v1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 155
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "v1/image_uploaded"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->D:Ljava/lang/String;

    .line 156
    const-string v0, "AppLovinBridge"

    new-array v1, v5, [Ljava/lang/Object;

    const-string v4, "receive edge urls, ImageUploadedUrl updated to "

    aput-object v4, v1, v3

    sget-object v4, Lcom/safedk/android/analytics/AppLovinBridge;->D:Ljava/lang/String;

    aput-object v4, v1, v2

    invoke-static {v0, v1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 157
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "v1/resolved"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->H:Ljava/lang/String;

    .line 158
    const-string v0, "AppLovinBridge"

    new-array v1, v5, [Ljava/lang/Object;

    const-string v4, "receive edge urls, ResolvedUrl updated to "

    aput-object v4, v1, v3

    sget-object v4, Lcom/safedk/android/analytics/AppLovinBridge;->H:Ljava/lang/String;

    aput-object v4, v1, v2

    invoke-static {v0, v1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 159
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "v1/file_uploaded"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->J:Ljava/lang/String;

    .line 160
    const-string v0, "AppLovinBridge"

    new-array v1, v5, [Ljava/lang/Object;

    const-string v4, "receive edge urls, FileUploadedUrl updated to "

    aput-object v4, v1, v3

    sget-object v4, Lcom/safedk/android/analytics/AppLovinBridge;->J:Ljava/lang/String;

    aput-object v4, v1, v2

    invoke-static {v0, v1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 161
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "v1/vf_uploaded"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->F:Ljava/lang/String;

    .line 162
    const-string v0, "AppLovinBridge"

    new-array v1, v5, [Ljava/lang/Object;

    const-string v4, "receive edge urls, VideoFrameUploadedUrl updated to "

    aput-object v4, v1, v3

    sget-object v4, Lcom/safedk/android/analytics/AppLovinBridge;->F:Ljava/lang/String;

    aput-object v4, v1, v2

    invoke-static {v0, v1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 165
    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 167
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "v1/events"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->C:Ljava/lang/String;

    .line 168
    const-string v0, "AppLovinBridge"

    new-array v1, v5, [Ljava/lang/Object;

    const-string v4, "Backup BrandSafetyReportUrl updated to "

    aput-object v4, v1, v3

    sget-object v4, Lcom/safedk/android/analytics/AppLovinBridge;->C:Ljava/lang/String;

    aput-object v4, v1, v2

    invoke-static {v0, v1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 169
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "v1/image_uploaded"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->E:Ljava/lang/String;

    .line 170
    const-string v0, "AppLovinBridge"

    new-array v1, v5, [Ljava/lang/Object;

    const-string v4, "Backup ImageUploadedUrl updated to "

    aput-object v4, v1, v3

    sget-object v4, Lcom/safedk/android/analytics/AppLovinBridge;->E:Ljava/lang/String;

    aput-object v4, v1, v2

    invoke-static {v0, v1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 171
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "v1/resolved"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->I:Ljava/lang/String;

    .line 172
    const-string v0, "AppLovinBridge"

    new-array v1, v5, [Ljava/lang/Object;

    const-string v4, "Backup ResolvedUrl updated to "

    aput-object v4, v1, v3

    sget-object v4, Lcom/safedk/android/analytics/AppLovinBridge;->I:Ljava/lang/String;

    aput-object v4, v1, v2

    invoke-static {v0, v1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "v1/file_uploaded"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->K:Ljava/lang/String;

    .line 174
    const-string v0, "AppLovinBridge"

    new-array v1, v5, [Ljava/lang/Object;

    const-string v4, "Backup FileUploadUrl updated to "

    aput-object v4, v1, v3

    sget-object v4, Lcom/safedk/android/analytics/AppLovinBridge;->K:Ljava/lang/String;

    aput-object v4, v1, v2

    invoke-static {v0, v1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 175
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "v1/vf_uploaded"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->G:Ljava/lang/String;

    .line 176
    const-string v0, "AppLovinBridge"

    new-array v1, v5, [Ljava/lang/Object;

    const-string v4, "Backup VideoFrameUploadedUrl updated to "

    aput-object v4, v1, v3

    sget-object v3, Lcom/safedk/android/analytics/AppLovinBridge;->G:Ljava/lang/String;

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 178
    :cond_1
    return-void
.end method

.method public static registerListener(Ljava/lang/String;Lcom/safedk/android/analytics/b;)V
    .locals 9
    .param p0, "requestName"    # Ljava/lang/String;
    .param p1, "listener"    # Lcom/safedk/android/analytics/b;

    .line 551
    const/4 v0, 0x3

    const/4 v1, 0x4

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    :try_start_0
    const-string v5, "AppLovinBridge"

    new-array v6, v4, [Ljava/lang/Object;

    const-string v7, "register listener started, request name="

    aput-object v7, v6, v3

    aput-object p0, v6, v2

    invoke-static {v5, v6}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 552
    sget-object v5, Lcom/safedk/android/analytics/AppLovinBridge;->Q:Ljava/util/HashMap;

    invoke-virtual {v5, p0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 554
    const-string v5, "AppLovinBridge"

    new-array v6, v4, [Ljava/lang/Object;

    const-string v7, "register listener, listener list created for request name="

    aput-object v7, v6, v3

    aput-object p0, v6, v2

    invoke-static {v5, v6}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 555
    sget-object v5, Lcom/safedk/android/analytics/AppLovinBridge;->Q:Ljava/util/HashMap;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5, p0, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 557
    :cond_0
    sget-object v5, Lcom/safedk/android/analytics/AppLovinBridge;->Q:Ljava/util/HashMap;

    invoke-virtual {v5, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayList;

    .line 558
    const-string v6, "AppLovinBridge"

    new-array v7, v1, [Ljava/lang/Object;

    const-string v8, "register listener, listener added for request name="

    aput-object v8, v7, v3

    aput-object p0, v7, v2

    const-string v8, ","

    aput-object v8, v7, v4

    aput-object p1, v7, v0

    invoke-static {v6, v7}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 559
    invoke-virtual {v5, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 565
    goto :goto_0

    .line 561
    :catch_0
    move-exception v5

    .line 563
    const-string v6, "AppLovinBridge"

    const/4 v7, 0x5

    new-array v7, v7, [Ljava/lang/Object;

    const-string v8, "register listener failed. request name:"

    aput-object v8, v7, v3

    aput-object p0, v7, v2

    const-string v2, ", listener: "

    aput-object v2, v7, v4

    aput-object p1, v7, v0

    aput-object v5, v7, v1

    invoke-static {v6, v7}, Lcom/safedk/android/utils/Logger;->e(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 564
    new-instance v0, Lcom/safedk/android/analytics/reporters/CrashReporter;

    invoke-direct {v0}, Lcom/safedk/android/analytics/reporters/CrashReporter;-><init>()V

    invoke-virtual {v0, v5}, Lcom/safedk/android/analytics/reporters/CrashReporter;->caughtException(Ljava/lang/Throwable;)V

    .line 566
    :goto_0
    return-void
.end method

.method public static registerToReceiveMaxEvents(Lcom/applovin/communicator/AppLovinCommunicatorSubscriber;)V
    .locals 1
    .param p0, "subscriber"    # Lcom/applovin/communicator/AppLovinCommunicatorSubscriber;

    .line 494
    const-string v0, "max_ad_events"

    invoke-static {p0, v0}, Lcom/safedk/android/analytics/AppLovinBridge;->a(Lcom/applovin/communicator/AppLovinCommunicatorSubscriber;Ljava/lang/String;)V

    .line 495
    return-void
.end method

.method public static registerToReceiveMaxRevenueEvents(Lcom/applovin/communicator/AppLovinCommunicatorSubscriber;)V
    .locals 1
    .param p0, "subscriber"    # Lcom/applovin/communicator/AppLovinCommunicatorSubscriber;

    .line 521
    const-string v0, "max_revenue_events"

    invoke-static {p0, v0}, Lcom/safedk/android/analytics/AppLovinBridge;->a(Lcom/applovin/communicator/AppLovinCommunicatorSubscriber;Ljava/lang/String;)V

    .line 522
    return-void
.end method

.method public static registerToReceiveResponse(Lcom/applovin/communicator/AppLovinCommunicatorSubscriber;)V
    .locals 1
    .param p0, "subscriber"    # Lcom/applovin/communicator/AppLovinCommunicatorSubscriber;

    .line 505
    const-string v0, "receive_http_response"

    invoke-static {p0, v0}, Lcom/safedk/android/analytics/AppLovinBridge;->a(Lcom/applovin/communicator/AppLovinCommunicatorSubscriber;Ljava/lang/String;)V

    .line 506
    return-void
.end method

.method public static registerToReceiveSafeDKSettings(Lcom/applovin/communicator/AppLovinCommunicatorSubscriber;)V
    .locals 1
    .param p0, "subscriber"    # Lcom/applovin/communicator/AppLovinCommunicatorSubscriber;

    .line 516
    const-string v0, "safedk_init"

    invoke-static {p0, v0}, Lcom/safedk/android/analytics/AppLovinBridge;->a(Lcom/applovin/communicator/AppLovinCommunicatorSubscriber;Ljava/lang/String;)V

    .line 517
    return-void
.end method

.method public static reportClickUrlResolvedEvent(Landroid/os/Bundle;Lcom/applovin/communicator/AppLovinCommunicatorPublisher;)V
    .locals 7
    .param p0, "data"    # Landroid/os/Bundle;
    .param p1, "callback"    # Lcom/applovin/communicator/AppLovinCommunicatorPublisher;

    .line 383
    const-string v0, "AppLovinBridge"

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "report click url resolved event start"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {v0, v2}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 385
    invoke-static {}, Lcom/safedk/android/SafeDK;->getInstance()Lcom/safedk/android/SafeDK;

    move-result-object v0

    invoke-virtual {v0}, Lcom/safedk/android/SafeDK;->x()Lcom/safedk/android/internal/DeviceData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/safedk/android/internal/DeviceData;->b()Landroid/os/Bundle;

    move-result-object v0

    .line 386
    const-string v2, "metadata"

    invoke-virtual {p0, v2, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 388
    sget-object v2, Lcom/safedk/android/analytics/AppLovinBridge;->P:[Ljava/lang/String;

    const-string v3, "resolved"

    invoke-static {p0, v2, v3}, Lcom/safedk/android/analytics/AppLovinBridge;->a(Landroid/os/Bundle;[Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    sget-object v2, Lcom/safedk/android/analytics/AppLovinBridge;->L:[Ljava/lang/String;

    const-string v3, "metadata"

    .line 389
    invoke-static {v0, v2, v3}, Lcom/safedk/android/analytics/AppLovinBridge;->a(Landroid/os/Bundle;[Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 395
    :cond_0
    sget-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->H:Ljava/lang/String;

    sget-object v2, Lcom/safedk/android/analytics/AppLovinBridge;->I:Ljava/lang/String;

    invoke-static {v0, v2, p0}, Lcom/safedk/android/analytics/AppLovinBridge;->initHttpRequestBundle(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    .line 396
    new-instance v2, Lcom/applovin/communicator/AppLovinCommunicatorMessage;

    const-string v3, "send_http_request"

    invoke-direct {v2, v0, v3, p1}, Lcom/applovin/communicator/AppLovinCommunicatorMessage;-><init>(Landroid/os/Bundle;Ljava/lang/String;Lcom/applovin/communicator/AppLovinCommunicatorPublisher;)V

    .line 399
    invoke-static {}, Lcom/safedk/android/analytics/AppLovinBridge;->getApplovinCommunicator()Lcom/applovin/communicator/AppLovinCommunicator;

    move-result-object v0

    .line 400
    if-nez v0, :cond_1

    .line 402
    const-string v0, "AppLovinBridge"

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "could not get communicator"

    aput-object v2, v1, v4

    invoke-static {v0, v1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 403
    return-void

    .line 406
    :cond_1
    const-string v3, "AppLovinBridge"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    const-string v6, "publishing message. body="

    aput-object v6, v5, v4

    aput-object p0, v5, v1

    invoke-static {v3, v5}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 407
    invoke-virtual {v0}, Lcom/applovin/communicator/AppLovinCommunicator;->getMessagingService()Lcom/applovin/communicator/AppLovinCommunicatorMessagingService;

    move-result-object v0

    invoke-interface {v0, v2}, Lcom/applovin/communicator/AppLovinCommunicatorMessagingService;->publish(Lcom/applovin/communicator/AppLovinCommunicatorMessage;)V

    .line 408
    return-void

    .line 391
    :cond_2
    :goto_0
    const-string v0, "AppLovinBridge"

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "report image upload event not completed. there are missing fields."

    aput-object v2, v1, v4

    invoke-static {v0, v1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 392
    return-void
.end method

.method public static reportFileUploadEvent(Landroid/os/Bundle;Lcom/applovin/communicator/AppLovinCommunicatorPublisher;)V
    .locals 7
    .param p0, "data"    # Landroid/os/Bundle;
    .param p1, "callback"    # Lcom/applovin/communicator/AppLovinCommunicatorPublisher;

    .line 348
    const-string v0, "AppLovinBridge"

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "report File upload event start. Data="

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x1

    aput-object p0, v2, v3

    invoke-static {v0, v2}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 350
    const-string v0, "sdk_key"

    invoke-static {}, Lcom/safedk/android/SafeDK;->getInstance()Lcom/safedk/android/SafeDK;

    move-result-object v2

    invoke-virtual {v2}, Lcom/safedk/android/SafeDK;->x()Lcom/safedk/android/internal/DeviceData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/safedk/android/internal/DeviceData;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 351
    invoke-static {}, Lcom/safedk/android/SafeDK;->getInstance()Lcom/safedk/android/SafeDK;

    move-result-object v0

    invoke-virtual {v0}, Lcom/safedk/android/SafeDK;->x()Lcom/safedk/android/internal/DeviceData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/safedk/android/internal/DeviceData;->b()Landroid/os/Bundle;

    move-result-object v0

    .line 352
    const-string v2, "metadata"

    invoke-virtual {p0, v2, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 354
    sget-object v2, Lcom/safedk/android/analytics/AppLovinBridge;->O:[Ljava/lang/String;

    const-string v5, "file uploaded"

    invoke-static {p0, v2, v5}, Lcom/safedk/android/analytics/AppLovinBridge;->a(Landroid/os/Bundle;[Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    sget-object v2, Lcom/safedk/android/analytics/AppLovinBridge;->L:[Ljava/lang/String;

    const-string v5, "metadata"

    .line 355
    invoke-static {v0, v2, v5}, Lcom/safedk/android/analytics/AppLovinBridge;->a(Landroid/os/Bundle;[Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 361
    :cond_0
    sget-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->J:Ljava/lang/String;

    sget-object v2, Lcom/safedk/android/analytics/AppLovinBridge;->K:Ljava/lang/String;

    invoke-static {v0, v2, p0}, Lcom/safedk/android/analytics/AppLovinBridge;->initHttpRequestBundle(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    .line 362
    new-instance v2, Lcom/applovin/communicator/AppLovinCommunicatorMessage;

    const-string v5, "send_http_request"

    invoke-direct {v2, v0, v5, p1}, Lcom/applovin/communicator/AppLovinCommunicatorMessage;-><init>(Landroid/os/Bundle;Ljava/lang/String;Lcom/applovin/communicator/AppLovinCommunicatorPublisher;)V

    .line 365
    invoke-static {}, Lcom/safedk/android/analytics/AppLovinBridge;->getApplovinCommunicator()Lcom/applovin/communicator/AppLovinCommunicator;

    move-result-object v0

    .line 366
    if-nez v0, :cond_1

    .line 368
    const-string v0, "AppLovinBridge"

    new-array v1, v3, [Ljava/lang/Object;

    const-string v2, "could not get communicator"

    aput-object v2, v1, v4

    invoke-static {v0, v1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 369
    return-void

    .line 372
    :cond_1
    const-string v5, "AppLovinBridge"

    new-array v1, v1, [Ljava/lang/Object;

    const-string v6, "publishing message. body="

    aput-object v6, v1, v4

    aput-object p0, v1, v3

    invoke-static {v5, v1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 373
    invoke-virtual {v0}, Lcom/applovin/communicator/AppLovinCommunicator;->getMessagingService()Lcom/applovin/communicator/AppLovinCommunicatorMessagingService;

    move-result-object v0

    invoke-interface {v0, v2}, Lcom/applovin/communicator/AppLovinCommunicatorMessagingService;->publish(Lcom/applovin/communicator/AppLovinCommunicatorMessage;)V

    .line 374
    return-void

    .line 357
    :cond_2
    :goto_0
    const-string v0, "AppLovinBridge"

    new-array v1, v3, [Ljava/lang/Object;

    const-string v2, "report File upload event not completed. there are missing fields."

    aput-object v2, v1, v4

    invoke-static {v0, v1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 358
    return-void
.end method

.method public static reportImageUploadEvent(Landroid/os/Bundle;Lcom/applovin/communicator/AppLovinCommunicatorPublisher;)V
    .locals 7
    .param p0, "data"    # Landroid/os/Bundle;
    .param p1, "callback"    # Lcom/applovin/communicator/AppLovinCommunicatorPublisher;

    .line 294
    const-string v0, "AppLovinBridge"

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "report image upload event start. Data="

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x1

    aput-object p0, v2, v3

    invoke-static {v0, v2}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 295
    invoke-static {}, Lcom/safedk/android/SafeDK;->getInstance()Lcom/safedk/android/SafeDK;

    move-result-object v0

    invoke-virtual {v0}, Lcom/safedk/android/SafeDK;->x()Lcom/safedk/android/internal/DeviceData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/safedk/android/internal/DeviceData;->b()Landroid/os/Bundle;

    move-result-object v0

    .line 296
    const-string v2, "metadata"

    invoke-virtual {p0, v2, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 298
    sget-object v2, Lcom/safedk/android/analytics/AppLovinBridge;->N:[Ljava/lang/String;

    const-string v5, "image uploaded"

    invoke-static {p0, v2, v5}, Lcom/safedk/android/analytics/AppLovinBridge;->a(Landroid/os/Bundle;[Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    sget-object v2, Lcom/safedk/android/analytics/AppLovinBridge;->L:[Ljava/lang/String;

    const-string v5, "metadata"

    .line 299
    invoke-static {v0, v2, v5}, Lcom/safedk/android/analytics/AppLovinBridge;->a(Landroid/os/Bundle;[Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 305
    :cond_0
    sget-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->D:Ljava/lang/String;

    sget-object v2, Lcom/safedk/android/analytics/AppLovinBridge;->E:Ljava/lang/String;

    invoke-static {v0, v2, p0}, Lcom/safedk/android/analytics/AppLovinBridge;->initHttpRequestBundle(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    .line 306
    new-instance v2, Lcom/applovin/communicator/AppLovinCommunicatorMessage;

    const-string v5, "send_http_request"

    invoke-direct {v2, v0, v5, p1}, Lcom/applovin/communicator/AppLovinCommunicatorMessage;-><init>(Landroid/os/Bundle;Ljava/lang/String;Lcom/applovin/communicator/AppLovinCommunicatorPublisher;)V

    .line 309
    invoke-static {}, Lcom/safedk/android/analytics/AppLovinBridge;->getApplovinCommunicator()Lcom/applovin/communicator/AppLovinCommunicator;

    move-result-object v0

    .line 310
    if-nez v0, :cond_1

    .line 312
    const-string v0, "AppLovinBridge"

    new-array v1, v3, [Ljava/lang/Object;

    const-string v2, "could not get communicator"

    aput-object v2, v1, v4

    invoke-static {v0, v1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 313
    return-void

    .line 316
    :cond_1
    const-string v5, "AppLovinBridge"

    new-array v1, v1, [Ljava/lang/Object;

    const-string v6, "publishing message. body="

    aput-object v6, v1, v4

    aput-object p0, v1, v3

    invoke-static {v5, v1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 317
    invoke-virtual {v0}, Lcom/applovin/communicator/AppLovinCommunicator;->getMessagingService()Lcom/applovin/communicator/AppLovinCommunicatorMessagingService;

    move-result-object v0

    invoke-interface {v0, v2}, Lcom/applovin/communicator/AppLovinCommunicatorMessagingService;->publish(Lcom/applovin/communicator/AppLovinCommunicatorMessage;)V

    .line 318
    return-void

    .line 301
    :cond_2
    :goto_0
    const-string v0, "AppLovinBridge"

    new-array v1, v3, [Ljava/lang/Object;

    const-string v2, "report image upload event not completed. there are missing fields."

    aput-object v2, v1, v4

    invoke-static {v0, v1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 302
    return-void
.end method

.method public static reportMaxCreativeId(Landroid/os/Bundle;Ljava/lang/String;Lcom/applovin/communicator/AppLovinCommunicatorPublisher;)V
    .locals 8
    .param p0, "appLovinMaxBundle"    # Landroid/os/Bundle;
    .param p1, "creativeId"    # Ljava/lang/String;
    .param p2, "callback"    # Lcom/applovin/communicator/AppLovinCommunicatorPublisher;

    .line 427
    const-string v0, "AppLovinBridge"

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "report max creative ID start, creative ID="

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object p1, v1, v2

    const-string v4, ", appLovin max bundle="

    const/4 v5, 0x2

    aput-object v4, v1, v5

    invoke-virtual {p0}, Landroid/os/Bundle;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x3

    aput-object v4, v1, v6

    invoke-static {v0, v1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 429
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 430
    const-string v1, "ad_review_creative_id"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 432
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 433
    const-string v4, "public"

    invoke-virtual {v1, v4, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 434
    const-string v0, "private"

    invoke-virtual {v1, v0, p0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 436
    new-instance v0, Lcom/applovin/communicator/AppLovinCommunicatorMessage;

    const-string v4, "safedk_ad_info"

    invoke-direct {v0, v1, v4, p2}, Lcom/applovin/communicator/AppLovinCommunicatorMessage;-><init>(Landroid/os/Bundle;Ljava/lang/String;Lcom/applovin/communicator/AppLovinCommunicatorPublisher;)V

    .line 439
    invoke-static {}, Lcom/safedk/android/analytics/AppLovinBridge;->getApplovinCommunicator()Lcom/applovin/communicator/AppLovinCommunicator;

    move-result-object v4

    .line 440
    if-nez v4, :cond_0

    .line 442
    const-string v0, "AppLovinBridge"

    new-array v1, v2, [Ljava/lang/Object;

    const-string v2, "could not get communicator"

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 443
    return-void

    .line 446
    :cond_0
    const-string v6, "AppLovinBridge"

    new-array v5, v5, [Ljava/lang/Object;

    const-string v7, "report max creative ID, publishing message. body="

    aput-object v7, v5, v3

    aput-object v1, v5, v2

    invoke-static {v6, v5}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 447
    invoke-virtual {v4}, Lcom/applovin/communicator/AppLovinCommunicator;->getMessagingService()Lcom/applovin/communicator/AppLovinCommunicatorMessagingService;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/applovin/communicator/AppLovinCommunicatorMessagingService;->publish(Lcom/applovin/communicator/AppLovinCommunicatorMessage;)V

    .line 448
    return-void
.end method

.method public static reportVideoFrameUploadEvent(Landroid/os/Bundle;Lcom/applovin/communicator/AppLovinCommunicatorPublisher;)V
    .locals 7
    .param p0, "data"    # Landroid/os/Bundle;
    .param p1, "callback"    # Lcom/applovin/communicator/AppLovinCommunicatorPublisher;

    .line 322
    const-string v0, "AppLovinBridge"

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "report video frame upload event - start. Data="

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x1

    aput-object p0, v2, v3

    invoke-static {v0, v2}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 323
    invoke-static {}, Lcom/safedk/android/SafeDK;->getInstance()Lcom/safedk/android/SafeDK;

    move-result-object v0

    invoke-virtual {v0}, Lcom/safedk/android/SafeDK;->x()Lcom/safedk/android/internal/DeviceData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/safedk/android/internal/DeviceData;->b()Landroid/os/Bundle;

    move-result-object v0

    .line 324
    const-string v2, "metadata"

    invoke-virtual {p0, v2, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 326
    sget-object v0, Lcom/safedk/android/analytics/AppLovinBridge;->F:Ljava/lang/String;

    sget-object v2, Lcom/safedk/android/analytics/AppLovinBridge;->G:Ljava/lang/String;

    invoke-static {v0, v2, p0}, Lcom/safedk/android/analytics/AppLovinBridge;->initHttpRequestBundle(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    .line 327
    new-instance v2, Lcom/applovin/communicator/AppLovinCommunicatorMessage;

    const-string v5, "send_http_request"

    invoke-direct {v2, v0, v5, p1}, Lcom/applovin/communicator/AppLovinCommunicatorMessage;-><init>(Landroid/os/Bundle;Ljava/lang/String;Lcom/applovin/communicator/AppLovinCommunicatorPublisher;)V

    .line 330
    invoke-static {}, Lcom/safedk/android/analytics/AppLovinBridge;->getApplovinCommunicator()Lcom/applovin/communicator/AppLovinCommunicator;

    move-result-object v0

    .line 331
    if-nez v0, :cond_0

    .line 333
    const-string v0, "AppLovinBridge"

    new-array v1, v3, [Ljava/lang/Object;

    const-string v2, "report video frame upload event - could not get communicator"

    aput-object v2, v1, v4

    invoke-static {v0, v1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 334
    return-void

    .line 337
    :cond_0
    const-string v5, "AppLovinBridge"

    new-array v1, v1, [Ljava/lang/Object;

    const-string v6, "report video frame upload event - publishing message. body="

    aput-object v6, v1, v4

    aput-object p0, v1, v3

    invoke-static {v5, v1}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 338
    invoke-virtual {v0}, Lcom/applovin/communicator/AppLovinCommunicator;->getMessagingService()Lcom/applovin/communicator/AppLovinCommunicatorMessagingService;

    move-result-object v0

    invoke-interface {v0, v2}, Lcom/applovin/communicator/AppLovinCommunicatorMessagingService;->publish(Lcom/applovin/communicator/AppLovinCommunicatorMessage;)V

    .line 339
    return-void
.end method
