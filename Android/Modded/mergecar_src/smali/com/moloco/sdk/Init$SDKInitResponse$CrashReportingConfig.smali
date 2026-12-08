.class public final Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "Init.java"

# interfaces
.implements Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfigOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moloco/sdk/Init$SDKInitResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CrashReportingConfig"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite<",
        "Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;",
        "Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;",
        ">;",
        "Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfigOrBuilder;"
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

.field public static final ENABLED_FIELD_NUMBER:I = 0x1

.field public static final INIT_SCAN_DELIVERY_DISABLED_FIELD_NUMBER:I = 0x4

.field public static final MAX_ANRS_PER_SCAN_FIELD_NUMBER:I = 0x8

.field public static final MAX_CAUSE_DEPTH_FIELD_NUMBER:I = 0xb

.field public static final MAX_DELIVERY_ATTEMPTS_FIELD_NUMBER:I = 0x6

.field public static final MAX_FRAMES_PER_STACK_FIELD_NUMBER:I = 0xa

.field public static final MAX_STORED_REPORTS_FIELD_NUMBER:I = 0x5

.field public static final MAX_THREADS_PER_ANR_FIELD_NUMBER:I = 0x9

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/Parser<",
            "Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;",
            ">;"
        }
    .end annotation
.end field

.field public static final REPORT_TTL_DAYS_FIELD_NUMBER:I = 0x7

.field public static final URL_FIELD_NUMBER:I = 0x2

.field public static final WM_DELIVERY_DISABLED_FIELD_NUMBER:I = 0x3


# instance fields
.field private bitField0_:I

.field private enabled_:Z

.field private initScanDeliveryDisabled_:Z

.field private maxAnrsPerScan_:I

.field private maxCauseDepth_:I

.field private maxDeliveryAttempts_:I

.field private maxFramesPerStack_:I

.field private maxStoredReports_:I

.field private maxThreadsPerAnr_:I

.field private reportTtlDays_:I

.field private url_:Ljava/lang/String;

.field private wmDeliveryDisabled_:Z


