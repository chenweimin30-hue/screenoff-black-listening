.class Lcom/mimi/screenoff/SettingsActivity$1;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Lrikka/shizuku/Shizuku$OnRequestPermissionResultListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimi/screenoff/SettingsActivity;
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
    .line 18
    iput-object p1, p0, Lcom/mimi/screenoff/SettingsActivity$1;->this$0:Lcom/mimi/screenoff/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRequestPermissionResult(II)V
    .locals 1

    .prologue
    .line 20
    iget-object v0, p0, Lcom/mimi/screenoff/SettingsActivity$1;->this$0:Lcom/mimi/screenoff/SettingsActivity;

    invoke-static {v0}, Lcom/mimi/screenoff/SettingsActivity;->access$0(Lcom/mimi/screenoff/SettingsActivity;)V

    .line 21
    return-void
.end method
