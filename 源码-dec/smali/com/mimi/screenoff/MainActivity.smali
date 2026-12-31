.class public Lcom/mimi/screenoff/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 9
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 11
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 14
    :try_start_0
    invoke-static {}, Lrikka/shizuku/Shizuku;->pingBinder()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 15
    invoke-static {}, Lrikka/shizuku/Shizuku;->checkSelfPermission()I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    if-nez v0, :cond_0

    .line 14
    const/4 v0, 0x1

    .line 17
    :goto_0
    if-eqz v0, :cond_1

    .line 18
    invoke-static {p0}, Lcom/mimi/screenoff/ScreenController;->startHeadset(Landroid/content/Context;)V

    .line 19
    invoke-static {p0, v1}, Lcom/mimi/screenoff/ScreenController;->setScreen(Landroid/content/Context;Z)V

    .line 24
    :goto_1
    invoke-virtual {p0}, Lcom/mimi/screenoff/MainActivity;->finish()V

    .line 25
    return-void

    :cond_0
    move v0, v1

    .line 14
    goto :goto_0

    :catch_0
    move-exception v0

    move v0, v1

    goto :goto_0

    .line 21
    :cond_1
    const-string v0, "\u8fd8\u6ca1\u51c6\u5907\u597d\uff0c\u5148\u5728\u8bbe\u7f6e\u9875\u5b8c\u6210\u6388\u6743"

    invoke-static {p0, v0}, Lcom/mimi/screenoff/ScreenController;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 22
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimi/screenoff/SettingsActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/mimi/screenoff/MainActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_1
.end method
