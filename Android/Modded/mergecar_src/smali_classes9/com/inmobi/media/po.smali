.class public abstract Lcom/inmobi/media/po;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# direct methods
.method public static a(Ljava/net/Inet6Address;)Z
    .locals 4

    .line 1
    invoke-virtual {p0}, Ljava/net/Inet6Address;->isAnyLocalAddress()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_4

    .line 2
    invoke-virtual {p0}, Ljava/net/Inet6Address;->isLinkLocalAddress()Z

    move-result v0

    if-nez v0, :cond_4

    .line 3
    invoke-virtual {p0}, Ljava/net/Inet6Address;->isLoopbackAddress()Z

    move-result v0

    if-nez v0, :cond_4

    .line 4
    invoke-virtual {p0}, Ljava/net/Inet6Address;->isSiteLocalAddress()Z

    move-result v0

    if-nez v0, :cond_4

    .line 5
    invoke-virtual {p0}, Ljava/net/Inet6Address;->isMulticastAddress()Z

    move-result v0

    if-nez v0, :cond_4

    .line 6
    invoke-virtual {p0}, Ljava/net/Inet6Address;->getAddress()[B

    move-result-object v0

    aget-byte v0, v0, v1

    const/16 v2, 0xff

    and-int/2addr v0, v2

    const/16 v3, 0xfc

    if-eq v0, v3, :cond_4

    const/16 v3, 0xfd

    if-ne v0, v3, :cond_0

    goto :goto_2

    .line 7
    :cond_0
    invoke-virtual {p0}, Ljava/net/Inet6Address;->getAddress()[B

    move-result-object p0

    move v0, v1

    :goto_0
    const/16 v3, 0xa

    if-ge v0, v3, :cond_2

    .line 9
    aget-byte v3, p0, v0

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 13
    :cond_2
    aget-byte v0, p0, v3

    and-int/2addr v0, v2

    if-ne v0, v2, :cond_3

    const/16 v0, 0xb

    aget-byte p0, p0, v0

    and-int/2addr p0, v2

    if-ne p0, v2, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    const/4 p0, 0x1

    return p0

    :cond_4
    :goto_2
    return v1
.end method
