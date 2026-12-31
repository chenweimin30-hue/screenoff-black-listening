.class Lcom/mimi/screenoff/HeadsetService$3;
.super Landroid/media/session/MediaSession$Callback;
.source "HeadsetService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimi/screenoff/HeadsetService;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mimi/screenoff/HeadsetService;


# direct methods
.method constructor <init>(Lcom/mimi/screenoff/HeadsetService;)V
    .locals 0

    .prologue
    .line 117
    iput-object p1, p0, Lcom/mimi/screenoff/HeadsetService$3;->this$0:Lcom/mimi/screenoff/HeadsetService;

    invoke-direct {p0}, Landroid/media/session/MediaSession$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onMediaButtonEvent(Landroid/content/Intent;)Z
    .locals 3

    .prologue
    .line 119
    const-string v0, "android.intent.extra.KEY_EVENT"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/view/KeyEvent;

    .line 120
    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u4f1a\u8bdd\u6536\u5230 key="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)

    invoke-virtual {v0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " action="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mimi/screenoff/ScreenController;->appLog(Ljava/lang/String;)V

    .line 121
    :cond_0
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_2

    .line 122
    invoke-virtual {v0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    .line 123
    const/16 v1, 0x55

    if-eq v0, v1, :cond_1

    const/16 v1, 0x4f

    if-eq v0, v1, :cond_1

    .line 124
    const/16 v1, 0x7e

    if-eq v0, v1, :cond_1

    const/16 v1, 0x7f

    if-ne v0, v1, :cond_2

    .line 125
    :cond_1
    iget-object v0, p0, Lcom/mimi/screenoff/HeadsetService$3;->this$0:Lcom/mimi/screenoff/HeadsetService;

    invoke-static {v0}, Lcom/mimi/screenoff/HeadsetService;->access$4(Lcom/mimi/screenoff/HeadsetService;)V

    .line 128
    :cond_2
    const/4 v0, 0x1

    return v0
.end method

.method public onPause()V
    .locals 1

    .prologue
    .line 131
    const-string v0, "onPause"

    invoke-static {v0}, Lcom/mimi/screenoff/ScreenController;->appLog(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/mimi/screenoff/HeadsetService$3;->this$0:Lcom/mimi/screenoff/HeadsetService;

    invoke-static {v0}, Lcom/mimi/screenoff/HeadsetService;->access$4(Lcom/mimi/screenoff/HeadsetService;)V

    return-void
.end method

.method public onPlay()V
    .locals 1

    .prologue
    .line 130
    const-string v0, "onPlay"

    invoke-static {v0}, Lcom/mimi/screenoff/ScreenController;->appLog(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/mimi/screenoff/HeadsetService$3;->this$0:Lcom/mimi/screenoff/HeadsetService;

    invoke-static {v0}, Lcom/mimi/screenoff/HeadsetService;->access$4(Lcom/mimi/screenoff/HeadsetService;)V

    return-void
.end method
