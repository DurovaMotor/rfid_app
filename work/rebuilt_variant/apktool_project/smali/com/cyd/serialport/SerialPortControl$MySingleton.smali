.class Lcom/cyd/serialport/SerialPortControl$MySingleton;
.super Ljava/lang/Object;
.source "SerialPortControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cyd/serialport/SerialPortControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MySingleton"
.end annotation


# static fields
.field static final singleton:Lcom/cyd/serialport/SerialPortControl;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 20
    new-instance v0, Lcom/cyd/serialport/SerialPortControl;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/cyd/serialport/SerialPortControl;-><init>(Lcom/cyd/serialport/SerialPortControl$1;)V

    sput-object v0, Lcom/cyd/serialport/SerialPortControl$MySingleton;->singleton:Lcom/cyd/serialport/SerialPortControl;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
