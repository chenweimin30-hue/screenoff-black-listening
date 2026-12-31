.class Lcom/mimi/screenoff/HeadsetService$1;
.super Ljava/lang/Object;
.source "HeadsetService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimi/screenoff/HeadsetService;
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
    .line 98
    iput-object p1, p0, Lcom/mimi/screenoff/HeadsetService$1;->this$0:Lcom/mimi/screenoff/HeadsetService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 100
    iget-object v0, p0, Lcom/mimi/screenoff/HeadsetService$1;->this$0:Lcom/mimi/screenoff/HeadsetService;

    invoke-static {v0}, Lcom/mimi/screenoff/HeadsetService;->access$0(Lcom/mimi/screenoff/HeadsetService;)V

    .line 101
    iget-object v0, p0, Lcom/mimi/screenoff/HeadsetService$1;->this$0:Lcom/mimi/screenoff/HeadsetService;

    invoke-static {v0}, Lcom/mimi/screenoff/HeadsetService;->access$1(Lcom/mimi/screenoff/HeadsetService;)V

    .line 102
    iget-object v0, p0, Lcom/mimi/screenoff/HeadsetService$1;->this$0:Lcom/mimi/screenoff/HeadsetService;

    invoke-static {v0}, Lcom/mimi/screenoff/HeadsetService;->access$2(Lcom/mimi/screenoff/HeadsetService;)V

    .line 103
    return-void
.end method
