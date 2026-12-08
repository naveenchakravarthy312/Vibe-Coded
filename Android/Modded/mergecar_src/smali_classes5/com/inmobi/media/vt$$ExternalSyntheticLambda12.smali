.class public final synthetic Lcom/inmobi/media/vt$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/inmobi/media/vt;

.field public final synthetic f$1:Lcom/inmobi/media/qw;

.field public final synthetic f$2:Lcom/inmobi/ads/AdMetaInfo;


# direct methods
.method public synthetic constructor <init>(Lcom/inmobi/media/vt;Lcom/inmobi/media/qw;Lcom/inmobi/ads/AdMetaInfo;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/vt$$ExternalSyntheticLambda12;->f$0:Lcom/inmobi/media/vt;

    iput-object p2, p0, Lcom/inmobi/media/vt$$ExternalSyntheticLambda12;->f$1:Lcom/inmobi/media/qw;

    iput-object p3, p0, Lcom/inmobi/media/vt$$ExternalSyntheticLambda12;->f$2:Lcom/inmobi/ads/AdMetaInfo;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/inmobi/media/vt$$ExternalSyntheticLambda12;->f$0:Lcom/inmobi/media/vt;

    iget-object v1, p0, Lcom/inmobi/media/vt$$ExternalSyntheticLambda12;->f$1:Lcom/inmobi/media/qw;

    iget-object v2, p0, Lcom/inmobi/media/vt$$ExternalSyntheticLambda12;->f$2:Lcom/inmobi/ads/AdMetaInfo;

    check-cast p1, Lcom/inmobi/ads/InMobiNative;

    invoke-static {v0, v1, v2, p1}, Lcom/inmobi/media/vt;->a(Lcom/inmobi/media/vt;Lcom/inmobi/media/qw;Lcom/inmobi/ads/AdMetaInfo;Lcom/inmobi/ads/InMobiNative;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
