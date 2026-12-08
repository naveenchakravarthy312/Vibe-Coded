.class public final Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "Init.java"

# interfaces
.implements Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfigOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moloco/sdk/Init$SDKInitResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BidResponseCollectionConfig"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite<",
        "Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;",
        "Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;",
        ">;",
        "Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfigOrBuilder;"
    }
.end annotation


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

.field public static final ENABLED_FIELD_NUMBER:I = 0x1

.field public static final MAX_UPLOADS_PER_SESSION_FIELD_NUMBER:I = 0x4

.field private static volatile PARSER:Lcom/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/Parser<",
            "Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;",
            ">;"
        }
    .end annotation
.end field

.field public static final SAMPLE_RATE_FIELD_NUMBER:I = 0x3

.field public static final UPLOAD_URL_FIELD_NUMBER:I = 0x2


# instance fields
.field private enabled_:Z

.field private maxUploadsPerSession_:I

.field private sampleRate_:D

.field private uploadUrl_:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$mclearEnabled(Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;)V
    .locals 0

    invoke-direct {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->clearEnabled()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearMaxUploadsPerSession(Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;)V
    .locals 0

    invoke-direct {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->clearMaxUploadsPerSession()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearSampleRate(Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;)V
    .locals 0

    invoke-direct {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->clearSampleRate()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearUploadUrl(Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;)V
    .locals 0

    invoke-direct {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->clearUploadUrl()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetEnabled(Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->setEnabled(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetMaxUploadsPerSession(Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->setMaxUploadsPerSession(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetSampleRate(Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;D)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->setSampleRate(D)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetUploadUrl(Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->setUploadUrl(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetUploadUrlBytes(Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;Lcom/google/protobuf/ByteString;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->setUploadUrlBytes(Lcom/google/protobuf/ByteString;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;
    .locals 1

    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 8919
    new-instance v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-direct {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;-><init>()V

    .line 8922
    sput-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    .line 8923
    const-class v1, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 8411
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 8412
    const-string v0, ""

    iput-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->uploadUrl_:Ljava/lang/String;

    return-void
.end method

.method private clearEnabled()V
    .locals 1

    const/4 v0, 0x0

    .line 8437
    iput-boolean v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->enabled_:Z

    return-void
.end method

.method private clearMaxUploadsPerSession()V
    .locals 1

    const/4 v0, 0x0

    .line 8580
    iput v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->maxUploadsPerSession_:I

    return-void
.end method

.method private clearSampleRate()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 8542
    iput-wide v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->sampleRate_:D

    return-void
.end method

.method private clearUploadUrl()V
    .locals 1

    .line 8490
    invoke-static {}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->getDefaultInstance()Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->getUploadUrl()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->uploadUrl_:Ljava/lang/String;

    return-void
.end method

.method public static getDefaultInstance()Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;
    .locals 1

    .line 8928
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    return-object v0
.end method

.method public static newBuilder()Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;
    .locals 1

    .line 8658
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->createBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;

    return-object v0
.end method

.method public static newBuilder(Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;)Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;
    .locals 1

    .line 8661
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-virtual {v0, p0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->createBuilder(Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;

    return-object p0
.end method

.method public static parseDelimitedFrom(Ljava/io/InputStream;)Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8635
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-static {v0, p0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->parseDelimitedFrom(Lcom/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    return-object p0
.end method

.method public static parseDelimitedFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8641
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-static {v0, p0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->parseDelimitedFrom(Lcom/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/ByteString;)Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 8599
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-static {v0, p0}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/ByteString;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 8606
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-static {v0, p0, p1}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/CodedInputStream;)Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8646
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-static {v0, p0}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/CodedInputStream;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8653
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-static {v0, p0, p1}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    return-object p0
.end method

.method public static parseFrom(Ljava/io/InputStream;)Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8623
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-static {v0, p0}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    return-object p0
.end method

.method public static parseFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8630
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-static {v0, p0, p1}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    return-object p0
.end method

.method public static parseFrom(Ljava/nio/ByteBuffer;)Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 8586
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-static {v0, p0}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;Ljava/nio/ByteBuffer;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    return-object p0
.end method

.method public static parseFrom(Ljava/nio/ByteBuffer;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 8593
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-static {v0, p0, p1}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;Ljava/nio/ByteBuffer;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    return-object p0
.end method

.method public static parseFrom([B)Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 8611
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-static {v0, p0}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;[B)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    return-object p0
.end method

.method public static parseFrom([BLcom/google/protobuf/ExtensionRegistryLite;)Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 8618
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-static {v0, p0, p1}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;[BLcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    return-object p0
.end method

.method public static parser()Lcom/google/protobuf/Parser;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/protobuf/Parser<",
            "Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;",
            ">;"
        }
    .end annotation

    .line 8934
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->getParserForType()Lcom/google/protobuf/Parser;

    move-result-object v0

    return-object v0
.end method

.method private setEnabled(Z)V
    .locals 0

    .line 8430
    iput-boolean p1, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->enabled_:Z

    return-void
.end method

.method private setMaxUploadsPerSession(I)V
    .locals 0

    .line 8569
    iput p1, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->maxUploadsPerSession_:I

    return-void
.end method

.method private setSampleRate(D)V
    .locals 0

    .line 8531
    iput-wide p1, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->sampleRate_:D

    return-void
.end method

.method private setUploadUrl(Ljava/lang/String;)V
    .locals 0

    .line 8477
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8479
    iput-object p1, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->uploadUrl_:Ljava/lang/String;

    return-void
.end method

.method private setUploadUrlBytes(Lcom/google/protobuf/ByteString;)V
    .locals 0

    .line 8502
    invoke-static {p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->checkByteStringIsUtf8(Lcom/google/protobuf/ByteString;)V

    .line 8503
    invoke-virtual {p1}, Lcom/google/protobuf/ByteString;->toStringUtf8()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->uploadUrl_:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 8867
    sget-object p2, Lcom/moloco/sdk/Init$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;->ordinal()I

    move-result p1

    aget p1, p2, p1

    const/4 p2, 0x0

    packed-switch p1, :pswitch_data_0

    .line 8912
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1

    :pswitch_0
    return-object p2

    :pswitch_1
    const/4 p1, 0x1

    .line 8906
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1

    .line 8891
    :pswitch_2
    sget-object p1, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p1, :cond_1

    .line 8893
    const-class p2, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    monitor-enter p2

    .line 8894
    :try_start_0
    sget-object p1, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p1, :cond_0

    .line 8896
    new-instance p1, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p3, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-direct {p1, p3}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 8899
    sput-object p1, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->PARSER:Lcom/google/protobuf/Parser;

    .line 8901
    :cond_0
    monitor-exit p2

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_1
    return-object p1

    .line 8888
    :pswitch_3
    sget-object p1, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    return-object p1

    .line 8875
    :pswitch_4
    const-string p1, "enabled_"

    const-string p2, "uploadUrl_"

    const-string p3, "sampleRate_"

    const-string v0, "maxUploadsPerSession_"

    filled-new-array {p1, p2, p3, v0}, [Ljava/lang/Object;

    move-result-object p1

    .line 8881
    const-string p2, "\u0000\u0004\u0000\u0000\u0001\u0004\u0004\u0000\u0000\u0000\u0001\u0007\u0002\u0208\u0003\u0000\u0004\u0004"

    .line 8884
    sget-object p3, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-static {p3, p2, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 8872
    :pswitch_5
    new-instance p1, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;

    invoke-direct {p1, p2}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig$Builder;-><init>(Lcom/moloco/sdk/Init-IA;)V

    return-object p1

    .line 8869
    :pswitch_6
    new-instance p1, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    invoke-direct {p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;-><init>()V

    return-object p1

    nop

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

    .line 8422
    iget-boolean v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->enabled_:Z

    return v0
.end method

.method public getMaxUploadsPerSession()I
    .locals 1

    .line 8557
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->maxUploadsPerSession_:I

    return v0
.end method

.method public getSampleRate()D
    .locals 2

    .line 8519
    iget-wide v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->sampleRate_:D

    return-wide v0
.end method

.method public getUploadUrl()Ljava/lang/String;
    .locals 1

    .line 8452
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->uploadUrl_:Ljava/lang/String;

    return-object v0
.end method

.method public getUploadUrlBytes()Lcom/google/protobuf/ByteString;
    .locals 1

    .line 8465
    iget-object v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->uploadUrl_:Ljava/lang/String;

    invoke-static {v0}, Lcom/google/protobuf/ByteString;->copyFromUtf8(Ljava/lang/String;)Lcom/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method
