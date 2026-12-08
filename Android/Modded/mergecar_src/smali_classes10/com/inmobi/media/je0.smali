.class public final Lcom/inmobi/media/je0;
.super Lcom/inmobi/media/z6;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field private final content:Lcom/inmobi/media/core/config/models/TelemetryConfig;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/inmobi/media/z6;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Lcom/inmobi/media/core/config/models/Config;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/je0;->content:Lcom/inmobi/media/core/config/models/TelemetryConfig;

    return-object v0
.end method
