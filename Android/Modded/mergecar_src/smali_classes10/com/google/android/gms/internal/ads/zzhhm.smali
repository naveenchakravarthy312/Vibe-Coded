.class final synthetic Lcom/google/android/gms/internal/ads/zzhhm;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzhqg;


# static fields
.field static final synthetic zza:Lcom/google/android/gms/internal/ads/zzhhm;


# direct methods
.method public static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/google/android/gms/internal/ads/zzhhm;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzhhm;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzhhm;->zza:Lcom/google/android/gms/internal/ads/zzhhm;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final synthetic zza(Lcom/google/android/gms/internal/ads/zzhgl;)Ljava/lang/Object;
    .locals 2

    .line 1
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzhgl;->zza()Lcom/google/android/gms/internal/ads/zzhgc;

    move-result-object p1

    instance-of v0, p1, Lcom/google/android/gms/internal/ads/zzhhu;

    if-eqz v0, :cond_0

    .line 2
    check-cast p1, Lcom/google/android/gms/internal/ads/zzhhu;

    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzics;->zzb(Lcom/google/android/gms/internal/ads/zzhhu;)Lcom/google/android/gms/internal/ads/zzhfw;

    move-result-object p1

    return-object p1

    :cond_0
    instance-of v0, p1, Lcom/google/android/gms/internal/ads/zzhim;

    if-eqz v0, :cond_1

    .line 3
    check-cast p1, Lcom/google/android/gms/internal/ads/zzhim;

    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzicf;->zzb(Lcom/google/android/gms/internal/ads/zzhim;)Lcom/google/android/gms/internal/ads/zzhfw;

    move-result-object p1

    return-object p1

    :cond_1
    instance-of v0, p1, Lcom/google/android/gms/internal/ads/zzhiv;

    if-eqz v0, :cond_2

    .line 4
    check-cast p1, Lcom/google/android/gms/internal/ads/zzhiv;

    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzhnj;->zzb(Lcom/google/android/gms/internal/ads/zzhiv;)Lcom/google/android/gms/internal/ads/zzhfw;

    move-result-object p1

    return-object p1

    :cond_2
    instance-of v0, p1, Lcom/google/android/gms/internal/ads/zzhie;

    if-eqz v0, :cond_3

    .line 5
    check-cast p1, Lcom/google/android/gms/internal/ads/zzhie;

    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzice;->zzb(Lcom/google/android/gms/internal/ads/zzhie;)Lcom/google/android/gms/internal/ads/zzhfw;

    move-result-object p1

    return-object p1

    :cond_3
    instance-of v0, p1, Lcom/google/android/gms/internal/ads/zzhjd;

    if-eqz v0, :cond_5

    .line 6
    check-cast p1, Lcom/google/android/gms/internal/ads/zzhjd;

    .line 7
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzhmd;->zzd()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 8
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzhmd;->zzb(Lcom/google/android/gms/internal/ads/zzhjd;)Lcom/google/android/gms/internal/ads/zzhfw;

    move-result-object p1

    return-object p1

    .line 9
    :cond_4
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzick;->zzb(Lcom/google/android/gms/internal/ads/zzhjd;)Lcom/google/android/gms/internal/ads/zzhfw;

    move-result-object p1

    return-object p1

    :cond_5
    instance-of v0, p1, Lcom/google/android/gms/internal/ads/zzhky;

    if-eqz v0, :cond_7

    .line 10
    check-cast p1, Lcom/google/android/gms/internal/ads/zzhky;

    .line 11
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzhmd;->zzd()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 12
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzhnb;->zzb(Lcom/google/android/gms/internal/ads/zzhky;)Lcom/google/android/gms/internal/ads/zzhfw;

    move-result-object p1

    return-object p1

    .line 13
    :cond_6
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzidw;->zzb(Lcom/google/android/gms/internal/ads/zzhky;)Lcom/google/android/gms/internal/ads/zzhfw;

    move-result-object p1

    return-object p1

    :cond_7
    instance-of v0, p1, Lcom/google/android/gms/internal/ads/zzhks;

    if-eqz v0, :cond_8

    .line 14
    check-cast p1, Lcom/google/android/gms/internal/ads/zzhks;

    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzhmv;->zzb(Lcom/google/android/gms/internal/ads/zzhks;)Lcom/google/android/gms/internal/ads/zzhfw;

    move-result-object p1

    return-object p1

    .line 13
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    .line 15
    new-instance v0, Ljava/security/GeneralSecurityException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "Unknown key class: "

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
