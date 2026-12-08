.class Lcom/bytedance/sdk/openadsdk/ApmHelper$ahm;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/ApmHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ahm"
.end annotation


# instance fields
.field public final ahm:Ljava/lang/String;

.field public final kgy:Ljava/lang/String;

.field public final rz:Ljava/lang/Throwable;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 280
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 281
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/ApmHelper$ahm;->kgy:Ljava/lang/String;

    .line 282
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/ApmHelper$ahm;->ahm:Ljava/lang/String;

    .line 283
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/ApmHelper$ahm;->rz:Ljava/lang/Throwable;

    return-void
.end method
