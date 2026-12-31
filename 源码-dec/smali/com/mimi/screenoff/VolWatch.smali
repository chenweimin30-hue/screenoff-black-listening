.class public final Lcom/mimi/screenoff/VolWatch;
.super Ljava/lang/Object;
.source "VolWatch.java"


# static fields
.field private static app:Landroid/content/Context;

.field private static volatile base:I

.field private static volatile on:Z


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0()Landroid/content/Context;
    .registers 1

    .line 10
    sget-object v0, Lcom/mimi/screenoff/VolWatch;->app:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$1()Z
    .registers 1

    .line 8
    sget-boolean v0, Lcom/mimi/screenoff/VolWatch;->on:Z

    return v0
.end method

.method static synthetic access$2()I
    .registers 1

    .line 9
    sget v0, Lcom/mimi/screenoff/VolWatch;->base:I

    return v0
.end method

.method static synthetic access$3(Z)V
    .registers 1

    .line 8
    sput-boolean p0, Lcom/mimi/screenoff/VolWatch;->on:Z

    return-void
.end method

.method public static start(Landroid/content/Context;)V
    .registers 4

    .line 15
    invoke-static {}, Lcom/mimi/screenoff/VolWatch;->stop()V

    .line 17
    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 18
    if-nez p0, :cond_a

    return-void

    .line 19
    :cond_a
    sput-object p0, Lcom/mimi/screenoff/VolWatch;->app:Landroid/content/Context;

    .line 20
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    .line 21
    if-nez p0, :cond_17

    return-void

    .line 22
    :cond_17
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result p0

    sput p0, Lcom/mimi/screenoff/VolWatch;->base:I

    .line 23
    const/4 p0, 0x1

    sput-boolean p0, Lcom/mimi/screenoff/VolWatch;->on:Z

    .line 24
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mimi/screenoff/VolWatch$1;

    invoke-direct {v1}, Lcom/mimi/screenoff/VolWatch$1;-><init>()V

    .line 42
    const-string v2, "volwatch"

    .line 24
    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 43
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 44
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 45
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "\u97f3\u91cf\u53d8\u5316\u540e\u5907\u76d1\u542c\u5df2\u542f\u52a8(\u57fa\u51c6="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v0, Lcom/mimi/screenoff/VolWatch;->base:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/mimi/screenoff/ScreenController;->appLog(Ljava/lang/String;)V
    :try_end_4d
    .catchall {:try_start_3 .. :try_end_4d} :catchall_4e

    goto :goto_4f

    .line 46
    :catchall_4e
    move-exception p0

    :goto_4f
    nop

    .line 47
    return-void
.end method

.method public static stop()V
    .registers 1

    .line 50
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mimi/screenoff/VolWatch;->on:Z

    .line 51
    return-void
.end method
