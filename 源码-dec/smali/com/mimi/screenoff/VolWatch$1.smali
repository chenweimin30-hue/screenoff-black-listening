.class Lcom/mimi/screenoff/VolWatch$1;
.super Ljava/lang/Object;
.source "VolWatch.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimi/screenoff/VolWatch;->start(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 27
    :try_start_0
    # getter for: Lcom/mimi/screenoff/VolWatch;->app:Landroid/content/Context;
    invoke-static {}, Lcom/mimi/screenoff/VolWatch;->access$0()Landroid/content/Context;

    move-result-object v0

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 28
    if-nez v0, :cond_f

    return-void

    .line 29
    :cond_f
    # getter for: Lcom/mimi/screenoff/VolWatch;->on:Z
    invoke-static {}, Lcom/mimi/screenoff/VolWatch;->access$1()Z

    move-result v1
    :try_end_13
    .catchall {:try_start_0 .. :try_end_13} :catchall_62

    if-nez v1, :cond_16

    .line 40
    goto :goto_63

    .line 30
    :cond_16
    const-wide/16 v1, 0xc8

    :try_start_18
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1b
    .catchall {:try_start_18 .. :try_end_1b} :catchall_60

    .line 31
    :try_start_1b
    # getter for: Lcom/mimi/screenoff/VolWatch;->on:Z
    invoke-static {}, Lcom/mimi/screenoff/VolWatch;->access$1()Z

    move-result v1

    if-nez v1, :cond_22

    return-void

    .line 32
    :cond_22
    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v1

    .line 33
    # getter for: Lcom/mimi/screenoff/VolWatch;->base:I
    invoke-static {}, Lcom/mimi/screenoff/VolWatch;->access$2()I

    move-result v2

    if-eq v1, v2, :cond_f

    .line 34
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/mimi/screenoff/VolWatch;->access$3(Z)V

    .line 35
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u68c0\u6d4b\u5230\u97f3\u91cf\u53d8\u5316("

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    # getter for: Lcom/mimi/screenoff/VolWatch;->base:I
    invoke-static {}, Lcom/mimi/screenoff/VolWatch;->access$2()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\u2192"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")\uff0c\u6309\u97f3\u91cf\u952e\u5904\u7406\uff1a\u6062\u590d\u5c4f\u5e55"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mimi/screenoff/ScreenController;->appLog(Ljava/lang/String;)V

    .line 36
    # getter for: Lcom/mimi/screenoff/VolWatch;->app:Landroid/content/Context;
    invoke-static {}, Lcom/mimi/screenoff/VolWatch;->access$0()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/mimi/screenoff/ScreenController;->setScreen(Landroid/content/Context;Z)V
    :try_end_5f
    .catchall {:try_start_1b .. :try_end_5f} :catchall_62

    .line 37
    return-void

    .line 30
    :catchall_60
    move-exception v0

    return-void

    .line 40
    :catchall_62
    move-exception v0

    .line 41
    :goto_63
    return-void
.end method
