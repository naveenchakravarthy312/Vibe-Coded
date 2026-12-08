.class public final Lcom/google/android/gms/internal/ads/zzgfq;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"


# instance fields
.field private final zza:Lcom/google/android/gms/internal/ads/zzgia;

.field private final zzb:Lcom/google/android/gms/internal/ads/zzgix;

.field private final zzc:Lcom/google/android/gms/internal/ads/zzgrp;

.field private final zzd:Lcom/google/android/gms/internal/ads/zzgsw;

.field private final zze:Lcom/google/android/gms/internal/ads/zzghg;

.field private final zzf:J

.field private final zzg:Lcom/google/android/gms/internal/ads/zzioz;

.field private final zzh:J

.field private final zzi:J

.field private final zzj:Z

.field private final zzk:J

.field private final zzl:Z


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/ads/zzgia;Lcom/google/android/gms/internal/ads/zzgix;Lcom/google/android/gms/internal/ads/zzgrp;Lcom/google/android/gms/internal/ads/zzgsw;Lcom/google/android/gms/internal/ads/zzghg;Lcom/google/android/gms/internal/ads/zzioz;Lcom/google/android/gms/internal/ads/zzgfx;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zza:Lcom/google/android/gms/internal/ads/zzgia;

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzb:Lcom/google/android/gms/internal/ads/zzgix;

    iput-object p3, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzc:Lcom/google/android/gms/internal/ads/zzgrp;

    iput-object p4, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzd:Lcom/google/android/gms/internal/ads/zzgsw;

    iput-object p5, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zze:Lcom/google/android/gms/internal/ads/zzghg;

    invoke-virtual {p7}, Lcom/google/android/gms/internal/ads/zzgfx;->zzj()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzf:J

    iput-object p6, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzg:Lcom/google/android/gms/internal/ads/zzioz;

    .line 2
    invoke-virtual {p7}, Lcom/google/android/gms/internal/ads/zzgfx;->zzi()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzh:J

    .line 3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzi:J

    .line 4
    invoke-virtual {p7}, Lcom/google/android/gms/internal/ads/zzgfx;->zzs()Z

    move-result p1

    iput-boolean p1, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzj:Z

    .line 5
    invoke-virtual {p7}, Lcom/google/android/gms/internal/ads/zzgfx;->zzr()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzk:J

    .line 6
    invoke-virtual {p7}, Lcom/google/android/gms/internal/ads/zzgfx;->zzy()Z

    move-result p1

    iput-boolean p1, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzl:Z

    return-void
.end method


# virtual methods
.method public final zza()Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zza:Lcom/google/android/gms/internal/ads/zzgia;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgia;->zza()Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    return-object v0
.end method

