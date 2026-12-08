.class public Lcom/bytedance/adsdk/ahm/rz/ct;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final kgy:Lcom/bytedance/adsdk/ahm/rz/ct;


# instance fields
.field private final ahm:Lcom/bytedance/adsdk/ahm/kus;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/adsdk/ahm/kus<",
            "Ljava/lang/String;",
            "Lcom/bytedance/adsdk/ahm/yo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 11
    new-instance v0, Lcom/bytedance/adsdk/ahm/rz/ct;

    invoke-direct {v0}, Lcom/bytedance/adsdk/ahm/rz/ct;-><init>()V

    sput-object v0, Lcom/bytedance/adsdk/ahm/rz/ct;->kgy:Lcom/bytedance/adsdk/ahm/rz/ct;

    return-void
.end method

.method constructor <init>()V
    .locals 2

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Lcom/bytedance/adsdk/ahm/kus;

    const/16 v1, 0x14

    invoke-direct {v0, v1}, Lcom/bytedance/adsdk/ahm/kus;-><init>(I)V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ct;->ahm:Lcom/bytedance/adsdk/ahm/kus;

    return-void
.end method

.method public static kgy()Lcom/bytedance/adsdk/ahm/rz/ct;
    .locals 1

    .line 14
    sget-object v0, Lcom/bytedance/adsdk/ahm/rz/ct;->kgy:Lcom/bytedance/adsdk/ahm/rz/ct;

    return-object v0
.end method


# virtual methods
.method public kgy(Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/yo;
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 27
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ct;->ahm:Lcom/bytedance/adsdk/ahm/kus;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/kus;->kgy(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/adsdk/ahm/yo;

    return-object p1
.end method

.method public kgy(Ljava/lang/String;Lcom/bytedance/adsdk/ahm/yo;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 34
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/ct;->ahm:Lcom/bytedance/adsdk/ahm/kus;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/adsdk/ahm/kus;->kgy(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
