.class Lcom/mimi/screenoff/SettingsActivity$4;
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
    .line 62
    iput-object p1, p0, Lcom/mimi/screenoff/SettingsActivity$4;->this$0:Lcom/mimi/screenoff/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 63
    iget-object v0, p0, Lcom/mimi/screenoff/SettingsActivity$4;->this$0:Lcom/mimi/screenoff/SettingsActivity;

    invoke-static {v0}, Lcom/mimi/screenoff/ScreenController;->startHeadset(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/mimi/screenoff/SettingsActivity$4;->this$0:Lcom/mimi/screenoff/SettingsActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mimi/screenoff/ScreenController;->setScreen(Landroid/content/Context;Z)V

    return-void
.end method
