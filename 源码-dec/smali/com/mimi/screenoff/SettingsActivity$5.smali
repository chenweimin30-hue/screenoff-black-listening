.class Lcom/mimi/screenoff/SettingsActivity$5;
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
    .line 65
    iput-object p1, p0, Lcom/mimi/screenoff/SettingsActivity$5;->this$0:Lcom/mimi/screenoff/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 67
    iget-object v0, p0, Lcom/mimi/screenoff/SettingsActivity$5;->this$0:Lcom/mimi/screenoff/SettingsActivity;

    invoke-static {v0}, Lcom/mimi/screenoff/ScreenController;->startHeadset(Landroid/content/Context;)V

    .line 68
    iget-object v0, p0, Lcom/mimi/screenoff/SettingsActivity$5;->this$0:Lcom/mimi/screenoff/SettingsActivity;

    const-string v1, "\u5df2\u542f\u52a8\u3002\u4e0b\u62c9\u901a\u77e5\u680f\u5e94\u80fd\u770b\u5230\u300c\u9ed1\u5c4f\u542c\u5267\u8fd0\u884c\u4e2d\u300d\uff0c\u6309\u8033\u673a\u64ad\u653e\u952e\u624b\u673a\u4f1a\u77ed\u9707"

    invoke-static {v0, v1}, Lcom/mimi/screenoff/ScreenController;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 69
    return-void
.end method
