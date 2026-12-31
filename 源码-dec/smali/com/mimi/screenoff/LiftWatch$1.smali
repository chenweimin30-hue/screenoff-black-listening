.class Lcom/mimi/screenoff/LiftWatch$1;
.super Ljava/lang/Object;
.source "LiftWatch.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimi/screenoff/LiftWatch;->start(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$proxMax:F


# direct methods
.method constructor <init>(F)V
    .registers 2

    .line 54
    iput p1, p0, Lcom/mimi/screenoff/LiftWatch$1;->val$proxMax:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .registers 3

    .line 61
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .registers 5

    .line 57
    :try_start_0
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v0, 0x0

    aget p1, p1, v0

    .line 58
    iget v1, p0, Lcom/mimi/screenoff/LiftWatch$1;->val$proxMax:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_16

    iget v1, p0, Lcom/mimi/screenoff/LiftWatch$1;->val$proxMax:F

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    cmpg-float p1, p1, v1

    if-gez p1, :cond_16

    const/4 v0, 0x1

    :cond_16
    invoke-static {v0}, Lcom/mimi/screenoff/LiftWatch;->access$0(Z)V
    :try_end_19
    .catchall {:try_start_0 .. :try_end_19} :catchall_1a

    goto :goto_1b

    .line 59
    :catchall_1a
    move-exception p1

    :goto_1b
    nop

    .line 60
    return-void
.end method
