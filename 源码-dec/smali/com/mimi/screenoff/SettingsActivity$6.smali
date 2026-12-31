.class Lcom/mimi/screenoff/SettingsActivity$6;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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


# direct methods
.method constructor <init>(Lcom/mimi/screenoff/SettingsActivity;)V
    .locals 0

    .prologue
    .line 71
    iput-object p1, p0, Lcom/mimi/screenoff/SettingsActivity$6;->this$0:Lcom/mimi/screenoff/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .prologue
    .line 73
    iget-object v0, p0, Lcom/mimi/screenoff/SettingsActivity$6;->this$0:Lcom/mimi/screenoff/SettingsActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/mimi/screenoff/SettingsActivity$6;->this$0:Lcom/mimi/screenoff/SettingsActivity;

    const-class v3, Lcom/mimi/screenoff/HeadsetService;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Lcom/mimi/screenoff/SettingsActivity;->stopService(Landroid/content/Intent;)Z

    .line 74
    return-void
.end method
