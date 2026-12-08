.class public final enum Lcom/fyber/inneractive/sdk/bidder/g0;
.super Ljava/lang/Enum;
.source "SourceFile"

# interfaces
.implements Lcom/fyber/inneractive/sdk/protobuf/d1;


# static fields
.field private static final synthetic $VALUES:[Lcom/fyber/inneractive/sdk/bidder/g0;

.field public static final enum PARTIALLYSECURE:Lcom/fyber/inneractive/sdk/bidder/g0;

.field public static final PARTIALLYSECURE_VALUE:I = 0x2

.field public static final enum SECURE:Lcom/fyber/inneractive/sdk/bidder/g0;

.field public static final SECURE_VALUE:I = 0x1

.field public static final enum UNRECOGNIZED:Lcom/fyber/inneractive/sdk/bidder/g0;

.field public static final enum UNSECURE:Lcom/fyber/inneractive/sdk/bidder/g0;

.field public static final UNSECURE_VALUE:I

.field private static final internalValueMap:Lcom/fyber/inneractive/sdk/protobuf/e1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/fyber/inneractive/sdk/protobuf/e1;"
        }
    .end annotation
.end field


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 1
    new-instance v0, Lcom/fyber/inneractive/sdk/bidder/g0;

    const-string v1, "UNSECURE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/fyber/inneractive/sdk/bidder/g0;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/fyber/inneractive/sdk/bidder/g0;->UNSECURE:Lcom/fyber/inneractive/sdk/bidder/g0;

    .line 5
    new-instance v1, Lcom/fyber/inneractive/sdk/bidder/g0;

    const-string v2, "SECURE"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3, v3}, Lcom/fyber/inneractive/sdk/bidder/g0;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/fyber/inneractive/sdk/bidder/g0;->SECURE:Lcom/fyber/inneractive/sdk/bidder/g0;

    .line 9
    new-instance v2, Lcom/fyber/inneractive/sdk/bidder/g0;

    const-string v3, "PARTIALLYSECURE"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4, v4}, Lcom/fyber/inneractive/sdk/bidder/g0;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/fyber/inneractive/sdk/bidder/g0;->PARTIALLYSECURE:Lcom/fyber/inneractive/sdk/bidder/g0;

    .line 10
    new-instance v3, Lcom/fyber/inneractive/sdk/bidder/g0;

    const/4 v4, 0x3

    const/4 v5, -0x1

    const-string v6, "UNRECOGNIZED"

    invoke-direct {v3, v6, v4, v5}, Lcom/fyber/inneractive/sdk/bidder/g0;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/fyber/inneractive/sdk/bidder/g0;->UNRECOGNIZED:Lcom/fyber/inneractive/sdk/bidder/g0;

    .line 11
    filled-new-array {v0, v1, v2, v3}, [Lcom/fyber/inneractive/sdk/bidder/g0;

    move-result-object v0

    .line 12
    sput-object v0, Lcom/fyber/inneractive/sdk/bidder/g0;->$VALUES:[Lcom/fyber/inneractive/sdk/bidder/g0;

    .line 76
    new-instance v0, Lcom/fyber/inneractive/sdk/bidder/f0;

    invoke-direct {v0}, Lcom/fyber/inneractive/sdk/bidder/f0;-><init>()V

    sput-object v0, Lcom/fyber/inneractive/sdk/bidder/g0;->internalValueMap:Lcom/fyber/inneractive/sdk/protobuf/e1;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    iput p3, p0, Lcom/fyber/inneractive/sdk/bidder/g0;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/fyber/inneractive/sdk/bidder/g0;
    .locals 1

    .line 1
    const-class v0, Lcom/fyber/inneractive/sdk/bidder/g0;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/fyber/inneractive/sdk/bidder/g0;

    return-object p0
.end method

.method public static values()[Lcom/fyber/inneractive/sdk/bidder/g0;
    .locals 1

    .line 1
    sget-object v0, Lcom/fyber/inneractive/sdk/bidder/g0;->$VALUES:[Lcom/fyber/inneractive/sdk/bidder/g0;

    invoke-virtual {v0}, [Lcom/fyber/inneractive/sdk/bidder/g0;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/fyber/inneractive/sdk/bidder/g0;

    return-object v0
.end method


# virtual methods
.method public final a()I
    .locals 2

    .line 1
    sget-object v0, Lcom/fyber/inneractive/sdk/bidder/g0;->UNRECOGNIZED:Lcom/fyber/inneractive/sdk/bidder/g0;

    if-eq p0, v0, :cond_0

    .line 5
    iget v0, p0, Lcom/fyber/inneractive/sdk/bidder/g0;->value:I

    return v0

    .line 6
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Can\'t get the number of an unknown enum value."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
