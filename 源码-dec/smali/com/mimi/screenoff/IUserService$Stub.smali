.class public abstract Lcom/mimi/screenoff/IUserService$Stub;
.super Landroid/os/Binder;
.source "IUserService.java"

# interfaces
.implements Lcom/mimi/screenoff/IUserService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimi/screenoff/IUserService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimi/screenoff/IUserService$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.mimi.screenoff.IUserService"

.field static final TRANSACTION_debugLog:I = 0x7

.field static final TRANSACTION_destroy:I = 0xffff9b

.field static final TRANSACTION_lastError:I = 0x3

.field static final TRANSACTION_lastPlaying:I = 0x8

.field static final TRANSACTION_playingNow:I = 0x9

.field static final TRANSACTION_setScreenOn:I = 0x2

.field static final TRANSACTION_startKeyWatch:I = 0x5

.field static final TRANSACTION_stopKeyWatch:I = 0x6

.field static final TRANSACTION_tap:I = 0x4


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 54
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 56
    const-string v0, "com.mimi.screenoff.IUserService"

    invoke-virtual {p0, p0, v0}, Lcom/mimi/screenoff/IUserService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 57
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/mimi/screenoff/IUserService;
    .locals 2

    .prologue
    .line 64
    if-nez p0, :cond_0

    .line 65
    const/4 v0, 0x0

    .line 71
    :goto_0
    return-object v0

    .line 67
    :cond_0
    const-string v0, "com.mimi.screenoff.IUserService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 68
    if-eqz v0, :cond_1

    instance-of v1, v0, Lcom/mimi/screenoff/IUserService;

    if-eqz v1, :cond_1

    .line 69
    check-cast v0, Lcom/mimi/screenoff/IUserService;

    goto :goto_0

    .line 71
    :cond_1
    new-instance v0, Lcom/mimi/screenoff/IUserService$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/mimi/screenoff/IUserService$Stub$Proxy;-><init>(Landroid/os/IBinder;)

    goto :goto_0
.end method

.method public static getDefaultImpl()Lcom/mimi/screenoff/IUserService;
    .locals 1

    .prologue
    .line 391
    sget-object v0, Lcom/mimi/screenoff/IUserService$Stub$Proxy;->sDefaultImpl:Lcom/mimi/screenoff/IUserService;

    return-object v0
.end method

.method public static setDefaultImpl(Lcom/mimi/screenoff/IUserService;)Z
    .locals 1

    .prologue
    .line 384
    sget-object v0, Lcom/mimi/screenoff/IUserService$Stub$Proxy;->sDefaultImpl:Lcom/mimi/screenoff/IUserService;

    if-nez v0, :cond_0

    if-eqz p0, :cond_0

    .line 385
    sput-object p0, Lcom/mimi/screenoff/IUserService$Stub$Proxy;->sDefaultImpl:Lcom/mimi/screenoff/IUserService;

    .line 386
    const/4 v0, 0x1

    .line 388
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .prologue
    .line 75
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 79
    const-string v0, "com.mimi.screenoff.IUserService"

    .line 80
    sparse-switch p1, :sswitch_data_0

    .line 171
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    :goto_0
    return v1

    .line 84
    :sswitch_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)

    goto :goto_0

    .line 89
    :sswitch_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)

    .line 90
    invoke-virtual {p0}, Lcom/mimi/screenoff/IUserService$Stub;->destroy()V

    .line 91
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_0

    .line 96
    :sswitch_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)

    .line 98
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_1

    move v0, v1

    .line 99
    :goto_1
    invoke-virtual {p0, v0}, Lcom/mimi/screenoff/IUserService$Stub;->setScreenOn(Z)Z

    move-result v0

    .line 100
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 101
    if-eqz v0, :cond_0

    move v2, v1

    :cond_0
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_0

    :cond_1
    move v0, v2

    .line 98
    goto :goto_1

    .line 106
    :sswitch_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)

    .line 107
    invoke-virtual {p0}, Lcom/mimi/screenoff/IUserService$Stub;->lastError()Ljava/lang/String;

    move-result-object v0

    .line 108
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 109
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)

    goto :goto_0

    .line 114
    :sswitch_4
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)

    .line 116
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 118
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 119
    invoke-virtual {p0, v0, v3}, Lcom/mimi/screenoff/IUserService$Stub;->tap(II)Z

    move-result v0

    .line 120
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 121
    if-eqz v0, :cond_2

    move v2, v1

    :cond_2
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_0

    .line 126
    :sswitch_5
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)

    .line 128
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 130
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 132
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 133
    invoke-virtual {p0, v0, v3, v4}, Lcom/mimi/screenoff/IUserService$Stub;->startKeyWatch(III)Z

    move-result v0

    .line 134
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 135
    if-eqz v0, :cond_3

    move v2, v1

    :cond_3
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_0

    .line 140
    :sswitch_6
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)

    .line 141
    invoke-virtual {p0}, Lcom/mimi/screenoff/IUserService$Stub;->stopKeyWatch()V

    .line 142
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_0

    .line 147
    :sswitch_7
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)

    .line 148
    invoke-virtual {p0}, Lcom/mimi/screenoff/IUserService$Stub;->debugLog()Ljava/lang/String;

    move-result-object v0

    .line 149
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 150
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)

    goto/16 :goto_0

    .line 155
    :sswitch_8
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)

    .line 156
    invoke-virtual {p0}, Lcom/mimi/screenoff/IUserService$Stub;->lastPlaying()I

    move-result v0

    .line 157
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 158
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_0

    .line 163
    :sswitch_9
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)

    .line 164
    invoke-virtual {p0}, Lcom/mimi/screenoff/IUserService$Stub;->playingNow()I

    move-result v0

    .line 165
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 166
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_0

    .line 80
    nop

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_2
        0x3 -> :sswitch_3
        0x4 -> :sswitch_4
        0x5 -> :sswitch_5
        0x6 -> :sswitch_6
        0x7 -> :sswitch_7
        0x8 -> :sswitch_8
        0x9 -> :sswitch_9
        0xffff9b -> :sswitch_1
        0x5f4e5446 -> :sswitch_0
    .end sparse-switch
.end method
