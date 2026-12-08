.class final synthetic Lcom/google/android/gms/internal/ads/zzhrs;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzhqo;


# static fields
.field static final synthetic zza:Lcom/google/android/gms/internal/ads/zzhrs;


# direct methods
.method public static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/google/android/gms/internal/ads/zzhrs;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzhrs;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzhrs;->zza:Lcom/google/android/gms/internal/ads/zzhrs;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final synthetic zza()Ljava/lang/Object;
    .locals 2

    sget-object v0, Lcom/google/android/gms/internal/ads/zzhrz;->zza:Lcom/google/android/gms/internal/ads/zzhrm;

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzhrj;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/ads/zzhrj;-><init>([B)V

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzhrj;->zza(I)Lcom/google/android/gms/internal/ads/zzhrj;

    const/16 v1, 0x10

    .line 2
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzhrj;->zzb(I)Lcom/google/android/gms/internal/ads/zzhrj;

    sget-object v1, Lcom/google/android/gms/internal/ads/zzhrl;->zzd:Lcom/google/android/gms/internal/ads/zzhrl;

    .line 3
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzhrj;->zzc(Lcom/google/android/gms/internal/ads/zzhrl;)Lcom/google/android/gms/internal/ads/zzhrj;

    sget-object v1, Lcom/google/android/gms/internal/ads/zzhrk;->zzc:Lcom/google/android/gms/internal/ads/zzhrk;

    .line 4
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzhrj;->zzd(Lcom/google/android/gms/internal/ads/zzhrk;)Lcom/google/android/gms/internal/ads/zzhrj;

    .line 5
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzhrj;->zze()Lcom/google/android/gms/internal/ads/zzhrm;

    move-result-object v0

    return-object v0
.end method
