.class final Lcom/google/android/gms/internal/ads/zzgyi;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Ljava/util/Map;
.implements Ljava/io/Serializable;


# static fields
.field private static final zzd:Ljava/lang/Object;


# instance fields
.field transient zza:[I

.field transient zzb:[Ljava/lang/Object;

.field transient zzc:[Ljava/lang/Object;

.field private transient zze:Ljava/lang/Object;

.field private transient zzf:I

.field private transient zzg:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzgyi;->zzd:Ljava/lang/Object;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzgyi;->zza(I)V

    return-void
.end method

.method constructor <init>(I)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/ads/zzgyi;->zza(I)V

    return-void
.end method

.method private final zzA()[I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zza:[I

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    return-object v0
.end method

.method private final zzB()[Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zzb:[Ljava/lang/Object;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    return-object v0
.end method

.method private final zzC()[Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zzc:[Ljava/lang/Object;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic zzr()Ljava/lang/Object;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/ads/zzgyi;->zzd:Ljava/lang/Object;

    return-object v0
.end method

.method private final zzv(I)V
    .locals 1

    .line 1
    invoke-static {p1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result p1

    rsub-int/lit8 p1, p1, 0x20

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zzf:I

    and-int/lit8 v0, v0, -0x20

    and-int/lit8 p1, p1, 0x1f

    or-int/2addr p1, v0

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zzf:I

    return-void
.end method

.method private final zzw()I
    .locals 2

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zzf:I

    and-int/lit8 v0, v0, 0x1f

    const/4 v1, 0x1

    shl-int v0, v1, v0

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method private final zzx(IIII)I
    .locals 8

    add-int/lit8 v0, p2, -0x1

    .line 1
    invoke-static {p2}, Lcom/google/android/gms/internal/ads/zzgyj;->zza(I)Ljava/lang/Object;

    move-result-object p2

    if-eqz p4, :cond_0

    and-int/2addr p3, v0

    add-int/lit8 p4, p4, 0x1

    .line 2
    invoke-static {p2, p3, p4}, Lcom/google/android/gms/internal/ads/zzgyj;->zzc(Ljava/lang/Object;II)V

    :cond_0
    iget-object p3, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zze:Ljava/lang/Object;

    .line 3
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    .line 4
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzA()[I

    move-result-object p4

    const/4 v1, 0x0

    :goto_0
    if-gt v1, p1, :cond_2

    .line 5
    invoke-static {p3, v1}, Lcom/google/android/gms/internal/ads/zzgyj;->zzb(Ljava/lang/Object;I)I

    move-result v2

    :goto_1
    if-eqz v2, :cond_1

    add-int/lit8 v3, v2, -0x1

    .line 6
    aget v4, p4, v3

    not-int v5, p1

    and-int/2addr v5, v4

    or-int/2addr v5, v1

    and-int v6, v5, v0

    .line 7
    invoke-static {p2, v6}, Lcom/google/android/gms/internal/ads/zzgyj;->zzb(Ljava/lang/Object;I)I

    move-result v7

    .line 8
    invoke-static {p2, v6, v2}, Lcom/google/android/gms/internal/ads/zzgyj;->zzc(Ljava/lang/Object;II)V

    not-int v2, v0

    and-int v6, v7, v0

    and-int/2addr v2, v5

    or-int/2addr v2, v6

    .line 9
    aput v2, p4, v3

    and-int v2, v4, p1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zze:Ljava/lang/Object;

    .line 10
    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzv(I)V

    return v0
.end method

.method private final zzy(Ljava/lang/Object;)I
    .locals 7

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzb()Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzgyu;->zzb(Ljava/lang/Object;)I

    move-result v0

    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzw()I

    move-result v2

    iget-object v3, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zze:Ljava/lang/Object;

    .line 2
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    and-int v4, v0, v2

    .line 3
    invoke-static {v3, v4}, Lcom/google/android/gms/internal/ads/zzgyj;->zzb(Ljava/lang/Object;I)I

    move-result v3

    if-eqz v3, :cond_4

    not-int v4, v2

    and-int/2addr v0, v4

    :cond_1
    add-int/2addr v3, v1

    .line 4
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzA()[I

    move-result-object v5

    aget v5, v5, v3

    and-int v6, v5, v4

    if-ne v6, v0, :cond_3

    .line 5
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzB()[Ljava/lang/Object;

    move-result-object v6

    aget-object v6, v6, v3

    .line 6
    invoke-static {p1, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_0

    :cond_2
    return v3

    :cond_3
    :goto_0
    and-int v3, v5, v2

    if-nez v3, :cond_1

    :cond_4
    return v1
.end method

.method private final zzz(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzb()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzw()I

    move-result v3

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zze:Ljava/lang/Object;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 2
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzA()[I

    move-result-object v5

    .line 3
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzB()[Ljava/lang/Object;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v2, 0x0

    move-object v1, p1

    .line 4
    invoke-static/range {v1 .. v7}, Lcom/google/android/gms/internal/ads/zzgyj;->zzd(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;[I[Ljava/lang/Object;[Ljava/lang/Object;)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1

    .line 5
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzC()[Ljava/lang/Object;

    move-result-object v1

    aget-object v1, v1, p1

    .line 6
    invoke-virtual {p0, p1, v3}, Lcom/google/android/gms/internal/ads/zzgyi;->zze(II)V

    iget p1, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zzg:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zzg:I

    .line 7
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzd()V

    return-object v1

    .line 1
    :cond_1
    :goto_0
    sget-object p1, Lcom/google/android/gms/internal/ads/zzgyi;->zzd:Ljava/lang/Object;

    return-object p1
.end method


# virtual methods
.method public final clear()V
    .locals 6

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzb()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzd()V

    .line 2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzc()Ljava/util/Map;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 3
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->size()I

    move-result v3

    const/4 v4, 0x3

    const v5, 0x3fffffff    # 1.9999999f

    invoke-static {v3, v4, v5}, Lcom/google/android/gms/internal/ads/zzhcr;->zzc(III)I

    move-result v3

    iput v3, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zzf:I

    .line 4
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iput-object v1, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zze:Ljava/lang/Object;

    iput v2, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zzg:I

    return-void

    .line 5
    :cond_1
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzB()[Ljava/lang/Object;

    move-result-object v0

    iget v3, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zzg:I

    invoke-static {v0, v2, v3, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    .line 6
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzC()[Ljava/lang/Object;

    move-result-object v0

    iget v3, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zzg:I

    invoke-static {v0, v2, v3, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zze:Ljava/lang/Object;

    .line 7
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 8
    instance-of v1, v0, [B

    if-eqz v1, :cond_2

    .line 9
    check-cast v0, [B

    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([BB)V

    goto :goto_0

    .line 10
    :cond_2
    instance-of v1, v0, [S

    if-eqz v1, :cond_3

    .line 11
    check-cast v0, [S

    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([SS)V

    goto :goto_0

    .line 12
    :cond_3
    check-cast v0, [I

    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([II)V

    .line 13
    :goto_0
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzA()[I

    move-result-object v0

    iget v1, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zzg:I

    invoke-static {v0, v2, v1, v2}, Ljava/util/Arrays;->fill([IIII)V

    iput v2, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zzg:I

    return-void
.end method

.method public final containsKey(Ljava/lang/Object;)Z
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzc()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_0
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzgyi;->zzy(Ljava/lang/Object;)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_1

    const/4 p1, 0x0

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public final containsValue(Ljava/lang/Object;)Z
    .locals 3

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzc()Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget v2, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zzg:I

    if-ge v1, v2, :cond_1

    .line 2
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzC()[Ljava/lang/Object;

    move-result-object v2

    aget-object v2, v2, v1

    .line 3
    invoke-static {p1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0

    .line 4
    :cond_2
    invoke-interface {v0, p1}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final entrySet()Ljava/util/Set;
    .locals 2

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzgyd;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/google/android/gms/internal/ads/zzgyd;-><init>(Lcom/google/android/gms/internal/ads/zzgyi;[B)V

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/google/android/gms/internal/ads/zzhai;->zza(Ljava/util/Map;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzc()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 3
    :cond_0
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzgyi;->zzy(Ljava/lang/Object;)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_1

    const/4 p1, 0x0

    return-object p1

    .line 4
    :cond_1
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzC()[Ljava/lang/Object;

    move-result-object v0

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final hashCode()I
    .locals 2

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzgyd;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/google/android/gms/internal/ads/zzgyd;-><init>(Lcom/google/android/gms/internal/ads/zzgyi;[B)V

    .line 2
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public final isEmpty()Z
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final keySet()Ljava/util/Set;
    .locals 2

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzgyf;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/google/android/gms/internal/ads/zzgyf;-><init>(Lcom/google/android/gms/internal/ads/zzgyi;[B)V

    return-object v0
.end method

.method public final put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 1
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzb()Z

    move-result v3

    const/4 v4, 0x4

    const/4 v5, 0x2

    if-eqz v3, :cond_1

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzb()Z

    move-result v3

    const-string v6, "Arrays already allocated"

    invoke-static {v3, v6}, Lcom/google/android/gms/internal/ads/zzgvz;->zzi(ZLjava/lang/Object;)V

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzgyi;->zzf:I

    add-int/lit8 v6, v3, 0x1

    .line 2
    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 3
    invoke-static {v6}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result v7

    int-to-double v8, v7

    double-to-int v8, v8

    if-le v6, v8, :cond_0

    add-int/2addr v7, v7

    if-gtz v7, :cond_0

    const/high16 v7, 0x40000000    # 2.0f

    .line 4
    :cond_0
    invoke-static {v4, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 5
    invoke-static {v6}, Lcom/google/android/gms/internal/ads/zzgyj;->zza(I)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v0, Lcom/google/android/gms/internal/ads/zzgyi;->zze:Ljava/lang/Object;

    add-int/lit8 v6, v6, -0x1

    .line 6
    invoke-direct {v0, v6}, Lcom/google/android/gms/internal/ads/zzgyi;->zzv(I)V

    .line 7
    new-array v6, v3, [I

    iput-object v6, v0, Lcom/google/android/gms/internal/ads/zzgyi;->zza:[I

    .line 8
    new-array v6, v3, [Ljava/lang/Object;

    iput-object v6, v0, Lcom/google/android/gms/internal/ads/zzgyi;->zzb:[Ljava/lang/Object;

    .line 9
    new-array v3, v3, [Ljava/lang/Object;

    iput-object v3, v0, Lcom/google/android/gms/internal/ads/zzgyi;->zzc:[Ljava/lang/Object;

    .line 10
    :cond_1
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzc()Ljava/util/Map;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 11
    invoke-interface {v3, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 12
    :cond_2
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzA()[I

    move-result-object v3

    .line 13
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzB()[Ljava/lang/Object;

    move-result-object v6

    .line 14
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzC()[Ljava/lang/Object;

    move-result-object v7

    iget v8, v0, Lcom/google/android/gms/internal/ads/zzgyi;->zzg:I

    add-int/lit8 v9, v8, 0x1

    .line 15
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzgyu;->zzb(Ljava/lang/Object;)I

    move-result v10

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzw()I

    move-result v11

    and-int v12, v10, v11

    iget-object v13, v0, Lcom/google/android/gms/internal/ads/zzgyi;->zze:Ljava/lang/Object;

    .line 16
    invoke-static {v13}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    .line 17
    invoke-static {v13, v12}, Lcom/google/android/gms/internal/ads/zzgyj;->zzb(Ljava/lang/Object;I)I

    move-result v13

    const/16 v14, 0x20

    if-nez v13, :cond_5

    if-le v9, v11, :cond_4

    add-int/lit8 v3, v11, 0x1

    if-ge v11, v14, :cond_3

    const/16 v16, 0x4

    goto :goto_0

    :cond_3
    move/from16 v16, v5

    :goto_0
    mul-int v3, v3, v16

    .line 34
    invoke-direct {v0, v11, v3, v10, v8}, Lcom/google/android/gms/internal/ads/zzgyi;->zzx(IIII)I

    move-result v11

    :goto_1
    const/16 v19, 0x1

    goto/16 :goto_6

    .line 43
    :cond_4
    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzgyi;->zze:Ljava/lang/Object;

    .line 32
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 33
    invoke-static {v3, v12, v9}, Lcom/google/android/gms/internal/ads/zzgyj;->zzc(Ljava/lang/Object;II)V

    goto :goto_1

    :cond_5
    not-int v12, v11

    and-int v5, v10, v12

    const/16 v17, 0x0

    :goto_2
    add-int/lit8 v13, v13, -0x1

    .line 18
    aget v18, v3, v13

    const/16 v19, 0x1

    and-int v4, v18, v12

    if-ne v4, v5, :cond_7

    .line 19
    aget-object v14, v6, v13

    .line 20
    invoke-static {v1, v14}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_6

    goto :goto_3

    .line 30
    :cond_6
    aget-object v1, v7, v13

    .line 31
    aput-object v2, v7, v13

    return-object v1

    :cond_7
    :goto_3
    and-int v14, v18, v11

    add-int/lit8 v15, v17, 0x1

    if-nez v14, :cond_d

    const/16 v5, 0x9

    if-lt v15, v5, :cond_9

    .line 20
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzw()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    new-instance v4, Ljava/util/LinkedHashMap;

    const/high16 v5, 0x3f800000    # 1.0f

    .line 21
    invoke-direct {v4, v3, v5}, Ljava/util/LinkedHashMap;-><init>(IF)V

    .line 22
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzf()I

    move-result v3

    :goto_4
    if-ltz v3, :cond_8

    .line 23
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzB()[Ljava/lang/Object;

    move-result-object v5

    aget-object v5, v5, v3

    .line 24
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzC()[Ljava/lang/Object;

    move-result-object v6

    aget-object v6, v6, v3

    .line 25
    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzgyi;->zzg(I)I

    move-result v3

    goto :goto_4

    :cond_8
    iput-object v4, v0, Lcom/google/android/gms/internal/ads/zzgyi;->zze:Ljava/lang/Object;

    const/4 v3, 0x0

    iput-object v3, v0, Lcom/google/android/gms/internal/ads/zzgyi;->zza:[I

    iput-object v3, v0, Lcom/google/android/gms/internal/ads/zzgyi;->zzb:[Ljava/lang/Object;

    iput-object v3, v0, Lcom/google/android/gms/internal/ads/zzgyi;->zzc:[Ljava/lang/Object;

    .line 26
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzd()V

    .line 27
    invoke-interface {v4, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    :cond_9
    if-le v9, v11, :cond_b

    add-int/lit8 v3, v11, 0x1

    const/16 v4, 0x20

    if-ge v11, v4, :cond_a

    const/4 v4, 0x4

    goto :goto_5

    :cond_a
    const/4 v4, 0x2

    :goto_5
    mul-int/2addr v4, v3

    .line 28
    invoke-direct {v0, v11, v4, v10, v8}, Lcom/google/android/gms/internal/ads/zzgyi;->zzx(IIII)I

    move-result v11

    goto :goto_6

    :cond_b
    and-int v5, v9, v11

    or-int/2addr v4, v5

    .line 29
    aput v4, v3, v13

    .line 35
    :goto_6
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzA()[I

    move-result-object v3

    array-length v3, v3

    if-le v9, v3, :cond_c

    ushr-int/lit8 v4, v3, 0x1

    move/from16 v13, v19

    .line 36
    invoke-static {v13, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    add-int/2addr v4, v3

    or-int/2addr v4, v13

    const v5, 0x3fffffff    # 1.9999999f

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-eq v4, v3, :cond_c

    .line 37
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzA()[I

    move-result-object v3

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v3

    iput-object v3, v0, Lcom/google/android/gms/internal/ads/zzgyi;->zza:[I

    .line 38
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzB()[Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v0, Lcom/google/android/gms/internal/ads/zzgyi;->zzb:[Ljava/lang/Object;

    .line 39
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzC()[Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v0, Lcom/google/android/gms/internal/ads/zzgyi;->zzc:[Ljava/lang/Object;

    :cond_c
    not-int v3, v11

    and-int/2addr v3, v10

    .line 40
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzA()[I

    move-result-object v4

    aput v3, v4, v8

    .line 41
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzB()[Ljava/lang/Object;

    move-result-object v3

    aput-object v1, v3, v8

    .line 42
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzC()[Ljava/lang/Object;

    move-result-object v1

    aput-object v2, v1, v8

    iput v9, v0, Lcom/google/android/gms/internal/ads/zzgyi;->zzg:I

    .line 43
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzd()V

    const/16 v18, 0x0

    return-object v18

    :cond_d
    const/16 v18, 0x0

    move v13, v14

    move/from16 v17, v15

    const/16 v14, 0x20

    goto/16 :goto_2
.end method

.method public final putAll(Ljava/util/Map;)V
    .locals 2

    .line 1
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 2
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/google/android/gms/internal/ads/zzgyi;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final remove(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzc()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 3
    :cond_0
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzgyi;->zzz(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lcom/google/android/gms/internal/ads/zzgyi;->zzd:Ljava/lang/Object;

    if-ne p1, v0, :cond_1

    const/4 p1, 0x0

    :cond_1
    return-object p1
.end method

.method public final size()I
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzc()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    return v0

    :cond_0
    iget v0, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zzg:I

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zzhai;->zzb(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final values()Ljava/util/Collection;
    .locals 2

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzgyh;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/google/android/gms/internal/ads/zzgyh;-><init>(Lcom/google/android/gms/internal/ads/zzgyi;[B)V

    return-object v0
.end method

.method final zza(I)V
    .locals 2

    const/4 v0, 0x1

    const v1, 0x3fffffff    # 1.9999999f

    .line 1
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzhcr;->zzc(III)I

    move-result p1

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zzf:I

    return-void
.end method

.method final zzb()Z
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zze:Ljava/lang/Object;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method final zzc()Ljava/util/Map;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zze:Ljava/lang/Object;

    instance-of v1, v0, Ljava/util/Map;

    if-eqz v1, :cond_0

    .line 2
    check-cast v0, Ljava/util/Map;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method final zzd()V
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zzf:I

    add-int/lit8 v0, v0, 0x20

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zzf:I

    return-void
.end method

.method final zze(II)V
    .locals 11

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zze:Ljava/lang/Object;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 2
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzA()[I

    move-result-object v1

    .line 3
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzB()[Ljava/lang/Object;

    move-result-object v2

    .line 4
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzC()[Ljava/lang/Object;

    move-result-object v3

    .line 5
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->size()I

    move-result v4

    add-int/lit8 v5, v4, -0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-ge p1, v5, :cond_2

    add-int/lit8 v8, p1, 0x1

    .line 6
    aget-object v9, v2, v5

    .line 7
    aput-object v9, v2, p1

    .line 8
    aget-object v10, v3, v5

    aput-object v10, v3, p1

    .line 9
    aput-object v7, v2, v5

    .line 10
    aput-object v7, v3, v5

    .line 11
    aget v2, v1, v5

    aput v2, v1, p1

    .line 12
    aput v6, v1, v5

    .line 13
    invoke-static {v9}, Lcom/google/android/gms/internal/ads/zzgyu;->zzb(Ljava/lang/Object;)I

    move-result p1

    and-int/2addr p1, p2

    .line 14
    invoke-static {v0, p1}, Lcom/google/android/gms/internal/ads/zzgyj;->zzb(Ljava/lang/Object;I)I

    move-result v2

    if-eq v2, v4, :cond_1

    :goto_0
    add-int/lit8 v2, v2, -0x1

    .line 15
    aget p1, v1, v2

    and-int v0, p1, p2

    if-eq v0, v4, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    not-int v0, p2

    and-int/2addr p1, v0

    and-int/2addr p2, v8

    or-int/2addr p1, p2

    .line 16
    aput p1, v1, v2

    return-void

    .line 17
    :cond_1
    invoke-static {v0, p1, v8}, Lcom/google/android/gms/internal/ads/zzgyj;->zzc(Ljava/lang/Object;II)V

    return-void

    .line 18
    :cond_2
    aput-object v7, v2, p1

    .line 19
    aput-object v7, v3, p1

    .line 20
    aput v6, v1, p1

    return-void
.end method

.method final zzf()I
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method final zzg(I)I
    .locals 1

    add-int/lit8 p1, p1, 0x1

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zzg:I

    if-ge p1, v0, :cond_0

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method final synthetic zzh()I
    .locals 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzw()I

    move-result v0

    return v0
.end method

.method final synthetic zzi(Ljava/lang/Object;)I
    .locals 0

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzgyi;->zzy(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method final synthetic zzj(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzgyi;->zzz(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method final synthetic zzk()Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zze:Ljava/lang/Object;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method final synthetic zzl()[I
    .locals 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzA()[I

    move-result-object v0

    return-object v0
.end method

.method final synthetic zzm()[Ljava/lang/Object;
    .locals 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzB()[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method final synthetic zzn()[Ljava/lang/Object;
    .locals 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzC()[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method final synthetic zzo(I)Ljava/lang/Object;
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzB()[Ljava/lang/Object;

    move-result-object v0

    aget-object p1, v0, p1

    return-object p1
.end method

.method final synthetic zzp(I)Ljava/lang/Object;
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzC()[Ljava/lang/Object;

    move-result-object v0

    aget-object p1, v0, p1

    return-object p1
.end method

.method final synthetic zzq(ILjava/lang/Object;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzgyi;->zzC()[Ljava/lang/Object;

    move-result-object v0

    aput-object p2, v0, p1

    return-void
.end method

.method final synthetic zzs()I
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zzf:I

    return v0
.end method

.method final synthetic zzt()I
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zzg:I

    return v0
.end method

.method final synthetic zzu(I)V
    .locals 0

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzgyi;->zzg:I

    return-void
.end method
