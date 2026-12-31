.class Lcom/mimi/screenoff/HeadsetService$5;
.super Ljava/lang/Object;
.source "HeadsetService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimi/screenoff/HeadsetService;->doTap()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mimi/screenoff/HeadsetService;

.field private final synthetic val$app:Landroid/content/Context;

.field private final synthetic val$cx:I

.field private final synthetic val$cy:I


# direct methods
.method constructor <init>(Lcom/mimi/screenoff/HeadsetService;Landroid/content/Context;II)V
    .locals 0

    .prologue
    .line 153
    iput-object p1, p0, Lcom/mimi/screenoff/HeadsetService$5;->this$0:Lcom/mimi/screenoff/HeadsetService;

    iput-object p2, p0, Lcom/mimi/screenoff/HeadsetService$5;->val$app:Landroid/content/Context;

    iput p3, p0, Lcom/mimi/screenoff/HeadsetService$5;->val$cx:I

    iput p4, p0, Lcom/mimi/screenoff/HeadsetService$5;->val$cy:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 155
    iget-object v0, p0, Lcom/mimi/screenoff/HeadsetService$5;->val$app:Landroid/content/Context;

    iget v3, p0, Lcom/mimi/screenoff/HeadsetService$5;->val$cx:I

    iget v4, p0, Lcom/mimi/screenoff/HeadsetService$5;->val$cy:I

    invoke-static {v0, v3, v4}, Lcom/mimi/screenoff/ScreenController;->tap(Landroid/content/Context;II)V

    .line 156
    invoke-static {}, Lcom/mimi/screenoff/ScreenController;->lastPlaying()I

    move-result v0

    .line 157
    if-ltz v0, :cond_0

    .line 158
    iget-object v3, p0, Lcom/mimi/screenoff/HeadsetService$5;->this$0:Lcom/mimi/screenoff/HeadsetService;

    if-lez v0, :cond_2

    move v0, v1

    :goto_0
    invoke-static {v3, v0}, Lcom/mimi/screenoff/HeadsetService;->access$5(Lcom/mimi/screenoff/HeadsetService;Z)V

    .line 159
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v0, "\u7ea2\u679c\u73b0\u5728="

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)

    iget-object v0, p0, Lcom/mimi/screenoff/HeadsetService$5;->this$0:Lcom/mimi/screenoff/HeadsetService;

    invoke-static {v0}, Lcom/mimi/screenoff/HeadsetService;->access$6(Lcom/mimi/screenoff/HeadsetService;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "\u64ad\u653e"

    :goto_1
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\uff0c\u540c\u6b65\u7ed9\u8033\u673a"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mimi/screenoff/ScreenController;->appLog(Ljava/lang/String;)V

    .line 160
    iget-object v0, p0, Lcom/mimi/screenoff/HeadsetService$5;->this$0:Lcom/mimi/screenoff/HeadsetService;

    invoke-static {v0}, Lcom/mimi/screenoff/HeadsetService;->access$7(Lcom/mimi/screenoff/HeadsetService;)V

    .line 163
    :cond_0
    const-wide/16 v4, 0xbb8

    :try_start_0
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 164
    :goto_2
    invoke-static {}, Lcom/mimi/screenoff/ScreenController;->playingNow()I

    move-result v3

    .line 165
    if-ltz v3, :cond_1

    if-lez v3, :cond_4

    move v0, v1

    :goto_3
    iget-object v4, p0, Lcom/mimi/screenoff/HeadsetService$5;->this$0:Lcom/mimi/screenoff/HeadsetService;

    invoke-static {v4}, Lcom/mimi/screenoff/HeadsetService;->access$6(Lcom/mimi/screenoff/HeadsetService;)Z

    move-result v4

    if-eq v0, v4, :cond_1

    .line 166
    iget-object v0, p0, Lcom/mimi/screenoff/HeadsetService$5;->this$0:Lcom/mimi/screenoff/HeadsetService;

    if-lez v3, :cond_5

    :goto_4
    invoke-static {v0, v1}, Lcom/mimi/screenoff/HeadsetService;->access$5(Lcom/mimi/screenoff/HeadsetService;Z)V

    .line 167
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v0, "\u590d\u6838\uff1a\u7ea2\u679c\u5b9e\u9645="

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)

    iget-object v0, p0, Lcom/mimi/screenoff/HeadsetService$5;->this$0:Lcom/mimi/screenoff/HeadsetService;

    invoke-static {v0}, Lcom/mimi/screenoff/HeadsetService;->access$6(Lcom/mimi/screenoff/HeadsetService;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "\u64ad\u653e"

    :goto_5
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff0c\u5df2\u66f4\u6b63"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mimi/screenoff/ScreenController;->appLog(Ljava/lang/String;)V

    .line 168
    iget-object v0, p0, Lcom/mimi/screenoff/HeadsetService$5;->this$0:Lcom/mimi/screenoff/HeadsetService;

    invoke-static {v0}, Lcom/mimi/screenoff/HeadsetService;->access$7(Lcom/mimi/screenoff/HeadsetService;)V

    .line 170
    :cond_1
    return-void

    :cond_2
    move v0, v2

    .line 158
    goto :goto_0

    .line 159
    :cond_3
    const-string v0, "\u6682\u505c"

    goto :goto_1

    :cond_4
    move v0, v2

    .line 165
    goto :goto_3

    :cond_5
    move v1, v2

    .line 166
    goto :goto_4

    .line 167
    :cond_6
    const-string v0, "\u6682\u505c"

    goto :goto_5

    :catch_0
    move-exception v0

    goto :goto_2
.end method
