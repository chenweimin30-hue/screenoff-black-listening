.class Lcom/mimi/screenoff/ScreenController$2;
.super Ljava/lang/Object;
.source "ScreenController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimi/screenoff/ScreenController;->setScreen(Landroid/content/Context;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$app:Landroid/content/Context;

.field private final synthetic val$on:Z


# direct methods
.method constructor <init>(ZLandroid/content/Context;)V
    .locals 0

    .prologue
    .line 65
    iput-boolean p1, p0, Lcom/mimi/screenoff/ScreenController$2;->val$on:Z

    iput-object p2, p0, Lcom/mimi/screenoff/ScreenController$2;->val$app:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 68
    :try_start_0
    invoke-static {}, Lcom/mimi/screenoff/ScreenController;->access$1()Lcom/mimi/screenoff/IUserService;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mimi/screenoff/ScreenController$2;->val$on:Z

    invoke-interface {v0, v1}, Lcom/mimi/screenoff/IUserService;->setScreenOn(Z)Z

    move-result v0

    .line 69
    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/mimi/screenoff/ScreenController$2;->val$app:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)

    invoke-static {}, Lcom/mimi/screenoff/ScreenController;->access$1()Lcom/mimi/screenoff/IUserService;

    move-result-object v2

    invoke-interface {v2}, Lcom/mimi/screenoff/IUserService;->lastError()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mimi/screenoff/ScreenController;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 74
    :cond_0
    :goto_0
    return-void

    .line 70
    :cond_1
    iget-boolean v0, p0, Lcom/mimi/screenoff/ScreenController$2;->val$on:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimi/screenoff/ScreenController$2;->val$app:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/mimi/screenoff/ScreenController$2;->val$app:Landroid/content/Context;

    const-class v3, Lcom/mimi/screenoff/HeadsetService;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 71
    :catch_0
    move-exception v0

    .line 72
    iget-object v1, p0, Lcom/mimi/screenoff/ScreenController$2;->val$app:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u51fa\u9519\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mimi/screenoff/ScreenController;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0
.end method
