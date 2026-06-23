.class public Lcom/uhf/uhfdemo/MainActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/uhf/uhfdemo/MainActivity$EmshStatusBroadcastReceiver;,
        Lcom/uhf/uhfdemo/MainActivity$PowerCapacityBroadcastReceiver;,
        Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;
    }
.end annotation


# instance fields
.field private currentFragment:Ljava/lang/Object;

.field private currentPowerStatus:I

.field private currentPowerStatusT1U:I

.field private ifCharge:Z

.field private ifPowerOn:Z

.field private ifRequesetPermission:Z

.field private inventoryTag:Landroid/widget/ImageView;

.field private volatile lastTime:J

.field private mEmshStatusReceiver:Lcom/uhf/uhfdemo/MainActivity$EmshStatusBroadcastReceiver;

.field private mInventoryFragment:Lcom/uhf/uhfdemo/InventoryFragment;

.field private mLeftFragment:Lcom/uhf/uhfdemo/LeftFragment;

.field private mOnLowPower:Lcom/uhf/event/OnLowPower;

.field private mRightFragment:Lcom/uhf/uhfdemo/RightFragment;

.field private mSearchFragment:Lcom/uhf/uhfdemo/SearchFragment;

.field private mTimer:Ljava/util/Timer;

.field private mTimerTask:Ljava/util/TimerTask;

.field private manager:Landroidx/fragment/app/FragmentManager;

.field private mkv:Lcom/tencent/mmkv/MMKV;

.field private oldStatue:I

