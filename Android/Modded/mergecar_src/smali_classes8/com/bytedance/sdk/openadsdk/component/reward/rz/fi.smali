.class public Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static ahm:Ljava/lang/Integer;

.field private static kgy:Ljava/lang/Boolean;

.field private static rz:Ljava/lang/Integer;

.field private static uq:Ljava/lang/Integer;


# direct methods
.method public static ahm()Z
    .locals 2

    .line 52
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->kgy()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static ct()Z
    .locals 3

    .line 72
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->uq()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->uq()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    return v1
.end method

.method public static fi()I
    .locals 3

    .line 88
    sget-object v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->ahm:Ljava/lang/Integer;

    if-nez v0, :cond_1

    .line 89
    const-string v0, "unify_web_close_backup_config"

    const-string v1, "interval"

    const/16 v2, 0x2710

    invoke-static {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/lqi/ct;->kgy(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    const/16 v1, 0x3e8

    if-gt v0, v1, :cond_0

    goto :goto_0

    :cond_0
    move v2, v0

    .line 94
    :goto_0
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->ahm:Ljava/lang/Integer;

    .line 96
    :cond_1
    sget-object v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->ahm:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public static kgy()I
    .locals 2

    .line 41
    sget-object v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->uq:Ljava/lang/Integer;

    if-nez v0, :cond_2

    .line 42
    const-string v0, "unify_web_refresh"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/lqi/ct;->kgy(Ljava/lang/String;I)I

    move-result v0

    if-ltz v0, :cond_1

    if-le v0, v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v0

    .line 46
    :cond_1
    :goto_0
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->uq:Ljava/lang/Integer;

    .line 48
    :cond_2
    sget-object v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->uq:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public static kgy(ILjava/lang/String;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Lcom/bytedance/sdk/openadsdk/core/model/ioy;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 112
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi$1;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi$1;-><init>(ILjava/lang/String;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/util/Map;)V

    const-string p0, "unify_web_preload_video"

    const/4 p1, 0x0

    invoke-static {p0, p1, v0}, Lcom/bytedance/sdk/openadsdk/dg/uq;->kgy(Ljava/lang/String;ZLcom/bytedance/sdk/openadsdk/dg/ahm;)V

    return-void
.end method

.method public static kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z
    .locals 7

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 103
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->yjf()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v1, v2, :cond_1

    move v1, v3

    goto :goto_0

    :cond_1
    move v1, v0

    .line 104
    :goto_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->idg()I

    move-result v4

    const/16 v5, 0xb

    if-ne v4, v5, :cond_2

    move v4, v3

    goto :goto_1

    :cond_2
    move v4, v0

    .line 105
    :goto_1
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ug()Z

    move-result v5

    .line 106
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->st()Lcom/bytedance/sdk/openadsdk/core/model/jpc;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 107
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/jpc;->kgy()I

    move-result v6

    if-eq v6, v3, :cond_3

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/jpc;->kgy()I

    move-result p0

    if-ne p0, v2, :cond_4

    :cond_3
    move p0, v3

    goto :goto_2

    :cond_4
    move p0, v0

    :goto_2
    if-eqz v1, :cond_5

    if-eqz v4, :cond_5

    if-nez v5, :cond_5

    if-nez p0, :cond_5

    return v3

    :cond_5
    return v0
.end method

.method public static noq()Z
    .locals 2

    .line 76
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->uq()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static rz()Z
    .locals 2

    .line 56
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->kgy()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static uq()I
    .locals 3

    .line 60
    sget-object v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->rz:Ljava/lang/Integer;

    if-nez v0, :cond_2

    .line 61
    const-string v0, "unify_web_config"

    const-string v1, "video_preload_type"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/lqi/ct;->kgy(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    if-ltz v0, :cond_1

    const/4 v1, 0x2

    if-le v0, v1, :cond_0

    goto :goto_0

    :cond_0
    move v2, v0

    .line 66
    :cond_1
    :goto_0
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->rz:Ljava/lang/Integer;

    .line 68
    :cond_2
    sget-object v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->rz:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public static yo()Z
    .locals 3

    .line 80
    sget-object v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->kgy:Ljava/lang/Boolean;

    if-nez v0, :cond_1

    .line 81
    const-string v0, "unify_web_close_backup_config"

    const-string v1, "enable"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/lqi/ct;->kgy(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->kgy:Ljava/lang/Boolean;

    .line 84
    :cond_1
    sget-object v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->kgy:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method
