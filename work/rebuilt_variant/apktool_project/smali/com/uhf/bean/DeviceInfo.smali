.class public Lcom/uhf/bean/DeviceInfo;
.super Ljava/lang/Object;
.source "DeviceInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/uhf/bean/DeviceInfo$MySingleton;
    }
.end annotation


# instance fields
.field private deviceCode:Ljava/lang/String;

.field private ifHaveTrigger:Z

.field private isM128Device:Z

.field private isT1UDevice:Z

.field private powerManagerName:Ljava/lang/String;

.field private powerOffCMD:[B

.field private powerOnCMD:[B

.field private serialPortName:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/uhf/bean/DeviceInfo$1;)V
    .locals 0

    .line 3
    invoke-direct {p0}, Lcom/uhf/bean/DeviceInfo;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/uhf/bean/DeviceInfo;
    .locals 1

    .line 6
    sget-object v0, Lcom/uhf/bean/DeviceInfo$MySingleton;->singleton:Lcom/uhf/bean/DeviceInfo;

    return-object v0
.end method


# virtual methods
.method public getDeviceCode()Ljava/lang/String;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/uhf/bean/DeviceInfo;->deviceCode:Ljava/lang/String;

    return-object v0
.end method

.method public getPowerManagerName()Ljava/lang/String;
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/uhf/bean/DeviceInfo;->powerManagerName:Ljava/lang/String;

    return-object v0
.end method

.method public getPowerOffCMD()[B
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/uhf/bean/DeviceInfo;->powerOffCMD:[B

    return-object v0
.end method

.method public getPowerOnCMD()[B
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/uhf/bean/DeviceInfo;->powerOnCMD:[B

    return-object v0
.end method

.method public getSerialPortName()Ljava/lang/String;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/uhf/bean/DeviceInfo;->serialPortName:Ljava/lang/String;

    return-object v0
.end method

.method public isIfHaveTrigger()Z
    .locals 1

    .line 49
    iget-boolean v0, p0, Lcom/uhf/bean/DeviceInfo;->ifHaveTrigger:Z

    return v0
.end method

.method public isM128Device()Z
    .locals 1

    .line 41
    iget-boolean v0, p0, Lcom/uhf/bean/DeviceInfo;->isM128Device:Z

    return v0
.end method

.method public isT1UDevice()Z
    .locals 1

    .line 33
    iget-boolean v0, p0, Lcom/uhf/bean/DeviceInfo;->isT1UDevice:Z

    return v0
.end method

.method public setDeviceCode(Ljava/lang/String;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/uhf/bean/DeviceInfo;->deviceCode:Ljava/lang/String;

    return-void
.end method

.method public setIfHaveTrigger(Z)V
    .locals 0

    .line 53
    iput-boolean p1, p0, Lcom/uhf/bean/DeviceInfo;->ifHaveTrigger:Z

    return-void
.end method

.method public setIsM128Device(Z)V
    .locals 0

    .line 45
    iput-boolean p1, p0, Lcom/uhf/bean/DeviceInfo;->isM128Device:Z

    return-void
.end method

.method public setIsT1UDevice(Z)V
    .locals 0

    .line 37
    iput-boolean p1, p0, Lcom/uhf/bean/DeviceInfo;->isT1UDevice:Z

    return-void
.end method

.method public setPowerManagerName(Ljava/lang/String;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/uhf/bean/DeviceInfo;->powerManagerName:Ljava/lang/String;

    return-void
.end method

.method public setPowerOffCMD([B)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/uhf/bean/DeviceInfo;->powerOffCMD:[B

    return-void
.end method

.method public setPowerOnCMD([B)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/uhf/bean/DeviceInfo;->powerOnCMD:[B

    return-void
.end method

.method public setSerialPortName(Ljava/lang/String;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/uhf/bean/DeviceInfo;->serialPortName:Ljava/lang/String;

    return-void
.end method
