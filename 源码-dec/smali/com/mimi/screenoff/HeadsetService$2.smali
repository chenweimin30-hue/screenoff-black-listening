.class Lcom/mimi/screenoff/HeadsetService$2;
.super Ljava/lang/Object;
.source "HeadsetService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimi/screenoff/HeadsetService;->startSilentAudio()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mimi/screenoff/HeadsetService;

.field private final synthetic val$myGen:I

.field private final synthetic val$t:Landroid/media/AudioTrack;


# direct methods
.method constructor <init>(Lcom/mimi/screenoff/HeadsetService;ILandroid/media/AudioTrack;)V
    .locals 0

    .prologue
    .line 61
    iput-object p1, p0, Lcom/mimi/screenoff/HeadsetService$2;->this$0:Lcom/mimi/screenoff/HeadsetService;

    iput p2, p0, Lcom/mimi/screenoff/HeadsetService$2;->val$myGen:I

    iput-object p3, p0, Lcom/mimi/screenoff/HeadsetService$2;->val$t:Landroid/media/AudioTrack;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 63
    const/16 v1, 0x1000

    new-array v2, v1, [S

    .line 64
    :goto_0
    array-length v1, v2

    if-lt v0, v1, :cond_0

    .line 65
    :goto_1
    iget v0, p0, Lcom/mimi/screenoff/HeadsetService$2;->val$myGen:I

    iget-object v1, p0, Lcom/mimi/screenoff/HeadsetService$2;->this$0:Lcom/mimi/screenoff/HeadsetService;

    invoke-static {v1}, Lcom/mimi/screenoff/HeadsetService;->access$3(Lcom/mimi/screenoff/HeadsetService;)I

    move-result v1

    if-eq v0, v1, :cond_2

    .line 68
    :goto_2
    return-void

    .line 64
    :cond_0
    rem-int/lit8 v1, v0, 0x2

    if-nez v1, :cond_1

    const/4 v1, 0x1

    :goto_3
    int-to-short v1, v1

    aput-short v1, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, -0x1

    goto :goto_3

    .line 66
    :cond_2
    :try_start_0
    iget-object v0, p0, Lcom/mimi/screenoff/HeadsetService$2;->val$t:Landroid/media/AudioTrack;

    const/4 v1, 0x0

    array-length v3, v2

    invoke-virtual {v0, v2, v1, v3}, Landroid/media/AudioTrack;->write([SII)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_2
.end method