# direct methods
.method static bridge synthetic -$$Nest$mclearEnabled(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)V
    .locals 0

    invoke-direct {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->clearEnabled()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearInitScanDeliveryDisabled(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)V
    .locals 0

    invoke-direct {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->clearInitScanDeliveryDisabled()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearMaxAnrsPerScan(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)V
    .locals 0

    invoke-direct {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->clearMaxAnrsPerScan()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearMaxCauseDepth(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)V
    .locals 0

    invoke-direct {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->clearMaxCauseDepth()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearMaxDeliveryAttempts(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)V
    .locals 0

    invoke-direct {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->clearMaxDeliveryAttempts()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearMaxFramesPerStack(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)V
    .locals 0

    invoke-direct {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->clearMaxFramesPerStack()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearMaxStoredReports(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)V
    .locals 0

    invoke-direct {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->clearMaxStoredReports()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearMaxThreadsPerAnr(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)V
    .locals 0

    invoke-direct {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->clearMaxThreadsPerAnr()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearReportTtlDays(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)V
    .locals 0

    invoke-direct {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->clearReportTtlDays()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearUrl(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)V
    .locals 0

    invoke-direct {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->clearUrl()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearWmDeliveryDisabled(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)V
    .locals 0

    invoke-direct {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->clearWmDeliveryDisabled()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetEnabled(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->setEnabled(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetInitScanDeliveryDisabled(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->setInitScanDeliveryDisabled(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetMaxAnrsPerScan(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->setMaxAnrsPerScan(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetMaxCauseDepth(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->setMaxCauseDepth(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetMaxDeliveryAttempts(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->setMaxDeliveryAttempts(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetMaxFramesPerStack(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->setMaxFramesPerStack(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetMaxStoredReports(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->setMaxStoredReports(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetMaxThreadsPerAnr(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->setMaxThreadsPerAnr(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetReportTtlDays(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->setReportTtlDays(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetUrl(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->setUrl(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetUrlBytes(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;Lcom/google/protobuf/ByteString;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->setUrlBytes(Lcom/google/protobuf/ByteString;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetWmDeliveryDisabled(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->setWmDeliveryDisabled(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;
    .locals 1

    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 6756
    new-instance v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-direct {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;-><init>()V

    .line 6759
    sput-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    .line 6760
    const-class v1, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 5493
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 5494
    const-string v0, ""

    iput-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->url_:Ljava/lang/String;

    return-void
.end method

.method private clearEnabled()V
    .locals 1

    const/4 v0, 0x0

    .line 5532
    iput-boolean v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->enabled_:Z

    return-void
.end method

.method private clearInitScanDeliveryDisabled()V
    .locals 1

    const/4 v0, 0x0

    .line 5675
    iput-boolean v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->initScanDeliveryDisabled_:Z

    return-void
.end method

.method private clearMaxAnrsPerScan()V
    .locals 1

    .line 5878
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    and-int/lit8 v0, v0, -0x9

    iput v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    const/4 v0, 0x0

    .line 5879
    iput v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->maxAnrsPerScan_:I

    return-void
.end method

.method private clearMaxCauseDepth()V
    .locals 1

    .line 6028
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    and-int/lit8 v0, v0, -0x41

    iput v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    const/4 v0, 0x0

    .line 6029
    iput v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->maxCauseDepth_:I

    return-void
.end method

.method private clearMaxDeliveryAttempts()V
    .locals 1

    .line 5778
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    and-int/lit8 v0, v0, -0x3

    iput v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    const/4 v0, 0x0

    .line 5779
    iput v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->maxDeliveryAttempts_:I

    return-void
.end method

.method private clearMaxFramesPerStack()V
    .locals 1

    .line 5978
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    and-int/lit8 v0, v0, -0x21

    iput v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    const/4 v0, 0x0

    .line 5979
    iput v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->maxFramesPerStack_:I

    return-void
.end method

.method private clearMaxStoredReports()V
    .locals 1

    .line 5728
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    and-int/lit8 v0, v0, -0x2

    iput v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    const/4 v0, 0x0

    .line 5729
    iput v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->maxStoredReports_:I

    return-void
.end method

.method private clearMaxThreadsPerAnr()V
    .locals 1

    .line 5928
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    and-int/lit8 v0, v0, -0x11

    iput v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    const/4 v0, 0x0

    .line 5929
    iput v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->maxThreadsPerAnr_:I

    return-void
.end method

.method private clearReportTtlDays()V
    .locals 1

    .line 5828
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    and-int/lit8 v0, v0, -0x5

    iput v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    const/4 v0, 0x0

    .line 5829
    iput v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->reportTtlDays_:I

    return-void
.end method

.method private clearUrl()V
    .locals 1

    .line 5585
    invoke-static {}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->getDefaultInstance()Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->getUrl()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->url_:Ljava/lang/String;

    return-void
.end method

.method private clearWmDeliveryDisabled()V
    .locals 1

    const/4 v0, 0x0

    .line 5637
    iput-boolean v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->wmDeliveryDisabled_:Z

    return-void
.end method

.method public static getDefaultInstance()Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;
    .locals 1

    .line 6765
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    return-object v0
.end method

.method public static newBuilder()Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    .locals 1

    .line 6107
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->createBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;

    return-object v0
.end method

.method public static newBuilder(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;
    .locals 1

    .line 6110
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-virtual {v0, p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->createBuilder(Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;

    return-object p0
.end method

.method public static parseDelimitedFrom(Ljava/io/InputStream;)Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 6084
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0, p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->parseDelimitedFrom(Lcom/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    return-object p0
.end method

.method public static parseDelimitedFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 6090
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0, p0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->parseDelimitedFrom(Lcom/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/ByteString;)Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 6048
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0, p0}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/ByteString;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 6055
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0, p0, p1}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/CodedInputStream;)Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 6095
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0, p0}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/CodedInputStream;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 6102
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0, p0, p1}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    return-object p0
.end method

.method public static parseFrom(Ljava/io/InputStream;)Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 6072
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0, p0}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    return-object p0
.end method

.method public static parseFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 6079
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0, p0, p1}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    return-object p0
.end method

.method public static parseFrom(Ljava/nio/ByteBuffer;)Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 6035
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0, p0}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;Ljava/nio/ByteBuffer;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    return-object p0
.end method

.method public static parseFrom(Ljava/nio/ByteBuffer;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 6042
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0, p0, p1}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;Ljava/nio/ByteBuffer;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    return-object p0
.end method

.method public static parseFrom([B)Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 6060
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0, p0}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;[B)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    return-object p0
.end method

.method public static parseFrom([BLcom/google/protobuf/ExtensionRegistryLite;)Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 6067
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {v0, p0, p1}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;[BLcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    return-object p0
.end method

.method public static parser()Lcom/google/protobuf/Parser;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/protobuf/Parser<",
            "Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;",
            ">;"
        }
    .end annotation

    .line 6771
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->getParserForType()Lcom/google/protobuf/Parser;

    move-result-object v0

    return-object v0
.end method

.method private setEnabled(Z)V
    .locals 0

    .line 5521
    iput-boolean p1, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->enabled_:Z

    return-void
.end method

.method private setInitScanDeliveryDisabled(Z)V
    .locals 0

    .line 5664
    iput-boolean p1, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->initScanDeliveryDisabled_:Z

    return-void
.end method

.method private setMaxAnrsPerScan(I)V
    .locals 1

    .line 5867
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    .line 5868
    iput p1, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->maxAnrsPerScan_:I

    return-void
.end method

.method private setMaxCauseDepth(I)V
    .locals 1

    .line 6017
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x40

    iput v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    .line 6018
    iput p1, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->maxCauseDepth_:I

    return-void
.end method

.method private setMaxDeliveryAttempts(I)V
    .locals 1

    .line 5767
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    .line 5768
    iput p1, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->maxDeliveryAttempts_:I

    return-void
.end method

.method private setMaxFramesPerStack(I)V
    .locals 1

    .line 5967
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x20

    iput v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    .line 5968
    iput p1, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->maxFramesPerStack_:I

    return-void
.end method

.method private setMaxStoredReports(I)V
    .locals 1

    .line 5716
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    .line 5717
    iput p1, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->maxStoredReports_:I

    return-void
.end method

.method private setMaxThreadsPerAnr(I)V
    .locals 1

    .line 5917
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x10

    iput v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    .line 5918
    iput p1, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->maxThreadsPerAnr_:I

    return-void
.end method

.method private setReportTtlDays(I)V
    .locals 1

    .line 5817
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    .line 5818
    iput p1, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->reportTtlDays_:I

    return-void
.end method

.method private setUrl(Ljava/lang/String;)V
    .locals 0

    .line 5572
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5574
    iput-object p1, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->url_:Ljava/lang/String;

    return-void
.end method

.method private setUrlBytes(Lcom/google/protobuf/ByteString;)V
    .locals 0

    .line 5597
    invoke-static {p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->checkByteStringIsUtf8(Lcom/google/protobuf/ByteString;)V

    .line 5598
    invoke-virtual {p1}, Lcom/google/protobuf/ByteString;->toStringUtf8()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->url_:Ljava/lang/String;

    return-void
.end method

.method private setWmDeliveryDisabled(Z)V
    .locals 0

    .line 5626
    iput-boolean p1, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->wmDeliveryDisabled_:Z

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    .line 6695
    sget-object p2, Lcom/moloco/sdk/Init$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;->ordinal()I

    move-result p1

    aget p1, p2, p1

    const/4 p2, 0x0

    packed-switch p1, :pswitch_data_0

    .line 6749
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1

    :pswitch_0
    return-object p2

    :pswitch_1
    const/4 p1, 0x1

    .line 6743
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1

    .line 6728
    :pswitch_2
    sget-object p1, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p1, :cond_1

    .line 6730
    const-class p2, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    monitor-enter p2

    .line 6731
    :try_start_0
    sget-object p1, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p1, :cond_0

    .line 6733
    new-instance p1, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p3, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-direct {p1, p3}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 6736
    sput-object p1, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->PARSER:Lcom/google/protobuf/Parser;

    .line 6738
    :cond_0
    monitor-exit p2

    return-object p1

    :catchall_0
    move-exception v0

    move-object p1, v0

    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_1
    return-object p1

    .line 6725
    :pswitch_3
    sget-object p1, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    return-object p1

    .line 6703
    :pswitch_4
    const-string v0, "bitField0_"

    const-string v1, "enabled_"

    const-string v2, "url_"

    const-string v3, "wmDeliveryDisabled_"

    const-string v4, "initScanDeliveryDisabled_"

    const-string v5, "maxStoredReports_"

    const-string v6, "maxDeliveryAttempts_"

    const-string v7, "reportTtlDays_"

    const-string v8, "maxAnrsPerScan_"

    const-string v9, "maxThreadsPerAnr_"

    const-string v10, "maxFramesPerStack_"

    const-string v11, "maxCauseDepth_"

    filled-new-array/range {v0 .. v11}, [Ljava/lang/Object;

    move-result-object p1

    .line 6717
    const-string p2, "\u0000\u000b\u0000\u0001\u0001\u000b\u000b\u0000\u0000\u0000\u0001\u0007\u0002\u0208\u0003\u0007\u0004\u0007\u0005\u1004\u0000\u0006\u1004\u0001\u0007\u1004\u0002\u0008\u1004\u0003\t\u1004\u0004\n\u1004\u0005\u000b\u1004\u0006"

    .line 6721
    sget-object p3, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-static {p3, p2, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 6700
    :pswitch_5
    new-instance p1, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;

    invoke-direct {p1, p2}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig$Builder;-><init>(Lcom/moloco/sdk/Init-IA;)V

    return-object p1

    .line 6697
    :pswitch_6
    new-instance p1, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;

    invoke-direct {p1}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;-><init>()V

    return-object p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getEnabled()Z
    .locals 1

    .line 5509
    iget-boolean v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->enabled_:Z

    return v0
.end method

.method public getInitScanDeliveryDisabled()Z
    .locals 1

    .line 5652
    iget-boolean v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->initScanDeliveryDisabled_:Z

    return v0
.end method

.method public getMaxAnrsPerScan()I
    .locals 1

    .line 5856
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->maxAnrsPerScan_:I

    return v0
.end method

.method public getMaxCauseDepth()I
    .locals 1

    .line 6006
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->maxCauseDepth_:I

    return v0
.end method

.method public getMaxDeliveryAttempts()I
    .locals 1

    .line 5756
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->maxDeliveryAttempts_:I

    return v0
.end method

.method public getMaxFramesPerStack()I
    .locals 1

    .line 5956
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->maxFramesPerStack_:I

    return v0
.end method

.method public getMaxStoredReports()I
    .locals 1

    .line 5704
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->maxStoredReports_:I

    return v0
.end method

.method public getMaxThreadsPerAnr()I
    .locals 1

    .line 5906
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->maxThreadsPerAnr_:I

    return v0
.end method

.method public getReportTtlDays()I
    .locals 1

    .line 5806
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->reportTtlDays_:I

    return v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    .line 5547
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->url_:Ljava/lang/String;

    return-object v0
.end method

.method public getUrlBytes()Lcom/google/protobuf/ByteString;
    .locals 1

    .line 5560
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->url_:Ljava/lang/String;

    invoke-static {v0}, Lcom/google/protobuf/ByteString;->copyFromUtf8(Ljava/lang/String;)Lcom/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public getWmDeliveryDisabled()Z
    .locals 1

    .line 5614
    iget-boolean v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->wmDeliveryDisabled_:Z

    return v0
.end method

.method public hasMaxAnrsPerScan()Z
    .locals 1

    .line 5844
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public hasMaxCauseDepth()Z
    .locals 1

    .line 5994
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    and-int/lit8 v0, v0, 0x40

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public hasMaxDeliveryAttempts()Z
    .locals 1

    .line 5744
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public hasMaxFramesPerStack()Z
    .locals 1

    .line 5944
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    and-int/lit8 v0, v0, 0x20

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public hasMaxStoredReports()Z
    .locals 2

    .line 5691
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public hasMaxThreadsPerAnr()Z
    .locals 1

    .line 5894
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public hasReportTtlDays()Z
    .locals 1

    .line 5794
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->bitField0_:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
