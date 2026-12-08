.class Lcom/bytedance/adsdk/ahm/noq$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/adsdk/ahm/noq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/adsdk/ahm/noq;


# direct methods
.method constructor <init>(Lcom/bytedance/adsdk/ahm/noq;)V
    .locals 0

    .line 1208
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/noq$2;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1211
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "--==--- timer callback, timer: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/noq$2;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    invoke-static {v1}, Lcom/bytedance/adsdk/ahm/noq;->dg(Lcom/bytedance/adsdk/ahm/noq;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/noq$2;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    invoke-static {v1}, Lcom/bytedance/adsdk/ahm/noq;->xh(Lcom/bytedance/adsdk/ahm/noq;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TMe"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1212
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq$2;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/noq;->dg(Lcom/bytedance/adsdk/ahm/noq;)I

    move-result v0

    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/noq$2;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    invoke-static {v2}, Lcom/bytedance/adsdk/ahm/noq;->xh(Lcom/bytedance/adsdk/ahm/noq;)I

    move-result v2

    if-le v0, v2, :cond_0

    .line 1213
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq$2;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/noq;->um(Lcom/bytedance/adsdk/ahm/noq;)I

    .line 1214
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq$2;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/noq;->fpp(Lcom/bytedance/adsdk/ahm/noq;)Lcom/bytedance/adsdk/ahm/rz/rz/rz;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/noq$2;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    invoke-static {v2}, Lcom/bytedance/adsdk/ahm/noq;->dg(Lcom/bytedance/adsdk/ahm/noq;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ahm/rz/rz/rz;->kgy(Ljava/lang/String;)V

    .line 1215
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq$2;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq;->invalidate()V

    .line 1216
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq$2;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/noq;->vs(Lcom/bytedance/adsdk/ahm/noq;)V

    return-void

    .line 1219
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq$2;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/noq;->sx(Lcom/bytedance/adsdk/ahm/noq;)I

    move-result v0

    if-ltz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq$2;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/noq;->gm(Lcom/bytedance/adsdk/ahm/noq;)I

    move-result v0

    if-ltz v0, :cond_1

    .line 1220
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "--==--- timer end, play anim, startframe: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/noq$2;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    invoke-static {v2}, Lcom/bytedance/adsdk/ahm/noq;->sx(Lcom/bytedance/adsdk/ahm/noq;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1221
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq$2;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq;->kgy()V

    .line 1222
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq$2;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/noq;->sx(Lcom/bytedance/adsdk/ahm/noq;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ahm/noq;->setFrame(I)V

    .line 1223
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq$2;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    new-instance v1, Lcom/bytedance/adsdk/ahm/noq$2$1;

    invoke-direct {v1, p0}, Lcom/bytedance/adsdk/ahm/noq$2$1;-><init>(Lcom/bytedance/adsdk/ahm/noq$2;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ahm/noq;->kgy(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    goto :goto_0

    .line 1234
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "--==--- timer end, frame invalid: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/noq$2;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    .line 1235
    invoke-static {v2}, Lcom/bytedance/adsdk/ahm/noq;->sx(Lcom/bytedance/adsdk/ahm/noq;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/noq$2;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    invoke-static {v2}, Lcom/bytedance/adsdk/ahm/noq;->gm(Lcom/bytedance/adsdk/ahm/noq;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1234
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1237
    :goto_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq$2;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/noq;->ay(Lcom/bytedance/adsdk/ahm/noq;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq$2;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/noq;->ioy(Lcom/bytedance/adsdk/ahm/noq;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq$2;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/noq;->ioy(Lcom/bytedance/adsdk/ahm/noq;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_3

    :cond_2
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq$2;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    .line 1238
    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/noq;->gf(Lcom/bytedance/adsdk/ahm/noq;)Lcom/bytedance/adsdk/ahm/noq$ahm;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1239
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq$2;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/noq;->gf(Lcom/bytedance/adsdk/ahm/noq;)Lcom/bytedance/adsdk/ahm/noq$ahm;

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq$2;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/noq;->ay(Lcom/bytedance/adsdk/ahm/noq;)Ljava/lang/String;

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq$2;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/noq;->ioy(Lcom/bytedance/adsdk/ahm/noq;)Lorg/json/JSONArray;

    :cond_3
    return-void
.end method
