.class Lcom/mimi/screenoff/SettingsActivity$3;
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
    .line 55
    iput-object p1, p0, Lcom/mimi/screenoff/SettingsActivity$3;->this$0:Lcom/mimi/screenoff/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 57
    invoke-static {}, Lrikka/shizuku/Shizuku;->pingBinder()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mimi/screenoff/SettingsActivity$3;->this$0:Lcom/mimi/screenoff/SettingsActivity;

    invoke-static {v0}, Lcom/mimi/screenoff/SettingsActivity;->access$0(Lcom/mimi/screenoff/SettingsActivity;)V

    .line 60
    :goto_0
    return-void

    .line 58
    :cond_0
    invoke-static {}, Lrikka/shizuku/Shizuku;->checkSelfPermission()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/mimi/screenoff/SettingsActivity$3;->this$0:Lcom/mimi/screenoff/SettingsActivity;

    invoke-static {v0}, Lcom/mimi/screenoff/SettingsActivity;->access$0(Lcom/mimi/screenoff/SettingsActivity;)V

    goto :goto_0

    .line 59
    :cond_1
    const/16 v0, 0x64

    invoke-static {v0}, Lrikka/shizuku/Shizuku;->requestPermission(I)V

    goto :goto_0
.end method
