.class public final enum Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;
.super Ljava/lang/Enum;
.source "Init.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moloco/sdk/Init$SDKInitResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SupportedNetworks"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks$SupportedNetworksVerifier;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;",
        ">;",
        "Lcom/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

.field public static final enum LEVEL_PLAY:Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

.field public static final LEVEL_PLAY_VALUE:I = 0x2

.field public static final enum MAX:Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

.field public static final MAX_VALUE:I = 0x1

.field public static final enum UNKNOWN:Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

.field public static final UNKNOWN_VALUE:I

.field public static final enum UNRECOGNIZED:Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

.field private static final internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;
    .locals 4

    .line 564
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;->UNKNOWN:Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    sget-object v1, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;->MAX:Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    sget-object v2, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;->LEVEL_PLAY:Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    sget-object v3, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;->UNRECOGNIZED:Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    filled-new-array {v0, v1, v2, v3}, [Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 569
    new-instance v0, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;->UNKNOWN:Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    .line 573
    new-instance v0, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    const-string v1, "MAX"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;->MAX:Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    .line 577
    new-instance v0, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    const-string v1, "LEVEL_PLAY"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;->LEVEL_PLAY:Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    .line 578
    new-instance v0, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    const/4 v1, 0x3

    const/4 v2, -0x1

    const-string v3, "UNRECOGNIZED"

    invoke-direct {v0, v3, v1, v2}, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;->UNRECOGNIZED:Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    .line 564
    invoke-static {}, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;->$values()[Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    move-result-object v0

    sput-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;->$VALUES:[Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    .line 628
    new-instance v0, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks$1;

    invoke-direct {v0}, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks$1;-><init>()V

    sput-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 652
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 653
    iput p3, p0, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;->value:I

    return-void
.end method

.method public static forNumber(I)Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;
    .locals 1

    if-eqz p0, :cond_2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 618
    :cond_0
    sget-object p0, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;->LEVEL_PLAY:Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    return-object p0

    .line 617
    :cond_1
    sget-object p0, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;->MAX:Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    return-object p0

    .line 616
    :cond_2
    sget-object p0, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;->UNKNOWN:Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    return-object p0
.end method

.method public static internalGetValueMap()Lcom/google/protobuf/Internal$EnumLiteMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;",
            ">;"
        }
    .end annotation

    .line 625
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-object v0
.end method

.method public static internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;
    .locals 1

    .line 638
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks$SupportedNetworksVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(I)Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 611
    invoke-static {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;->forNumber(I)Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    move-result-object p0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;
    .locals 1

    .line 564
    const-class v0, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    return-object p0
.end method

.method public static values()[Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;
    .locals 1

    .line 564
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;->$VALUES:[Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    invoke-virtual {v0}, [Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .locals 2

    .line 597
    sget-object v0, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;->UNRECOGNIZED:Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;

    if-eq p0, v0, :cond_0

    .line 601
    iget v0, p0, Lcom/moloco/sdk/Init$SDKInitResponse$SupportedNetworks;->value:I

    return v0

    .line 598
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Can\'t get the number of an unknown enum value."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
