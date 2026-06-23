.class public Landroid/serialport/SerialPort;
.super Ljava/lang/Object;
.source ""


# static fields
.field private static final DEFAULT_SU_PATH:Ljava/lang/String; = "/system/bin/su"

.field private static final TAG:Ljava/lang/String; = "SerialPort"

.field private static sSuPath:Ljava/lang/String; = "/system/bin/su"


# instance fields
.field private mFd:Ljava/io/FileDescriptor;

.field private mFileInputStream:Ljava/io/FileInputStream;

.field private mFileOutputStream:Ljava/io/FileOutputStream;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "serial_port"

    .line 112
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;I)V
    .locals 1

    const/4 v0, 0x0

    .line 90
    invoke-direct {p0, p1, p2, v0}, Landroid/serialport/SerialPort;-><init>(Ljava/io/File;II)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;II)V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2, p3}, Landroid/serialport/SerialPort;->open(Ljava/lang/String;II)Ljava/io/FileDescriptor;

    move-result-object p1

    iput-object p1, p0, Landroid/serialport/SerialPort;->mFd:Ljava/io/FileDescriptor;

    if-eqz p1, :cond_0

    .line 80
    new-instance p2, Ljava/io/FileInputStream;

    invoke-direct {p2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V

    iput-object p2, p0, Landroid/serialport/SerialPort;->mFileInputStream:Ljava/io/FileInputStream;

    .line 81
    new-instance p1, Ljava/io/FileOutputStream;

    iget-object p2, p0, Landroid/serialport/SerialPort;->mFd:Ljava/io/FileDescriptor;

    invoke-direct {p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    iput-object p1, p0, Landroid/serialport/SerialPort;->mFileOutputStream:Ljava/io/FileOutputStream;

    return-void

    :cond_0
    const-string p1, "SerialPort"

    const-string p2, "native open returns null"

    .line 77
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1

    .line 94
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-direct {p0, v0, p2, p1}, Landroid/serialport/SerialPort;-><init>(Ljava/io/File;II)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .locals 1

    .line 86
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0, p2, p3}, Landroid/serialport/SerialPort;-><init>(Ljava/io/File;II)V

    return-void
.end method

.method private static native open(Ljava/lang/String;II)Ljava/io/FileDescriptor;
.end method

.method public static setSuPath(Ljava/lang/String;)V
    .locals 0

    if-nez p0, :cond_0

    return-void

    .line 45
    :cond_0
    sput-object p0, Landroid/serialport/SerialPort;->sSuPath:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public native close()V
.end method

.method public getInputStream()Ljava/io/InputStream;
    .locals 1

    .line 99
    iget-object v0, p0, Landroid/serialport/SerialPort;->mFileInputStream:Ljava/io/FileInputStream;

    return-object v0
.end method

.method public getOutputStream()Ljava/io/OutputStream;
    .locals 1

    .line 103
    iget-object v0, p0, Landroid/serialport/SerialPort;->mFileOutputStream:Ljava/io/FileOutputStream;

    return-object v0
.end method
