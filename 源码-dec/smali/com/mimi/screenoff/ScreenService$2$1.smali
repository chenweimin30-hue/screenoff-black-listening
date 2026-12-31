.class Lcom/mimi/screenoff/ScreenService$2$1;
.super Ljava/lang/Object;
.source "ScreenService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimi/screenoff/ScreenService$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mimi/screenoff/ScreenService$2;

.field private final synthetic val$er:Ljava/io/BufferedReader;


# direct methods
.method constructor <init>(Lcom/mimi/screenoff/ScreenService$2;Ljava/io/BufferedReader;)V
    .locals 0

    .prologue
    .line 175
    iput-object p1, p0, Lcom/mimi/screenoff/ScreenService$2$1;->this$1:Lcom/mimi/screenoff/ScreenService$2;

    iput-object p2, p0, Lcom/mimi/screenoff/ScreenService$2$1;->val$er:Ljava/io/BufferedReader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    .line 177
    const/4 v0, 0x0

    :goto_0
    :try_start_0
    iget-object v1, p0, Lcom/mimi/screenoff/ScreenService$2$1;->val$er:Ljava/io/BufferedReader;

    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    add-int/lit8 v1, v0, 0x1

    const/4 v3, 0x3

    if-lt v0, v3, :cond_1

    .line 178
    :cond_0
    :goto_1
    return-void

    .line 177
    :cond_1
    iget-object v0, p0, Lcom/mimi/screenoff/ScreenService$2$1;->this$1:Lcom/mimi/screenoff/ScreenService$2;

    invoke-static {v0}, Lcom/mimi/screenoff/ScreenService$2;->access$0(Lcom/mimi/screenoff/ScreenService$2;)Lcom/mimi/screenoff/ScreenService;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getevent\u9519\u8bef: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mimi/screenoff/ScreenService;->access$3(Lcom/mimi/screenoff/ScreenService;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_1
.end method
