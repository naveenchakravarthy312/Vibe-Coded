.class public final Lcom/google/android/gms/internal/ads/zzaph;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzaoh;


# static fields
.field static final zza:Ljava/util/regex/Pattern;

.field static final zzb:Ljava/util/regex/Pattern;

.field private static final zzc:Ljava/util/regex/Pattern;

.field private static final zzd:Ljava/util/regex/Pattern;

.field private static final zze:Ljava/util/regex/Pattern;

.field private static final zzf:Ljava/util/regex/Pattern;

.field private static final zzg:Ljava/util/regex/Pattern;

.field private static final zzh:Lcom/google/android/gms/internal/ads/zzapf;


# instance fields
.field private final zzi:Lorg/xmlpull/v1/XmlPullParserFactory;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-string v0, "^([0-9][0-9]+):([0-9][0-9]):([0-9][0-9])(?:(\\.[0-9]+)|:([0-9][0-9])(?:\\.([0-9]+))?)?$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzaph;->zzc:Ljava/util/regex/Pattern;

    const-string v0, "^([0-9]+(?:\\.[0-9]+)?)(h|m|s|ms|f|t)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzaph;->zzd:Ljava/util/regex/Pattern;

    const-string v0, "^(([0-9]*.)?[0-9]+)(px|em|%)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzaph;->zze:Ljava/util/regex/Pattern;

    const-string v0, "^([-+]?\\d+\\.?\\d*?)%$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzaph;->zza:Ljava/util/regex/Pattern;

    const-string v0, "^([-+]?\\d+\\.?\\d*?)% ([-+]?\\d+\\.?\\d*?)%$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzaph;->zzb:Ljava/util/regex/Pattern;

    const-string v0, "^([-+]?\\d+\\.?\\d*?)px ([-+]?\\d+\\.?\\d*?)px$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzaph;->zzf:Ljava/util/regex/Pattern;

    const-string v0, "^(\\d+) (\\d+)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzaph;->zzg:Ljava/util/regex/Pattern;

    new-instance v0, Lcom/google/android/gms/internal/ads/zzapf;

    const/high16 v1, 0x41f00000    # 30.0f

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/google/android/gms/internal/ads/zzapf;-><init>(FII)V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzaph;->zzh:Lcom/google/android/gms/internal/ads/zzapf;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    :try_start_0
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzaph;->zzi:Lorg/xmlpull/v1/XmlPullParserFactory;

    const/4 v1, 0x1

    .line 2
    invoke-virtual {v0, v1}, Lorg/xmlpull/v1/XmlPullParserFactory;->setNamespaceAware(Z)V
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 3
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Couldn\'t create XmlPullParserFactory instance"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static zzc(Ljava/lang/String;)[Ljava/lang/String;
    .locals 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 2
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/String;

    return-object p0

    :cond_0
    sget-object v0, Lcom/google/android/gms/internal/ads/zzfq;->zza:Ljava/lang/String;

    const-string v0, "\\s+"

    const/4 v1, -0x1

    .line 3
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static zzd(Lorg/xmlpull/v1/XmlPullParser;Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;
    .locals 17

    move-object/from16 v1, p0

    .line 1
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v2

    const/4 v3, 0x0

    move-object/from16 v0, p1

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_24

    .line 2
    invoke-interface {v1, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v5

    .line 3
    invoke-interface {v1, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v7

    const/4 v8, 0x5

    const/4 v9, 0x4

    const/4 v10, -0x1

    const/4 v11, 0x3

    const/4 v12, 0x2

    const/4 v13, 0x1

    sparse-switch v7, :sswitch_data_0

    goto/16 :goto_1

    .line 59
    :sswitch_0
    const-string v7, "multiRowAlign"

    .line 3
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/16 v6, 0x8

    goto/16 :goto_2

    :sswitch_1
    const-string v7, "displayAlign"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/16 v6, 0x11

    goto/16 :goto_2

    :sswitch_2
    const-string v7, "backgroundColor"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    move v6, v13

    goto/16 :goto_2

    :sswitch_3
    const-string v7, "rubyPosition"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/16 v6, 0xb

    goto/16 :goto_2

    :sswitch_4
    const-string v7, "textEmphasis"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/16 v6, 0xd

    goto/16 :goto_2

    :sswitch_5
    const-string v7, "fontSize"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    move v6, v9

    goto/16 :goto_2

    :sswitch_6
    const-string v7, "textCombine"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/16 v6, 0x9

    goto/16 :goto_2

    :sswitch_7
    const-string v7, "shear"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/16 v6, 0xe

    goto/16 :goto_2

    :sswitch_8
    const-string v7, "color"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    move v6, v12

    goto/16 :goto_2

    :sswitch_9
    const-string v7, "ruby"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/16 v6, 0xa

    goto :goto_2

    :sswitch_a
    const-string v7, "id"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    move v6, v3

    goto :goto_2

    :sswitch_b
    const-string v7, "fontWeight"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    move v6, v8

    goto :goto_2

    :sswitch_c
    const-string v7, "textDecoration"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/16 v6, 0xc

    goto :goto_2

    :sswitch_d
    const-string v7, "origin"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/16 v6, 0xf

    goto :goto_2

    :sswitch_e
    const-string v7, "textAlign"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/4 v6, 0x7

    goto :goto_2

    :sswitch_f
    const-string v7, "fontFamily"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    move v6, v11

    goto :goto_2

    :sswitch_10
    const-string v7, "extent"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/16 v6, 0x10

    goto :goto_2

    :sswitch_11
    const-string v7, "fontStyle"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/4 v6, 0x6

    goto :goto_2

    :cond_0
    :goto_1
    move v6, v10

    :goto_2
    const/4 v7, 0x0

    const-string v14, "TtmlParser"

    packed-switch v6, :pswitch_data_0

    goto/16 :goto_c

    :pswitch_0
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v0

    .line 4
    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzapk;->zzO(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzapk;

    goto/16 :goto_c

    :pswitch_1
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v0

    .line 5
    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzapk;->zzM(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzapk;

    goto/16 :goto_c

    :pswitch_2
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v0

    .line 6
    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzapk;->zzK(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzapk;

    goto/16 :goto_c

    :pswitch_3
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v6

    sget-object v0, Lcom/google/android/gms/internal/ads/zzaph;->zza:Ljava/util/regex/Pattern;

    .line 7
    invoke-virtual {v0, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 8
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v8

    const v9, 0x7f7fffff    # Float.MAX_VALUE

    if-nez v8, :cond_1

    .line 9
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "Invalid value for shear: "

    invoke-virtual {v5, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/google/android/gms/internal/ads/zzeh;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 10
    :cond_1
    :try_start_0
    invoke-virtual {v0, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    move-object v7, v0

    check-cast v7, Ljava/lang/String;

    .line 11
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    const/high16 v7, -0x3d380000    # -100.0f

    .line 12
    invoke-static {v7, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/high16 v7, 0x42c80000    # 100.0f

    .line 13
    invoke-static {v7, v0}, Ljava/lang/Math;->min(FF)F

    move-result v9

    goto :goto_3

    .line 14
    :cond_2
    throw v7
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    .line 15
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "Failed to parse shear: "

    invoke-virtual {v7, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v14, v5, v0}, Lcom/google/android/gms/internal/ads/zzeh;->zzd(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 16
    :goto_3
    invoke-virtual {v6, v9}, Lcom/google/android/gms/internal/ads/zzapk;->zzp(F)Lcom/google/android/gms/internal/ads/zzapk;

    move-object v0, v6

    goto/16 :goto_c

    .line 13
    :pswitch_4
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v0

    .line 17
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzapd;->zza(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzapd;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzapk;->zzF(Lcom/google/android/gms/internal/ads/zzapd;)Lcom/google/android/gms/internal/ads/zzapk;

    goto/16 :goto_c

    .line 18
    :pswitch_5
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzgvh;->zza(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    sparse-switch v6, :sswitch_data_1

    goto :goto_4

    .line 22
    :sswitch_12
    const-string v6, "linethrough"

    .line 18
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    move v10, v3

    goto :goto_4

    :sswitch_13
    const-string v6, "nolinethrough"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    move v10, v13

    goto :goto_4

    :sswitch_14
    const-string v6, "underline"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    move v10, v12

    goto :goto_4

    :sswitch_15
    const-string v6, "nounderline"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    move v10, v11

    :cond_3
    :goto_4
    if-eqz v10, :cond_7

    if-eq v10, v13, :cond_6

    if-eq v10, v12, :cond_5

    if-eq v10, v11, :cond_4

    goto/16 :goto_c

    :cond_4
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v0

    .line 19
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzapk;->zze(Z)Lcom/google/android/gms/internal/ads/zzapk;

    goto/16 :goto_c

    :cond_5
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v0

    .line 20
    invoke-virtual {v0, v13}, Lcom/google/android/gms/internal/ads/zzapk;->zze(Z)Lcom/google/android/gms/internal/ads/zzapk;

    goto/16 :goto_c

    :cond_6
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v0

    .line 21
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzapk;->zzc(Z)Lcom/google/android/gms/internal/ads/zzapk;

    goto/16 :goto_c

    :cond_7
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v0

    .line 22
    invoke-virtual {v0, v13}, Lcom/google/android/gms/internal/ads/zzapk;->zzc(Z)Lcom/google/android/gms/internal/ads/zzapk;

    goto/16 :goto_c

    .line 23
    :pswitch_6
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzgvh;->zza(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    const v7, -0x5305c081

    if-eq v6, v7, :cond_9

    const v7, 0x58705dc

    if-eq v6, v7, :cond_8

    goto :goto_5

    .line 25
    :cond_8
    const-string v6, "after"

    .line 23
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a

    move v10, v13

    goto :goto_5

    :cond_9
    const-string v6, "before"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a

    move v10, v3

    :cond_a
    :goto_5
    if-eqz v10, :cond_c

    if-eq v10, v13, :cond_b

    goto/16 :goto_c

    :cond_b
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v0

    .line 24
    invoke-virtual {v0, v12}, Lcom/google/android/gms/internal/ads/zzapk;->zzw(I)Lcom/google/android/gms/internal/ads/zzapk;

    goto/16 :goto_c

    :cond_c
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v0

    .line 25
    invoke-virtual {v0, v13}, Lcom/google/android/gms/internal/ads/zzapk;->zzw(I)Lcom/google/android/gms/internal/ads/zzapk;

    goto/16 :goto_c

    .line 26
    :pswitch_7
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzgvh;->zza(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    sparse-switch v6, :sswitch_data_2

    goto :goto_6

    .line 30
    :sswitch_16
    const-string v6, "text"

    .line 26
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d

    move v10, v11

    goto :goto_6

    :sswitch_17
    const-string v6, "base"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d

    move v10, v13

    goto :goto_6

    :sswitch_18
    const-string v6, "textContainer"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d

    move v10, v9

    goto :goto_6

    :sswitch_19
    const-string v6, "delimiter"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d

    move v10, v8

    goto :goto_6

    :sswitch_1a
    const-string v6, "container"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d

    move v10, v3

    goto :goto_6

    :sswitch_1b
    const-string v6, "baseContainer"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d

    move v10, v12

    :cond_d
    :goto_6
    if-eqz v10, :cond_11

    if-eq v10, v13, :cond_10

    if-eq v10, v12, :cond_10

    if-eq v10, v11, :cond_f

    if-eq v10, v9, :cond_f

    if-eq v10, v8, :cond_e

    goto/16 :goto_c

    :cond_e
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v0

    .line 27
    invoke-virtual {v0, v9}, Lcom/google/android/gms/internal/ads/zzapk;->zzu(I)Lcom/google/android/gms/internal/ads/zzapk;

    goto/16 :goto_c

    :cond_f
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v0

    .line 28
    invoke-virtual {v0, v11}, Lcom/google/android/gms/internal/ads/zzapk;->zzu(I)Lcom/google/android/gms/internal/ads/zzapk;

    goto/16 :goto_c

    :cond_10
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v0

    .line 29
    invoke-virtual {v0, v12}, Lcom/google/android/gms/internal/ads/zzapk;->zzu(I)Lcom/google/android/gms/internal/ads/zzapk;

    goto/16 :goto_c

    :cond_11
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v0

    .line 30
    invoke-virtual {v0, v13}, Lcom/google/android/gms/internal/ads/zzapk;->zzu(I)Lcom/google/android/gms/internal/ads/zzapk;

    goto/16 :goto_c

    .line 31
    :pswitch_8
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzgvh;->zza(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    const v7, 0x179a1

    if-eq v6, v7, :cond_13

    const v7, 0x33af38

    if-eq v6, v7, :cond_12

    goto :goto_7

    .line 33
    :cond_12
    const-string v6, "none"

    .line 31
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_14

    move v10, v3

    goto :goto_7

    :cond_13
    const-string v6, "all"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_14

    move v10, v13

    :cond_14
    :goto_7
    if-eqz v10, :cond_16

    if-eq v10, v13, :cond_15

    goto/16 :goto_c

    :cond_15
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v0

    .line 32
    invoke-virtual {v0, v13}, Lcom/google/android/gms/internal/ads/zzapk;->zzD(Z)Lcom/google/android/gms/internal/ads/zzapk;

    goto/16 :goto_c

    :cond_16
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v0

    .line 33
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzapk;->zzD(Z)Lcom/google/android/gms/internal/ads/zzapk;

    goto/16 :goto_c

    .line 31
    :pswitch_9
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v0

    .line 34
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzaph;->zzf(Ljava/lang/String;)Landroid/text/Layout$Alignment;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzapk;->zzB(Landroid/text/Layout$Alignment;)Lcom/google/android/gms/internal/ads/zzapk;

    goto/16 :goto_c

    :pswitch_a
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v0

    .line 35
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzaph;->zzf(Ljava/lang/String;)Landroid/text/Layout$Alignment;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzapk;->zzz(Landroid/text/Layout$Alignment;)Lcom/google/android/gms/internal/ads/zzapk;

    goto/16 :goto_c

    :pswitch_b
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v0

    const-string v6, "italic"

    .line 36
    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzapk;->zzg(Z)Lcom/google/android/gms/internal/ads/zzapk;

    goto/16 :goto_c

    :pswitch_c
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v0

    const-string v6, "bold"

    .line 37
    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzapk;->zzf(Z)Lcom/google/android/gms/internal/ads/zzapk;

    goto/16 :goto_c

    .line 56
    :pswitch_d
    :try_start_1
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v0

    const-string v6, "\\s+"

    const-string v8, "Invalid number of entries for fontSize: "

    const-string v9, "."

    const-string v15, "Invalid expression for fontSize: \'"

    const-string v3, "\'."

    move-object/from16 p1, v7

    const-string v7, "Invalid unit for fontSize: \'"

    .line 38
    sget-object v16, Lcom/google/android/gms/internal/ads/zzfq;->zza:Ljava/lang/String;

    .line 39
    invoke-virtual {v5, v6, v10}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v6

    .line 40
    array-length v10, v6

    if-ne v10, v13, :cond_17

    sget-object v6, Lcom/google/android/gms/internal/ads/zzaph;->zze:Ljava/util/regex/Pattern;

    .line 44
    invoke-virtual {v6, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    goto :goto_8

    :cond_17
    if-ne v10, v12, :cond_22

    .line 48
    sget-object v8, Lcom/google/android/gms/internal/ads/zzaph;->zze:Ljava/util/regex/Pattern;

    .line 41
    aget-object v6, v6, v13

    invoke-virtual {v8, v6}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    const-string v8, "Multiple values in fontSize attribute. Picking the second value for vertical font size and ignoring the first."

    .line 42
    invoke-static {v14, v8}, Lcom/google/android/gms/internal/ads/zzeh;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    :goto_8
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->matches()Z

    move-result v8

    if-eqz v8, :cond_21

    .line 46
    invoke-virtual {v6, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_20

    move-object v9, v8

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v9
    :try_end_1
    .catch Lcom/google/android/gms/internal/ads/zzaod; {:try_start_1 .. :try_end_1} :catch_1

    const/16 v10, 0x25

    if-eq v9, v10, :cond_1a

    const/16 v10, 0xca8

    if-eq v9, v10, :cond_19

    const/16 v10, 0xe08

    if-eq v9, v10, :cond_18

    goto :goto_9

    .line 48
    :cond_18
    const-string v9, "px"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1b

    const/4 v10, 0x0

    goto :goto_a

    :cond_19
    const-string v9, "em"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1b

    move v10, v13

    goto :goto_a

    :cond_1a
    const-string v9, "%"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1b

    move v10, v12

    goto :goto_a

    :cond_1b
    :goto_9
    const/4 v10, -0x1

    :goto_a
    if-eqz v10, :cond_1e

    if-eq v10, v13, :cond_1d

    if-ne v10, v12, :cond_1c

    .line 47
    :try_start_2
    invoke-virtual {v0, v11}, Lcom/google/android/gms/internal/ads/zzapk;->zzH(I)Lcom/google/android/gms/internal/ads/zzapk;

    goto :goto_b

    .line 53
    :cond_1c
    new-instance v6, Lcom/google/android/gms/internal/ads/zzaod;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    add-int/lit8 v9, v9, 0x1e

    new-instance v10, Ljava/lang/StringBuilder;

    .line 52
    invoke-direct {v10, v9}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v6, v3}, Lcom/google/android/gms/internal/ads/zzaod;-><init>(Ljava/lang/String;)V

    throw v6

    .line 48
    :cond_1d
    invoke-virtual {v0, v12}, Lcom/google/android/gms/internal/ads/zzapk;->zzH(I)Lcom/google/android/gms/internal/ads/zzapk;

    goto :goto_b

    .line 49
    :cond_1e
    invoke-virtual {v0, v13}, Lcom/google/android/gms/internal/ads/zzapk;->zzH(I)Lcom/google/android/gms/internal/ads/zzapk;

    .line 50
    :goto_b
    invoke-virtual {v6, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1f

    move-object v6, v3

    check-cast v6, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzapk;->zzG(F)Lcom/google/android/gms/internal/ads/zzapk;

    goto/16 :goto_c

    .line 51
    :cond_1f
    throw p1

    .line 53
    :cond_20
    throw p1

    .line 55
    :cond_21
    new-instance v6, Lcom/google/android/gms/internal/ads/zzaod;

    .line 54
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    add-int/lit8 v7, v7, 0x24

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v7}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v6, v3}, Lcom/google/android/gms/internal/ads/zzaod;-><init>(Ljava/lang/String;)V

    throw v6

    .line 51
    :cond_22
    new-instance v3, Lcom/google/android/gms/internal/ads/zzaod;

    .line 43
    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, 0x29

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v6}, Lcom/google/android/gms/internal/ads/zzaod;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_2
    .catch Lcom/google/android/gms/internal/ads/zzaod; {:try_start_2 .. :try_end_2} :catch_1

    .line 55
    :catch_1
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "Failed parsing fontSize value: "

    invoke-virtual {v5, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v14, v3}, Lcom/google/android/gms/internal/ads/zzeh;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_c

    .line 37
    :pswitch_e
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v0

    .line 56
    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzapk;->zzi(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzapk;

    goto :goto_c

    .line 62
    :pswitch_f
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v0

    .line 57
    :try_start_3
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzds;->zza(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzapk;->zzk(I)Lcom/google/android/gms/internal/ads/zzapk;
    :try_end_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_c

    .line 58
    :catch_2
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "Failed parsing color value: "

    invoke-virtual {v5, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v14, v3}, Lcom/google/android/gms/internal/ads/zzeh;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_c

    .line 57
    :pswitch_10
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v0

    .line 59
    :try_start_4
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzds;->zza(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzapk;->zzn(I)Lcom/google/android/gms/internal/ads/zzapk;
    :try_end_4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_c

    .line 60
    :catch_3
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "Failed parsing background value: "

    invoke-virtual {v5, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v14, v3}, Lcom/google/android/gms/internal/ads/zzeh;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_c

    .line 61
    :pswitch_11
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v6, "style"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_23

    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v0

    .line 62
    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzapk;->zzs(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzapk;

    :cond_23
    :goto_c
    add-int/lit8 v4, v4, 0x1

    const/4 v3, 0x0

    goto/16 :goto_0

    :cond_24
    return-object v0

    :sswitch_data_0
    .sparse-switch
        -0x5c71855e -> :sswitch_11
        -0x4cd540d6 -> :sswitch_10
        -0x48ff636d -> :sswitch_f
        -0x3f826a28 -> :sswitch_e
        -0x3c1e50da -> :sswitch_d
        -0x3468fa43 -> :sswitch_c
        -0x2bc67c59 -> :sswitch_b
        0xd1b -> :sswitch_a
        0x3595da -> :sswitch_9
        0x5a72f63 -> :sswitch_8
        0x6855ce1 -> :sswitch_7
        0x6909352 -> :sswitch_6
        0x15caa0f0 -> :sswitch_5
        0x36e741c9 -> :sswitch_4
        0x42841923 -> :sswitch_3
        0x4cb7f6d5 -> :sswitch_2
        0x5e9cb763 -> :sswitch_1
        0x6899f5a4 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :sswitch_data_1
    .sparse-switch
        -0x57195dd5 -> :sswitch_15
        -0x3d363934 -> :sswitch_14
        0x36723ff0 -> :sswitch_13
        0x641ec051 -> :sswitch_12
    .end sparse-switch

    :sswitch_data_2
    .sparse-switch
        -0x24de7f50 -> :sswitch_1b
        -0x187eb37f -> :sswitch_1a
        -0xeee99f9 -> :sswitch_19
        -0x81c562c -> :sswitch_18
        0x2e06d1 -> :sswitch_17
        0x36452d -> :sswitch_16
    .end sparse-switch
.end method

.method private static zze(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;
    .locals 0

    if-nez p0, :cond_0

    new-instance p0, Lcom/google/android/gms/internal/ads/zzapk;

    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzapk;-><init>()V

    :cond_0
    return-object p0
.end method

.method private static zzf(Ljava/lang/String;)Landroid/text/Layout$Alignment;
    .locals 5

    .line 1
    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zzgvh;->zza(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "start"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v4

    goto :goto_1

    :sswitch_1
    const-string v0, "right"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v3

    goto :goto_1

    :sswitch_2
    const-string v0, "left"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :sswitch_3
    const-string v0, "end"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v2

    goto :goto_1

    :sswitch_4
    const-string v0, "center"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v1

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p0, -0x1

    :goto_1
    if-eqz p0, :cond_3

    if-eq p0, v4, :cond_3

    if-eq p0, v3, :cond_2

    if-eq p0, v2, :cond_2

    if-eq p0, v1, :cond_1

    const/4 p0, 0x0

    return-object p0

    :cond_1
    sget-object p0, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    return-object p0

    :cond_2
    sget-object p0, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    return-object p0

    :cond_3
    sget-object p0, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x514d33ab -> :sswitch_4
        0x188db -> :sswitch_3
        0x32a007 -> :sswitch_2
        0x677c21c -> :sswitch_1
        0x68ac462 -> :sswitch_0
    .end sparse-switch
.end method

.method private static zzg(Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzapf;)J
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzaod;
        }
    .end annotation

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/ads/zzaph;->zzc:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 2
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    const-wide v2, 0x412e848000000000L    # 1000000.0

    const/4 v4, 0x5

    const/4 v5, 0x4

    const/4 v6, 0x3

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-eqz v1, :cond_3

    .line 3
    invoke-virtual {v0, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    .line 17
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3
    move-object v1, p0

    check-cast v1, Ljava/lang/String;

    .line 4
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    const-wide/16 v10, 0xe10

    mul-long/2addr v8, v10

    .line 5
    invoke-virtual {v0, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    .line 16
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    long-to-double v7, v8

    .line 5
    move-object v1, p0

    check-cast v1, Ljava/lang/String;

    .line 6
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9

    const-wide/16 v11, 0x3c

    mul-long/2addr v9, v11

    .line 7
    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    .line 15
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    long-to-double v9, v9

    add-double/2addr v7, v9

    .line 7
    move-object v1, p0

    check-cast v1, Ljava/lang/String;

    .line 8
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9

    long-to-double v9, v9

    .line 9
    invoke-virtual {v0, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    const-wide/16 v5, 0x0

    if-eqz p0, :cond_0

    .line 10
    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v11

    goto :goto_0

    :cond_0
    move-wide v11, v5

    :goto_0
    add-double/2addr v7, v9

    .line 11
    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 12
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9

    long-to-float p0, v9

    iget v1, p1, Lcom/google/android/gms/internal/ads/zzapf;->zza:F

    div-float/2addr p0, v1

    float-to-double v9, p0

    goto :goto_1

    :cond_1
    move-wide v9, v5

    :goto_1
    add-double/2addr v7, v11

    const/4 p0, 0x6

    .line 13
    invoke-virtual {v0, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 14
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    long-to-double v0, v0

    iget p0, p1, Lcom/google/android/gms/internal/ads/zzapf;->zzb:I

    int-to-double v4, p0

    iget p0, p1, Lcom/google/android/gms/internal/ads/zzapf;->zza:F

    float-to-double p0, p0

    div-double/2addr v0, v4

    div-double v5, v0, p0

    :cond_2
    add-double/2addr v7, v9

    add-double/2addr v7, v5

    mul-double/2addr v7, v2

    double-to-long p0, v7

    return-wide p0

    :cond_3
    sget-object v0, Lcom/google/android/gms/internal/ads/zzaph;->zzd:Ljava/util/regex/Pattern;

    .line 18
    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 19
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_10

    .line 20
    invoke-virtual {v0, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    .line 26
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    move-object v1, p0

    check-cast v1, Ljava/lang/String;

    .line 21
    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v9

    .line 22
    invoke-virtual {v0, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    .line 25
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    move-object v0, p0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0x66

    if-eq v0, v1, :cond_9

    const/16 v1, 0x68

    if-eq v0, v1, :cond_8

    const/16 v1, 0x6d

    if-eq v0, v1, :cond_7

    const/16 v1, 0xda6

    if-eq v0, v1, :cond_6

    const/16 v1, 0x73

    if-eq v0, v1, :cond_5

    const/16 v1, 0x74

    if-eq v0, v1, :cond_4

    goto :goto_2

    .line 23
    :cond_4
    const-string v0, "t"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    move v7, v4

    goto :goto_3

    :cond_5
    const-string v0, "s"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    goto :goto_3

    :cond_6
    const-string v0, "ms"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    move v7, v6

    goto :goto_3

    :cond_7
    const-string v0, "m"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    move v7, v8

    goto :goto_3

    :cond_8
    const-string v0, "h"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    const/4 v7, 0x0

    goto :goto_3

    :cond_9
    const-string v0, "f"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    move v7, v5

    goto :goto_3

    :cond_a
    :goto_2
    const/4 v7, -0x1

    :goto_3
    if-eqz v7, :cond_f

    if-eq v7, v8, :cond_e

    if-eq v7, v6, :cond_d

    if-eq v7, v5, :cond_c

    if-eq v7, v4, :cond_b

    goto :goto_6

    :cond_b
    iget p0, p1, Lcom/google/android/gms/internal/ads/zzapf;->zzc:I

    int-to-double p0, p0

    goto :goto_4

    .line 24
    :cond_c
    iget p0, p1, Lcom/google/android/gms/internal/ads/zzapf;->zza:F

    float-to-double p0, p0

    goto :goto_4

    :cond_d
    const-wide p0, 0x408f400000000000L    # 1000.0

    :goto_4
    div-double/2addr v9, p0

    goto :goto_6

    :cond_e
    const-wide/high16 p0, 0x404e000000000000L    # 60.0

    goto :goto_5

    :cond_f
    const-wide p0, 0x40ac200000000000L    # 3600.0

    :goto_5
    mul-double/2addr v9, p0

    :goto_6
    mul-double/2addr v9, v2

    double-to-long p0, v9

    return-wide p0

    .line 15
    :cond_10
    new-instance p1, Lcom/google/android/gms/internal/ads/zzaod;

    .line 27
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "Malformed time expression: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/google/android/gms/internal/ads/zzaod;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final zza([BIILcom/google/android/gms/internal/ads/zzaog;Lcom/google/android/gms/internal/ads/zzdu;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2, p3}, Lcom/google/android/gms/internal/ads/zzaph;->zzb([BII)Lcom/google/android/gms/internal/ads/zzaoc;

    move-result-object p1

    .line 2
    invoke-static {p1, p4, p5}, Lcom/google/android/gms/internal/ads/zzaob;->zza(Lcom/google/android/gms/internal/ads/zzaoc;Lcom/google/android/gms/internal/ads/zzaog;Lcom/google/android/gms/internal/ads/zzdu;)V

    return-void
.end method

.method public final zzb([BII)Lcom/google/android/gms/internal/ads/zzaoc;
    .locals 45

    .line 1
    const-string v1, ""

    const-string v2, "http://www.w3.org/ns/ttml#parameter"

    const-string v3, "Ignoring unsupported tag: "

    move-object/from16 v4, p0

    :try_start_0
    iget-object v0, v4, Lcom/google/android/gms/internal/ads/zzaph;->zzi:Lorg/xmlpull/v1/XmlPullParserFactory;

    invoke-virtual {v0}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v5

    new-instance v6, Ljava/util/HashMap;

    .line 2
    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    new-instance v7, Ljava/util/HashMap;

    .line 3
    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    new-instance v8, Ljava/util/HashMap;

    .line 4
    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    new-instance v9, Lcom/google/android/gms/internal/ads/zzapi;

    const-string v10, ""

    const v11, -0x800001

    const/high16 v13, -0x80000000

    move v12, v11

    move v14, v13

    move v15, v11

    move/from16 v16, v11

    move/from16 v17, v13

    move/from16 v18, v11

    move/from16 v19, v13

    invoke-direct/range {v9 .. v19}, Lcom/google/android/gms/internal/ads/zzapi;-><init>(Ljava/lang/String;FFIIFFIFI)V

    .line 5
    invoke-interface {v7, v1, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/io/ByteArrayInputStream;

    move-object/from16 v9, p1

    move/from16 v10, p2

    move/from16 v11, p3

    .line 6
    invoke-direct {v0, v9, v10, v11}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    const/4 v9, 0x0

    .line 7
    invoke-interface {v5, v0, v9}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    new-instance v10, Ljava/util/ArrayDeque;

    .line 8
    invoke-direct {v10}, Ljava/util/ArrayDeque;-><init>()V

    .line 9
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    sget-object v11, Lcom/google/android/gms/internal/ads/zzaph;->zzh:Lcom/google/android/gms/internal/ads/zzapf;

    move-object v14, v9

    move-object/from16 v17, v14

    move-object/from16 v16, v11

    const/4 v15, 0x0

    const/16 v18, 0xf

    :goto_0
    const/4 v12, 0x1

    if-eq v0, v12, :cond_5a

    .line 10
    invoke-virtual {v10}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v19

    const/16 p2, 0x0

    move-object/from16 v13, v19

    check-cast v13, Lcom/google/android/gms/internal/ads/zzape;

    move-object/from16 p3, v9

    const/4 v9, 0x2

    if-nez v15, :cond_57

    move/from16 v20, v12

    .line 11
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v12
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_f
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_e

    move-object/from16 v21, v1

    const-string v1, "tt"

    if-ne v0, v9, :cond_52

    :try_start_1
    invoke-virtual {v1, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1 .. :try_end_1} :catch_f
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_e

    const/high16 v22, 0x3f800000    # 1.0f

    const-string v9, "TtmlParser"

    if-eqz v0, :cond_f

    :try_start_2
    const-string v0, "frameRate"

    .line 12
    invoke-interface {v5, v2, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 13
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    goto :goto_1

    :cond_0
    const/16 v0, 0x1e

    :goto_1
    const-string v4, "frameRateMultiplier"

    .line 14
    invoke-interface {v5, v2, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_2

    move-object/from16 v24, v14

    const-string v14, " "

    .line 15
    sget-object v16, Lcom/google/android/gms/internal/ads/zzfq;->zza:Ljava/lang/String;

    move/from16 v25, v15

    const/4 v15, -0x1

    .line 16
    invoke-virtual {v4, v14, v15}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    .line 17
    array-length v14, v4

    const/4 v15, 0x2

    if-ne v14, v15, :cond_1

    move/from16 v14, v20

    goto :goto_2

    :cond_1
    move/from16 v14, p2

    :goto_2
    const-string v15, "frameRateMultiplier doesn\'t have 2 parts"

    invoke-static {v14, v15}, Lcom/google/android/gms/internal/ads/zzgvz;->zzb(ZLjava/lang/Object;)V

    .line 18
    aget-object v14, v4, p2

    invoke-static {v14}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    int-to-float v14, v14

    .line 19
    aget-object v4, v4, v20

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v14, v4

    goto :goto_3

    :cond_2
    move-object/from16 v24, v14

    move/from16 v25, v15

    move/from16 v14, v22

    .line 20
    :goto_3
    iget v4, v11, Lcom/google/android/gms/internal/ads/zzapf;->zzb:I

    const-string v15, "subFrameRate"

    .line 21
    invoke-interface {v5, v2, v15}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    if-eqz v15, :cond_3

    .line 22
    invoke-static {v15}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 23
    :cond_3
    iget v15, v11, Lcom/google/android/gms/internal/ads/zzapf;->zzc:I

    move-object/from16 v26, v11

    const-string v11, "tickRate"

    .line 24
    invoke-interface {v5, v2, v11}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_4

    .line 25
    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v15

    :cond_4
    new-instance v11, Lcom/google/android/gms/internal/ads/zzapf;

    int-to-float v0, v0

    mul-float/2addr v0, v14

    invoke-direct {v11, v0, v4, v15}, Lcom/google/android/gms/internal/ads/zzapf;-><init>(FII)V

    const-string v0, "cellResolution"

    const-string v4, "Ignoring malformed cell resolution: "

    .line 26
    invoke-interface {v5, v2, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_5

    :goto_4
    move-object/from16 v27, v2

    move-object/from16 v16, v11

    :goto_5
    const/16 v18, 0xf

    goto/16 :goto_8

    .line 41
    :cond_5
    sget-object v14, Lcom/google/android/gms/internal/ads/zzaph;->zzg:Ljava/util/regex/Pattern;

    .line 27
    invoke-virtual {v14, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v14

    .line 28
    invoke-virtual {v14}, Ljava/util/regex/Matcher;->matches()Z

    move-result v15

    if-nez v15, :cond_6

    invoke-virtual {v4, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 29
    invoke-static {v9, v0}, Lcom/google/android/gms/internal/ads/zzeh;->zzc(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2 .. :try_end_2} :catch_f
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_e

    goto :goto_4

    :cond_6
    move/from16 v15, v20

    .line 30
    :try_start_3
    invoke-virtual {v14, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v16

    if-eqz v16, :cond_a

    move-object/from16 v15, v16

    check-cast v15, Ljava/lang/String;

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v15
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_3 .. :try_end_3} :catch_f
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_e

    move-object/from16 v27, v2

    const/4 v2, 0x2

    .line 31
    :try_start_4
    invoke-virtual {v14, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_9

    move-object v2, v14

    check-cast v2, Ljava/lang/String;

    invoke-static {v14}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_4 .. :try_end_4} :catch_f
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_e

    if-eqz v15, :cond_8

    if-eqz v2, :cond_7

    move-object/from16 v16, v11

    const/4 v14, 0x1

    goto :goto_7

    :cond_7
    move/from16 v2, p2

    move v14, v2

    goto :goto_6

    :cond_8
    move/from16 v14, p2

    :goto_6
    move-object/from16 v16, v11

    :goto_7
    :try_start_5
    const-string v11, "Invalid cell resolution %s %s"

    .line 32
    invoke-static {v14, v11, v15, v2}, Lcom/google/android/gms/internal/ads/zzgvz;->zzg(ZLjava/lang/String;II)V

    move/from16 v18, v2

    goto :goto_8

    :cond_9
    move-object/from16 v16, v11

    .line 33
    throw p3

    :cond_a
    move-object/from16 v27, v2

    move-object/from16 v16, v11

    .line 34
    throw p3
    :try_end_5
    .catch Ljava/lang/NumberFormatException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_5 .. :try_end_5} :catch_f
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_e

    :catch_0
    move-object/from16 v27, v2

    :catch_1
    move-object/from16 v16, v11

    .line 151
    :catch_2
    :try_start_6
    invoke-virtual {v4, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 35
    invoke-static {v9, v0}, Lcom/google/android/gms/internal/ads/zzeh;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    .line 26
    :goto_8
    const-string v0, "extent"

    const-string v2, "Ignoring malformed tts extent: "

    const-string v4, "Ignoring non-pixel tts extent: "

    .line 36
    invoke-static {v5, v0}, Lcom/google/android/gms/internal/ads/zzfz;->zzc(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_b

    :goto_9
    move-object/from16 v17, p3

    goto :goto_a

    .line 60
    :cond_b
    sget-object v11, Lcom/google/android/gms/internal/ads/zzaph;->zzf:Ljava/util/regex/Pattern;

    .line 37
    invoke-virtual {v11, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v11

    .line 38
    invoke-virtual {v11}, Ljava/util/regex/Matcher;->matches()Z

    move-result v14

    if-nez v14, :cond_c

    invoke-virtual {v4, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 39
    invoke-static {v9, v0}, Lcom/google/android/gms/internal/ads/zzeh;->zzc(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_6 .. :try_end_6} :catch_f
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_e

    goto :goto_9

    :cond_c
    const/4 v15, 0x1

    .line 40
    :try_start_7
    invoke-virtual {v11, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_e

    move-object v14, v4

    check-cast v14, Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    const/4 v15, 0x2

    .line 41
    invoke-virtual {v11, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_d

    move-object v14, v11

    check-cast v14, Ljava/lang/String;

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    new-instance v14, Lcom/google/android/gms/internal/ads/zzapg;

    invoke-direct {v14, v4, v11}, Lcom/google/android/gms/internal/ads/zzapg;-><init>(II)V

    move-object/from16 v17, v14

    goto :goto_a

    .line 42
    :cond_d
    throw p3

    .line 43
    :cond_e
    throw p3
    :try_end_7
    .catch Ljava/lang/NumberFormatException; {:try_start_7 .. :try_end_7} :catch_3
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_7 .. :try_end_7} :catch_f
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_e

    .line 141
    :catch_3
    :try_start_8
    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 44
    invoke-static {v9, v0}, Lcom/google/android/gms/internal/ads/zzeh;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_9

    :cond_f
    move-object/from16 v27, v2

    move-object/from16 v26, v11

    move-object/from16 v24, v14

    move/from16 v25, v15

    :goto_a
    move-object/from16 v2, v16

    move-object/from16 v4, v17

    move/from16 v11, v18

    .line 45
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_8
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_8 .. :try_end_8} :catch_f
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_e

    const-string v1, "image"

    const-string v14, "metadata"

    const-string v15, "region"

    move-object/from16 v28, v10

    const-string v10, "head"

    move-object/from16 v29, v13

    const-string v13, "style"

    if-nez v0, :cond_11

    .line 46
    :try_start_9
    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string v0, "body"

    .line 47
    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string v0, "div"

    .line 48
    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string v0, "p"

    .line 49
    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string v0, "span"

    .line 50
    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string v0, "br"

    .line 51
    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 52
    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string v0, "styling"

    .line 53
    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string v0, "layout"

    .line 54
    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 55
    invoke-virtual {v12, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 56
    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 57
    invoke-virtual {v12, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string v0, "data"

    .line 58
    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string v0, "information"

    .line 59
    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_b

    .line 60
    :cond_10
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, 0x1a

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/google/android/gms/internal/ads/zzeh;->zzb(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v16, v2

    move-object/from16 v30, v3

    move-object/from16 v17, v4

    move-object v10, v8

    move/from16 v18, v11

    move-object/from16 v14, v24

    move-object/from16 v3, v28

    const/4 v15, 0x1

    goto/16 :goto_33

    .line 59
    :cond_11
    :goto_b
    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 61
    :goto_c
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 62
    invoke-static {v5, v13}, Lcom/google/android/gms/internal/ads/zzfz;->zzb(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 63
    invoke-static {v5, v13}, Lcom/google/android/gms/internal/ads/zzfz;->zzc(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v12, Lcom/google/android/gms/internal/ads/zzapk;

    invoke-direct {v12}, Lcom/google/android/gms/internal/ads/zzapk;-><init>()V

    .line 64
    invoke-static {v5, v12}, Lcom/google/android/gms/internal/ads/zzaph;->zzd(Lorg/xmlpull/v1/XmlPullParser;Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v12

    if-eqz v0, :cond_12

    .line 65
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaph;->zzc(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    move-object/from16 v30, v3

    array-length v3, v0

    move-object/from16 v16, v2

    move/from16 v2, p2

    :goto_d
    if-ge v2, v3, :cond_13

    move/from16 v17, v2

    aget-object v2, v0, v17

    .line 66
    invoke-interface {v6, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/ads/zzapk;

    invoke-virtual {v12, v2}, Lcom/google/android/gms/internal/ads/zzapk;->zzr(Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    add-int/lit8 v2, v17, 0x1

    goto :goto_d

    :cond_12
    move-object/from16 v16, v2

    move-object/from16 v30, v3

    .line 67
    :cond_13
    invoke-virtual {v12}, Lcom/google/android/gms/internal/ads/zzapk;->zzt()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_14

    .line 68
    invoke-interface {v6, v0, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_14
    move-object v2, v10

    move-object v0, v14

    move-object/from16 v17, v15

    move-object v10, v8

    goto/16 :goto_1f

    :cond_15
    move-object/from16 v16, v2

    move-object/from16 v30, v3

    .line 69
    invoke-static {v5, v15}, Lcom/google/android/gms/internal/ads/zzfz;->zzb(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v0
    :try_end_9
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_9 .. :try_end_9} :catch_f
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_e

    const-string v2, "id"

    if-eqz v0, :cond_39

    :try_start_a
    const-string v0, "Ignoring region with malformed origin: "

    const-string v3, "Ignoring region with malformed extent: "

    const-string v12, "Ignoring region with unsupported origin: "

    move-object/from16 v17, v15

    const-string v15, "Ignoring region with missing tts:extent: "

    move-object/from16 v18, v10

    const-string v10, "Ignoring region with unsupported extent: "

    .line 70
    invoke-static {v5, v2}, Lcom/google/android/gms/internal/ads/zzfz;->zzc(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v32

    if-nez v32, :cond_16

    move-object/from16 v0, p3

    move-object/from16 v43, v1

    move-object/from16 v42, v8

    move-object/from16 v44, v14

    goto/16 :goto_1b

    .line 115
    :cond_16
    const-string v2, "origin"

    .line 71
    invoke-static {v5, v2}, Lcom/google/android/gms/internal/ads/zzfz;->zzc(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_17

    move-object/from16 v19, v2

    .line 72
    invoke-static {v5, v13}, Lcom/google/android/gms/internal/ads/zzfz;->zzc(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_18

    .line 73
    invoke-interface {v6, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/ads/zzapk;

    if-eqz v2, :cond_18

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzapk;->zzL()Ljava/lang/String;

    move-result-object v2

    goto :goto_e

    :cond_17
    move-object/from16 v19, v2

    :cond_18
    move-object/from16 v2, v19

    :goto_e
    const/high16 v19, 0x42c80000    # 100.0f

    if-eqz v2, :cond_20

    move-object/from16 v42, v8

    sget-object v8, Lcom/google/android/gms/internal/ads/zzaph;->zzb:Ljava/util/regex/Pattern;

    .line 74
    invoke-virtual {v8, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v8

    move-object/from16 v43, v1

    sget-object v1, Lcom/google/android/gms/internal/ads/zzaph;->zzf:Ljava/util/regex/Pattern;

    .line 75
    invoke-virtual {v1, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 76
    invoke-virtual {v8}, Ljava/util/regex/Matcher;->matches()Z

    move-result v23
    :try_end_a
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_a .. :try_end_a} :catch_f
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_e

    if-eqz v23, :cond_1b

    move-object/from16 v44, v14

    const/4 v14, 0x1

    .line 77
    :try_start_b
    invoke-virtual {v8, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1a

    move-object v12, v1

    check-cast v12, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    div-float v1, v1, v19

    const/4 v12, 0x2

    .line 78
    invoke-virtual {v8, v12}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_19

    move-object v12, v8

    check-cast v12, Ljava/lang/String;

    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    div-float v0, v0, v19

    goto :goto_10

    .line 79
    :cond_19
    throw p3

    .line 80
    :cond_1a
    throw p3
    :try_end_b
    .catch Ljava/lang/NumberFormatException; {:try_start_b .. :try_end_b} :catch_4
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_b .. :try_end_b} :catch_f
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_e

    .line 152
    :catch_4
    :try_start_c
    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 81
    invoke-static {v9, v0}, Lcom/google/android/gms/internal/ads/zzeh;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_f

    :cond_1b
    move-object/from16 v44, v14

    .line 82
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v8

    if-eqz v8, :cond_1f

    if-nez v4, :cond_1c

    invoke-virtual {v15, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 83
    invoke-static {v9, v0}, Lcom/google/android/gms/internal/ads/zzeh;->zzc(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_c
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_c .. :try_end_c} :catch_f
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_e

    goto :goto_f

    :cond_1c
    const/4 v14, 0x1

    .line 84
    :try_start_d
    invoke-virtual {v1, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_1e

    move-object v12, v8

    check-cast v12, Ljava/lang/String;

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    const/4 v12, 0x2

    .line 85
    invoke-virtual {v1, v12}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1d

    move-object v12, v1

    check-cast v12, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    int-to-float v8, v8

    iget v12, v4, Lcom/google/android/gms/internal/ads/zzapg;->zza:I

    int-to-float v12, v12

    div-float/2addr v8, v12

    int-to-float v1, v1

    iget v0, v4, Lcom/google/android/gms/internal/ads/zzapg;->zzb:I

    int-to-float v0, v0

    div-float v0, v1, v0

    move/from16 v33, v8

    goto :goto_11

    .line 111
    :cond_1d
    throw p3

    .line 112
    :cond_1e
    throw p3
    :try_end_d
    .catch Ljava/lang/NumberFormatException; {:try_start_d .. :try_end_d} :catch_5
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_d .. :try_end_d} :catch_f
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_e

    .line 107
    :catch_5
    :try_start_e
    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 113
    invoke-static {v9, v0}, Lcom/google/android/gms/internal/ads/zzeh;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_f

    .line 85
    :cond_1f
    invoke-virtual {v12, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 114
    invoke-static {v9, v0}, Lcom/google/android/gms/internal/ads/zzeh;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    :goto_f
    move-object/from16 v0, p3

    goto/16 :goto_1b

    :cond_20
    move-object/from16 v43, v1

    move-object/from16 v42, v8

    move-object/from16 v44, v14

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_10
    move/from16 v33, v1

    .line 78
    :goto_11
    const-string v1, "extent"

    .line 86
    invoke-static {v5, v1}, Lcom/google/android/gms/internal/ads/zzfz;->zzc(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_21

    .line 87
    invoke-static {v5, v13}, Lcom/google/android/gms/internal/ads/zzfz;->zzc(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_21

    .line 88
    invoke-interface {v6, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/google/android/gms/internal/ads/zzapk;

    if-eqz v8, :cond_21

    invoke-virtual {v8}, Lcom/google/android/gms/internal/ads/zzapk;->zzN()Ljava/lang/String;

    move-result-object v1

    :cond_21
    if-eqz v1, :cond_29

    sget-object v8, Lcom/google/android/gms/internal/ads/zzaph;->zzb:Ljava/util/regex/Pattern;

    .line 89
    invoke-virtual {v8, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v8

    sget-object v12, Lcom/google/android/gms/internal/ads/zzaph;->zzf:Ljava/util/regex/Pattern;

    .line 90
    invoke-virtual {v12, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 91
    invoke-virtual {v8}, Ljava/util/regex/Matcher;->matches()Z

    move-result v12
    :try_end_e
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_e .. :try_end_e} :catch_f
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_e

    if-eqz v12, :cond_24

    const/4 v14, 0x1

    .line 92
    :try_start_f
    invoke-virtual {v8, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_23

    move-object v10, v1

    check-cast v10, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    div-float v1, v1, v19

    const/4 v12, 0x2

    .line 93
    invoke-virtual {v8, v12}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_22

    move-object v10, v8

    check-cast v10, Ljava/lang/String;

    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    div-float v2, v2, v19

    move/from16 v37, v1

    move/from16 v38, v2

    goto/16 :goto_12

    .line 94
    :cond_22
    throw p3

    .line 95
    :cond_23
    throw p3
    :try_end_f
    .catch Ljava/lang/NumberFormatException; {:try_start_f .. :try_end_f} :catch_6
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_f .. :try_end_f} :catch_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_e

    .line 96
    :catch_6
    :try_start_10
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/google/android/gms/internal/ads/zzeh;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_f

    .line 97
    :cond_24
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v8

    if-eqz v8, :cond_28

    if-nez v4, :cond_25

    .line 98
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/google/android/gms/internal/ads/zzeh;->zzc(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_10
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_10 .. :try_end_10} :catch_f
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_e

    goto/16 :goto_f

    :cond_25
    const/4 v14, 0x1

    .line 99
    :try_start_11
    invoke-virtual {v1, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_27

    move-object v10, v8

    check-cast v10, Ljava/lang/String;

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    const/4 v12, 0x2

    .line 100
    invoke-virtual {v1, v12}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_26

    move-object v10, v1

    check-cast v10, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    int-to-float v8, v8

    iget v10, v4, Lcom/google/android/gms/internal/ads/zzapg;->zza:I

    int-to-float v10, v10

    div-float/2addr v8, v10

    int-to-float v1, v1

    iget v2, v4, Lcom/google/android/gms/internal/ads/zzapg;->zzb:I

    int-to-float v2, v2

    div-float v2, v1, v2

    move/from16 v38, v2

    move/from16 v37, v8

    goto :goto_12

    .line 107
    :cond_26
    throw p3

    .line 108
    :cond_27
    throw p3
    :try_end_11
    .catch Ljava/lang/NumberFormatException; {:try_start_11 .. :try_end_11} :catch_7
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_11 .. :try_end_11} :catch_f
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_e

    .line 109
    :catch_7
    :try_start_12
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/google/android/gms/internal/ads/zzeh;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_f

    .line 110
    :cond_28
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/google/android/gms/internal/ads/zzeh;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_f

    :cond_29
    move/from16 v37, v22

    move/from16 v38, v37

    .line 93
    :goto_12
    const-string v1, "displayAlign"

    .line 101
    invoke-static {v5, v1}, Lcom/google/android/gms/internal/ads/zzfz;->zzc(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2a

    .line 102
    invoke-static {v5, v13}, Lcom/google/android/gms/internal/ads/zzfz;->zzc(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2a

    .line 103
    invoke-interface {v6, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/ads/zzapk;

    if-eqz v2, :cond_2a

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzapk;->zzP()Ljava/lang/String;

    move-result-object v1

    :cond_2a
    if-eqz v1, :cond_30

    .line 104
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzgvh;->zza(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2
    :try_end_12
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_12 .. :try_end_12} :catch_f
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_e

    const v3, -0x514d33ab

    if-eq v2, v3, :cond_2c

    const v3, 0x58705dc

    if-eq v2, v3, :cond_2b

    goto :goto_13

    .line 106
    :cond_2b
    const-string v2, "after"

    .line 104
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2d

    const/4 v1, 0x1

    goto :goto_14

    :cond_2c
    const-string v2, "center"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2d

    move/from16 v1, p2

    goto :goto_14

    :cond_2d
    :goto_13
    const/4 v1, -0x1

    :goto_14
    if-eqz v1, :cond_2f

    const/4 v14, 0x1

    if-eq v1, v14, :cond_2e

    goto :goto_15

    :cond_2e
    add-float v0, v0, v38

    move/from16 v34, v0

    const/16 v36, 0x2

    goto :goto_16

    :cond_2f
    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v38, v1

    add-float/2addr v0, v1

    move/from16 v34, v0

    const/16 v36, 0x1

    goto :goto_16

    :cond_30
    :goto_15
    move/from16 v36, p2

    move/from16 v34, v0

    :goto_16
    int-to-float v0, v11

    div-float v40, v22, v0

    :try_start_13
    const-string v0, "writingMode"

    .line 105
    invoke-static {v5, v0}, Lcom/google/android/gms/internal/ads/zzfz;->zzc(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_37

    .line 106
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzgvh;->zza(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1
    :try_end_13
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_13 .. :try_end_13} :catch_f
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_e

    const/16 v2, 0xe6e

    if-eq v1, v2, :cond_33

    const v2, 0x363874

    if-eq v1, v2, :cond_32

    const v2, 0x363928

    if-eq v1, v2, :cond_31

    goto :goto_17

    :cond_31
    const-string v1, "tbrl"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    const/4 v0, 0x2

    goto :goto_18

    :cond_32
    const-string v1, "tblr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    const/4 v0, 0x1

    goto :goto_18

    :cond_33
    const-string v1, "tb"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    move/from16 v0, p2

    goto :goto_18

    :cond_34
    :goto_17
    const/4 v0, -0x1

    :goto_18
    if-eqz v0, :cond_36

    const/4 v14, 0x1

    if-eq v0, v14, :cond_36

    const/4 v12, 0x2

    if-eq v0, v12, :cond_35

    goto :goto_19

    :cond_35
    const/16 v41, 0x1

    goto :goto_1a

    :cond_36
    const/16 v41, 0x2

    goto :goto_1a

    :cond_37
    :goto_19
    const/high16 v0, -0x80000000

    move/from16 v41, v0

    :goto_1a
    :try_start_14
    new-instance v31, Lcom/google/android/gms/internal/ads/zzapi;

    const/16 v35, 0x0

    const/16 v39, 0x1

    invoke-direct/range {v31 .. v41}, Lcom/google/android/gms/internal/ads/zzapi;-><init>(Ljava/lang/String;FFIIFFIFI)V

    move-object/from16 v0, v31

    :goto_1b
    if-eqz v0, :cond_38

    .line 70
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzapi;->zza:Ljava/lang/String;

    .line 115
    invoke-interface {v7, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_38
    move-object/from16 v2, v18

    move-object/from16 v10, v42

    move-object/from16 v1, v43

    move-object/from16 v0, v44

    goto :goto_1f

    :cond_39
    move-object/from16 v43, v1

    move-object/from16 v42, v8

    move-object/from16 v18, v10

    move-object v0, v14

    move-object/from16 v17, v15

    .line 116
    invoke-static {v5, v0}, Lcom/google/android/gms/internal/ads/zzfz;->zzb(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3c

    .line 117
    :goto_1c
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-object/from16 v1, v43

    .line 118
    invoke-static {v5, v1}, Lcom/google/android/gms/internal/ads/zzfz;->zzb(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3a

    .line 119
    invoke-static {v5, v2}, Lcom/google/android/gms/internal/ads/zzfz;->zzc(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3a

    .line 120
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v8

    move-object/from16 v10, v42

    .line 121
    invoke-interface {v10, v3, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1d

    :cond_3a
    move-object/from16 v10, v42

    .line 122
    :goto_1d
    invoke-static {v5, v0}, Lcom/google/android/gms/internal/ads/zzfz;->zza(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3b

    goto :goto_1e

    :cond_3b
    move-object/from16 v43, v1

    move-object/from16 v42, v10

    goto :goto_1c

    :cond_3c
    move-object/from16 v10, v42

    move-object/from16 v1, v43

    :goto_1e
    move-object/from16 v2, v18

    .line 123
    :goto_1f
    invoke-static {v5, v2}, Lcom/google/android/gms/internal/ads/zzfz;->zza(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3
    :try_end_14
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_14 .. :try_end_14} :catch_f
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_14} :catch_e

    if-eqz v3, :cond_3d

    move-object/from16 v8, v16

    move-object/from16 v3, v28

    goto/16 :goto_2d

    :cond_3d
    move-object v14, v0

    move-object v8, v10

    move-object/from16 v15, v17

    move-object/from16 v3, v30

    move-object v10, v2

    move-object/from16 v2, v16

    goto/16 :goto_c

    :cond_3e
    move-object/from16 v16, v2

    move-object/from16 v30, v3

    move-object v10, v8

    move-object/from16 v17, v15

    .line 124
    :try_start_15
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v0

    move-object/from16 v1, p3

    .line 125
    invoke-static {v5, v1}, Lcom/google/android/gms/internal/ads/zzaph;->zzd(Lorg/xmlpull/v1/XmlPullParser;Lcom/google/android/gms/internal/ads/zzapk;)Lcom/google/android/gms/internal/ads/zzapk;

    move-result-object v36
    :try_end_15
    .catch Lcom/google/android/gms/internal/ads/zzaod; {:try_start_15 .. :try_end_15} :catch_d
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_15 .. :try_end_15} :catch_f
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_15} :catch_e

    move/from16 v3, p2

    move-object/from16 v38, v21

    const-wide v14, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v31, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v33, -0x7fffffffffffffffL    # -4.9E-324

    const/16 v37, 0x0

    const/16 v39, 0x0

    :goto_20
    if-ge v3, v0, :cond_49

    .line 126
    :try_start_16
    invoke-interface {v5, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v8

    .line 127
    invoke-interface {v5, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v12

    .line 128
    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v18
    :try_end_16
    .catch Lcom/google/android/gms/internal/ads/zzaod; {:try_start_16 .. :try_end_16} :catch_a
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_16 .. :try_end_16} :catch_f
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_16} :catch_e

    const-wide v40, -0x7fffffffffffffffL    # -4.9E-324

    sparse-switch v18, :sswitch_data_0

    :cond_3f
    move-object/from16 v2, v17

    goto :goto_21

    .line 136
    :sswitch_0
    const-string v2, "backgroundImage"

    .line 128
    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3f

    move-object/from16 v2, v17

    const/4 v8, 0x5

    goto :goto_22

    :sswitch_1
    invoke-virtual {v8, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3f

    move-object/from16 v2, v17

    const/4 v8, 0x3

    goto :goto_22

    :sswitch_2
    const-string v2, "begin"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3f

    move/from16 v8, p2

    move-object/from16 v2, v17

    goto :goto_22

    :sswitch_3
    const-string v2, "end"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3f

    move-object/from16 v2, v17

    const/4 v8, 0x1

    goto :goto_22

    :sswitch_4
    const-string v2, "dur"

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3f

    move-object/from16 v2, v17

    const/4 v8, 0x2

    goto :goto_22

    :sswitch_5
    move-object/from16 v2, v17

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_40

    const/4 v8, 0x4

    goto :goto_22

    :cond_40
    :goto_21
    const/4 v8, -0x1

    :goto_22
    if-eqz v8, :cond_48

    const/4 v1, 0x1

    if-eq v8, v1, :cond_47

    const/4 v1, 0x2

    if-eq v8, v1, :cond_46

    const/4 v1, 0x3

    if-eq v8, v1, :cond_44

    const/4 v1, 0x4

    if-eq v8, v1, :cond_43

    const/4 v1, 0x5

    if-eq v8, v1, :cond_42

    :cond_41
    const/4 v1, 0x1

    goto :goto_23

    :cond_42
    :try_start_17
    const-string v1, "#"

    .line 129
    invoke-virtual {v12, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1
    :try_end_17
    .catch Lcom/google/android/gms/internal/ads/zzaod; {:try_start_17 .. :try_end_17} :catch_8
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_17 .. :try_end_17} :catch_f
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_17} :catch_e

    if-eqz v1, :cond_41

    const/4 v1, 0x1

    .line 130
    :try_start_18
    invoke-virtual {v12, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    move-object/from16 v39, v8

    goto :goto_23

    :catch_8
    move-exception v0

    const/4 v1, 0x1

    goto :goto_24

    :cond_43
    const/4 v1, 0x1

    .line 131
    invoke-interface {v7, v12}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_45

    move-object/from16 v38, v12

    goto :goto_23

    :cond_44
    const/4 v1, 0x1

    .line 132
    invoke-static {v12}, Lcom/google/android/gms/internal/ads/zzaph;->zzc(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 133
    array-length v12, v8
    :try_end_18
    .catch Lcom/google/android/gms/internal/ads/zzaod; {:try_start_18 .. :try_end_18} :catch_9
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_18 .. :try_end_18} :catch_f
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_18} :catch_e

    if-lez v12, :cond_45

    move-object/from16 v37, v8

    :cond_45
    :goto_23
    move-object/from16 v8, v16

    goto :goto_25

    :catch_9
    move-exception v0

    :goto_24
    move-object/from16 v8, v16

    goto :goto_26

    :cond_46
    move-object/from16 v8, v16

    const/4 v1, 0x1

    .line 134
    :try_start_19
    invoke-static {v12, v8}, Lcom/google/android/gms/internal/ads/zzaph;->zzg(Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzapf;)J

    move-result-wide v33

    goto :goto_25

    :cond_47
    move-object/from16 v8, v16

    .line 135
    invoke-static {v12, v8}, Lcom/google/android/gms/internal/ads/zzaph;->zzg(Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzapf;)J

    move-result-wide v14

    goto :goto_25

    :cond_48
    move-object/from16 v8, v16

    const/4 v1, 0x1

    .line 136
    invoke-static {v12, v8}, Lcom/google/android/gms/internal/ads/zzaph;->zzg(Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzapf;)J

    move-result-wide v31

    :goto_25
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v17, v2

    move-object/from16 v16, v8

    goto/16 :goto_20

    :catch_a
    move-exception v0

    move-object/from16 v8, v16

    const/4 v1, 0x1

    :goto_26
    move-object/from16 v3, v28

    goto/16 :goto_2e

    :cond_49
    move-object/from16 v8, v16

    const/4 v1, 0x1

    const-wide v40, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v29, :cond_4d

    move-object/from16 v2, v29

    .line 128
    iget-wide v12, v2, Lcom/google/android/gms/internal/ads/zzape;->zzd:J

    cmp-long v0, v12, v40

    if-eqz v0, :cond_4c

    cmp-long v0, v31, v40

    if-eqz v0, :cond_4a

    add-long v31, v31, v12

    goto :goto_27

    :cond_4a
    move-wide/from16 v31, v12

    :goto_27
    cmp-long v0, v14, v40

    if-eqz v0, :cond_4b

    add-long/2addr v14, v12

    goto :goto_28

    :cond_4b
    move-object v0, v2

    move-wide/from16 v14, v40

    goto :goto_29

    :cond_4c
    :goto_28
    move-object v0, v2

    goto :goto_29

    :catch_b
    move-exception v0

    goto :goto_26

    :cond_4d
    move-object/from16 v2, v29

    const/4 v0, 0x0

    :goto_29
    cmp-long v3, v14, v40

    if-nez v3, :cond_50

    cmp-long v3, v33, v40

    if-eqz v3, :cond_4e

    add-long v12, v31, v33

    :goto_2a
    move-wide/from16 v34, v12

    goto :goto_2b

    :cond_4e
    if-eqz v0, :cond_4f

    .line 140
    iget-wide v12, v0, Lcom/google/android/gms/internal/ads/zzape;->zze:J

    cmp-long v3, v12, v40

    if-eqz v3, :cond_4f

    goto :goto_2a

    :cond_4f
    move-wide/from16 v32, v31

    move-wide/from16 v34, v40

    goto :goto_2c

    :cond_50
    move-wide/from16 v34, v14

    :goto_2b
    move-wide/from16 v32, v31

    .line 137
    :goto_2c
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v31

    move-object/from16 v40, v0

    .line 138
    invoke-static/range {v31 .. v40}, Lcom/google/android/gms/internal/ads/zzape;->zzb(Ljava/lang/String;JJLcom/google/android/gms/internal/ads/zzapk;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzape;)Lcom/google/android/gms/internal/ads/zzape;

    move-result-object v0
    :try_end_19
    .catch Lcom/google/android/gms/internal/ads/zzaod; {:try_start_19 .. :try_end_19} :catch_b
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_19 .. :try_end_19} :catch_f
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_19} :catch_e

    move-object/from16 v3, v28

    .line 139
    :try_start_1a
    invoke-virtual {v3, v0}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    if-eqz v2, :cond_51

    .line 140
    invoke-virtual {v2, v0}, Lcom/google/android/gms/internal/ads/zzape;->zzd(Lcom/google/android/gms/internal/ads/zzape;)V
    :try_end_1a
    .catch Lcom/google/android/gms/internal/ads/zzaod; {:try_start_1a .. :try_end_1a} :catch_c
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1a .. :try_end_1a} :catch_f
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_1a} :catch_e

    :cond_51
    :goto_2d
    move-object/from16 v17, v4

    move-object/from16 v16, v8

    move/from16 v18, v11

    goto/16 :goto_31

    :catch_c
    move-exception v0

    goto :goto_2e

    :catch_d
    move-exception v0

    move-object/from16 v8, v16

    move-object/from16 v3, v28

    const/4 v1, 0x1

    .line 111
    :goto_2e
    :try_start_1b
    const-string v2, "Suppressing parser error"

    .line 141
    invoke-static {v9, v2, v0}, Lcom/google/android/gms/internal/ads/zzeh;->zzd(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    move v15, v1

    move-object/from16 v17, v4

    move-object/from16 v16, v8

    move/from16 v18, v11

    goto/16 :goto_30

    :cond_52
    move-object/from16 v27, v2

    move-object/from16 v30, v3

    move-object v3, v10

    move-object/from16 v26, v11

    move-object v2, v13

    move-object/from16 v24, v14

    move/from16 v25, v15

    const/4 v4, 0x4

    move-object v10, v8

    if-ne v0, v4, :cond_54

    if-eqz v2, :cond_53

    .line 142
    move-object v13, v2

    check-cast v13, Lcom/google/android/gms/internal/ads/zzape;

    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzape;->zza(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzape;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/google/android/gms/internal/ads/zzape;->zzd(Lcom/google/android/gms/internal/ads/zzape;)V

    goto :goto_31

    :cond_53
    const/4 v1, 0x0

    .line 150
    throw v1

    :cond_54
    const/4 v2, 0x3

    if-ne v0, v2, :cond_59

    .line 143
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    new-instance v14, Lcom/google/android/gms/internal/ads/zzapl;

    .line 144
    invoke-virtual {v3}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzape;

    if-eqz v0, :cond_55

    move-object v1, v0

    check-cast v1, Lcom/google/android/gms/internal/ads/zzape;

    invoke-direct {v14, v0, v6, v7, v10}, Lcom/google/android/gms/internal/ads/zzapl;-><init>(Lcom/google/android/gms/internal/ads/zzape;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;)V

    goto :goto_2f

    :cond_55
    const/4 v1, 0x0

    .line 151
    throw v1

    :cond_56
    move-object/from16 v14, v24

    .line 145
    :goto_2f
    invoke-virtual {v3}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    goto :goto_32

    :cond_57
    move-object/from16 v21, v1

    move-object/from16 v27, v2

    move-object/from16 v30, v3

    move v12, v9

    move-object v3, v10

    move-object/from16 v26, v11

    move-object/from16 v24, v14

    move/from16 v25, v15

    move-object v10, v8

    if-ne v0, v12, :cond_58

    add-int/lit8 v15, v25, 0x1

    :goto_30
    move-object/from16 v14, v24

    goto :goto_33

    :cond_58
    const/4 v1, 0x3

    if-ne v0, v1, :cond_59

    add-int/lit8 v15, v25, -0x1

    goto :goto_30

    :cond_59
    :goto_31
    move-object/from16 v14, v24

    :goto_32
    move/from16 v15, v25

    .line 146
    :goto_33
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 147
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    move-object/from16 v4, p0

    move-object v8, v10

    move-object/from16 v1, v21

    move-object/from16 v11, v26

    move-object/from16 v2, v27

    const/4 v9, 0x0

    move-object v10, v3

    move-object/from16 v3, v30

    goto/16 :goto_0

    :cond_5a
    move-object/from16 v24, v14

    if-eqz v24, :cond_5b

    .line 148
    move-object/from16 v14, v24

    check-cast v14, Lcom/google/android/gms/internal/ads/zzaoc;

    return-object v14

    :cond_5b
    const/4 v1, 0x0

    .line 149
    throw v1
    :try_end_1b
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1b .. :try_end_1b} :catch_f
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_1b} :catch_e

    :catch_e
    move-exception v0

    .line 153
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Unexpected error when reading input."

    .line 152
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_f
    move-exception v0

    .line 148
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Unable to decode source"

    .line 153
    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x37b7d90c -> :sswitch_5
        0x18601 -> :sswitch_4
        0x188db -> :sswitch_3
        0x59478a9 -> :sswitch_2
        0x68b1db1 -> :sswitch_1
        0x4d0b70cd -> :sswitch_0
    .end sparse-switch
.end method
