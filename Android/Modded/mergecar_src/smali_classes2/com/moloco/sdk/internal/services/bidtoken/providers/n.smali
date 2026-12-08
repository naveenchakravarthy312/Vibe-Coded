.class public final Lcom/moloco/sdk/internal/services/bidtoken/providers/n;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final n:I = 0x8


# instance fields
.field public final a:Z

.field public final b:Lcom/moloco/sdk/publisher/privacy/MolocoPrivacy$PrivacySettings;

.field public final c:Lcom/moloco/sdk/internal/services/bidtoken/providers/u;

.field public final d:Lcom/moloco/sdk/internal/services/bidtoken/providers/d;

.field public final e:Lcom/moloco/sdk/internal/services/bidtoken/providers/w;

.field public final f:Lcom/moloco/sdk/internal/services/bidtoken/providers/h;

.field public final g:Lcom/moloco/sdk/internal/services/c;

.field public final h:Lcom/moloco/sdk/internal/services/bidtoken/providers/q;

.field public final i:Lcom/moloco/sdk/internal/services/bidtoken/providers/f;

.field public final j:Lcom/moloco/sdk/internal/services/bidtoken/providers/a;

.field public final k:Lcom/moloco/sdk/internal/services/bidtoken/providers/s;

.field public final l:Lcom/moloco/sdk/internal/services/bidtoken/providers/A;