.field private pageId:[I

.field public powerCapacity:Lcom/uhf/uhfdemo/MainActivity$PowerCapacityBroadcastReceiver;

.field private powerStatusCheck:Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;

.field private final requestPermissionCode:I

.field private rfidThread:Lcom/uhf/event/GetRFIDThread;

.field private savedInstanceState:Landroid/os/Bundle;

.field private searchTag:Landroid/widget/ImageView;

.field private setPower:I

.field private tag1:Ljava/lang/String;

.field private tag2:Ljava/lang/String;

.field private tag3:Ljava/lang/String;

.field private tag4:Ljava/lang/String;

.field private toLeft:Landroid/widget/ImageView;

.field private toRight:Landroid/widget/ImageView;

.field wakeLock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 68
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 80
    iput-boolean v0, p0, Lcom/uhf/uhfdemo/MainActivity;->ifCharge:Z

    .line 83
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v1

    iput-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->rfidThread:Lcom/uhf/event/GetRFIDThread;

    const/4 v1, 0x0

    .line 84
    iput-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->mTimer:Ljava/util/Timer;

    .line 85
    iput-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->mTimerTask:Ljava/util/TimerTask;

    const/4 v1, 0x1

    .line 86
    iput-boolean v1, p0, Lcom/uhf/uhfdemo/MainActivity;->ifRequesetPermission:Z

    const/16 v1, 0x21

    .line 88
    iput v1, p0, Lcom/uhf/uhfdemo/MainActivity;->setPower:I

    .line 204
    iput v0, p0, Lcom/uhf/uhfdemo/MainActivity;->currentPowerStatus:I

    .line 260
    iput v0, p0, Lcom/uhf/uhfdemo/MainActivity;->currentPowerStatusT1U:I

    const/16 v0, 0xa

    .line 408
    iput v0, p0, Lcom/uhf/uhfdemo/MainActivity;->requestPermissionCode:I

    const/4 v0, 0x4

    new-array v0, v0, [I

    .line 491
    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->pageId:[I

    const-wide/16 v0, 0x0

    .line 568
    iput-wide v0, p0, Lcom/uhf/uhfdemo/MainActivity;->lastTime:J

    const-string v0, "TAG1"

    .line 608
    iput-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->tag1:Ljava/lang/String;

    const-string v0, "TAG2"

    iput-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->tag2:Ljava/lang/String;

    const-string v0, "TAG3"

    iput-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->tag3:Ljava/lang/String;

    const-string v0, "TAG4"

    iput-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->tag4:Ljava/lang/String;

    const/4 v0, -0x1

    .line 723
    iput v0, p0, Lcom/uhf/uhfdemo/MainActivity;->oldStatue:I

    return-void

    :array_0
    .array-data 4
        0x7f09016b
        0x7f09016c
        0x7f090107
        0x7f0900d2
    .end array-data
.end method

.method static synthetic access$000(Lcom/uhf/uhfdemo/MainActivity;)Z
    .locals 0

    .line 68
    iget-boolean p0, p0, Lcom/uhf/uhfdemo/MainActivity;->ifPowerOn:Z

    return p0
.end method

.method static synthetic access$002(Lcom/uhf/uhfdemo/MainActivity;Z)Z
    .locals 0

    .line 68
    iput-boolean p1, p0, Lcom/uhf/uhfdemo/MainActivity;->ifPowerOn:Z

    return p1
.end method

.method static synthetic access$100(Lcom/uhf/uhfdemo/MainActivity;)V
    .locals 0

    .line 68
    invoke-direct {p0}, Lcom/uhf/uhfdemo/MainActivity;->monitorEmsh()V

    return-void
.end method

.method static synthetic access$1000(Lcom/uhf/uhfdemo/MainActivity;)Landroid/widget/ImageView;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/uhf/uhfdemo/MainActivity;->inventoryTag:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/uhf/uhfdemo/MainActivity;)I
    .locals 0

    .line 68
    iget p0, p0, Lcom/uhf/uhfdemo/MainActivity;->oldStatue:I

    return p0
.end method

.method static synthetic access$1102(Lcom/uhf/uhfdemo/MainActivity;I)I
    .locals 0

    .line 68
    iput p1, p0, Lcom/uhf/uhfdemo/MainActivity;->oldStatue:I

    return p1
.end method

.method static synthetic access$1202(Lcom/uhf/uhfdemo/MainActivity;Z)Z
    .locals 0

    .line 68
    iput-boolean p1, p0, Lcom/uhf/uhfdemo/MainActivity;->ifCharge:Z

    return p1
.end method

.method static synthetic access$200(Lcom/uhf/uhfdemo/MainActivity;)V
    .locals 0

    .line 68
    invoke-direct {p0}, Lcom/uhf/uhfdemo/MainActivity;->getModuleInfo()V

    return-void
.end method

.method static synthetic access$300(Lcom/uhf/uhfdemo/MainActivity;)V
    .locals 0

    .line 68
    invoke-direct {p0}, Lcom/uhf/uhfdemo/MainActivity;->ua01DeviceToConfigure()V

    return-void
.end method

.method static synthetic access$500(Lcom/uhf/uhfdemo/MainActivity;)I
    .locals 0

    .line 68
    iget p0, p0, Lcom/uhf/uhfdemo/MainActivity;->currentPowerStatus:I

    return p0
.end method

.method static synthetic access$502(Lcom/uhf/uhfdemo/MainActivity;I)I
    .locals 0

    .line 68
    iput p1, p0, Lcom/uhf/uhfdemo/MainActivity;->currentPowerStatus:I

    return p1
.end method

.method static synthetic access$600(Lcom/uhf/uhfdemo/MainActivity;)I
    .locals 0

    .line 68
    iget p0, p0, Lcom/uhf/uhfdemo/MainActivity;->currentPowerStatusT1U:I

    return p0
.end method

.method static synthetic access$602(Lcom/uhf/uhfdemo/MainActivity;I)I
    .locals 0

    .line 68
    iput p1, p0, Lcom/uhf/uhfdemo/MainActivity;->currentPowerStatusT1U:I

    return p1
.end method

.method static synthetic access$700(Lcom/uhf/uhfdemo/MainActivity;)Ljava/lang/Object;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/uhf/uhfdemo/MainActivity;->currentFragment:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$800(Lcom/uhf/uhfdemo/MainActivity;)Lcom/uhf/event/OnLowPower;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/uhf/uhfdemo/MainActivity;->mOnLowPower:Lcom/uhf/event/OnLowPower;

    return-object p0
.end method

.method static synthetic access$802(Lcom/uhf/uhfdemo/MainActivity;Lcom/uhf/event/OnLowPower;)Lcom/uhf/event/OnLowPower;
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mOnLowPower:Lcom/uhf/event/OnLowPower;

    return-object p1
.end method

.method static synthetic access$900(Lcom/uhf/uhfdemo/MainActivity;)Landroid/widget/ImageView;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/uhf/uhfdemo/MainActivity;->searchTag:Landroid/widget/ImageView;

    return-object p0
.end method

.method private getModuleInfo()V
    .locals 9

    const-wide/16 v0, 0x9c4

    .line 334
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 335
    sget-object v0, Lcom/uhf/base/UHFModuleType;->UM_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v1

    const-string v2, "inventoryMode"

    const/16 v3, 0x21

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ne v0, v1, :cond_4

    .line 338
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->hardwareVerGet()Ljava/lang/String;

    move-result-object v0

    .line 339
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 342
    invoke-virtual {v0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v6, 0x37

    const/16 v7, 0x35

    if-eq v1, v6, :cond_1

    const/16 v6, 0x34

    if-eq v1, v6, :cond_1

    if-eq v1, v7, :cond_1

    const/16 v6, 0x31

    if-ne v1, v6, :cond_0

    goto :goto_0

    :cond_0
    move v6, v5

    goto :goto_1

    :cond_1
    :goto_0
    move v6, v4

    .line 343
    :goto_1
    sput-boolean v6, Lcom/uhf/uhfdemo/MyApp;->ifSupportR2000Fun:Z

    .line 344
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "ifMode = "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v8, Lcom/uhf/uhfdemo/MyApp;->ifSupportR2000Fun:Z

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v8, " ver ="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    if-ne v1, v7, :cond_2

    goto :goto_2

    :cond_2
    move v4, v5

    .line 345
    :goto_2
    sput-boolean v4, Lcom/uhf/uhfdemo/MyApp;->ifUM510:Z

    .line 347
    :cond_3
    sget-boolean v0, Lcom/uhf/uhfdemo/MyApp;->ifSupportR2000Fun:Z

    invoke-direct {p0, v0, v5}, Lcom/uhf/uhfdemo/MainActivity;->judgeModuleTypeAndRefreshUI(ZZ)V

    goto/16 :goto_4

    .line 348
    :cond_4
    sget-object v0, Lcom/uhf/base/UHFModuleType;->SLR_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v1

    if-ne v0, v1, :cond_9

    .line 349
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->getUHFModuleType()Ljava/lang/String;

    move-result-object v0

    .line 350
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "type = "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    .line 351
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "SLR5100"

    .line 352
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 353
    sput-boolean v4, Lcom/uhf/uhfdemo/MyApp;->if5100Module:Z

    .line 354
    invoke-direct {p0, v5, v5}, Lcom/uhf/uhfdemo/MainActivity;->judgeModuleTypeAndRefreshUI(ZZ)V

    :cond_5
    const-string v1, "7100"

    .line 356
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "3100"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "SIM5100"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "3700"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "3600"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 357
    :cond_6
    sput-boolean v4, Lcom/uhf/uhfdemo/MyApp;->if7100Module:Z

    .line 358
    invoke-direct {p0, v4, v5}, Lcom/uhf/uhfdemo/MainActivity;->judgeModuleTypeAndRefreshUI(ZZ)V

    .line 359
    sget-boolean v0, Lcom/uhf/uhfdemo/MyApp;->saveSet:Z

    const/4 v1, 0x3

    if-eqz v0, :cond_7

    .line 360
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-static {}, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;

    move-result-object v6

    invoke-virtual {v6, v2, v1}, Lcom/tencent/mmkv/MMKV;->decodeInt(Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v0, v6}, Lcom/uhf/base/UHFManager;->slrInventoryModeSet(I)Z

    .line 361
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-static {}, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;

    move-result-object v6

    const-string v7, "power"

    invoke-virtual {v6, v7, v3}, Lcom/tencent/mmkv/MMKV;->decodeInt(Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v0, v6}, Lcom/uhf/base/UHFManager;->powerSet(I)Z

    .line 362
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-static {}, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;

    move-result-object v6

    const-string v7, "frequencyModeSet"

    invoke-virtual {v6, v7, v1}, Lcom/tencent/mmkv/MMKV;->decodeInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/uhf/base/UHFManager;->frequencyModeSet(I)Z

    .line 363
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-static {}, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;

    move-result-object v1

    const-string v6, "GroupReadMode"

    invoke-virtual {v1, v6, v4}, Lcom/tencent/mmkv/MMKV;->decodeInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/uhf/base/UHFManager;->setGroupReadMode(I)Z

    goto :goto_3

    .line 365
    :cond_7
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/uhf/base/UHFManager;->slrInventoryModeSet(I)Z

    .line 369
    :cond_8
    :goto_3
    invoke-static {}, Lcom/uhf/util/MUtil;->cancleDialog()V

    goto :goto_4

    .line 370
    :cond_9
    sget-object v0, Lcom/uhf/base/UHFModuleType;->RM_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v1

    if-ne v0, v1, :cond_a

    .line 371
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->getRFIDProtocolStandard()I

    .line 372
    sput-boolean v4, Lcom/uhf/uhfdemo/MyApp;->ifRMModule:Z

    .line 373
    invoke-direct {p0, v5, v5}, Lcom/uhf/uhfdemo/MainActivity;->judgeModuleTypeAndRefreshUI(ZZ)V

    .line 374
    invoke-static {}, Lcom/uhf/util/MUtil;->cancleDialog()V

    .line 375
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getModuleInfo: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/base/UHFManager;->powerGet()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TAG"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    .line 376
    :cond_a
    sget-object v0, Lcom/uhf/base/UHFModuleType;->GX_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v1

    if-ne v0, v1, :cond_b

    .line 377
    invoke-static {}, Lcom/uhf/util/MUtil;->cancleDialog()V

    .line 378
    invoke-direct {p0, v5, v4}, Lcom/uhf/uhfdemo/MainActivity;->judgeModuleTypeAndRefreshUI(ZZ)V

    .line 380
    :cond_b
    :goto_4
    sget-boolean v0, Lcom/uhf/uhfdemo/MyApp;->powerChange:Z

    if-eqz v0, :cond_c

    .line 381
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-static {}, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;

    move-result-object v1

    const-string v4, "setPower"

    invoke-virtual {v1, v4, v3}, Lcom/tencent/mmkv/MMKV;->decodeInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v6, 0x5

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/uhf/base/UHFManager;->powerSet(I)Z

    .line 382
    invoke-static {}, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;

    move-result-object v0

    invoke-virtual {v0, v4, v3}, Lcom/tencent/mmkv/MMKV;->decodeInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/uhf/uhfdemo/MyApp;->powerSize:I

    .line 384
    :cond_c
    sget-boolean v0, Lcom/uhf/uhfdemo/MyApp;->isZhuYanCustom:Z

    if-eqz v0, :cond_d

    .line 385
    invoke-static {}, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v2, v1}, Lcom/tencent/mmkv/MMKV;->decodeInt(Ljava/lang/String;I)I

    move-result v0

    .line 386
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v2

    invoke-virtual {v2}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/uhf/base/UHFManager;->slrInventoryModeSet(I)Z

    if-ne v0, v1, :cond_d

    .line 388
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0, v5}, Lcom/uhf/base/UHFManager;->sessionModeSet(I)Z

    :cond_d
    return-void
.end method

.method private init()V
    .locals 2

    const v0, 0x7f09016b

    .line 106
    invoke-virtual {p0, v0}, Lcom/uhf/uhfdemo/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->toLeft:Landroid/widget/ImageView;

    const v0, 0x7f09016c

    .line 107
    invoke-virtual {p0, v0}, Lcom/uhf/uhfdemo/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->toRight:Landroid/widget/ImageView;

    const v0, 0x7f090107

    .line 108
    invoke-virtual {p0, v0}, Lcom/uhf/uhfdemo/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->searchTag:Landroid/widget/ImageView;

    const v0, 0x7f0900d2

    .line 109
    invoke-virtual {p0, v0}, Lcom/uhf/uhfdemo/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->inventoryTag:Landroid/widget/ImageView;

    .line 110
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    iput-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->manager:Landroidx/fragment/app/FragmentManager;

    const v0, 0x7f0f005d

    .line 113
    invoke-virtual {p0, v0}, Lcom/uhf/uhfdemo/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/uhf/util/MUtil;->showProgressDialog(Ljava/lang/String;Landroid/content/Context;)V

    .line 114
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->rfidThread:Lcom/uhf/event/GetRFIDThread;

    invoke-virtual {v0}, Lcom/uhf/event/GetRFIDThread;->start()V

    .line 115
    invoke-static {}, Lcom/uhf/util/ThreadUtil;->getInstance()Lcom/uhf/util/ThreadUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/util/ThreadUtil;->getExService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/uhf/uhfdemo/MainActivity$1;

    invoke-direct {v1, p0}, Lcom/uhf/uhfdemo/MainActivity$1;-><init>(Lcom/uhf/uhfdemo/MainActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 138
    invoke-direct {p0, v0}, Lcom/uhf/uhfdemo/MainActivity;->setCurrentPage(I)V

    .line 139
    invoke-direct {p0}, Lcom/uhf/uhfdemo/MainActivity;->registerPowerCapacity()V

    .line 140
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/MainActivity;->acquireWakeLock()V

    return-void
.end method

.method private initFragment(Landroid/os/Bundle;)V
    .locals 4

    .line 612
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    iput-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->manager:Landroidx/fragment/app/FragmentManager;

    .line 614
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    if-eqz p1, :cond_4

    .line 617
    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->tag1:Ljava/lang/String;

    const-string v2, "TAG"

    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 618
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v2

    iget-object v3, p0, Lcom/uhf/uhfdemo/MainActivity;->tag1:Ljava/lang/String;

    invoke-virtual {v2, p1, v3}, Landroidx/fragment/app/FragmentManager;->getFragment(Landroid/os/Bundle;Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v2

    check-cast v2, Lcom/uhf/uhfdemo/LeftFragment;

    iput-object v2, p0, Lcom/uhf/uhfdemo/MainActivity;->mLeftFragment:Lcom/uhf/uhfdemo/LeftFragment;

    .line 619
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v2

    iget-object v3, p0, Lcom/uhf/uhfdemo/MainActivity;->tag2:Ljava/lang/String;

    invoke-virtual {v2, p1, v3}, Landroidx/fragment/app/FragmentManager;->getFragment(Landroid/os/Bundle;Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v2

    check-cast v2, Lcom/uhf/uhfdemo/RightFragment;

    iput-object v2, p0, Lcom/uhf/uhfdemo/MainActivity;->mRightFragment:Lcom/uhf/uhfdemo/RightFragment;

    .line 620
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v2

    iget-object v3, p0, Lcom/uhf/uhfdemo/MainActivity;->tag3:Ljava/lang/String;

    invoke-virtual {v2, p1, v3}, Landroidx/fragment/app/FragmentManager;->getFragment(Landroid/os/Bundle;Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v2

    check-cast v2, Lcom/uhf/uhfdemo/SearchFragment;

    iput-object v2, p0, Lcom/uhf/uhfdemo/MainActivity;->mSearchFragment:Lcom/uhf/uhfdemo/SearchFragment;

    .line 621
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v2

    iget-object v3, p0, Lcom/uhf/uhfdemo/MainActivity;->tag4:Ljava/lang/String;

    invoke-virtual {v2, p1, v3}, Landroidx/fragment/app/FragmentManager;->getFragment(Landroid/os/Bundle;Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object p1

    check-cast p1, Lcom/uhf/uhfdemo/InventoryFragment;

    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mInventoryFragment:Lcom/uhf/uhfdemo/InventoryFragment;

    .line 622
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->tag1:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 623
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mLeftFragment:Lcom/uhf/uhfdemo/LeftFragment;

    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->currentFragment:Ljava/lang/Object;

    .line 624
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mRightFragment:Lcom/uhf/uhfdemo/RightFragment;

    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->mSearchFragment:Lcom/uhf/uhfdemo/SearchFragment;

    invoke-virtual {p1, v1}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->mInventoryFragment:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-virtual {p1, v1}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    goto :goto_0

    .line 625
    :cond_0
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->tag2:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 626
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mRightFragment:Lcom/uhf/uhfdemo/RightFragment;

    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->currentFragment:Ljava/lang/Object;

    .line 627
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mLeftFragment:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->mSearchFragment:Lcom/uhf/uhfdemo/SearchFragment;

    invoke-virtual {p1, v1}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->mInventoryFragment:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-virtual {p1, v1}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    goto :goto_0

    .line 628
    :cond_1
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->tag3:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 629
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mSearchFragment:Lcom/uhf/uhfdemo/SearchFragment;

    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->currentFragment:Ljava/lang/Object;

    .line 630
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mLeftFragment:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->mRightFragment:Lcom/uhf/uhfdemo/RightFragment;

    invoke-virtual {p1, v1}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->mInventoryFragment:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-virtual {p1, v1}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    goto :goto_0

    .line 631
    :cond_2
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->tag4:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 632
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mInventoryFragment:Lcom/uhf/uhfdemo/InventoryFragment;

    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->currentFragment:Ljava/lang/Object;

    .line 633
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mLeftFragment:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->mRightFragment:Lcom/uhf/uhfdemo/RightFragment;

    invoke-virtual {p1, v1}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->mSearchFragment:Lcom/uhf/uhfdemo/SearchFragment;

    invoke-virtual {p1, v1}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 635
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->currentFragment:Ljava/lang/Object;

    check-cast p1, Landroidx/fragment/app/Fragment;

    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentTransaction;->show(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    goto :goto_1

    .line 638
    :cond_4
    new-instance p1, Lcom/uhf/uhfdemo/LeftFragment;

    invoke-direct {p1}, Lcom/uhf/uhfdemo/LeftFragment;-><init>()V

    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mLeftFragment:Lcom/uhf/uhfdemo/LeftFragment;

    .line 639
    new-instance p1, Lcom/uhf/uhfdemo/RightFragment;

    invoke-direct {p1}, Lcom/uhf/uhfdemo/RightFragment;-><init>()V

    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mRightFragment:Lcom/uhf/uhfdemo/RightFragment;

    .line 640
    new-instance p1, Lcom/uhf/uhfdemo/SearchFragment;

    invoke-direct {p1}, Lcom/uhf/uhfdemo/SearchFragment;-><init>()V

    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mSearchFragment:Lcom/uhf/uhfdemo/SearchFragment;

    .line 641
    new-instance p1, Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-direct {p1}, Lcom/uhf/uhfdemo/InventoryFragment;-><init>()V

    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mInventoryFragment:Lcom/uhf/uhfdemo/InventoryFragment;

    .line 643
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mLeftFragment:Lcom/uhf/uhfdemo/LeftFragment;

    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->tag1:Ljava/lang/String;

    const v2, 0x7f090127

    invoke-virtual {v0, v2, p1, v1}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 644
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mRightFragment:Lcom/uhf/uhfdemo/RightFragment;

    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->tag2:Ljava/lang/String;

    invoke-virtual {v0, v2, p1, v1}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 645
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mSearchFragment:Lcom/uhf/uhfdemo/SearchFragment;

    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->tag3:Ljava/lang/String;

    invoke-virtual {v0, v2, p1, v1}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 646
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mInventoryFragment:Lcom/uhf/uhfdemo/InventoryFragment;

    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->tag4:Ljava/lang/String;

    invoke-virtual {v0, v2, p1, v1}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 647
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mRightFragment:Lcom/uhf/uhfdemo/RightFragment;

    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 648
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mSearchFragment:Lcom/uhf/uhfdemo/SearchFragment;

    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 649
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mInventoryFragment:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 650
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    .line 653
    :goto_1
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mLeftFragment:Lcom/uhf/uhfdemo/LeftFragment;

    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->currentFragment:Ljava/lang/Object;

    return-void
.end method

.method private judgeModuleTypeAndRefreshUI(ZZ)V
    .locals 1

    .line 394
    new-instance v0, Lcom/uhf/uhfdemo/MainActivity$2;

    invoke-direct {v0, p0, p1, p2}, Lcom/uhf/uhfdemo/MainActivity$2;-><init>(Lcom/uhf/uhfdemo/MainActivity;ZZ)V

    invoke-virtual {p0, v0}, Lcom/uhf/uhfdemo/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private monitorEmsh()V
    .locals 7

    .line 445
    new-instance v0, Lcom/uhf/uhfdemo/MainActivity$EmshStatusBroadcastReceiver;

    invoke-direct {v0, p0}, Lcom/uhf/uhfdemo/MainActivity$EmshStatusBroadcastReceiver;-><init>(Lcom/uhf/uhfdemo/MainActivity;)V

    iput-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->mEmshStatusReceiver:Lcom/uhf/uhfdemo/MainActivity$EmshStatusBroadcastReceiver;

    .line 446
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.extra.EMSH_STATUS"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 447
    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->mEmshStatusReceiver:Lcom/uhf/uhfdemo/MainActivity$EmshStatusBroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/uhf/uhfdemo/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 449
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->mTimer:Ljava/util/Timer;

    .line 450
    new-instance v2, Lcom/uhf/uhfdemo/MainActivity$3;

    invoke-direct {v2, p0}, Lcom/uhf/uhfdemo/MainActivity$3;-><init>(Lcom/uhf/uhfdemo/MainActivity;)V

    iput-object v2, p0, Lcom/uhf/uhfdemo/MainActivity;->mTimerTask:Ljava/util/TimerTask;

    .line 458
    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->mTimer:Ljava/util/Timer;

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x3e8

    invoke-virtual/range {v1 .. v6}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    return-void
.end method

.method private recyleResoure()V
    .locals 2

    .line 586
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->stopInventory()Z

    const/4 v0, 0x1

    .line 587
    invoke-direct {p0, v0}, Lcom/uhf/uhfdemo/MainActivity;->switchTriggerMode(Z)V

    .line 588
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->mEmshStatusReceiver:Lcom/uhf/uhfdemo/MainActivity$EmshStatusBroadcastReceiver;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 589
    invoke-virtual {p0, v0}, Lcom/uhf/uhfdemo/MainActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 590
    iput-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->mEmshStatusReceiver:Lcom/uhf/uhfdemo/MainActivity$EmshStatusBroadcastReceiver;

    .line 592
    :cond_0
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->mTimer:Ljava/util/Timer;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->mTimerTask:Ljava/util/TimerTask;

    if-eqz v0, :cond_2

    .line 593
    :cond_1
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->mTimerTask:Ljava/util/TimerTask;

    invoke-virtual {v0}, Ljava/util/TimerTask;->cancel()Z

    .line 594
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->mTimer:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 595
    iput-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->mTimerTask:Ljava/util/TimerTask;

    .line 596
    iput-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->mTimer:Ljava/util/Timer;

    .line 598
    :cond_2
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->rfidThread:Lcom/uhf/event/GetRFIDThread;

    invoke-virtual {v0}, Lcom/uhf/event/GetRFIDThread;->destoryThread()V

    .line 599
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "poweroff = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/base/UHFManager;->powerOff()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    .line 600
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/uhf/base/UHFManager;->changeConfig(Z)V

    .line 601
    invoke-direct {p0}, Lcom/uhf/uhfdemo/MainActivity;->unRegisterPowerStatus()V

    .line 602
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/MainActivity;->releaseWakeLock()V

    .line 603
    invoke-direct {p0}, Lcom/uhf/uhfdemo/MainActivity;->unRegisterPowerCapacity()V

    .line 604
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/MainActivity;->finishAffinity()V

    .line 605
    invoke-static {v1}, Ljava/lang/System;->exit(I)V

    return-void
.end method

.method private registerPowerCapacity()V
    .locals 2

    .line 245
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 246
    new-instance v1, Lcom/uhf/uhfdemo/MainActivity$PowerCapacityBroadcastReceiver;

    invoke-direct {v1, p0}, Lcom/uhf/uhfdemo/MainActivity$PowerCapacityBroadcastReceiver;-><init>(Lcom/uhf/uhfdemo/MainActivity;)V

    iput-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->powerCapacity:Lcom/uhf/uhfdemo/MainActivity$PowerCapacityBroadcastReceiver;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    .line 247
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 248
    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->powerCapacity:Lcom/uhf/uhfdemo/MainActivity$PowerCapacityBroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/uhf/uhfdemo/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private registerPowerStatus()V
    .locals 2

    .line 190
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->powerStatusCheck:Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;

    if-nez v0, :cond_0

    .line 191
    new-instance v0, Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;

    invoke-direct {v0, p0}, Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;-><init>(Lcom/uhf/uhfdemo/MainActivity;)V

    iput-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->powerStatusCheck:Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;

    .line 192
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "com.idata.uhf.power.supply"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 193
    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->powerStatusCheck:Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;

    invoke-virtual {p0, v1, v0}, Lcom/uhf/uhfdemo/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :cond_0
    return-void
.end method

.method private requestPermission()V
    .locals 3

    .line 413
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 414
    invoke-direct {p0}, Lcom/uhf/uhfdemo/MainActivity;->requestPermissionR()V

    goto :goto_1

    .line 416
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_3

    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    .line 417
    invoke-virtual {p0, v0}, Lcom/uhf/uhfdemo/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"

    if-nez v1, :cond_2

    .line 418
    invoke-virtual {p0, v2}, Lcom/uhf/uhfdemo/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 421
    iput-boolean v0, p0, Lcom/uhf/uhfdemo/MainActivity;->ifRequesetPermission:Z

    .line 422
    invoke-direct {p0}, Lcom/uhf/uhfdemo/MainActivity;->init()V

    goto :goto_1

    .line 419
    :cond_2
    :goto_0
    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {p0, v0, v1}, Lcom/uhf/uhfdemo/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    :cond_3
    :goto_1
    return-void
.end method

.method private requestPermissionR()V
    .locals 3

    .line 144
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_1

    .line 146
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 147
    iput-boolean v0, p0, Lcom/uhf/uhfdemo/MainActivity;->ifRequesetPermission:Z

    .line 148
    invoke-direct {p0}, Lcom/uhf/uhfdemo/MainActivity;->init()V

    goto :goto_0

    .line 150
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 151
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/uhf/uhfdemo/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/16 v1, 0x400

    .line 152
    invoke-virtual {p0, v0, v1}, Lcom/uhf/uhfdemo/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private setCurrentPage(I)V
    .locals 2

    .line 464
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->manager:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    if-eqz p1, :cond_6

    const/4 v1, 0x1

    if-eq p1, v1, :cond_4

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2

    const/4 v1, 0x3

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 482
    :cond_0
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mInventoryFragment:Lcom/uhf/uhfdemo/InventoryFragment;

    if-nez p1, :cond_1

    new-instance p1, Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-direct {p1}, Lcom/uhf/uhfdemo/InventoryFragment;-><init>()V

    :cond_1
    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mInventoryFragment:Lcom/uhf/uhfdemo/InventoryFragment;

    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->currentFragment:Ljava/lang/Object;

    goto :goto_0

    .line 479
    :cond_2
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mSearchFragment:Lcom/uhf/uhfdemo/SearchFragment;

    if-nez p1, :cond_3

    new-instance p1, Lcom/uhf/uhfdemo/SearchFragment;

    invoke-direct {p1}, Lcom/uhf/uhfdemo/SearchFragment;-><init>()V

    :cond_3
    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mSearchFragment:Lcom/uhf/uhfdemo/SearchFragment;

    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->currentFragment:Ljava/lang/Object;

    goto :goto_0

    .line 474
    :cond_4
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mRightFragment:Lcom/uhf/uhfdemo/RightFragment;

    if-nez p1, :cond_5

    new-instance p1, Lcom/uhf/uhfdemo/RightFragment;

    invoke-direct {p1}, Lcom/uhf/uhfdemo/RightFragment;-><init>()V

    :cond_5
    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mRightFragment:Lcom/uhf/uhfdemo/RightFragment;

    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->currentFragment:Ljava/lang/Object;

    goto :goto_0

    .line 469
    :cond_6
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mLeftFragment:Lcom/uhf/uhfdemo/LeftFragment;

    if-nez p1, :cond_7

    new-instance p1, Lcom/uhf/uhfdemo/LeftFragment;

    invoke-direct {p1}, Lcom/uhf/uhfdemo/LeftFragment;-><init>()V

    :cond_7
    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mLeftFragment:Lcom/uhf/uhfdemo/LeftFragment;

    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->currentFragment:Ljava/lang/Object;

    :goto_0
    const p1, 0x7f090127

    .line 487
    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->currentFragment:Ljava/lang/Object;

    check-cast v1, Landroidx/fragment/app/Fragment;

    invoke-virtual {v0, p1, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 488
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private setCurrentPage2(I)V
    .locals 2

    .line 657
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->manager:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    if-eqz p1, :cond_3

    const/4 v1, 0x1

    if-eq p1, v1, :cond_2

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1

    const/4 v1, 0x3

    if-eq p1, v1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 676
    :cond_0
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->tag4:Ljava/lang/String;

    goto :goto_0

    .line 673
    :cond_1
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->tag3:Ljava/lang/String;

    goto :goto_0

    .line 668
    :cond_2
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->tag2:Ljava/lang/String;

    goto :goto_0

    .line 663
    :cond_3
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->tag1:Ljava/lang/String;

    .line 684
    :goto_0
    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->currentFragment:Ljava/lang/Object;

    check-cast v1, Landroidx/fragment/app/Fragment;

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 685
    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->mLeftFragment:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/LeftFragment;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 686
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mLeftFragment:Lcom/uhf/uhfdemo/LeftFragment;

    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->currentFragment:Ljava/lang/Object;

    goto :goto_1

    .line 687
    :cond_4
    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->mRightFragment:Lcom/uhf/uhfdemo/RightFragment;

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/RightFragment;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 688
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mRightFragment:Lcom/uhf/uhfdemo/RightFragment;

    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->currentFragment:Ljava/lang/Object;

    goto :goto_1

    .line 689
    :cond_5
    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->mSearchFragment:Lcom/uhf/uhfdemo/SearchFragment;

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/SearchFragment;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 690
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mSearchFragment:Lcom/uhf/uhfdemo/SearchFragment;

    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->currentFragment:Ljava/lang/Object;

    goto :goto_1

    .line 692
    :cond_6
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->mInventoryFragment:Lcom/uhf/uhfdemo/InventoryFragment;

    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->currentFragment:Ljava/lang/Object;

    .line 695
    :goto_1
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->currentFragment:Ljava/lang/Object;

    check-cast p1, Landroidx/fragment/app/Fragment;

    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentTransaction;->show(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 696
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private switchTriggerMode(Z)V
    .locals 1

    if-nez p1, :cond_0

    .line 560
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.BARCODEUNLOCKSCANKEY"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 561
    invoke-virtual {p0, p1}, Lcom/uhf/uhfdemo/MainActivity;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_0

    .line 563
    :cond_0
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.BARCODELOCKSCANKEY"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 564
    invoke-virtual {p0, p1}, Lcom/uhf/uhfdemo/MainActivity;->sendBroadcast(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method

.method private ua01DeviceToConfigure()V
    .locals 3

    .line 179
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "idata_uhf_service_state"

    const/4 v2, -0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 181
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "val = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    if-nez v0, :cond_0

    .line 183
    invoke-direct {p0}, Lcom/uhf/uhfdemo/MainActivity;->registerPowerStatus()V

    :cond_0
    return-void
.end method

.method private unRegisterPowerCapacity()V
    .locals 1

    .line 252
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->powerCapacity:Lcom/uhf/uhfdemo/MainActivity$PowerCapacityBroadcastReceiver;

    if-eqz v0, :cond_0

    .line 253
    invoke-virtual {p0, v0}, Lcom/uhf/uhfdemo/MainActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 254
    iput-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->powerCapacity:Lcom/uhf/uhfdemo/MainActivity$PowerCapacityBroadcastReceiver;

    :cond_0
    return-void
.end method

.method private unRegisterPowerStatus()V
    .locals 1

    .line 198
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->powerStatusCheck:Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;

    if-eqz v0, :cond_0

    .line 199
    invoke-virtual {p0, v0}, Lcom/uhf/uhfdemo/MainActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public acquireWakeLock()V
    .locals 3

    .line 704
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-nez v0, :cond_0

    const-string v0, "power"

    .line 705
    invoke-virtual {p0, v0}, Lcom/uhf/uhfdemo/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    const/4 v1, 0x6

    .line 706
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->wakeLock:Landroid/os/PowerManager$WakeLock;

    .line 707
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    :cond_0
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 159
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 p2, 0x0

    const/16 p3, 0x400

    if-ne p1, p3, :cond_1

    .line 160
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    if-lt p3, v0, :cond_1

    .line 161
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result p3

    if-eqz p3, :cond_0

    .line 162
    iput-boolean p2, p0, Lcom/uhf/uhfdemo/MainActivity;->ifRequesetPermission:Z

    .line 163
    invoke-direct {p0}, Lcom/uhf/uhfdemo/MainActivity;->init()V

    goto :goto_0

    :cond_0
    const-string p3, "\u6743\u9650\u5224\u65ad--------\u300b"

    const-string v0, "\u83b7\u53d6\u6743\u9650\u5931\u8d25"

    .line 165
    invoke-static {p3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string p3, "\u83b7\u53d6\u8bbe\u5907\u6743\u9650\u5931\u8d25\uff0c\u8bf7\u91cd\u65b0\u8fd0\u884capp\u5e76\u6388\u6743\uff0c\u5426\u5219\u5c06\u65e0\u6cd5\u6b63\u5e38\u8fd0\u884c\uff01"

    .line 166
    invoke-static {p0, p3, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p3

    invoke-virtual {p3}, Landroid/widget/Toast;->show()V

    :cond_1
    :goto_0
    const/16 p3, 0x401

    if-ne p1, p3, :cond_2

    .line 170
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 171
    iput-boolean p2, p0, Lcom/uhf/uhfdemo/MainActivity;->ifRequesetPermission:Z

    .line 172
    invoke-direct {p0}, Lcom/uhf/uhfdemo/MainActivity;->init()V

    :cond_2
    return-void
.end method

.method public onBackPressed()V
    .locals 6

    .line 572
    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v0

    .line 573
    iget-wide v2, p0, Lcom/uhf/uhfdemo/MainActivity;->lastTime:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_0

    iget-wide v2, p0, Lcom/uhf/uhfdemo/MainActivity;->lastTime:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1f4

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    .line 574
    invoke-direct {p0}, Lcom/uhf/uhfdemo/MainActivity;->recyleResoure()V

    goto :goto_0

    :cond_0
    const v2, 0x7f0f003b

    .line 576
    invoke-static {v2}, Lcom/uhf/util/MUtil;->show(I)V

    .line 578
    :goto_0
    iput-wide v0, p0, Lcom/uhf/uhfdemo/MainActivity;->lastTime:J

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    const/4 v0, 0x0

    .line 494
    :goto_0
    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->pageId:[I

    array-length v2, v1

    if-ge v0, v2, :cond_7

    .line 495
    aget v1, v1, v0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v2

    if-ne v1, v2, :cond_6

    .line 496
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/event/GetRFIDThread;->isIfPostMsg()Z

    move-result p1

    if-nez p1, :cond_5

    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/event/GetRFIDThread;->getLockPostTag()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_5

    .line 500
    :cond_0
    invoke-direct {p0, v0}, Lcom/uhf/uhfdemo/MainActivity;->setCurrentPage(I)V

    .line 501
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->toLeft:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->pageId:[I

    aget v1, v1, v0

    const v2, 0x7f09016b

    if-ne v1, v2, :cond_1

    const v1, 0x7f08005c

    goto :goto_1

    :cond_1
    const v1, 0x7f08005d

    :goto_1
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 502
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->toRight:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->pageId:[I

    aget v1, v1, v0

    const v2, 0x7f09016c

    if-ne v1, v2, :cond_2

    const v1, 0x7f08006d

    goto :goto_2

    :cond_2
    const v1, 0x7f08006e

    :goto_2
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 503
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->searchTag:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->pageId:[I

    aget v1, v1, v0

    const v2, 0x7f090107

    if-ne v1, v2, :cond_3

    const v1, 0x7f08006b

    goto :goto_3

    :cond_3
    const v1, 0x7f08006c

    :goto_3
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 504
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->inventoryTag:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity;->pageId:[I

    aget v0, v1, v0

    const v1, 0x7f0900d2

    if-ne v0, v1, :cond_4

    const v0, 0x7f080058

    goto :goto_4

    :cond_4
    const v0, 0x7f080059

    :goto_4
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_6

    :cond_5
    :goto_5
    const p1, 0x7f0f0074

    .line 497
    invoke-static {p1}, Lcom/uhf/util/MUtil;->show(I)V

    return-void

    :cond_6
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_7
    :goto_6
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 94
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const/4 v0, 0x1

    .line 95
    invoke-virtual {p0, v0}, Lcom/uhf/uhfdemo/MainActivity;->supportRequestWindowFeature(I)Z

    const v0, 0x7f0c001d

    .line 97
    invoke-virtual {p0, v0}, Lcom/uhf/uhfdemo/MainActivity;->setContentView(I)V

    .line 98
    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity;->savedInstanceState:Landroid/os/Bundle;

    .line 99
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x16

    if-le p1, v0, :cond_0

    .line 100
    invoke-direct {p0}, Lcom/uhf/uhfdemo/MainActivity;->requestPermission()V

    goto :goto_0

    .line 102
    :cond_0
    invoke-direct {p0}, Lcom/uhf/uhfdemo/MainActivity;->init()V

    :goto_0
    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 545
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 514
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "keyCode"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    .line 515
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->currentFragment:Ljava/lang/Object;

    instance-of v1, v0, Lcom/uhf/event/OnKeyDownListener;

    if-eqz v1, :cond_0

    .line 516
    check-cast v0, Lcom/uhf/event/OnKeyDownListener;

    invoke-interface {v0, p1, p2}, Lcom/uhf/event/OnKeyDownListener;->onKeyDown(ILandroid/view/KeyEvent;)V

    .line 518
    :cond_0
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 523
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->currentFragment:Ljava/lang/Object;

    instance-of v1, v0, Lcom/uhf/event/OnKeyListener;

    if-eqz v1, :cond_0

    .line 524
    check-cast v0, Lcom/uhf/event/OnKeyListener;

    invoke-interface {v0, p1, p2}, Lcom/uhf/event/OnKeyListener;->onKeyUp(ILandroid/view/KeyEvent;)V

    .line 526
    :cond_0
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected onPause()V
    .locals 1

    .line 537
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    .line 538
    iget-boolean v0, p0, Lcom/uhf/uhfdemo/MainActivity;->ifRequesetPermission:Z

    if-nez v0, :cond_0

    .line 539
    invoke-direct {p0}, Lcom/uhf/uhfdemo/MainActivity;->recyleResoure()V

    :cond_0
    const/4 v0, 0x1

    .line 541
    invoke-direct {p0, v0}, Lcom/uhf/uhfdemo/MainActivity;->switchTriggerMode(Z)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 431
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0xa

    if-ne p1, p2, :cond_1

    const/4 p1, 0x0

    .line 433
    aget p2, p3, p1

    if-eqz p2, :cond_0

    .line 434
    invoke-direct {p0}, Lcom/uhf/uhfdemo/MainActivity;->recyleResoure()V

    goto :goto_0

    .line 436
    :cond_0
    iput-boolean p1, p0, Lcom/uhf/uhfdemo/MainActivity;->ifRequesetPermission:Z

    .line 437
    invoke-direct {p0}, Lcom/uhf/uhfdemo/MainActivity;->init()V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 531
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    const/4 v0, 0x0

    .line 532
    invoke-direct {p0, v0}, Lcom/uhf/uhfdemo/MainActivity;->switchTriggerMode(Z)V

    return-void
.end method

.method public releaseWakeLock()V
    .locals 1

    .line 715
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 716
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    const/4 v0, 0x0

    .line 717
    iput-object v0, p0, Lcom/uhf/uhfdemo/MainActivity;->wakeLock:Landroid/os/PowerManager$WakeLock;

    :cond_0
    return-void
.end method
