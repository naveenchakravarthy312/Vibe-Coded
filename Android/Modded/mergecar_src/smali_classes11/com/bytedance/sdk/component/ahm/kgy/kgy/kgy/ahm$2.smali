.class Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm$2;
.super Lcom/bytedance/sdk/component/gf/ahm/rz;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm;->kgy(Lcom/bytedance/sdk/component/ahm/kgy/rz;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm;

.field final synthetic kgy:Lcom/bytedance/sdk/component/ahm/kgy/rz;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm;Ljava/lang/String;ILcom/bytedance/sdk/component/ahm/kgy/rz;)V
    .locals 0

    .line 383
    iput-object p1, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm$2;->ahm:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm;

    iput-object p4, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/component/ahm/kgy/rz;

    invoke-direct {p0, p2, p3}, Lcom/bytedance/sdk/component/gf/ahm/rz;-><init>(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 387
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm$2;->ahm:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm;->ahm()Lcom/bytedance/sdk/component/ahm/kgy/kus;

    move-result-object v0

    if-nez v0, :cond_0

    .line 389
    iget-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/component/ahm/kgy/rz;

    iget-object v1, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm$2;->ahm:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm;

    new-instance v2, Ljava/io/IOException;

    const-string v3, "response is null"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1, v2}, Lcom/bytedance/sdk/component/ahm/kgy/rz;->kgy(Lcom/bytedance/sdk/component/ahm/kgy/ahm;Ljava/io/IOException;)V

    return-void

    .line 391
    :cond_0
    iget-object v1, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/component/ahm/kgy/rz;

    iget-object v2, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm$2;->ahm:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm;

    invoke-interface {v1, v2, v0}, Lcom/bytedance/sdk/component/ahm/kgy/rz;->kgy(Lcom/bytedance/sdk/component/ahm/kgy/ahm;Lcom/bytedance/sdk/component/ahm/kgy/kus;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 393
    const-string v1, "Sfsj"

    const/16 v2, 0x189

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTDE40VryMV5X7bArho15RPxROCFLQ="

    const-string v4, "des5tgKwZYPS"

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 395
    iget-object v1, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/component/ahm/kgy/rz;

    iget-object v2, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm$2;->ahm:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm;

    invoke-interface {v1, v2, v0}, Lcom/bytedance/sdk/component/ahm/kgy/rz;->kgy(Lcom/bytedance/sdk/component/ahm/kgy/ahm;Ljava/io/IOException;)V

    return-void
.end method
