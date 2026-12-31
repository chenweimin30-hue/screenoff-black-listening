.class Lcom/mimi/screenoff/ScreenController$1;
.super Ljava/lang/Object;
.source "ScreenController.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimi/screenoff/ScreenController;->ensure(Landroid/content/Context;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$r:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;)V
    .locals 0

    .prologue
    .line 54
    iput-object p1, p0, Lcom/mimi/screenoff/ScreenController$1;->val$r:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 1

    .prologue
    .line 56
    invoke-static {p2}, Lcom/mimi/screenoff/IUserService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mimi/screenoff/IUserService;

    move-result-object v0

    invoke-static {v0}, Lcom/mimi/screenoff/ScreenController;->access$0(Lcom/mimi/screenoff/IUserService;)V

    .line 57
    iget-object v0, p0, Lcom/mimi/screenoff/ScreenController$1;->val$r:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 58
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    .prologue
    .line 59
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/mimi/screenoff/ScreenController;->access$0(Lcom/mimi/screenoff/IUserService;)V

    return-void
.end method
