.class public Lcom/cyd/serialport/SerialPortControl;
.super Ljava/lang/Object;
.source "SerialPortControl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cyd/serialport/SerialPortControl$MySingleton;
    }
.end annotation


# instance fields
.field public mFd:Ljava/io/FileDescriptor;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    :try_start_0
    const-string v0, "serialportJni"

    .line 9
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 11
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/cyd/serialport/SerialPortControl$1;)V
    .locals 0

    .line 5
    invoke-direct {p0}, Lcom/cyd/serialport/SerialPortControl;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/cyd/serialport/SerialPortControl;
    .locals 1

    .line 16
    sget-object v0, Lcom/cyd/serialport/SerialPortControl$MySingleton;->singleton:Lcom/cyd/serialport/SerialPortControl;

    return-object v0
.end method

.method public static native ioControl(Ljava/lang/String;I)Z
.end method

.method public static native writeFile(Ljava/lang/String;I)Z
.end method


# virtual methods
.method public native closeUart()Z
.end method

.method public getMFD(Ljava/lang/String;IICI)Ljava/io/FileDescriptor;
    .locals 0

    .line 50
    invoke-virtual/range {p0 .. p5}, Lcom/cyd/serialport/SerialPortControl;->openUart(Ljava/lang/String;IICI)Ljava/io/FileDescriptor;

    move-result-object p1

    iput-object p1, p0, Lcom/cyd/serialport/SerialPortControl;->mFd:Ljava/io/FileDescriptor;

    return-object p1
.end method

.method public native openUart(Ljava/lang/String;IICI)Ljava/io/FileDescriptor;
.end method
