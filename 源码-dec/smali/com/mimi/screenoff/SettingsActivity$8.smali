.class Lcom/mimi/screenoff/SettingsActivity$8;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimi/screenoff/SettingsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mimi/screenoff/SettingsActivity;

.field private final synthetic val$h:Landroid/os/Handler;

.field private final synthetic val$logView:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/mimi/screenoff/SettingsActivity;Landroid/widget/TextView;Landroid/os/Handler;)V
    .locals 0

    .prologue
    .line 98
    iput-object p1, p0, Lcom/mimi/screenoff/SettingsActivity$8;->this$0:Lcom/mimi/screenoff/SettingsActivity;

    iput-object p2, p0, Lcom/mimi/screenoff/SettingsActivity$8;->val$logView:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/mimi/screenoff/SettingsActivity$8;->val$h:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 100
    :try_start_0
    iget-object v0, p0, Lcom/mimi/screenoff/SettingsActivity$8;->val$logView:Landroid/widget/TextView;

    invoke-static {}, Lcom/mimi/screenoff/ScreenController;->getLog()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 101
    :goto_0
    iget-object v0, p0, Lcom/mimi/screenoff/SettingsActivity$8;->val$h:Landroid/os/Handler;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 102
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
