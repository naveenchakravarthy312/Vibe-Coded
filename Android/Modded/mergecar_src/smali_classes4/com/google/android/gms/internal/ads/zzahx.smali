.class final Lcom/google/android/gms/internal/ads/zzahx;
.super Lcom/google/android/gms/internal/ads/zzahd;
.source "com.google.android.gms:play-services-ads@@25.5.0"


# instance fields
.field final synthetic zza:Lcom/google/android/gms/internal/ads/zzahr;

.field final synthetic zzb:Lcom/google/android/gms/internal/ads/zzahy;


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/ads/zzahy;Lcom/google/android/gms/internal/ads/zzahr;Lcom/google/android/gms/internal/ads/zzahr;)V
    .locals 0

    .line 1
    iput-object p3, p0, Lcom/google/android/gms/internal/ads/zzahx;->zza:Lcom/google/android/gms/internal/ads/zzahr;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzahx;->zzb:Lcom/google/android/gms/internal/ads/zzahy;

    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/ads/zzahd;-><init>(Lcom/google/android/gms/internal/ads/zzahr;)V

    return-void
.end method


# virtual methods
.method public final zzc(J)Lcom/google/android/gms/internal/ads/zzahp;
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzahx;->zza:Lcom/google/android/gms/internal/ads/zzahr;

    invoke-interface {v0, p1, p2}, Lcom/google/android/gms/internal/ads/zzahr;->zzc(J)Lcom/google/android/gms/internal/ads/zzahp;

    move-result-object p1

    iget-object p2, p1, Lcom/google/android/gms/internal/ads/zzahp;->zza:Lcom/google/android/gms/internal/ads/zzahs;

    new-instance v0, Lcom/google/android/gms/internal/ads/zzahp;

    new-instance v1, Lcom/google/android/gms/internal/ads/zzahs;

    iget-wide v2, p2, Lcom/google/android/gms/internal/ads/zzahs;->zzb:J

    iget-object v4, p0, Lcom/google/android/gms/internal/ads/zzahx;->zzb:Lcom/google/android/gms/internal/ads/zzahy;

    iget-wide v5, p2, Lcom/google/android/gms/internal/ads/zzahs;->zzc:J

    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzahy;->zza()J

    move-result-wide v7

    add-long/2addr v5, v7

    .line 2
    invoke-direct {v1, v2, v3, v5, v6}, Lcom/google/android/gms/internal/ads/zzahs;-><init>(JJ)V

    iget-object p1, p1, Lcom/google/android/gms/internal/ads/zzahp;->zzb:Lcom/google/android/gms/internal/ads/zzahs;

    new-instance p2, Lcom/google/android/gms/internal/ads/zzahs;

    iget-wide v2, p1, Lcom/google/android/gms/internal/ads/zzahs;->zzb:J

    iget-wide v5, p1, Lcom/google/android/gms/internal/ads/zzahs;->zzc:J

    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzahy;->zza()J

    move-result-wide v7

    add-long/2addr v5, v7

    invoke-direct {p2, v2, v3, v5, v6}, Lcom/google/android/gms/internal/ads/zzahs;-><init>(JJ)V

    invoke-direct {v0, v1, p2}, Lcom/google/android/gms/internal/ads/zzahp;-><init>(Lcom/google/android/gms/internal/ads/zzahs;Lcom/google/android/gms/internal/ads/zzahs;)V

    return-object v0
.end method