.method public final zzb(Landroid/content/Context;)Ljava/lang/String;
    .locals 8

    .line 1
    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzj:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget-wide v3, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzi:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v3

    iget-wide v3, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzk:J

    cmp-long v0, v5, v3

    if-gtz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    iget-object v3, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzd:Lcom/google/android/gms/internal/ads/zzgsw;

    iget-boolean v4, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzl:Z

    const/4 v5, 0x3

    .line 2
    invoke-virtual {v3, v5}, Lcom/google/android/gms/internal/ads/zzgsw;->zza(I)Lcom/google/android/gms/internal/ads/zzgsu;

    move-result-object v3

    if-eqz v4, :cond_1

    iget-object v4, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zza:Lcom/google/android/gms/internal/ads/zzgia;

    .line 3
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgia;->zzb()Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v4

    invoke-static {v4}, Lcom/google/android/gms/internal/ads/zzheh;->zzq(Lcom/google/common/util/concurrent/ListenableFuture;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v4

    goto :goto_1

    .line 21
    :cond_1
    iget-object v4, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zza:Lcom/google/android/gms/internal/ads/zzgia;

    .line 4
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgia;->zzb()Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v4

    .line 3
    :goto_1
    new-instance v6, Lcom/google/android/gms/internal/ads/zzgfp;

    invoke-direct {v6, p0, p1}, Lcom/google/android/gms/internal/ads/zzgfp;-><init>(Lcom/google/android/gms/internal/ads/zzgfq;Landroid/content/Context;)V

    invoke-static {}, Lcom/google/android/gms/internal/ads/zzhey;->zza()Ljava/util/concurrent/Executor;

    move-result-object p1

    .line 5
    invoke-static {v4, v6, p1}, Lcom/google/android/gms/internal/ads/zzheh;->zzj(Lcom/google/common/util/concurrent/ListenableFuture;Lcom/google/android/gms/internal/ads/zzhdo;Ljava/util/concurrent/Executor;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p1

    .line 6
    :try_start_0
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzgsu;->zza()V

    if-eqz v0, :cond_2

    iget-wide v6, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzh:J

    goto :goto_2

    .line 21
    :cond_2
    iget-wide v6, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzf:J

    .line 6
    :goto_2
    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 7
    invoke-interface {p1, v6, v7, v4}, Lcom/google/common/util/concurrent/ListenableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;
    :try_end_0
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p1

    .line 8
    :try_start_1
    invoke-virtual {v3, p1}, Lcom/google/android/gms/internal/ads/zzgsu;->zzb(Ljava/lang/Throwable;)V

    .line 9
    throw p1

    :catch_0
    move-exception p1

    .line 10
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 11
    invoke-virtual {v3, p1}, Lcom/google/android/gms/internal/ads/zzgsu;->zzb(Ljava/lang/Throwable;)V

    const-string v4, ""

    goto :goto_3

    :catch_1
    move-exception p1

    .line 12
    invoke-virtual {p1}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_3

    move-object p1, v0

    .line 13
    :cond_3
    invoke-virtual {v3, p1}, Lcom/google/android/gms/internal/ads/zzgsu;->zzb(Ljava/lang/Throwable;)V

    .line 14
    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_3

    .line 4
    :catch_2
    iget-boolean v4, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzl:Z

    if-eqz v4, :cond_4

    .line 15
    invoke-interface {p1, v2}, Lcom/google/common/util/concurrent/ListenableFuture;->cancel(Z)Z

    :cond_4
    if-eqz v0, :cond_5

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzg:Lcom/google/android/gms/internal/ads/zzioz;

    .line 16
    invoke-interface {p1}, Lcom/google/android/gms/internal/ads/zzioz;->zzb()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/internal/ads/zzgmd;

    iget-wide v4, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzi:J

    .line 17
    invoke-interface {p1, v1, v4, v5}, Lcom/google/android/gms/internal/ads/zzgmd;->zza(ZJ)Ljava/lang/String;

    move-result-object v4

    goto :goto_3

    .line 22
    :cond_5
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzd:Lcom/google/android/gms/internal/ads/zzgsw;

    const/16 v0, 0x38

    .line 18
    invoke-virtual {p1, v0}, Lcom/google/android/gms/internal/ads/zzgsw;->zzb(I)V

    const/16 p1, 0x11

    .line 19
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 20
    :goto_3
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzgsu;->zzc()V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zze:Lcom/google/android/gms/internal/ads/zzghg;

    .line 21
    invoke-interface {p1}, Lcom/google/android/gms/internal/ads/zzghg;->zzb()V

    return-object v4

    :catchall_1
    move-exception p1

    .line 20
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzgsu;->zzc()V

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zze:Lcom/google/android/gms/internal/ads/zzghg;

    .line 21
    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zzghg;->zzb()V

    .line 22
    throw p1
.end method

.method public final zzc(Landroid/content/Context;Ljava/lang/String;Landroid/view/View;Landroid/app/Activity;)Ljava/lang/String;
    .locals 7

    .line 1
    iget-object p2, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzd:Lcom/google/android/gms/internal/ads/zzgsw;

    const/4 v0, 0x4

    invoke-virtual {p2, v0}, Lcom/google/android/gms/internal/ads/zzgsw;->zza(I)Lcom/google/android/gms/internal/ads/zzgsu;

    move-result-object p2

    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzl:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zza:Lcom/google/android/gms/internal/ads/zzgia;

    .line 2
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgia;->zzb()Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzheh;->zzq(Lcom/google/common/util/concurrent/ListenableFuture;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    goto :goto_0

    .line 18
    :cond_0
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zza:Lcom/google/android/gms/internal/ads/zzgia;

    .line 3
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgia;->zzb()Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    .line 2
    :goto_0
    new-instance v1, Lcom/google/android/gms/internal/ads/zzgfn;

    const/4 v4, 0x0

    move-object v2, p0

    move-object v3, p1

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zzgfn;-><init>(Lcom/google/android/gms/internal/ads/zzgfq;Landroid/content/Context;Ljava/lang/String;Landroid/view/View;Landroid/app/Activity;)V

    invoke-static {}, Lcom/google/android/gms/internal/ads/zzhey;->zza()Ljava/util/concurrent/Executor;

    move-result-object p1

    .line 4
    invoke-static {v0, v1, p1}, Lcom/google/android/gms/internal/ads/zzheh;->zzj(Lcom/google/common/util/concurrent/ListenableFuture;Lcom/google/android/gms/internal/ads/zzhdo;Ljava/util/concurrent/Executor;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p1

    .line 5
    :try_start_0
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzgsu;->zza()V

    iget-wide p3, v2, Lcom/google/android/gms/internal/ads/zzgfq;->zzf:J

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 6
    invoke-interface {p1, p3, p4, v0}, Lcom/google/common/util/concurrent/ListenableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;
    :try_end_0
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 7
    :try_start_1
    invoke-virtual {p2, p1}, Lcom/google/android/gms/internal/ads/zzgsu;->zzb(Ljava/lang/Throwable;)V

    .line 8
    throw p1

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 9
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Thread;->interrupt()V

    .line 10
    invoke-virtual {p2, p1}, Lcom/google/android/gms/internal/ads/zzgsu;->zzb(Ljava/lang/Throwable;)V

    const-string p3, ""

    goto :goto_1

    :catch_1
    move-exception v0

    move-object p1, v0

    .line 11
    invoke-virtual {p1}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object p3

    if-eqz p3, :cond_1

    move-object p1, p3

    .line 12
    :cond_1
    invoke-virtual {p2, p1}, Lcom/google/android/gms/internal/ads/zzgsu;->zzb(Ljava/lang/Throwable;)V

    const/4 p1, 0x3

    .line 13
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p3

    goto :goto_1

    .line 3
    :catch_2
    iget-boolean p3, v2, Lcom/google/android/gms/internal/ads/zzgfq;->zzl:Z

    if-eqz p3, :cond_2

    const/4 p3, 0x0

    .line 14
    invoke-interface {p1, p3}, Lcom/google/common/util/concurrent/ListenableFuture;->cancel(Z)Z

    :cond_2
    iget-object p1, v2, Lcom/google/android/gms/internal/ads/zzgfq;->zzd:Lcom/google/android/gms/internal/ads/zzgsw;

    const/16 p3, 0x39

    .line 15
    invoke-virtual {p1, p3}, Lcom/google/android/gms/internal/ads/zzgsw;->zzb(I)V

    const/16 p1, 0x11

    .line 16
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 17
    :goto_1
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzgsu;->zzc()V

    iget-object p1, v2, Lcom/google/android/gms/internal/ads/zzgfq;->zze:Lcom/google/android/gms/internal/ads/zzghg;

    .line 18
    invoke-interface {p1}, Lcom/google/android/gms/internal/ads/zzghg;->zzb()V

    return-object p3

    :catchall_1
    move-exception v0

    move-object p1, v0

    .line 17
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzgsu;->zzc()V

    iget-object p2, v2, Lcom/google/android/gms/internal/ads/zzgfq;->zze:Lcom/google/android/gms/internal/ads/zzghg;

    .line 18
    invoke-interface {p2}, Lcom/google/android/gms/internal/ads/zzghg;->zzb()V

    .line 19
    throw p1
.end method

.method public final zzd(Landroid/content/Context;Ljava/lang/String;Landroid/view/View;Landroid/app/Activity;)Ljava/lang/String;
    .locals 7

    .line 1
    iget-object p4, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzd:Lcom/google/android/gms/internal/ads/zzgsw;

    const/4 v0, 0x5

    invoke-virtual {p4, v0}, Lcom/google/android/gms/internal/ads/zzgsw;->zza(I)Lcom/google/android/gms/internal/ads/zzgsu;

    move-result-object p4

    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzl:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zza:Lcom/google/android/gms/internal/ads/zzgia;

    .line 2
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgia;->zzb()Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzheh;->zzq(Lcom/google/common/util/concurrent/ListenableFuture;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    goto :goto_0

    .line 18
    :cond_0
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zza:Lcom/google/android/gms/internal/ads/zzgia;

    .line 3
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgia;->zzb()Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    .line 2
    :goto_0
    new-instance v1, Lcom/google/android/gms/internal/ads/zzgfo;

    const/4 v6, 0x0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zzgfo;-><init>(Lcom/google/android/gms/internal/ads/zzgfq;Landroid/content/Context;Ljava/lang/String;Landroid/view/View;Landroid/app/Activity;)V

    invoke-static {}, Lcom/google/android/gms/internal/ads/zzhey;->zza()Ljava/util/concurrent/Executor;

    move-result-object p1

    .line 4
    invoke-static {v0, v1, p1}, Lcom/google/android/gms/internal/ads/zzheh;->zzj(Lcom/google/common/util/concurrent/ListenableFuture;Lcom/google/android/gms/internal/ads/zzhdo;Ljava/util/concurrent/Executor;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p1

    .line 5
    :try_start_0
    invoke-virtual {p4}, Lcom/google/android/gms/internal/ads/zzgsu;->zza()V

    iget-wide p2, v2, Lcom/google/android/gms/internal/ads/zzgfq;->zzf:J

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 6
    invoke-interface {p1, p2, p3, v0}, Lcom/google/common/util/concurrent/ListenableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;
    :try_end_0
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 7
    :try_start_1
    invoke-virtual {p4, p1}, Lcom/google/android/gms/internal/ads/zzgsu;->zzb(Ljava/lang/Throwable;)V

    .line 8
    throw p1

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 9
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Thread;->interrupt()V

    .line 10
    invoke-virtual {p4, p1}, Lcom/google/android/gms/internal/ads/zzgsu;->zzb(Ljava/lang/Throwable;)V

    const-string p2, ""

    goto :goto_1

    :catch_1
    move-exception v0

    move-object p1, v0

    .line 11
    invoke-virtual {p1}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    if-eqz p2, :cond_1

    move-object p1, p2

    .line 12
    :cond_1
    invoke-virtual {p4, p1}, Lcom/google/android/gms/internal/ads/zzgsu;->zzb(Ljava/lang/Throwable;)V

    const/4 p1, 0x3

    .line 13
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    .line 3
    :catch_2
    iget-boolean p2, v2, Lcom/google/android/gms/internal/ads/zzgfq;->zzl:Z

    if-eqz p2, :cond_2

    const/4 p2, 0x0

    .line 14
    invoke-interface {p1, p2}, Lcom/google/common/util/concurrent/ListenableFuture;->cancel(Z)Z

    :cond_2
    iget-object p1, v2, Lcom/google/android/gms/internal/ads/zzgfq;->zzd:Lcom/google/android/gms/internal/ads/zzgsw;

    const/16 p2, 0x3a

    .line 15
    invoke-virtual {p1, p2}, Lcom/google/android/gms/internal/ads/zzgsw;->zzb(I)V

    const/16 p1, 0x11

    .line 16
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 17
    :goto_1
    invoke-virtual {p4}, Lcom/google/android/gms/internal/ads/zzgsu;->zzc()V

    iget-object p1, v2, Lcom/google/android/gms/internal/ads/zzgfq;->zze:Lcom/google/android/gms/internal/ads/zzghg;

    .line 18
    invoke-interface {p1}, Lcom/google/android/gms/internal/ads/zzghg;->zzb()V

    return-object p2

    :catchall_1
    move-exception v0

    move-object p1, v0

    .line 17
    invoke-virtual {p4}, Lcom/google/android/gms/internal/ads/zzgsu;->zzc()V

    iget-object p2, v2, Lcom/google/android/gms/internal/ads/zzgfq;->zze:Lcom/google/android/gms/internal/ads/zzghg;

    .line 18
    invoke-interface {p2}, Lcom/google/android/gms/internal/ads/zzghg;->zzb()V

    .line 19
    throw p1
.end method

.method public final zze(Ljava/util/List;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzc:Lcom/google/android/gms/internal/ads/zzgrp;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ads/zzgrp;->zza(Ljava/util/List;)V

    return-void
.end method

.method public final zzf(Landroid/view/InputEvent;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzb:Lcom/google/android/gms/internal/ads/zzgix;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ads/zzgix;->zze(Landroid/view/InputEvent;)V

    return-void
.end method

.method final synthetic zzg(Landroid/content/Context;Ljava/lang/Void;)Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 0

    .line 1
    iget-object p2, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzb:Lcom/google/android/gms/internal/ads/zzgix;

    invoke-virtual {p2, p1}, Lcom/google/android/gms/internal/ads/zzgix;->zzb(Landroid/content/Context;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p1

    return-object p1
.end method

.method final synthetic zzh(Landroid/content/Context;Ljava/lang/String;Landroid/view/View;Landroid/app/Activity;Ljava/lang/Void;)Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 0

    .line 1
    iget-object p2, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzb:Lcom/google/android/gms/internal/ads/zzgix;

    const/4 p5, 0x0

    invoke-virtual {p2, p1, p5, p3, p4}, Lcom/google/android/gms/internal/ads/zzgix;->zzc(Landroid/content/Context;Ljava/lang/String;Landroid/view/View;Landroid/app/Activity;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p1

    return-object p1
.end method

.method final synthetic zzi(Landroid/content/Context;Ljava/lang/String;Landroid/view/View;Landroid/app/Activity;Ljava/lang/Void;)Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 0

    .line 1
    iget-object p4, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzb:Lcom/google/android/gms/internal/ads/zzgix;

    const/4 p5, 0x0

    invoke-virtual {p4, p1, p2, p3, p5}, Lcom/google/android/gms/internal/ads/zzgix;->zzd(Landroid/content/Context;Ljava/lang/String;Landroid/view/View;Landroid/app/Activity;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p1

    return-object p1
.end method

.method public final zzj()I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgfq;->zzb:Lcom/google/android/gms/internal/ads/zzgix;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgix;->zzh()I

    move-result v0

    return v0
.end method
