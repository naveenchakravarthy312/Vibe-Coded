.class public final Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;
.super Lcom/google/protobuf/GeneratedMessageLite;
.source "Init.java"

# interfaces
.implements Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfigOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moloco/sdk/Init$SDKInitResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BidSessionConfig"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/protobuf/GeneratedMessageLite<",
        "Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;",
        "Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;",
        ">;",
        "Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfigOrBuilder;"
    }
.end annotation


# static fields
.field public static final BID_SESSION_INACTIVITY_TIMEOUT_MINUTES_FIELD_NUMBER:I = 0x2

.field private static final DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

.field public static final ENABLED_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/google/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/Parser<",
            "Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private bidSessionInactivityTimeoutMinutes_:I

.field private enabled_:Z


# direct methods
.method static bridge synthetic -$$Nest$mclearBidSessionInactivityTimeoutMinutes(Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;)V
    .locals 0

    invoke-direct {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->clearBidSessionInactivityTimeoutMinutes()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearEnabled(Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;)V
    .locals 0

    invoke-direct {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->clearEnabled()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetBidSessionInactivityTimeoutMinutes(Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->setBidSessionInactivityTimeoutMinutes(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetEnabled(Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->setEnabled(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEFAULT_INSTANCE()Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;
    .locals 1

    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 9292
    new-instance v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-direct {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;-><init>()V

    .line 9295
    sput-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    .line 9296
    const-class v1, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-static {v1, v0}, Lcom/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 8976
    invoke-direct {p0}, Lcom/google/protobuf/GeneratedMessageLite;-><init>()V

    return-void
.end method

.method private clearBidSessionInactivityTimeoutMinutes()V
    .locals 1

    const/4 v0, 0x0

    .line 9051
    iput v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->bidSessionInactivityTimeoutMinutes_:I

    return-void
.end method

.method private clearEnabled()V
    .locals 1

    const/4 v0, 0x0

    .line 9013
    iput-boolean v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->enabled_:Z

    return-void
.end method

.method public static getDefaultInstance()Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;
    .locals 1

    .line 9301
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    return-object v0
.end method

.method public static newBuilder()Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;
    .locals 1

    .line 9129
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->createBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;

    return-object v0
.end method

.method public static newBuilder(Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;)Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;
    .locals 1

    .line 9132
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-virtual {v0, p0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->createBuilder(Lcom/google/protobuf/GeneratedMessageLite;)Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;

    return-object p0
.end method

.method public static parseDelimitedFrom(Ljava/io/InputStream;)Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 9106
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-static {v0, p0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->parseDelimitedFrom(Lcom/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    return-object p0
.end method

.method public static parseDelimitedFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 9112
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-static {v0, p0, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->parseDelimitedFrom(Lcom/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/ByteString;)Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 9070
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-static {v0, p0}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/ByteString;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 9077
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-static {v0, p0, p1}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/CodedInputStream;)Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 9117
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-static {v0, p0}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/CodedInputStream;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    return-object p0
.end method

.method public static parseFrom(Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 9124
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-static {v0, p0, p1}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    return-object p0
.end method

.method public static parseFrom(Ljava/io/InputStream;)Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 9094
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-static {v0, p0}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    return-object p0
.end method

.method public static parseFrom(Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 9101
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-static {v0, p0, p1}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    return-object p0
.end method

.method public static parseFrom(Ljava/nio/ByteBuffer;)Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 9057
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-static {v0, p0}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;Ljava/nio/ByteBuffer;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    return-object p0
.end method

.method public static parseFrom(Ljava/nio/ByteBuffer;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 9064
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-static {v0, p0, p1}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;Ljava/nio/ByteBuffer;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    return-object p0
.end method

.method public static parseFrom([B)Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 9082
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-static {v0, p0}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;[B)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    return-object p0
.end method

.method public static parseFrom([BLcom/google/protobuf/ExtensionRegistryLite;)Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 9089
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-static {v0, p0, p1}, Lcom/google/protobuf/GeneratedMessageLite;->parseFrom(Lcom/google/protobuf/GeneratedMessageLite;[BLcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    return-object p0
.end method

.method public static parser()Lcom/google/protobuf/Parser;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/protobuf/Parser<",
            "Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;",
            ">;"
        }
    .end annotation

    .line 9307
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->getParserForType()Lcom/google/protobuf/Parser;

    move-result-object v0

    return-object v0
.end method

.method private setBidSessionInactivityTimeoutMinutes(I)V
    .locals 0

    .line 9040
    iput p1, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->bidSessionInactivityTimeoutMinutes_:I

    return-void
.end method

.method private setEnabled(Z)V
    .locals 0

    .line 9002
    iput-boolean p1, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->enabled_:Z

    return-void
.end method


# virtual methods
.method protected final dynamicMethod(Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 9242
    sget-object p2, Lcom/moloco/sdk/Init$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual {p1}, Lcom/google/protobuf/GeneratedMessageLite$MethodToInvoke;->ordinal()I

    move-result p1

    aget p1, p2, p1

    const/4 p2, 0x0

    packed-switch p1, :pswitch_data_0

    .line 9285
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1

    :pswitch_0
    return-object p2

    :pswitch_1
    const/4 p1, 0x1

    .line 9279
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1

    .line 9264
    :pswitch_2
    sget-object p1, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p1, :cond_1

    .line 9266
    const-class p2, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    monitor-enter p2

    .line 9267
    :try_start_0
    sget-object p1, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->PARSER:Lcom/google/protobuf/Parser;

    if-nez p1, :cond_0

    .line 9269
    new-instance p1, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object p3, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-direct {p1, p3}, Lcom/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    .line 9272
    sput-object p1, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->PARSER:Lcom/google/protobuf/Parser;

    .line 9274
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

    .line 9261
    :pswitch_3
    sget-object p1, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    return-object p1

    .line 9250
    :pswitch_4
    const-string p1, "enabled_"

    const-string p2, "bidSessionInactivityTimeoutMinutes_"

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 9254
    const-string p2, "\u0000\u0002\u0000\u0000\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u0007\u0002\u0004"

    .line 9257
    sget-object p3, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->DEFAULT_INSTANCE:Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-static {p3, p2, p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->newMessageInfo(Lcom/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 9247
    :pswitch_5
    new-instance p1, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;

    invoke-direct {p1, p2}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig$Builder;-><init>(Lcom/moloco/sdk/Init-IA;)V

    return-object p1

    .line 9244
    :pswitch_6
    new-instance p1, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    invoke-direct {p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;-><init>()V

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

.method public getBidSessionInactivityTimeoutMinutes()I
    .locals 1

    .line 9028
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->bidSessionInactivityTimeoutMinutes_:I

    return v0
.end method

.method public getEnabled()Z
    .locals 1

    .line 8990
    iget-boolean v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->enabled_:Z

    return v0
.end method