.field public final m:Lcom/moloco/sdk/internal/services/bidtoken/providers/j;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(ZLcom/moloco/sdk/publisher/privacy/MolocoPrivacy$PrivacySettings;Lcom/moloco/sdk/internal/services/bidtoken/providers/u;Lcom/moloco/sdk/internal/services/bidtoken/providers/d;Lcom/moloco/sdk/internal/services/bidtoken/providers/w;Lcom/moloco/sdk/internal/services/bidtoken/providers/h;Lcom/moloco/sdk/internal/services/c;Lcom/moloco/sdk/internal/services/bidtoken/providers/q;Lcom/moloco/sdk/internal/services/bidtoken/providers/f;Lcom/moloco/sdk/internal/services/bidtoken/providers/a;Lcom/moloco/sdk/internal/services/bidtoken/providers/s;Lcom/moloco/sdk/internal/services/bidtoken/providers/A;Lcom/moloco/sdk/internal/services/bidtoken/providers/j;)V
    .locals 1

    const-string v0, "privacySettings"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "memoryInfo"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appDirInfo"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "networkInfoSignal"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "batteryInfoSignal"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adDataSignal"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceSignal"

    invoke-static {p8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "audioSignal"

    invoke-static {p9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "accessibilitySignal"

    invoke-static {p10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ilrdSignal"

    invoke-static {p11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "testConfigSignal"

    invoke-static {p12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bidSessionSignal"

    invoke-static {p13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-boolean p1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->a:Z

    .line 3
    iput-object p2, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->b:Lcom/moloco/sdk/publisher/privacy/MolocoPrivacy$PrivacySettings;

    .line 4
    iput-object p3, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->c:Lcom/moloco/sdk/internal/services/bidtoken/providers/u;

    .line 5
    iput-object p4, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->d:Lcom/moloco/sdk/internal/services/bidtoken/providers/d;

    .line 6
    iput-object p5, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->e:Lcom/moloco/sdk/internal/services/bidtoken/providers/w;

    .line 7
    iput-object p6, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->f:Lcom/moloco/sdk/internal/services/bidtoken/providers/h;

    .line 8
    iput-object p7, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->g:Lcom/moloco/sdk/internal/services/c;

    .line 9
    iput-object p8, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->h:Lcom/moloco/sdk/internal/services/bidtoken/providers/q;

    .line 10
    iput-object p9, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->i:Lcom/moloco/sdk/internal/services/bidtoken/providers/f;

    .line 11
    iput-object p10, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->j:Lcom/moloco/sdk/internal/services/bidtoken/providers/a;

    .line 12
    iput-object p11, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->k:Lcom/moloco/sdk/internal/services/bidtoken/providers/s;

    .line 13
    iput-object p12, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->l:Lcom/moloco/sdk/internal/services/bidtoken/providers/A;

    .line 14
    iput-object p13, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->m:Lcom/moloco/sdk/internal/services/bidtoken/providers/j;

    return-void
.end method

.method public static synthetic a(Lcom/moloco/sdk/internal/services/bidtoken/providers/n;ZLcom/moloco/sdk/publisher/privacy/MolocoPrivacy$PrivacySettings;Lcom/moloco/sdk/internal/services/bidtoken/providers/u;Lcom/moloco/sdk/internal/services/bidtoken/providers/d;Lcom/moloco/sdk/internal/services/bidtoken/providers/w;Lcom/moloco/sdk/internal/services/bidtoken/providers/h;Lcom/moloco/sdk/internal/services/c;Lcom/moloco/sdk/internal/services/bidtoken/providers/q;Lcom/moloco/sdk/internal/services/bidtoken/providers/f;Lcom/moloco/sdk/internal/services/bidtoken/providers/a;Lcom/moloco/sdk/internal/services/bidtoken/providers/s;Lcom/moloco/sdk/internal/services/bidtoken/providers/A;Lcom/moloco/sdk/internal/services/bidtoken/providers/j;ILjava/lang/Object;)Lcom/moloco/sdk/internal/services/bidtoken/providers/n;
    .locals 12

    move/from16 v0, p14

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_0

    .line 3
    iget-boolean p1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->a:Z

    :cond_0
    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->b:Lcom/moloco/sdk/publisher/privacy/MolocoPrivacy$PrivacySettings;

    goto :goto_0

    :cond_1
    move-object v1, p2

    :goto_0
    and-int/lit8 v2, v0, 0x4

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->c:Lcom/moloco/sdk/internal/services/bidtoken/providers/u;

    goto :goto_1

    :cond_2
    move-object v2, p3

    :goto_1
    and-int/lit8 v3, v0, 0x8

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->d:Lcom/moloco/sdk/internal/services/bidtoken/providers/d;

    goto :goto_2

    :cond_3
    move-object/from16 v3, p4

    :goto_2
    and-int/lit8 v4, v0, 0x10

    if-eqz v4, :cond_4

    iget-object v4, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->e:Lcom/moloco/sdk/internal/services/bidtoken/providers/w;

    goto :goto_3

    :cond_4
    move-object/from16 v4, p5

    :goto_3
    and-int/lit8 v5, v0, 0x20

    if-eqz v5, :cond_5

    iget-object v5, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->f:Lcom/moloco/sdk/internal/services/bidtoken/providers/h;

    goto :goto_4

    :cond_5
    move-object/from16 v5, p6

    :goto_4
    and-int/lit8 v6, v0, 0x40

    if-eqz v6, :cond_6

    iget-object v6, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->g:Lcom/moloco/sdk/internal/services/c;

    goto :goto_5

    :cond_6
    move-object/from16 v6, p7

    :goto_5
    and-int/lit16 v7, v0, 0x80

    if-eqz v7, :cond_7

    iget-object v7, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->h:Lcom/moloco/sdk/internal/services/bidtoken/providers/q;

    goto :goto_6

    :cond_7
    move-object/from16 v7, p8

    :goto_6
    and-int/lit16 v8, v0, 0x100

    if-eqz v8, :cond_8

    iget-object v8, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->i:Lcom/moloco/sdk/internal/services/bidtoken/providers/f;

    goto :goto_7

    :cond_8
    move-object/from16 v8, p9

    :goto_7
    and-int/lit16 v9, v0, 0x200

    if-eqz v9, :cond_9

    iget-object v9, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->j:Lcom/moloco/sdk/internal/services/bidtoken/providers/a;

    goto :goto_8

    :cond_9
    move-object/from16 v9, p10

    :goto_8
    and-int/lit16 v10, v0, 0x400

    if-eqz v10, :cond_a

    iget-object v10, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->k:Lcom/moloco/sdk/internal/services/bidtoken/providers/s;

    goto :goto_9

    :cond_a
    move-object/from16 v10, p11

    :goto_9
    and-int/lit16 v11, v0, 0x800

    if-eqz v11, :cond_b

    iget-object v11, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->l:Lcom/moloco/sdk/internal/services/bidtoken/providers/A;

    goto :goto_a

    :cond_b
    move-object/from16 v11, p12

    :goto_a
    and-int/lit16 v0, v0, 0x1000

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->m:Lcom/moloco/sdk/internal/services/bidtoken/providers/j;

    move-object/from16 p15, v0

    goto :goto_b

    :cond_c
    move-object/from16 p15, p13

    :goto_b
    move-object p2, p0

    move p3, p1

    move-object/from16 p4, v1

    move-object/from16 p5, v2

    move-object/from16 p6, v3

    move-object/from16 p7, v4

    move-object/from16 p8, v5

    move-object/from16 p9, v6

    move-object/from16 p10, v7

    move-object/from16 p11, v8

    move-object/from16 p12, v9

    move-object/from16 p13, v10

    move-object/from16 p14, v11

    invoke-virtual/range {p2 .. p15}, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->a(ZLcom/moloco/sdk/publisher/privacy/MolocoPrivacy$PrivacySettings;Lcom/moloco/sdk/internal/services/bidtoken/providers/u;Lcom/moloco/sdk/internal/services/bidtoken/providers/d;Lcom/moloco/sdk/internal/services/bidtoken/providers/w;Lcom/moloco/sdk/internal/services/bidtoken/providers/h;Lcom/moloco/sdk/internal/services/c;Lcom/moloco/sdk/internal/services/bidtoken/providers/q;Lcom/moloco/sdk/internal/services/bidtoken/providers/f;Lcom/moloco/sdk/internal/services/bidtoken/providers/a;Lcom/moloco/sdk/internal/services/bidtoken/providers/s;Lcom/moloco/sdk/internal/services/bidtoken/providers/A;Lcom/moloco/sdk/internal/services/bidtoken/providers/j;)Lcom/moloco/sdk/internal/services/bidtoken/providers/n;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a(ZLcom/moloco/sdk/publisher/privacy/MolocoPrivacy$PrivacySettings;Lcom/moloco/sdk/internal/services/bidtoken/providers/u;Lcom/moloco/sdk/internal/services/bidtoken/providers/d;Lcom/moloco/sdk/internal/services/bidtoken/providers/w;Lcom/moloco/sdk/internal/services/bidtoken/providers/h;Lcom/moloco/sdk/internal/services/c;Lcom/moloco/sdk/internal/services/bidtoken/providers/q;Lcom/moloco/sdk/internal/services/bidtoken/providers/f;Lcom/moloco/sdk/internal/services/bidtoken/providers/a;Lcom/moloco/sdk/internal/services/bidtoken/providers/s;Lcom/moloco/sdk/internal/services/bidtoken/providers/A;Lcom/moloco/sdk/internal/services/bidtoken/providers/j;)Lcom/moloco/sdk/internal/services/bidtoken/providers/n;
    .locals 15

    .line 2
    const-string v0, "privacySettings"

    move-object/from16 v3, p2

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "memoryInfo"

    move-object/from16 v4, p3

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appDirInfo"

    move-object/from16 v5, p4

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "networkInfoSignal"

    move-object/from16 v6, p5

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "batteryInfoSignal"

    move-object/from16 v7, p6

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adDataSignal"

    move-object/from16 v8, p7

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceSignal"

    move-object/from16 v9, p8

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "audioSignal"

    move-object/from16 v10, p9

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "accessibilitySignal"

    move-object/from16 v11, p10

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ilrdSignal"

    move-object/from16 v12, p11

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "testConfigSignal"

    move-object/from16 v13, p12

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bidSessionSignal"

    move-object/from16 v14, p13

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;

    move/from16 v2, p1

    invoke-direct/range {v1 .. v14}, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;-><init>(ZLcom/moloco/sdk/publisher/privacy/MolocoPrivacy$PrivacySettings;Lcom/moloco/sdk/internal/services/bidtoken/providers/u;Lcom/moloco/sdk/internal/services/bidtoken/providers/d;Lcom/moloco/sdk/internal/services/bidtoken/providers/w;Lcom/moloco/sdk/internal/services/bidtoken/providers/h;Lcom/moloco/sdk/internal/services/c;Lcom/moloco/sdk/internal/services/bidtoken/providers/q;Lcom/moloco/sdk/internal/services/bidtoken/providers/f;Lcom/moloco/sdk/internal/services/bidtoken/providers/a;Lcom/moloco/sdk/internal/services/bidtoken/providers/s;Lcom/moloco/sdk/internal/services/bidtoken/providers/A;Lcom/moloco/sdk/internal/services/bidtoken/providers/j;)V

    return-object v1
.end method

.method public final a()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->a:Z

    return v0
.end method

.method public final b()Lcom/moloco/sdk/internal/services/bidtoken/providers/a;
    .locals 1

    iget-object v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->j:Lcom/moloco/sdk/internal/services/bidtoken/providers/a;

    return-object v0
.end method

.method public final c()Lcom/moloco/sdk/internal/services/bidtoken/providers/s;
    .locals 1

    iget-object v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->k:Lcom/moloco/sdk/internal/services/bidtoken/providers/s;

    return-object v0
.end method

.method public final d()Lcom/moloco/sdk/internal/services/bidtoken/providers/A;
    .locals 1

    iget-object v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->l:Lcom/moloco/sdk/internal/services/bidtoken/providers/A;

    return-object v0
.end method

.method public final e()Lcom/moloco/sdk/internal/services/bidtoken/providers/j;
    .locals 1

    iget-object v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->m:Lcom/moloco/sdk/internal/services/bidtoken/providers/j;

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;

    iget-boolean v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->a:Z

    iget-boolean v3, p1, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->a:Z

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->b:Lcom/moloco/sdk/publisher/privacy/MolocoPrivacy$PrivacySettings;

    iget-object v3, p1, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->b:Lcom/moloco/sdk/publisher/privacy/MolocoPrivacy$PrivacySettings;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->c:Lcom/moloco/sdk/internal/services/bidtoken/providers/u;

    iget-object v3, p1, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->c:Lcom/moloco/sdk/internal/services/bidtoken/providers/u;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->d:Lcom/moloco/sdk/internal/services/bidtoken/providers/d;

    iget-object v3, p1, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->d:Lcom/moloco/sdk/internal/services/bidtoken/providers/d;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->e:Lcom/moloco/sdk/internal/services/bidtoken/providers/w;

    iget-object v3, p1, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->e:Lcom/moloco/sdk/internal/services/bidtoken/providers/w;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->f:Lcom/moloco/sdk/internal/services/bidtoken/providers/h;

    iget-object v3, p1, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->f:Lcom/moloco/sdk/internal/services/bidtoken/providers/h;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    :cond_7
    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->g:Lcom/moloco/sdk/internal/services/c;

    iget-object v3, p1, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->g:Lcom/moloco/sdk/internal/services/c;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    return v2

    :cond_8
    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->h:Lcom/moloco/sdk/internal/services/bidtoken/providers/q;

    iget-object v3, p1, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->h:Lcom/moloco/sdk/internal/services/bidtoken/providers/q;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    return v2

    :cond_9
    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->i:Lcom/moloco/sdk/internal/services/bidtoken/providers/f;

    iget-object v3, p1, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->i:Lcom/moloco/sdk/internal/services/bidtoken/providers/f;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    return v2

    :cond_a
    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->j:Lcom/moloco/sdk/internal/services/bidtoken/providers/a;

    iget-object v3, p1, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->j:Lcom/moloco/sdk/internal/services/bidtoken/providers/a;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    return v2

    :cond_b
    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->k:Lcom/moloco/sdk/internal/services/bidtoken/providers/s;

    iget-object v3, p1, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->k:Lcom/moloco/sdk/internal/services/bidtoken/providers/s;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    return v2

    :cond_c
    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->l:Lcom/moloco/sdk/internal/services/bidtoken/providers/A;

    iget-object v3, p1, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->l:Lcom/moloco/sdk/internal/services/bidtoken/providers/A;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    return v2

    :cond_d
    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->m:Lcom/moloco/sdk/internal/services/bidtoken/providers/j;

    iget-object p1, p1, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->m:Lcom/moloco/sdk/internal/services/bidtoken/providers/j;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_e

    return v2

    :cond_e
    return v0
.end method

.method public final f()Lcom/moloco/sdk/publisher/privacy/MolocoPrivacy$PrivacySettings;
    .locals 1

    iget-object v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->b:Lcom/moloco/sdk/publisher/privacy/MolocoPrivacy$PrivacySettings;

    return-object v0
.end method

.method public final g()Lcom/moloco/sdk/internal/services/bidtoken/providers/u;
    .locals 1

    iget-object v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->c:Lcom/moloco/sdk/internal/services/bidtoken/providers/u;

    return-object v0
.end method

.method public final h()Lcom/moloco/sdk/internal/services/bidtoken/providers/d;
    .locals 1

    iget-object v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->d:Lcom/moloco/sdk/internal/services/bidtoken/providers/d;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    iget-boolean v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->a:Z

    invoke-static {v0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->b:Lcom/moloco/sdk/publisher/privacy/MolocoPrivacy$PrivacySettings;

    invoke-virtual {v1}, Lcom/moloco/sdk/publisher/privacy/MolocoPrivacy$PrivacySettings;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->c:Lcom/moloco/sdk/internal/services/bidtoken/providers/u;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/services/bidtoken/providers/u;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->d:Lcom/moloco/sdk/internal/services/bidtoken/providers/d;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/services/bidtoken/providers/d;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->e:Lcom/moloco/sdk/internal/services/bidtoken/providers/w;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/services/bidtoken/providers/w;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->f:Lcom/moloco/sdk/internal/services/bidtoken/providers/h;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/services/bidtoken/providers/h;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->g:Lcom/moloco/sdk/internal/services/c;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->h:Lcom/moloco/sdk/internal/services/bidtoken/providers/q;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/services/bidtoken/providers/q;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->i:Lcom/moloco/sdk/internal/services/bidtoken/providers/f;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/services/bidtoken/providers/f;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->j:Lcom/moloco/sdk/internal/services/bidtoken/providers/a;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/services/bidtoken/providers/a;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->k:Lcom/moloco/sdk/internal/services/bidtoken/providers/s;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/services/bidtoken/providers/s;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->l:Lcom/moloco/sdk/internal/services/bidtoken/providers/A;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/services/bidtoken/providers/A;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->m:Lcom/moloco/sdk/internal/services/bidtoken/providers/j;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/services/bidtoken/providers/j;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public final i()Lcom/moloco/sdk/internal/services/bidtoken/providers/w;
    .locals 1

    iget-object v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->e:Lcom/moloco/sdk/internal/services/bidtoken/providers/w;

    return-object v0
.end method

.method public final j()Lcom/moloco/sdk/internal/services/bidtoken/providers/h;
    .locals 1

    iget-object v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->f:Lcom/moloco/sdk/internal/services/bidtoken/providers/h;

    return-object v0
.end method

.method public final k()Lcom/moloco/sdk/internal/services/c;
    .locals 1

    iget-object v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->g:Lcom/moloco/sdk/internal/services/c;

    return-object v0
.end method

.method public final l()Lcom/moloco/sdk/internal/services/bidtoken/providers/q;
    .locals 1

    iget-object v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->h:Lcom/moloco/sdk/internal/services/bidtoken/providers/q;

    return-object v0
.end method

.method public final m()Lcom/moloco/sdk/internal/services/bidtoken/providers/f;
    .locals 1

    iget-object v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->i:Lcom/moloco/sdk/internal/services/bidtoken/providers/f;

    return-object v0
.end method

.method public final n()Lcom/moloco/sdk/internal/services/bidtoken/providers/a;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->j:Lcom/moloco/sdk/internal/services/bidtoken/providers/a;

    return-object v0
.end method

.method public final o()Lcom/moloco/sdk/internal/services/c;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->g:Lcom/moloco/sdk/internal/services/c;

    return-object v0
.end method

.method public final p()Lcom/moloco/sdk/internal/services/bidtoken/providers/d;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->d:Lcom/moloco/sdk/internal/services/bidtoken/providers/d;

    return-object v0
.end method

.method public final q()Lcom/moloco/sdk/internal/services/bidtoken/providers/f;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->i:Lcom/moloco/sdk/internal/services/bidtoken/providers/f;

    return-object v0
.end method

.method public final r()Lcom/moloco/sdk/internal/services/bidtoken/providers/h;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->f:Lcom/moloco/sdk/internal/services/bidtoken/providers/h;

    return-object v0
.end method

.method public final s()Lcom/moloco/sdk/internal/services/bidtoken/providers/j;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->m:Lcom/moloco/sdk/internal/services/bidtoken/providers/j;

    return-object v0
.end method

.method public final t()Lcom/moloco/sdk/internal/services/bidtoken/providers/q;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->h:Lcom/moloco/sdk/internal/services/bidtoken/providers/q;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ClientSignals(sdkInitialized="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->a:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", privacySettings="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->b:Lcom/moloco/sdk/publisher/privacy/MolocoPrivacy$PrivacySettings;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", memoryInfo="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->c:Lcom/moloco/sdk/internal/services/bidtoken/providers/u;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", appDirInfo="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->d:Lcom/moloco/sdk/internal/services/bidtoken/providers/d;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", networkInfoSignal="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->e:Lcom/moloco/sdk/internal/services/bidtoken/providers/w;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", batteryInfoSignal="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->f:Lcom/moloco/sdk/internal/services/bidtoken/providers/h;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", adDataSignal="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->g:Lcom/moloco/sdk/internal/services/c;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", deviceSignal="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->h:Lcom/moloco/sdk/internal/services/bidtoken/providers/q;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", audioSignal="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->i:Lcom/moloco/sdk/internal/services/bidtoken/providers/f;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", accessibilitySignal="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->j:Lcom/moloco/sdk/internal/services/bidtoken/providers/a;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", ilrdSignal="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->k:Lcom/moloco/sdk/internal/services/bidtoken/providers/s;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", testConfigSignal="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->l:Lcom/moloco/sdk/internal/services/bidtoken/providers/A;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", bidSessionSignal="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->m:Lcom/moloco/sdk/internal/services/bidtoken/providers/j;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x29

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final u()Lcom/moloco/sdk/internal/services/bidtoken/providers/s;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->k:Lcom/moloco/sdk/internal/services/bidtoken/providers/s;

    return-object v0
.end method

.method public final v()Lcom/moloco/sdk/internal/services/bidtoken/providers/u;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->c:Lcom/moloco/sdk/internal/services/bidtoken/providers/u;

    return-object v0
.end method

.method public final w()Lcom/moloco/sdk/internal/services/bidtoken/providers/w;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->e:Lcom/moloco/sdk/internal/services/bidtoken/providers/w;

    return-object v0
.end method

.method public final x()Lcom/moloco/sdk/publisher/privacy/MolocoPrivacy$PrivacySettings;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->b:Lcom/moloco/sdk/publisher/privacy/MolocoPrivacy$PrivacySettings;

    return-object v0
.end method

.method public final y()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->a:Z

    return v0
.end method

.method public final z()Lcom/moloco/sdk/internal/services/bidtoken/providers/A;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/services/bidtoken/providers/n;->l:Lcom/moloco/sdk/internal/services/bidtoken/providers/A;

    return-object v0
.end method
