.class final synthetic Lcom/google/android/gms/internal/ads/zzhxr;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzhqa;


# static fields
.field static final synthetic zza:Lcom/google/android/gms/internal/ads/zzhxr;


# direct methods
.method public static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/google/android/gms/internal/ads/zzhxr;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzhxr;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzhxr;->zza:Lcom/google/android/gms/internal/ads/zzhxr;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final synthetic zza(Lcom/google/android/gms/internal/ads/zzhgc;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lcom/google/android/gms/internal/ads/zzhxo;

    .line 1
    sget v0, Lcom/google/android/gms/internal/ads/zziar;->zzd:I

    .line 2
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzhnr;->zza()Ljava/security/Provider;

    move-result-object v0

    .line 3
    invoke-static {p1, v0}, Lcom/google/android/gms/internal/ads/zziar;->zzb(Lcom/google/android/gms/internal/ads/zzhxo;Ljava/security/Provider;)Lcom/google/android/gms/internal/ads/zzhhb;

    move-result-object p1

    return-object p1
.end method
