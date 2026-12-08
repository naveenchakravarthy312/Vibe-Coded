.class public final Lcom/google/android/gms/internal/ads/zzief;
.super Lcom/google/android/gms/internal/ads/zziee;
.source "com.google.android.gms:play-services-ads@@25.5.0"


# static fields
.field public static final zza:Lcom/google/android/gms/internal/ads/zzief;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/google/android/gms/internal/ads/zzief;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzief;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzief;->zza:Lcom/google/android/gms/internal/ads/zzief;

    return-void
.end method

.method public constructor <init>()V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zziee;-><init>()V

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 0

    instance-of p1, p1, Lcom/google/android/gms/internal/ads/zzief;

    return p1
.end method

.method public final hashCode()I
    .locals 1

    .line 1
    const-class v0, Lcom/google/android/gms/internal/ads/zzief;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method
