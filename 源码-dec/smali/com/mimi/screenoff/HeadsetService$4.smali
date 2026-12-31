.class Lcom/mimi/screenoff/HeadsetService$4;
.super Landroid/content/BroadcastReceiver;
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
    .line 137
    iput-object p1, p0, Lcom/mimi/screenoff/HeadsetService$4;->this$0:Lcom/mimi/screenoff/HeadsetService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .prologue
    .line 138
    iget-object v0, p0, Lcom/mimi/screenoff/HeadsetService$4;->this$0:Lcom/mimi/screenoff/HeadsetService;

    invoke-virtual {v0}, Lcom/mimi/screenoff/HeadsetService;->stopSelf()V

    return-void
.end method
