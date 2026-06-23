.class public Lcom/uhf/uhfdemo/MyApp;
.super Landroid/app/Application;
.source "MyApp.java"


# static fields
.field public static MaxPower:I

.field public static UHF:[B

.field public static currentInvtDataType:I

.field public static if5100Module:Z

.field public static if7100Module:Z

.field public static ifASCII:Z

.field public static ifAutoStopLabel:Z

.field public static ifFirst:Z

.field public static ifLockTagRead:Z

.field public static ifOpenSound:Z

.field public static ifRMModule:Z

.field public static ifSupportR2000Fun:Z

.field public static ifUM510:Z

.field public static isChangeBaud:Z

.field public static isLowPower:Z

.field public static isShangHaiTaoPinCustom:Z

.field public static isZhuYanCustom:Z

.field public static isZhuYanCustomReading:Z

.field private static myApp:Lcom/uhf/uhfdemo/MyApp;

.field public static powerChange:Z

.field public static powerSize:I

.field public static protocolType:I

.field public static saveSet:Z

.field public static stopLabelTime:I


# instance fields
.field private miScanInterface:Lcom/example/iscandemo/iScanInterface;

.field private soundID:I

.field private soundPool:Landroid/media/SoundPool;

.field private uhfMangerImpl:Lcom/uhf/base/UHFManager;

.field public volume:F


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [B

    .line 25
    fill-array-data v0, :array_0

    sput-object v0, Lcom/uhf/uhfdemo/MyApp;->UHF:[B

    const/4 v0, 0x0

    .line 32
    sput-boolean v0, Lcom/uhf/uhfdemo/MyApp;->ifOpenSound:Z

    const/4 v1, -0x1

    .line 36
    sput v1, Lcom/uhf/uhfdemo/MyApp;->currentInvtDataType:I

    const/4 v2, 0x1

    .line 37
    sput-boolean v2, Lcom/uhf/uhfdemo/MyApp;->ifSupportR2000Fun:Z

    .line 38
    sput-boolean v0, Lcom/uhf/uhfdemo/MyApp;->if5100Module:Z

    .line 39
    sput-boolean v0, Lcom/uhf/uhfdemo/MyApp;->if7100Module:Z

    .line 40
    sput-boolean v0, Lcom/uhf/uhfdemo/MyApp;->ifRMModule:Z

    .line 42
    sput-boolean v0, Lcom/uhf/uhfdemo/MyApp;->ifLockTagRead:Z

    .line 43
    sput-boolean v0, Lcom/uhf/uhfdemo/MyApp;->ifUM510:Z

    .line 46
    sput-boolean v0, Lcom/uhf/uhfdemo/MyApp;->ifASCII:Z

    .line 49
    sput-boolean v0, Lcom/uhf/uhfdemo/MyApp;->ifAutoStopLabel:Z

    .line 52
    sput v1, Lcom/uhf/uhfdemo/MyApp;->stopLabelTime:I

    .line 55
    sput v2, Lcom/uhf/uhfdemo/MyApp;->protocolType:I

    .line 57
    sput-boolean v2, Lcom/uhf/uhfdemo/MyApp;->ifFirst:Z

    const/4 v1, 0x5

    .line 59
    sput v1, Lcom/uhf/uhfdemo/MyApp;->powerSize:I

    .line 61
    sput-boolean v0, Lcom/uhf/uhfdemo/MyApp;->powerChange:Z

    const/16 v1, 0x21

    .line 63
    sput v1, Lcom/uhf/uhfdemo/MyApp;->MaxPower:I

    .line 66
    sput-boolean v2, Lcom/uhf/uhfdemo/MyApp;->saveSet:Z

    .line 68
    sput-boolean v0, Lcom/uhf/uhfdemo/MyApp;->isShangHaiTaoPinCustom:Z

    .line 70
    sput-boolean v0, Lcom/uhf/uhfdemo/MyApp;->isZhuYanCustom:Z

    .line 72
    sput-boolean v0, Lcom/uhf/uhfdemo/MyApp;->isZhuYanCustomReading:Z

    .line 75
    sput-boolean v0, Lcom/uhf/uhfdemo/MyApp;->isLowPower:Z

    .line 76
    sput-boolean v0, Lcom/uhf/uhfdemo/MyApp;->isChangeBaud:Z

    return-void

    nop

    :array_0
    .array-data 1
        0x1t
        0x2t
        0x3t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 73
    iput v0, p0, Lcom/uhf/uhfdemo/MyApp;->volume:F

    return-void
.end method

.method public static getMyApp()Lcom/uhf/uhfdemo/MyApp;
    .locals 1

    .line 96
    sget-object v0, Lcom/uhf/uhfdemo/MyApp;->myApp:Lcom/uhf/uhfdemo/MyApp;

    return-object v0
.end method

.method private isApkInDebug()Z
    .locals 2

    const/4 v0, 0x0

    .line 135
    :try_start_0
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/MyApp;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 136
    iget v1, v1, Landroid/content/pm/ApplicationInfo;->flags:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :catch_0
    :cond_0
    return v0
.end method


# virtual methods
.method public getUhfMangerImpl()Lcom/uhf/base/UHFManager;
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/uhf/uhfdemo/MyApp;->uhfMangerImpl:Lcom/uhf/base/UHFManager;

    return-object v0
.end method

.method public getiScanInterface()Lcom/example/iscandemo/iScanInterface;
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/uhf/uhfdemo/MyApp;->miScanInterface:Lcom/example/iscandemo/iScanInterface;

    return-object v0
.end method

.method public onCreate()V
    .locals 4

    .line 82
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 83
    sput-object p0, Lcom/uhf/uhfdemo/MyApp;->myApp:Lcom/uhf/uhfdemo/MyApp;

    .line 84
    invoke-static {p0}, Lcom/tencent/mmkv/MMKV;->initialize(Landroid/content/Context;)Ljava/lang/String;

    .line 87
    invoke-direct {p0}, Lcom/uhf/uhfdemo/MyApp;->isApkInDebug()Z

    move-result v0

    sput-boolean v0, Lcom/uhf/util/MLog;->ifShown:Z

    .line 88
    new-instance v0, Landroid/media/SoundPool;

    const/16 v1, 0xa

    const/4 v2, 0x3

    const/4 v3, 0x5

    invoke-direct {v0, v1, v2, v3}, Landroid/media/SoundPool;-><init>(III)V

    iput-object v0, p0, Lcom/uhf/uhfdemo/MyApp;->soundPool:Landroid/media/SoundPool;

    const/high16 v1, 0x7f0e0000

    const/4 v2, 0x1

    .line 89
    invoke-virtual {v0, p0, v1, v2}, Landroid/media/SoundPool;->load(Landroid/content/Context;II)I

    move-result v0

    iput v0, p0, Lcom/uhf/uhfdemo/MyApp;->soundID:I

    .line 90
    invoke-static {}, Lcom/uhf/util/MyCrashHandler;->getInstance()Lcom/uhf/util/MyCrashHandler;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/uhf/util/MyCrashHandler;->init(Landroid/content/Context;)V

    return-void
.end method

.method public playSound()V
    .locals 7

    .line 115
    iget-object v0, p0, Lcom/uhf/uhfdemo/MyApp;->soundPool:Landroid/media/SoundPool;

    iget v1, p0, Lcom/uhf/uhfdemo/MyApp;->soundID:I

    iget v3, p0, Lcom/uhf/uhfdemo/MyApp;->volume:F

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/high16 v6, 0x3f800000    # 1.0f

    move v2, v3

    invoke-virtual/range {v0 .. v6}, Landroid/media/SoundPool;->play(IFFIIF)I

    return-void
.end method

.method public setUhfMangerImpl(Lcom/uhf/base/UHFManager;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lcom/uhf/uhfdemo/MyApp;->uhfMangerImpl:Lcom/uhf/base/UHFManager;

    return-void
.end method

.method public setVolume(F)V
    .locals 2

    const-string v0, "audio"

    .line 119
    invoke-virtual {p0, v0}, Lcom/uhf/uhfdemo/MyApp;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    const/4 v1, 0x1

    .line 120
    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0

    const/4 v1, 0x6

    if-le v0, v1, :cond_0

    .line 121
    iput p1, p0, Lcom/uhf/uhfdemo/MyApp;->volume:F

    .line 122
    iget-object v0, p0, Lcom/uhf/uhfdemo/MyApp;->soundPool:Landroid/media/SoundPool;

    iget v1, p0, Lcom/uhf/uhfdemo/MyApp;->soundID:I

    invoke-virtual {v0, v1, p1, p1}, Landroid/media/SoundPool;->setVolume(IFF)V

    :cond_0
    return-void
.end method
