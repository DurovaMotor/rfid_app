.class public Lslr/rfidlib/SLRLib;
.super Lcom/uhf/base/UHFManager;
.source "SLRLib.java"


# instance fields
.field private Alstr:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final EPC:I

.field REL:Lcom/uhf/api/cls/ReadExceptionListener;

.field public final RESERVED:I

.field RL:Lcom/uhf/api/cls/ReadListener;

.field public final TID:I

.field public final USR:I

.field private ifPost:Z

.field private inventoryModel:I

.field private inventoryModelTemp:I

.field private isChangeBaud:Z

.field private lockobj:Ljava/util/concurrent/locks/Lock;

.field private mCustomParameter:Lslr/rfidlib/CustomParameter;

.field private mGroupReadMode:I

.field public mHandler:Landroid/os/Handler;

.field private opant:I

.field private optime:I

.field private option:I

.field private readTagMode:I

.field private readtimout:I

.field private restartRunnable:Ljava/lang/Runnable;

.field private restartTime:I

.field private rtype:I

.field private runnable:Ljava/lang/Runnable;

.field private sleep:I

.field private slreader:Lcom/uhf/api/cls/Reader;

.field private threadPoolExecutor:Ljava/util/concurrent/ThreadPoolExecutor;


# direct methods
.method public constructor <init>()V
    .locals 8

    .line 79
    invoke-direct {p0}, Lcom/uhf/base/UHFManager;-><init>()V

    const/4 v0, 0x0

    .line 44
    iput v0, p0, Lslr/rfidlib/SLRLib;->RESERVED:I

    const/4 v1, 0x1

    .line 48
    iput v1, p0, Lslr/rfidlib/SLRLib;->EPC:I

    const/4 v2, 0x2

    .line 52
    iput v2, p0, Lslr/rfidlib/SLRLib;->TID:I

    const/4 v3, 0x3

    .line 56
    iput v3, p0, Lslr/rfidlib/SLRLib;->USR:I

    .line 58
    new-instance v3, Lcom/uhf/api/cls/Reader;

    invoke-direct {v3}, Lcom/uhf/api/cls/Reader;-><init>()V

    iput-object v3, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    .line 59
    iput v1, p0, Lslr/rfidlib/SLRLib;->rtype:I

    .line 60
    iput v1, p0, Lslr/rfidlib/SLRLib;->opant:I

    const/16 v1, 0x3e8

    .line 61
    iput v1, p0, Lslr/rfidlib/SLRLib;->optime:I

    .line 62
    iput v0, p0, Lslr/rfidlib/SLRLib;->readTagMode:I

    .line 63
    iput v2, p0, Lslr/rfidlib/SLRLib;->inventoryModel:I

    const/16 v1, 0xc8

    .line 64
    iput v1, p0, Lslr/rfidlib/SLRLib;->readtimout:I

    .line 65
    iput v0, p0, Lslr/rfidlib/SLRLib;->sleep:I

    .line 66
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lslr/rfidlib/SLRLib;->Alstr:Ljava/util/ArrayList;

    .line 67
    new-instance v1, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v1, p0, Lslr/rfidlib/SLRLib;->lockobj:Ljava/util/concurrent/locks/Lock;

    .line 68
    iput v0, p0, Lslr/rfidlib/SLRLib;->option:I

    .line 70
    iput-boolean v0, p0, Lslr/rfidlib/SLRLib;->isChangeBaud:Z

    .line 71
    iput v0, p0, Lslr/rfidlib/SLRLib;->mGroupReadMode:I

    .line 72
    new-instance v1, Lslr/rfidlib/CustomParameter;

    invoke-direct {v1}, Lslr/rfidlib/CustomParameter;-><init>()V

    iput-object v1, p0, Lslr/rfidlib/SLRLib;->mCustomParameter:Lslr/rfidlib/CustomParameter;

    const/16 v1, 0xb4

    .line 407
    iput v1, p0, Lslr/rfidlib/SLRLib;->restartTime:I

    .line 855
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    iput-object v1, p0, Lslr/rfidlib/SLRLib;->mHandler:Landroid/os/Handler;

    const/4 v1, -0x1

    .line 857
    iput v1, p0, Lslr/rfidlib/SLRLib;->inventoryModelTemp:I

    .line 901
    iput-boolean v0, p0, Lslr/rfidlib/SLRLib;->ifPost:Z

    .line 903
    new-instance v0, Lslr/rfidlib/SLRLib$6;

    invoke-direct {v0, p0}, Lslr/rfidlib/SLRLib$6;-><init>(Lslr/rfidlib/SLRLib;)V

    iput-object v0, p0, Lslr/rfidlib/SLRLib;->REL:Lcom/uhf/api/cls/ReadExceptionListener;

    .line 916
    new-instance v0, Lslr/rfidlib/SLRLib$7;

    invoke-direct {v0, p0}, Lslr/rfidlib/SLRLib$7;-><init>(Lslr/rfidlib/SLRLib;)V

    iput-object v0, p0, Lslr/rfidlib/SLRLib;->RL:Lcom/uhf/api/cls/ReadListener;

    .line 80
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/ArrayBlockingQueue;

    const/high16 v1, 0x10000

    invoke-direct {v7, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    const/4 v2, 0x3

    const/4 v3, 0x5

    const-wide/16 v4, 0xa

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    iput-object v0, p0, Lslr/rfidlib/SLRLib;->threadPoolExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 7

    .line 74
    invoke-direct {p0}, Lcom/uhf/base/UHFManager;-><init>()V

    const/4 v0, 0x0

    .line 44
    iput v0, p0, Lslr/rfidlib/SLRLib;->RESERVED:I

    const/4 v1, 0x1

    .line 48
    iput v1, p0, Lslr/rfidlib/SLRLib;->EPC:I

    const/4 v2, 0x2

    .line 52
    iput v2, p0, Lslr/rfidlib/SLRLib;->TID:I

    const/4 v3, 0x3

    .line 56
    iput v3, p0, Lslr/rfidlib/SLRLib;->USR:I

    .line 58
    new-instance v3, Lcom/uhf/api/cls/Reader;

    invoke-direct {v3}, Lcom/uhf/api/cls/Reader;-><init>()V

    iput-object v3, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    .line 59
    iput v1, p0, Lslr/rfidlib/SLRLib;->rtype:I

    .line 60
    iput v1, p0, Lslr/rfidlib/SLRLib;->opant:I

    const/16 v1, 0x3e8

    .line 61
    iput v1, p0, Lslr/rfidlib/SLRLib;->optime:I

    .line 62
    iput v0, p0, Lslr/rfidlib/SLRLib;->readTagMode:I

    .line 63
    iput v2, p0, Lslr/rfidlib/SLRLib;->inventoryModel:I

    const/16 v1, 0xc8

    .line 64
    iput v1, p0, Lslr/rfidlib/SLRLib;->readtimout:I

    .line 65
    iput v0, p0, Lslr/rfidlib/SLRLib;->sleep:I

    .line 66
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lslr/rfidlib/SLRLib;->Alstr:Ljava/util/ArrayList;

    .line 67
    new-instance v1, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v1, p0, Lslr/rfidlib/SLRLib;->lockobj:Ljava/util/concurrent/locks/Lock;

    .line 68
    iput v0, p0, Lslr/rfidlib/SLRLib;->option:I

    .line 70
    iput-boolean v0, p0, Lslr/rfidlib/SLRLib;->isChangeBaud:Z

    .line 71
    iput v0, p0, Lslr/rfidlib/SLRLib;->mGroupReadMode:I

    .line 72
    new-instance v1, Lslr/rfidlib/CustomParameter;

    invoke-direct {v1}, Lslr/rfidlib/CustomParameter;-><init>()V

    iput-object v1, p0, Lslr/rfidlib/SLRLib;->mCustomParameter:Lslr/rfidlib/CustomParameter;

    const/16 v1, 0xb4

    .line 407
    iput v1, p0, Lslr/rfidlib/SLRLib;->restartTime:I

    .line 855
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    iput-object v1, p0, Lslr/rfidlib/SLRLib;->mHandler:Landroid/os/Handler;

    const/4 v1, -0x1

    .line 857
    iput v1, p0, Lslr/rfidlib/SLRLib;->inventoryModelTemp:I

    .line 901
    iput-boolean v0, p0, Lslr/rfidlib/SLRLib;->ifPost:Z

    .line 903
    new-instance v0, Lslr/rfidlib/SLRLib$6;

    invoke-direct {v0, p0}, Lslr/rfidlib/SLRLib$6;-><init>(Lslr/rfidlib/SLRLib;)V

    iput-object v0, p0, Lslr/rfidlib/SLRLib;->REL:Lcom/uhf/api/cls/ReadExceptionListener;

    .line 916
    new-instance v0, Lslr/rfidlib/SLRLib$7;

    invoke-direct {v0, p0}, Lslr/rfidlib/SLRLib$7;-><init>(Lslr/rfidlib/SLRLib;)V

    iput-object v0, p0, Lslr/rfidlib/SLRLib;->RL:Lcom/uhf/api/cls/ReadListener;

    .line 75
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    sput-object p1, Lcom/uhf/base/UHFManager;->con:Landroid/content/Context;

    .line 76
    new-instance p1, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/ArrayBlockingQueue;

    const/high16 v0, 0x10000

    invoke-direct {v6, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    const/4 v1, 0x3

    const/4 v2, 0x5

    const-wide/16 v3, 0xa

    move-object v0, p1

    invoke-direct/range {v0 .. v6}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    iput-object p1, p0, Lslr/rfidlib/SLRLib;->threadPoolExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    return-void
.end method

.method private ControlT2XPowerConsumption()V
    .locals 5

    const-string v0, "ro.product.model"

    .line 860
    invoke-static {v0}, Lrealid/rfidlib/CommonUtil;->getSystemProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "T2X"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lslr/rfidlib/SLRLib;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v0}, Lcom/uhf/bean/DeviceInfo;->getDeviceCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lslr/rfidlib/SLRLib;->con:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, -0x1

    const-string v2, "idata_uhf_service_state"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    .line 861
    :cond_0
    iget v0, p0, Lslr/rfidlib/SLRLib;->inventoryModel:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_3

    const-string v0, "UHFSDK"

    const-string v1, "ControlT2XPowerConsumption:"

    .line 862
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 863
    invoke-virtual {p0}, Lslr/rfidlib/SLRLib;->getModuleTemp()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    return-void

    .line 866
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ControlT2XPowerConsumption: temp="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const v0, 0x493e0

    .line 868
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0x32

    if-le v1, v2, :cond_2

    const v0, 0x1d4c0

    .line 871
    :cond_2
    new-instance v1, Lslr/rfidlib/SLRLib$5;

    invoke-direct {v1, p0}, Lslr/rfidlib/SLRLib$5;-><init>(Lslr/rfidlib/SLRLib;)V

    iput-object v1, p0, Lslr/rfidlib/SLRLib;->runnable:Ljava/lang/Runnable;

    .line 882
    iget-object v2, p0, Lslr/rfidlib/SLRLib;->mHandler:Landroid/os/Handler;

    int-to-long v3, v0

    invoke-virtual {v2, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3
    return-void
.end method

.method static synthetic access$000(Lslr/rfidlib/SLRLib;)Ljava/lang/Runnable;
    .locals 0

    .line 39
    iget-object p0, p0, Lslr/rfidlib/SLRLib;->restartRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$100(Lslr/rfidlib/SLRLib;)I
    .locals 0

    .line 39
    iget p0, p0, Lslr/rfidlib/SLRLib;->restartTime:I

    return p0
.end method

.method static synthetic access$200(Lslr/rfidlib/SLRLib;)Z
    .locals 0

    .line 39
    iget-boolean p0, p0, Lslr/rfidlib/SLRLib;->ifPost:Z

    return p0
.end method

.method static synthetic access$300(Lslr/rfidlib/SLRLib;)Lcom/uhf/api/cls/Reader;
    .locals 0

    .line 39
    iget-object p0, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    return-object p0
.end method

.method static synthetic access$400(Lslr/rfidlib/SLRLib;)Ljava/util/concurrent/locks/Lock;
    .locals 0

    .line 39
    iget-object p0, p0, Lslr/rfidlib/SLRLib;->lockobj:Ljava/util/concurrent/locks/Lock;

    return-object p0
.end method

.method static synthetic access$500(Lslr/rfidlib/SLRLib;)Ljava/util/ArrayList;
    .locals 0

    .line 39
    iget-object p0, p0, Lslr/rfidlib/SLRLib;->Alstr:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$600(Lslr/rfidlib/SLRLib;)I
    .locals 0

    .line 39
    iget p0, p0, Lslr/rfidlib/SLRLib;->readTagMode:I

    return p0
.end method

.method static synthetic access$700(Lslr/rfidlib/SLRLib;)I
    .locals 0

    .line 39
    iget p0, p0, Lslr/rfidlib/SLRLib;->inventoryModel:I

    return p0
.end method

.method static synthetic access$702(Lslr/rfidlib/SLRLib;I)I
    .locals 0

    .line 39
    iput p1, p0, Lslr/rfidlib/SLRLib;->inventoryModel:I

    return p1
.end method

.method static synthetic access$802(Lslr/rfidlib/SLRLib;I)I
    .locals 0

    .line 39
    iput p1, p0, Lslr/rfidlib/SLRLib;->inventoryModelTemp:I

    return p1
.end method

.method static synthetic access$902(Lslr/rfidlib/SLRLib;Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .locals 0

    .line 39
    iput-object p1, p0, Lslr/rfidlib/SLRLib;->runnable:Ljava/lang/Runnable;

    return-object p1
.end method

.method private cancelControlT2XPowerConsumption()V
    .locals 3

    const-string v0, "ro.product.model"

    .line 888
    invoke-static {v0}, Lrealid/rfidlib/CommonUtil;->getSystemProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "T2X"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, -0x1

    if-nez v0, :cond_0

    iget-object v0, p0, Lslr/rfidlib/SLRLib;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v0}, Lcom/uhf/bean/DeviceInfo;->getDeviceCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lslr/rfidlib/SLRLib;->con:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "idata_uhf_service_state"

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 889
    :cond_0
    iget-object v0, p0, Lslr/rfidlib/SLRLib;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lslr/rfidlib/SLRLib;->runnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    const-string v0, "UHFSDK"

    const-string v1, "cancelControlT2XPowerConsumption: "

    .line 890
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 891
    iget-object v0, p0, Lslr/rfidlib/SLRLib;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lslr/rfidlib/SLRLib;->runnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 892
    iput-object v0, p0, Lslr/rfidlib/SLRLib;->runnable:Ljava/lang/Runnable;

    .line 894
    :cond_1
    iget v0, p0, Lslr/rfidlib/SLRLib;->inventoryModelTemp:I

    if-lez v0, :cond_2

    .line 895
    iput v0, p0, Lslr/rfidlib/SLRLib;->inventoryModel:I

    .line 896
    iput v2, p0, Lslr/rfidlib/SLRLib;->inventoryModelTemp:I

    :cond_2
    return-void
.end method

.method private cancelRestart()V
    .locals 2

    .line 423
    iget-object v0, p0, Lslr/rfidlib/SLRLib;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lslr/rfidlib/SLRLib;->restartRunnable:Ljava/lang/Runnable;

    if-eqz v1, :cond_0

    .line 424
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method private controlGroupReadMode(J)V
    .locals 10

    .line 310
    iget v0, p0, Lslr/rfidlib/SLRLib;->mGroupReadMode:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    new-array v1, v0, [I

    .line 311
    iget v2, p0, Lslr/rfidlib/SLRLib;->opant:I

    const/4 v3, 0x0

    aput v2, v1, v3

    .line 312
    iget-object v2, p0, Lslr/rfidlib/SLRLib;->mCustomParameter:Lslr/rfidlib/CustomParameter;

    invoke-virtual {v2}, Lslr/rfidlib/CustomParameter;->getLowTagNum()I

    move-result v2

    int-to-long v4, v2

    cmp-long v2, p1, v4

    const v4, 0x8200

    const/16 v5, 0x16

    const-string v6, "Reader/Ex10fastmode"

    const/16 v7, 0x14

    if-gez v2, :cond_2

    .line 313
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->mCustomParameter:Lslr/rfidlib/CustomParameter;

    invoke-virtual {p1}, Lslr/rfidlib/CustomParameter;->getStatus()I

    move-result p1

    if-eqz p1, :cond_8

    .line 314
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->mCustomParameter:Lslr/rfidlib/CustomParameter;

    invoke-virtual {p1, v3}, Lslr/rfidlib/CustomParameter;->setStatus(I)V

    .line 315
    new-instance p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;

    iget-object p2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p1, p2}, Lcom/uhf/api/cls/Reader$CustomParam_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 316
    iput-object v6, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamName:Ljava/lang/String;

    new-array p2, v5, [B

    aput-byte v3, p2, v3

    aput-byte v7, p2, v0

    move v2, v3

    :goto_0
    if-ge v2, v7, :cond_0

    add-int/lit8 v8, v2, 0x2

    .line 321
    aput-byte v3, p2, v8

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 322
    :cond_0
    iput-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    .line 323
    iget-object p2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_CUSTOM:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p2, v2, p1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 324
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-virtual {p1}, Lcom/uhf/api/cls/Reader;->AsyncStopReading()Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 325
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->mCustomParameter:Lslr/rfidlib/CustomParameter;

    invoke-virtual {p1}, Lslr/rfidlib/CustomParameter;->getLowMode()I

    move-result p1

    invoke-virtual {p0, p1}, Lslr/rfidlib/SLRLib;->setGen2Decode(I)Z

    .line 326
    new-instance p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;

    iget-object p2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p1, p2}, Lcom/uhf/api/cls/Reader$CustomParam_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 327
    iput-object v6, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamName:Ljava/lang/String;

    new-array p2, v5, [B

    aput-byte v0, p2, v3

    aput-byte v7, p2, v0

    move v2, v3

    :goto_1
    if-ge v2, v7, :cond_1

    add-int/lit8 v5, v2, 0x2

    .line 332
    aput-byte v3, p2, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 333
    :cond_1
    iput-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    .line 334
    iget-object p2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_CUSTOM:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p2, v2, p1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 338
    iput v4, p0, Lslr/rfidlib/SLRLib;->option:I

    or-int/lit8 p1, v4, 0x10

    .line 339
    iput p1, p0, Lslr/rfidlib/SLRLib;->option:I

    .line 340
    iget-object p2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-virtual {p2, v1, v0, p1}, Lcom/uhf/api/cls/Reader;->AsyncStartReading([III)Lcom/uhf/api/cls/Reader$READER_ERR;

    goto/16 :goto_6

    .line 342
    :cond_2
    iget-object v2, p0, Lslr/rfidlib/SLRLib;->mCustomParameter:Lslr/rfidlib/CustomParameter;

    invoke-virtual {v2}, Lslr/rfidlib/CustomParameter;->getMiddleTagNum()I

    move-result v2

    int-to-long v8, v2

    cmp-long v2, p1, v8

    if-gtz v2, :cond_5

    iget-object v2, p0, Lslr/rfidlib/SLRLib;->mCustomParameter:Lslr/rfidlib/CustomParameter;

    invoke-virtual {v2}, Lslr/rfidlib/CustomParameter;->getLowTagNum()I

    move-result v2

    int-to-long v8, v2

    cmp-long p1, p1, v8

    if-lez p1, :cond_5

    .line 343
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->mCustomParameter:Lslr/rfidlib/CustomParameter;

    invoke-virtual {p1}, Lslr/rfidlib/CustomParameter;->getStatus()I

    move-result p1

    if-eq p1, v0, :cond_8

    .line 344
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->mCustomParameter:Lslr/rfidlib/CustomParameter;

    invoke-virtual {p1, v0}, Lslr/rfidlib/CustomParameter;->setStatus(I)V

    .line 345
    new-instance p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;

    iget-object p2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p1, p2}, Lcom/uhf/api/cls/Reader$CustomParam_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 346
    iput-object v6, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamName:Ljava/lang/String;

    new-array p2, v5, [B

    aput-byte v3, p2, v3

    aput-byte v7, p2, v0

    move v2, v3

    :goto_2
    if-ge v2, v7, :cond_3

    add-int/lit8 v8, v2, 0x2

    .line 351
    aput-byte v3, p2, v8

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 352
    :cond_3
    iput-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    .line 353
    iget-object p2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_CUSTOM:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p2, v2, p1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 354
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-virtual {p1}, Lcom/uhf/api/cls/Reader;->AsyncStopReading()Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 355
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->mCustomParameter:Lslr/rfidlib/CustomParameter;

    invoke-virtual {p1}, Lslr/rfidlib/CustomParameter;->getLowMode()I

    move-result p1

    invoke-virtual {p0, p1}, Lslr/rfidlib/SLRLib;->setGen2Decode(I)Z

    .line 356
    new-instance p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;

    iget-object p2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p1, p2}, Lcom/uhf/api/cls/Reader$CustomParam_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 357
    iput-object v6, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamName:Ljava/lang/String;

    new-array p2, v5, [B

    aput-byte v0, p2, v3

    aput-byte v7, p2, v0

    move v2, v3

    :goto_3
    if-ge v2, v7, :cond_4

    add-int/lit8 v5, v2, 0x2

    .line 362
    aput-byte v3, p2, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 363
    :cond_4
    iput-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    .line 364
    iget-object p2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_CUSTOM:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p2, v2, p1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 368
    iput v4, p0, Lslr/rfidlib/SLRLib;->option:I

    or-int/lit8 p1, v4, 0x10

    .line 369
    iput p1, p0, Lslr/rfidlib/SLRLib;->option:I

    .line 370
    iget-object p2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-virtual {p2, v1, v0, p1}, Lcom/uhf/api/cls/Reader;->AsyncStartReading([III)Lcom/uhf/api/cls/Reader$READER_ERR;

    goto :goto_6

    .line 373
    :cond_5
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->mCustomParameter:Lslr/rfidlib/CustomParameter;

    invoke-virtual {p1}, Lslr/rfidlib/CustomParameter;->getStatus()I

    move-result p1

    const/4 p2, 0x2

    if-eq p1, p2, :cond_8

    .line 374
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->mCustomParameter:Lslr/rfidlib/CustomParameter;

    invoke-virtual {p1, p2}, Lslr/rfidlib/CustomParameter;->setStatus(I)V

    .line 375
    new-instance p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;

    iget-object p2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p1, p2}, Lcom/uhf/api/cls/Reader$CustomParam_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 376
    iput-object v6, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamName:Ljava/lang/String;

    new-array p2, v5, [B

    aput-byte v3, p2, v3

    aput-byte v7, p2, v0

    move v2, v3

    :goto_4
    if-ge v2, v7, :cond_6

    add-int/lit8 v8, v2, 0x2

    .line 381
    aput-byte v3, p2, v8

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 382
    :cond_6
    iput-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    .line 383
    iget-object p2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_CUSTOM:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p2, v2, p1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 384
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-virtual {p1}, Lcom/uhf/api/cls/Reader;->AsyncStopReading()Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 385
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->mCustomParameter:Lslr/rfidlib/CustomParameter;

    invoke-virtual {p1}, Lslr/rfidlib/CustomParameter;->getLowMode()I

    move-result p1

    invoke-virtual {p0, p1}, Lslr/rfidlib/SLRLib;->setGen2Decode(I)Z

    .line 386
    new-instance p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;

    iget-object p2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p1, p2}, Lcom/uhf/api/cls/Reader$CustomParam_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 387
    iput-object v6, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamName:Ljava/lang/String;

    new-array p2, v5, [B

    aput-byte v0, p2, v3

    aput-byte v7, p2, v0

    move v2, v3

    :goto_5
    if-ge v2, v7, :cond_7

    add-int/lit8 v5, v2, 0x2

    .line 392
    aput-byte v3, p2, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 393
    :cond_7
    iput-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    .line 394
    iget-object p2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_CUSTOM:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p2, v2, p1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 398
    iput v4, p0, Lslr/rfidlib/SLRLib;->option:I

    or-int/lit8 p1, v4, 0x10

    .line 399
    iput p1, p0, Lslr/rfidlib/SLRLib;->option:I

    .line 400
    iget-object p2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-virtual {p2, v1, v0, p1}, Lcom/uhf/api/cls/Reader;->AsyncStartReading([III)Lcom/uhf/api/cls/Reader$READER_ERR;

    :cond_8
    :goto_6
    return-void
.end method

.method private restart()V
    .locals 4

    .line 410
    iget-object v0, p0, Lslr/rfidlib/SLRLib;->restartRunnable:Ljava/lang/Runnable;

    if-nez v0, :cond_0

    .line 411
    new-instance v0, Lslr/rfidlib/SLRLib$1;

    invoke-direct {v0, p0}, Lslr/rfidlib/SLRLib$1;-><init>(Lslr/rfidlib/SLRLib;)V

    iput-object v0, p0, Lslr/rfidlib/SLRLib;->restartRunnable:Ljava/lang/Runnable;

    .line 419
    :cond_0
    iget-object v0, p0, Lslr/rfidlib/SLRLib;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lslr/rfidlib/SLRLib;->restartRunnable:Ljava/lang/Runnable;

    iget v2, p0, Lslr/rfidlib/SLRLib;->restartTime:I

    mul-int/lit16 v2, v2, 0x3e8

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method public checkLockTag6B(ILjava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public filterSet(IIILjava/lang/String;I)Z
    .locals 3

    const/4 p5, 0x1

    if-eqz p3, :cond_4

    if-eqz p4, :cond_4

    .line 1201
    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 1202
    invoke-virtual {p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    mul-int/lit8 v0, v0, 0x4

    const/4 v1, 0x0

    if-eq v0, p3, :cond_0

    return v1

    .line 1205
    :cond_0
    new-instance v0, Lcom/uhf/api/cls/Reader$TagFilter_ST;

    iget-object v2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v0, v2}, Lcom/uhf/api/cls/Reader$TagFilter_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 1206
    iput p1, v0, Lcom/uhf/api/cls/Reader$TagFilter_ST;->bank:I

    .line 1207
    iput p2, v0, Lcom/uhf/api/cls/Reader$TagFilter_ST;->startaddr:I

    .line 1208
    iput v1, v0, Lcom/uhf/api/cls/Reader$TagFilter_ST;->isInvert:I

    .line 1209
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p1

    if-eq p1, p5, :cond_1

    .line 1210
    rem-int/lit8 p2, p1, 0x2

    if-ne p2, p5, :cond_2

    :cond_1
    add-int/lit8 p1, p1, 0x1

    .line 1212
    :cond_2
    div-int/lit8 p2, p1, 0x2

    new-array p2, p2, [B

    iput-object p2, v0, Lcom/uhf/api/cls/Reader$TagFilter_ST;->fdata:[B

    .line 1213
    iget-object p2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    iget-object v2, v0, Lcom/uhf/api/cls/Reader$TagFilter_ST;->fdata:[B

    invoke-virtual {p2, p4, p1, v2}, Lcom/uhf/api/cls/Reader;->Str2Hex(Ljava/lang/String;I[B)V

    .line 1215
    iput p3, v0, Lcom/uhf/api/cls/Reader$TagFilter_ST;->flen:I

    .line 1216
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object p2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_TAG_FILTER:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p1, p2, v0}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 1217
    sget-object p2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne p1, p2, :cond_3

    goto :goto_0

    :cond_3
    move p5, v1

    :goto_0
    return p5

    .line 1219
    :cond_4
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object p2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_TAG_FILTER:Lcom/uhf/api/cls/Reader$Mtr_Param;

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    return p5
.end method

.method public filterSetGB(ILjava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public firmwareVerGet()Ljava/lang/String;
    .locals 3

    .line 1537
    new-instance v0, Lcom/uhf/api/cls/Reader$ReaderVersion;

    iget-object v1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v0, v1}, Lcom/uhf/api/cls/Reader$ReaderVersion;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 1538
    iget-object v1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_READER_VERSION:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {v1, v2, v0}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v1

    .line 1539
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v1, v2, :cond_0

    .line 1540
    iget-object v0, v0, Lcom/uhf/api/cls/Reader$ReaderVersion;->softwareVer:Ljava/lang/String;

    return-object v0

    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method public frequenceRange_Get()[I
    .locals 6

    .line 1776
    new-instance v0, Lcom/uhf/api/cls/Reader$HoptableData_ST;

    iget-object v1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v0, v1}, Lcom/uhf/api/cls/Reader$HoptableData_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 1777
    iget-object v1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_FREQUENCY_HOPTABLE:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {v1, v2, v0}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v1

    .line 1780
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v1, v2, :cond_3

    .line 1781
    iget-object v0, v0, Lcom/uhf/api/cls/Reader$HoptableData_ST;->htb:[I

    .line 1782
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 1783
    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget v5, v0, v4

    if-eqz v5, :cond_0

    .line 1785
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1787
    :cond_1
    invoke-virtual {v1}, Ljava/util/HashSet;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 1788
    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 1790
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1791
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    return-object v0

    :cond_3
    const/4 v0, 0x0

    return-object v0
.end method

.method public frequenceRange_Set(II[II)I
    .locals 0

    .line 1765
    new-instance p1, Lcom/uhf/api/cls/Reader$HoptableData_ST;

    iget-object p4, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p1, p4}, Lcom/uhf/api/cls/Reader$HoptableData_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 1766
    iput p2, p1, Lcom/uhf/api/cls/Reader$HoptableData_ST;->lenhtb:I

    .line 1767
    iput-object p3, p1, Lcom/uhf/api/cls/Reader$HoptableData_ST;->htb:[I

    .line 1768
    iget-object p2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object p3, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_FREQUENCY_HOPTABLE:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p2, p3, p1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 1770
    sget-object p2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public frequencyModeGet()I
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 540
    iget-object v2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v3, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_FREQUENCY_REGION:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {v2, v3, v1}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v2

    .line 543
    sget-object v3, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v2, v3, :cond_1

    .line 544
    sget-object v2, Lslr/rfidlib/SLRLib$8;->$SwitchMap$com$uhf$api$cls$Reader$Region_Conf:[I

    const/4 v3, 0x0

    aget-object v1, v1, v3

    invoke-virtual {v1}, Lcom/uhf/api/cls/Reader$Region_Conf;->ordinal()I

    move-result v1

    aget v1, v2, v1

    if-eq v1, v0, :cond_0

    const/4 v0, 0x2

    if-eq v1, v0, :cond_0

    const/4 v0, 0x3

    if-eq v1, v0, :cond_0

    return v3

    :cond_0
    return v0

    :cond_1
    const/4 v0, -0x1

    return v0
.end method

.method public frequencyModeGetNotFixedFreq()I
    .locals 1

    .line 561
    invoke-virtual {p0}, Lslr/rfidlib/SLRLib;->frequencyModeGet()I

    move-result v0

    return v0
.end method

.method public frequencyModeSet(I)Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_3

    if-eq p1, v1, :cond_2

    const/4 v2, 0x2

    if-eq p1, v2, :cond_1

    const/4 v2, 0x3

    if-eq p1, v2, :cond_0

    return v0

    .line 516
    :cond_0
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_NA:Lcom/uhf/api/cls/Reader$Region_Conf;

    goto :goto_0

    .line 513
    :cond_1
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_EU3:Lcom/uhf/api/cls/Reader$Region_Conf;

    goto :goto_0

    .line 510
    :cond_2
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_PRC:Lcom/uhf/api/cls/Reader$Region_Conf;

    goto :goto_0

    .line 507
    :cond_3
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_PRC2:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 524
    :goto_0
    iget-object v2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v3, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_FREQUENCY_REGION:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {v2, v3, p1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 529
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne p1, v2, :cond_4

    move v0, v1

    :cond_4
    return v0
.end method

.method public getGen2Decode()I
    .locals 7

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, -0x1

    const/4 v2, 0x0

    aput v1, v0, v2

    .line 198
    iget-object v3, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v4, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_TAGENCODING:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {v3, v4, v0}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v3

    .line 200
    sget-object v4, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v3, v4, :cond_c

    .line 201
    aget v4, v0, v2

    const/4 v5, 0x3

    if-gt v4, v5, :cond_0

    .line 202
    aget v0, v0, v2

    return v0

    .line 203
    :cond_0
    aget v4, v0, v2

    const/16 v5, 0x64

    const/16 v6, 0x10

    if-le v4, v5, :cond_a

    .line 204
    aget v4, v0, v2

    const/16 v5, 0x65

    if-ne v4, v5, :cond_1

    const/16 v0, 0xa

    return v0

    .line 206
    :cond_1
    aget v4, v0, v2

    const/16 v5, 0x67

    if-ne v4, v5, :cond_2

    const/16 v0, 0xb

    return v0

    .line 208
    :cond_2
    aget v4, v0, v2

    const/16 v5, 0x69

    if-ne v4, v5, :cond_3

    const/16 v0, 0xc

    return v0

    .line 210
    :cond_3
    aget v4, v0, v2

    const/16 v5, 0x6b

    if-ne v4, v5, :cond_4

    const/16 v0, 0xd

    return v0

    .line 212
    :cond_4
    aget v4, v0, v2

    const/16 v5, 0x6f

    if-ne v4, v5, :cond_5

    const/16 v0, 0xe

    return v0

    .line 214
    :cond_5
    aget v4, v0, v2

    const/16 v5, 0x70

    if-ne v4, v5, :cond_6

    const/16 v0, 0xf

    return v0

    .line 216
    :cond_6
    aget v4, v0, v2

    const/16 v5, 0x71

    if-ne v4, v5, :cond_7

    return v6

    .line 218
    :cond_7
    aget v4, v0, v2

    const/16 v5, 0x73

    if-ne v4, v5, :cond_8

    const/16 v0, 0x11

    return v0

    .line 220
    :cond_8
    aget v4, v0, v2

    const/16 v5, 0xcb

    if-ne v4, v5, :cond_9

    const/16 v0, 0x12

    return v0

    .line 222
    :cond_9
    aget v4, v0, v2

    const/16 v5, 0xdc

    if-ne v4, v5, :cond_c

    const/16 v0, 0x14

    return v0

    .line 224
    :cond_a
    aget v1, v0, v2

    const/16 v3, 0x2d

    if-ne v1, v3, :cond_b

    const/16 v0, 0x13

    return v0

    .line 227
    :cond_b
    aget v0, v0, v2

    add-int/lit8 v0, v0, 0x4

    sub-int/2addr v0, v6

    return v0

    .line 229
    :cond_c
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getGen2Decode: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v0, v0, v2

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "UHFSDK"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getGen2Decode: er ="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method public getGen2Target()I
    .locals 6

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, -0x1

    const/4 v2, 0x0

    aput v1, v0, v2

    .line 250
    iget-object v3, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v4, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_TARGET:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {v3, v4, v0}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v3

    .line 252
    sget-object v4, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v3, v4, :cond_0

    .line 253
    aget v0, v0, v2

    return v0

    .line 255
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getGen2Target: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v0, v0, v2

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "UHFSDK"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getGen2Target: er ="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method public getGroupReadMode()I
    .locals 1

    .line 289
    iget v0, p0, Lslr/rfidlib/SLRLib;->mGroupReadMode:I

    return v0
.end method

.method public getLibVer()Ljava/lang/String;
    .locals 1

    const-string v0, "r4.8.10.0"

    return-object v0
.end method

.method public getLossPower(I)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public getModuleTemp()Ljava/lang/String;
    .locals 4

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    aput v1, v0, v1

    .line 1693
    iget-object v2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v3, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_RF_TEMPERATURE:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {v2, v3, v0}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v2

    .line 1695
    sget-object v3, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v2, v3, :cond_0

    .line 1696
    aget v0, v0, v1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getPowerCompensationr()[I
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getRFIDProtocolStandard()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getReadWritePower()[I
    .locals 4

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 1110
    new-instance v1, Lcom/uhf/api/cls/Reader$AntPowerConf;

    iget-object v2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v1, v2}, Lcom/uhf/api/cls/Reader$AntPowerConf;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 1111
    iget-object v2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v3, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_RF_ANTPOWER:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {v2, v3, v1}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v2

    .line 1114
    sget-object v3, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v2, v3, :cond_0

    .line 1115
    iget-object v2, v1, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    iget-short v2, v2, Lcom/uhf/api/cls/Reader$AntPower;->readPower:S

    div-int/lit8 v2, v2, 0x64

    aput v2, v0, v3

    const/4 v2, 0x1

    .line 1116
    iget-object v1, v1, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v1, v1, v3

    iget-short v1, v1, Lcom/uhf/api/cls/Reader$AntPower;->writePower:S

    div-int/lit8 v1, v1, 0x64

    aput v1, v0, v2

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getUHFModuleType()Ljava/lang/String;
    .locals 4

    .line 1855
    new-instance v0, Lcom/uhf/api/cls/Reader$HardwareDetails;

    iget-object v1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v0, v1}, Lcom/uhf/api/cls/Reader$HardwareDetails;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 1856
    iget-object v1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-virtual {v1, v0}, Lcom/uhf/api/cls/Reader;->GetHardwareDetails(Lcom/uhf/api/cls/Reader$HardwareDetails;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v1

    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    const/4 v3, 0x0

    if-ne v1, v2, :cond_2

    .line 1857
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$HardwareDetails;->module:Lcom/uhf/api/cls/Reader$Module_Type;

    if-nez v1, :cond_0

    return-object v3

    .line 1861
    :cond_0
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$HardwareDetails;->module:Lcom/uhf/api/cls/Reader$Module_Type;

    invoke-virtual {v1}, Lcom/uhf/api/cls/Reader$Module_Type;->name()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    return-object v3

    .line 1865
    :cond_1
    iget-object v0, v0, Lcom/uhf/api/cls/Reader$HardwareDetails;->module:Lcom/uhf/api/cls/Reader$Module_Type;

    invoke-virtual {v0}, Lcom/uhf/api/cls/Reader$Module_Type;->name()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2
    return-object v3
.end method

.method public hardwareVerGet()Ljava/lang/String;
    .locals 3

    .line 1523
    new-instance v0, Lcom/uhf/api/cls/Reader$ReaderVersion;

    iget-object v1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v0, v1}, Lcom/uhf/api/cls/Reader$ReaderVersion;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 1524
    iget-object v1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_READER_VERSION:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {v1, v2, v0}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v1

    .line 1525
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v1, v2, :cond_0

    .line 1526
    iget-object v0, v0, Lcom/uhf/api/cls/Reader$ReaderVersion;->hardwareVer:Ljava/lang/String;

    return-object v0

    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method public inventoryISO6BAnd6CTag(ZII)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public inventoryModelGet()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public inventoryModelSet(IZ)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public inventoryWaitTime_Get()[I
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 1760
    iget v1, p0, Lslr/rfidlib/SLRLib;->readtimout:I

    const/4 v2, 0x0

    aput v1, v0, v2

    iget v1, p0, Lslr/rfidlib/SLRLib;->sleep:I

    const/4 v2, 0x1

    aput v1, v0, v2

    return-object v0
.end method

.method public inventoryWaitTime_Set(IIZ)Z
    .locals 0

    .line 1749
    iput p1, p0, Lslr/rfidlib/SLRLib;->readtimout:I

    .line 1750
    iput p2, p0, Lslr/rfidlib/SLRLib;->sleep:I

    const/4 p1, 0x1

    return p1
.end method

.method public isHighUHFBaud(Z)V
    .locals 0

    .line 84
    iput-boolean p1, p0, Lslr/rfidlib/SLRLib;->isChangeBaud:Z

    return-void
.end method

.method public killGBTag(Ljava/lang/String;IIILjava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public killTag(Ljava/lang/String;IIILjava/lang/String;)Z
    .locals 6

    const/4 v5, 0x1

    move-object v0, p0

    move v1, p2

    move v2, p3

    move v3, p4

    move-object v4, p5

    .line 1501
    invoke-virtual/range {v0 .. v5}, Lslr/rfidlib/SLRLib;->filterSet(IIILjava/lang/String;I)Z

    move-result p4

    const/4 p5, 0x0

    if-nez p4, :cond_0

    return p5

    :cond_0
    const/4 p4, 0x4

    new-array p4, p4, [B

    const-string v0, ""

    .line 1505
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1506
    iget-object v0, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    .line 1507
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 1506
    invoke-virtual {v0, p1, v1, p4}, Lcom/uhf/api/cls/Reader;->Str2Hex(Ljava/lang/String;I[B)V

    .line 1510
    :cond_1
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    iget v0, p0, Lslr/rfidlib/SLRLib;->opant:I

    iget v1, p0, Lslr/rfidlib/SLRLib;->optime:I

    int-to-short v1, v1

    invoke-virtual {p1, v0, p4, v1}, Lcom/uhf/api/cls/Reader;->KillTag(I[BS)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    const/4 v3, 0x0

    const/4 v5, 0x1

    const-string v4, ""

    move-object v0, p0

    move v1, p2

    move v2, p3

    .line 1512
    invoke-virtual/range {v0 .. v5}, Lslr/rfidlib/SLRLib;->filterSet(IIILjava/lang/String;I)Z

    .line 1513
    sget-object p2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne p1, p2, :cond_2

    const/4 p5, 0x1

    :cond_2
    return p5
.end method

.method public killTagGB(Ljava/lang/String;IIILjava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public killTagGJB(Ljava/lang/String;IIILjava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public lockGBTag(Ljava/lang/String;IIILjava/lang/String;III)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public lockMen(Ljava/lang/String;IIILjava/lang/String;II)Z
    .locals 7

    const/4 v5, 0x1

    move-object v0, p0

    move v1, p2

    move v2, p3

    move v3, p4

    move-object v4, p5

    .line 1238
    invoke-virtual/range {v0 .. v5}, Lslr/rfidlib/SLRLib;->filterSet(IIILjava/lang/String;I)Z

    move-result p4

    const/4 p5, 0x0

    if-nez p4, :cond_0

    return p5

    :cond_0
    const/4 p4, 0x4

    const/4 p7, 0x1

    const/4 v0, 0x0

    if-ne p6, p7, :cond_1

    .line 1245
    sget-object v0, Lcom/uhf/api/cls/Reader$Lock_Obj;->LOCK_OBJECT_ACCESS_PASSWD:Lcom/uhf/api/cls/Reader$Lock_Obj;

    .line 1249
    sget-object p6, Lcom/uhf/api/cls/Reader$Lock_Type;->ACCESS_PASSWD_LOCK:Lcom/uhf/api/cls/Reader$Lock_Type;

    goto :goto_0

    :cond_1
    if-nez p6, :cond_2

    .line 1254
    sget-object v0, Lcom/uhf/api/cls/Reader$Lock_Obj;->LOCK_OBJECT_KILL_PASSWORD:Lcom/uhf/api/cls/Reader$Lock_Obj;

    .line 1258
    sget-object p6, Lcom/uhf/api/cls/Reader$Lock_Type;->KILL_PASSWORD_LOCK:Lcom/uhf/api/cls/Reader$Lock_Type;

    goto :goto_0

    :cond_2
    const/4 v1, 0x2

    if-ne p6, v1, :cond_3

    .line 1262
    sget-object v0, Lcom/uhf/api/cls/Reader$Lock_Obj;->LOCK_OBJECT_BANK1:Lcom/uhf/api/cls/Reader$Lock_Obj;

    .line 1266
    sget-object p6, Lcom/uhf/api/cls/Reader$Lock_Type;->BANK1_LOCK:Lcom/uhf/api/cls/Reader$Lock_Type;

    goto :goto_0

    :cond_3
    const/4 v1, 0x3

    if-ne p6, v1, :cond_4

    .line 1270
    sget-object v0, Lcom/uhf/api/cls/Reader$Lock_Obj;->LOCK_OBJECT_BANK2:Lcom/uhf/api/cls/Reader$Lock_Obj;

    .line 1274
    sget-object p6, Lcom/uhf/api/cls/Reader$Lock_Type;->BANK2_LOCK:Lcom/uhf/api/cls/Reader$Lock_Type;

    goto :goto_0

    :cond_4
    if-ne p6, p4, :cond_5

    .line 1278
    sget-object v0, Lcom/uhf/api/cls/Reader$Lock_Obj;->LOCK_OBJECT_BANK3:Lcom/uhf/api/cls/Reader$Lock_Obj;

    .line 1282
    sget-object p6, Lcom/uhf/api/cls/Reader$Lock_Type;->BANK3_LOCK:Lcom/uhf/api/cls/Reader$Lock_Type;

    goto :goto_0

    :cond_5
    move-object p6, v0

    :goto_0
    new-array v5, p4, [B

    const-string p4, ""

    .line 1288
    invoke-virtual {p1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_6

    .line 1289
    iget-object p4, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    .line 1290
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 1289
    invoke-virtual {p4, p1, v1, v5}, Lcom/uhf/api/cls/Reader;->Str2Hex(Ljava/lang/String;I[B)V

    .line 1293
    :cond_6
    iget-object v1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    iget v2, p0, Lslr/rfidlib/SLRLib;->opant:I

    .line 1294
    invoke-virtual {v0}, Lcom/uhf/api/cls/Reader$Lock_Obj;->value()I

    move-result p1

    int-to-byte v3, p1

    invoke-virtual {p6}, Lcom/uhf/api/cls/Reader$Lock_Type;->value()I

    move-result p1

    int-to-short v4, p1

    iget p1, p0, Lslr/rfidlib/SLRLib;->optime:I

    int-to-short v6, p1

    .line 1293
    invoke-virtual/range {v1 .. v6}, Lcom/uhf/api/cls/Reader;->LockTag(IBS[BS)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    const/4 v3, 0x0

    const/4 v5, 0x1

    const-string v4, ""

    move-object v0, p0

    move v1, p2

    move v2, p3

    .line 1296
    invoke-virtual/range {v0 .. v5}, Lslr/rfidlib/SLRLib;->filterSet(IIILjava/lang/String;I)Z

    .line 1298
    sget-object p2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne p1, p2, :cond_7

    move p5, p7

    :cond_7
    return p5
.end method

.method public lockTag6B(ILjava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public lockTagGB(Ljava/lang/String;IIILjava/lang/String;II)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public lockTagGJB(Ljava/lang/String;IIILjava/lang/String;II)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public powerGet()I
    .locals 4

    .line 446
    new-instance v0, Lcom/uhf/api/cls/Reader$AntPowerConf;

    iget-object v1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v0, v1}, Lcom/uhf/api/cls/Reader$AntPowerConf;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 447
    iget-object v1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_RF_ANTPOWER:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {v1, v2, v0}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v1

    .line 450
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "powerGet: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UHFSDK"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 451
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    .line 452
    iget-object v0, v0, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v0, v0, v3

    iget-short v0, v0, Lcom/uhf/api/cls/Reader$AntPower;->readPower:S

    div-int/lit8 v0, v0, 0x64

    return v0

    :cond_0
    return v3
.end method

.method public powerOff()Z
    .locals 1

    .line 434
    iget-object v0, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    if-eqz v0, :cond_0

    .line 435
    invoke-virtual {v0}, Lcom/uhf/api/cls/Reader;->CloseReader()V

    .line 436
    :cond_0
    invoke-super {p0}, Lcom/uhf/base/UHFManager;->powerOff()Z

    const/4 v0, 0x1

    return v0
.end method

.method public powerOn()Z
    .locals 9

    .line 93
    invoke-super {p0}, Lcom/uhf/base/UHFManager;->powerOn()Z

    move-result v0

    const-wide/16 v1, 0x320

    .line 95
    invoke-static {v1, v2}, Landroid/os/SystemClock;->sleep(J)V

    .line 97
    iget-boolean v1, p0, Lslr/rfidlib/SLRLib;->isChangeBaud:Z

    const-string v2, ":921600"

    const-string v3, ":115200"

    if-eqz v1, :cond_0

    .line 98
    iget-object v1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lslr/rfidlib/SLRLib;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v5}, Lcom/uhf/bean/DeviceInfo;->getSerialPortName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget v5, p0, Lslr/rfidlib/SLRLib;->rtype:I

    invoke-virtual {v1, v4, v5}, Lcom/uhf/api/cls/Reader;->InitReader_Notype(Ljava/lang/String;I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v1

    goto :goto_0

    .line 100
    :cond_0
    iget-object v1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lslr/rfidlib/SLRLib;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v5}, Lcom/uhf/bean/DeviceInfo;->getSerialPortName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget v5, p0, Lslr/rfidlib/SLRLib;->rtype:I

    invoke-virtual {v1, v4, v5}, Lcom/uhf/api/cls/Reader;->InitReader_Notype(Ljava/lang/String;I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v1

    .line 102
    :goto_0
    sget-object v4, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v1, v4, :cond_1

    .line 103
    iget-object v4, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    iget-object v5, p0, Lslr/rfidlib/SLRLib;->RL:Lcom/uhf/api/cls/ReadListener;

    invoke-virtual {v4, v5}, Lcom/uhf/api/cls/Reader;->addReadListener(Lcom/uhf/api/cls/ReadListener;)V

    .line 104
    iget-object v4, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    iget-object v5, p0, Lslr/rfidlib/SLRLib;->REL:Lcom/uhf/api/cls/ReadExceptionListener;

    invoke-virtual {v4, v5}, Lcom/uhf/api/cls/Reader;->addReadExceptionListener(Lcom/uhf/api/cls/ReadExceptionListener;)V

    .line 106
    :cond_1
    sget-object v4, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-ne v1, v4, :cond_2

    move v4, v5

    goto :goto_1

    :cond_2
    move v4, v6

    :goto_1
    if-nez v4, :cond_7

    .line 108
    iget-object v1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    if-eqz v1, :cond_3

    .line 109
    invoke-virtual {v1}, Lcom/uhf/api/cls/Reader;->CloseReader()V

    :cond_3
    const-wide/16 v7, 0x3e8

    .line 110
    invoke-static {v7, v8}, Landroid/os/SystemClock;->sleep(J)V

    .line 111
    iget-boolean v1, p0, Lslr/rfidlib/SLRLib;->isChangeBaud:Z

    if-eqz v1, :cond_4

    .line 112
    iget-object v1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lslr/rfidlib/SLRLib;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v4}, Lcom/uhf/bean/DeviceInfo;->getSerialPortName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lslr/rfidlib/SLRLib;->rtype:I

    invoke-virtual {v1, v2, v3}, Lcom/uhf/api/cls/Reader;->InitReader_Notype(Ljava/lang/String;I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v1

    goto :goto_2

    .line 114
    :cond_4
    iget-object v1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lslr/rfidlib/SLRLib;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v4}, Lcom/uhf/bean/DeviceInfo;->getSerialPortName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lslr/rfidlib/SLRLib;->rtype:I

    invoke-virtual {v1, v2, v3}, Lcom/uhf/api/cls/Reader;->InitReader_Notype(Ljava/lang/String;I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v1

    .line 116
    :goto_2
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v1, v2, :cond_5

    .line 117
    iget-object v2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    iget-object v3, p0, Lslr/rfidlib/SLRLib;->RL:Lcom/uhf/api/cls/ReadListener;

    invoke-virtual {v2, v3}, Lcom/uhf/api/cls/Reader;->addReadListener(Lcom/uhf/api/cls/ReadListener;)V

    .line 118
    iget-object v2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    iget-object v3, p0, Lslr/rfidlib/SLRLib;->REL:Lcom/uhf/api/cls/ReadExceptionListener;

    invoke-virtual {v2, v3}, Lcom/uhf/api/cls/Reader;->addReadExceptionListener(Lcom/uhf/api/cls/ReadExceptionListener;)V

    .line 120
    :cond_5
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v1, v2, :cond_6

    move v4, v5

    goto :goto_3

    :cond_6
    move v4, v6

    .line 122
    :cond_7
    :goto_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "er = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "  init = "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " flag = "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " portName = "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lslr/rfidlib/SLRLib;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v1}, Lcom/uhf/bean/DeviceInfo;->getSerialPortName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UHFSDK"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v4, :cond_9

    const-string v1, "ro.product.model"

    .line 123
    invoke-static {v1}, Lrealid/rfidlib/CommonUtil;->getSystemProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "T2X"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    iget-object v1, p0, Lslr/rfidlib/SLRLib;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v1}, Lcom/uhf/bean/DeviceInfo;->getDeviceCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    sget-object v1, Lslr/rfidlib/SLRLib;->con:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v3, -0x1

    const-string v7, "idata_uhf_service_state"

    invoke-static {v1, v7, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_9

    :cond_8
    const/16 v1, 0x1c

    .line 124
    invoke-virtual {p0, v1}, Lslr/rfidlib/SLRLib;->powerSet(I)Z

    .line 125
    :cond_9
    iget-boolean v1, p0, Lslr/rfidlib/SLRLib;->isChangeBaud:Z

    if-eqz v1, :cond_a

    .line 126
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setGen2Decode = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0xe

    invoke-virtual {p0, v3}, Lslr/rfidlib/SLRLib;->setGen2Decode(I)Z

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a
    if-eqz v0, :cond_b

    if-eqz v4, :cond_b

    goto :goto_4

    :cond_b
    move v5, v6

    :goto_4
    return v5
.end method

.method public powerSet(I)Z
    .locals 9

    const/4 v0, 0x5

    if-ge p1, v0, :cond_0

    move p1, v0

    :cond_0
    const/16 v0, 0x21

    const/4 v1, 0x0

    if-le p1, v0, :cond_1

    return v1

    :cond_1
    const-string v0, "ro.product.model"

    .line 471
    invoke-static {v0}, Lrealid/rfidlib/CommonUtil;->getSystemProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "T2X"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v3, 0x1e

    if-nez v0, :cond_2

    iget-object v0, p0, Lslr/rfidlib/SLRLib;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v0}, Lcom/uhf/bean/DeviceInfo;->getDeviceCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lslr/rfidlib/SLRLib;->con:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v2, -0x1

    const-string v4, "idata_uhf_service_state"

    invoke-static {v0, v4, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_3

    :cond_2
    if-le p1, v3, :cond_3

    move p1, v3

    .line 475
    :cond_3
    new-instance v0, Lcom/uhf/api/cls/Reader$AntPowerConf;

    iget-object v2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v0, v2}, Lcom/uhf/api/cls/Reader$AntPowerConf;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 476
    iget v2, p0, Lslr/rfidlib/SLRLib;->rtype:I

    iput v2, v0, Lcom/uhf/api/cls/Reader$AntPowerConf;->antcnt:I

    .line 477
    iget v2, v0, Lcom/uhf/api/cls/Reader$AntPowerConf;->antcnt:I

    new-array v2, v2, [I

    .line 478
    iget v3, v0, Lcom/uhf/api/cls/Reader$AntPowerConf;->antcnt:I

    new-array v3, v3, [I

    move v4, v1

    .line 479
    :goto_0
    iget v5, v0, Lcom/uhf/api/cls/Reader$AntPowerConf;->antcnt:I

    if-ge v4, v5, :cond_4

    .line 480
    new-instance v5, Lcom/uhf/api/cls/Reader$AntPower;

    iget-object v6, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v5, v6}, Lcom/uhf/api/cls/Reader$AntPower;-><init>(Lcom/uhf/api/cls/Reader;)V

    add-int/lit8 v6, v4, 0x1

    .line 481
    iput v6, v5, Lcom/uhf/api/cls/Reader$AntPower;->antid:I

    mul-int/lit8 v7, p1, 0x64

    int-to-short v7, v7

    .line 482
    iput-short v7, v5, Lcom/uhf/api/cls/Reader$AntPower;->readPower:S

    .line 483
    iget-short v8, v5, Lcom/uhf/api/cls/Reader$AntPower;->readPower:S

    aput v8, v2, v4

    .line 485
    iput-short v7, v5, Lcom/uhf/api/cls/Reader$AntPower;->writePower:S

    .line 486
    iget-short v7, v5, Lcom/uhf/api/cls/Reader$AntPower;->writePower:S

    aput v7, v3, v4

    .line 487
    iget-object v7, v0, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aput-object v5, v7, v4

    move v4, v6

    goto :goto_0

    .line 490
    :cond_4
    iget-object v2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v3, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_RF_ANTPOWER:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {v2, v3, v0}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    .line 492
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "powerSet: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " power = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "UHFSDK"

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 494
    sget-object p1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v0, p1, :cond_5

    const/4 v1, 0x1

    :cond_5
    return v1
.end method

.method public powerTransmitted(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public readGBTag(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public readTag(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;
    .locals 17

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    const/4 v5, 0x1

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move-object/from16 v4, p5

    .line 1455
    invoke-virtual/range {v0 .. v5}, Lslr/rfidlib/SLRLib;->filterSet(IIILjava/lang/String;I)Z

    move-result v0

    const/4 v8, 0x0

    if-nez v0, :cond_0

    return-object v8

    :cond_0
    const/4 v0, 0x4

    new-array v0, v0, [B

    const-string v1, ""

    .line 1459
    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1460
    iget-object v1, v6, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    .line 1461
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v2

    .line 1460
    invoke-virtual {v1, v7, v2, v0}, Lcom/uhf/api/cls/Reader;->Str2Hex(Ljava/lang/String;I[B)V

    :cond_1
    mul-int/lit8 v7, p8, 0x2

    .line 1464
    new-array v5, v7, [B

    .line 1465
    sget-object v1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    const/4 v1, 0x1

    .line 1468
    :cond_2
    iget-object v9, v6, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    iget v10, v6, Lslr/rfidlib/SLRLib;->opant:I

    move/from16 v2, p6

    int-to-char v11, v2

    iget v3, v6, Lslr/rfidlib/SLRLib;->optime:I

    int-to-short v3, v3

    move/from16 v12, p7

    move/from16 v13, p8

    move-object v14, v5

    move-object v15, v0

    move/from16 v16, v3

    invoke-virtual/range {v9 .. v16}, Lcom/uhf/api/cls/Reader;->GetTagData(ICII[B[BS)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v9

    add-int/lit8 v1, v1, -0x1

    if-gez v1, :cond_3

    goto :goto_0

    .line 1472
    :cond_3
    sget-object v3, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v9, v3, :cond_2

    .line 1473
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "readTag: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UHFSDK"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x0

    const/4 v10, 0x1

    const-string v4, ""

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move-object v11, v5

    move v5, v10

    .line 1475
    invoke-virtual/range {v0 .. v5}, Lslr/rfidlib/SLRLib;->filterSet(IIILjava/lang/String;I)Z

    .line 1477
    sget-object v0, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v9, v0, :cond_4

    mul-int/lit8 v0, v7, 0x2

    .line 1481
    new-array v0, v0, [C

    .line 1482
    iget-object v1, v6, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-virtual {v1, v11, v7, v0}, Lcom/uhf/api/cls/Reader;->Hex2Str([BI[C)V

    .line 1483
    invoke-static {v0}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_4
    return-object v8
.end method

.method public readTag6B(IIILjava/lang/String;)Ljava/lang/String;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public readTagFromBuffer()[Ljava/lang/String;
    .locals 10

    .line 995
    iget v0, p0, Lslr/rfidlib/SLRLib;->inventoryModel:I

    const-string v1, ","

    const/4 v2, 0x2

    const/4 v3, 0x3

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-lt v0, v3, :cond_5

    const/4 v7, 0x5

    if-eq v0, v7, :cond_5

    const/4 v7, 0x6

    if-ne v0, v7, :cond_0

    goto/16 :goto_0

    :cond_0
    const/4 v7, 0x7

    if-ne v0, v7, :cond_2

    new-array v0, v5, [I

    aput v4, v0, v4

    .line 1027
    iget-object v1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-virtual {v1, v0}, Lcom/uhf/api/cls/Reader;->AsyncGetTagCount([I)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 1028
    aget v1, v0, v4

    if-lez v1, :cond_c

    .line 1029
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "readTagFromBuffer: "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v0, v0, v4

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UHFSDK"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1030
    new-instance v0, Lcom/uhf/api/cls/Reader$TAGINFO;

    iget-object v1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v0, v1}, Lcom/uhf/api/cls/Reader$TAGINFO;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 1031
    iget-object v1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-virtual {v1, v0}, Lcom/uhf/api/cls/Reader;->AsyncGetNextTag(Lcom/uhf/api/cls/Reader$TAGINFO;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v1

    .line 1032
    sget-object v7, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v1, v7, :cond_c

    new-array v1, v3, [Ljava/lang/String;

    .line 1034
    iget-object v3, v0, Lcom/uhf/api/cls/Reader$TAGINFO;->EpcId:[B

    invoke-static {v3}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v5

    .line 1035
    iget-object v3, v0, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededData:[B

    invoke-static {v3}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v4

    .line 1036
    iget v0, v0, Lcom/uhf/api/cls/Reader$TAGINFO;->RSSI:I

    .line 1037
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v2

    .line 1038
    aget-object v0, v1, v5

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x100

    if-ne v0, v2, :cond_1

    .line 1039
    aget-object v0, v1, v5

    const/16 v2, 0x18

    invoke-virtual {v0, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v5

    :cond_1
    move-object v6, v1

    goto/16 :goto_3

    :cond_2
    const/4 v7, 0x4

    if-eq v0, v7, :cond_3

    if-ne v0, v3, :cond_c

    .line 1044
    :cond_3
    iget-object v0, p0, Lslr/rfidlib/SLRLib;->lockobj:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 1045
    iget-object v0, p0, Lslr/rfidlib/SLRLib;->Alstr:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_4

    .line 1047
    iget-object v0, p0, Lslr/rfidlib/SLRLib;->Alstr:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    mul-int/2addr v0, v3

    new-array v0, v0, [Ljava/lang/String;

    .line 1049
    iget-object v3, p0, Lslr/rfidlib/SLRLib;->Alstr:Ljava/util/ArrayList;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1050
    aget-object v3, v1, v4

    aput-object v3, v0, v4

    .line 1051
    aget-object v3, v1, v5

    aput-object v3, v0, v5

    .line 1052
    aget-object v1, v1, v2

    aput-object v1, v0, v2

    .line 1053
    iget-object v1, p0, Lslr/rfidlib/SLRLib;->Alstr:Ljava/util/ArrayList;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-object v6, v0

    .line 1055
    :cond_4
    iget-object v0, p0, Lslr/rfidlib/SLRLib;->lockobj:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    goto/16 :goto_3

    .line 996
    :cond_5
    :goto_0
    iget v0, p0, Lslr/rfidlib/SLRLib;->readTagMode:I

    if-nez v0, :cond_8

    .line 997
    iget-object v0, p0, Lslr/rfidlib/SLRLib;->lockobj:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 998
    iget-object v0, p0, Lslr/rfidlib/SLRLib;->Alstr:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_7

    .line 999
    iget-object v0, p0, Lslr/rfidlib/SLRLib;->Alstr:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    mul-int/2addr v0, v3

    new-array v6, v0, [Ljava/lang/String;

    move v0, v4

    move v3, v0

    .line 1001
    :goto_1
    iget-object v7, p0, Lslr/rfidlib/SLRLib;->Alstr:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v0, v7, :cond_6

    .line 1002
    iget-object v7, p0, Lslr/rfidlib/SLRLib;->Alstr:Ljava/util/ArrayList;

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    add-int/lit8 v8, v3, 0x1

    .line 1003
    aget-object v9, v7, v4

    aput-object v9, v6, v3

    add-int/lit8 v3, v8, 0x1

    .line 1004
    aget-object v9, v7, v5

    aput-object v9, v6, v8

    add-int/lit8 v8, v3, 0x1

    .line 1005
    aget-object v7, v7, v2

    aput-object v7, v6, v3

    add-int/lit8 v0, v0, 0x1

    move v3, v8

    goto :goto_1

    .line 1007
    :cond_6
    iget-object v0, p0, Lslr/rfidlib/SLRLib;->Alstr:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1009
    :cond_7
    iget-object v0, p0, Lslr/rfidlib/SLRLib;->lockobj:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    goto :goto_3

    :cond_8
    if-eq v0, v5, :cond_9

    if-ne v0, v2, :cond_c

    .line 1011
    :cond_9
    iget-object v0, p0, Lslr/rfidlib/SLRLib;->lockobj:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 1012
    iget-object v0, p0, Lslr/rfidlib/SLRLib;->Alstr:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_b

    .line 1013
    iget-object v0, p0, Lslr/rfidlib/SLRLib;->Alstr:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    mul-int/2addr v0, v3

    new-array v6, v0, [Ljava/lang/String;

    move v0, v4

    move v3, v0

    .line 1015
    :goto_2
    iget-object v7, p0, Lslr/rfidlib/SLRLib;->Alstr:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v0, v7, :cond_a

    .line 1016
    iget-object v7, p0, Lslr/rfidlib/SLRLib;->Alstr:Ljava/util/ArrayList;

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    add-int/lit8 v8, v3, 0x1

    .line 1017
    aget-object v9, v7, v4

    aput-object v9, v6, v3

    add-int/lit8 v3, v8, 0x1

    .line 1018
    aget-object v9, v7, v5

    aput-object v9, v6, v8

    add-int/lit8 v8, v3, 0x1

    .line 1019
    aget-object v7, v7, v2

    aput-object v7, v6, v3

    add-int/lit8 v0, v0, 0x1

    move v3, v8

    goto :goto_2

    .line 1021
    :cond_a
    iget-object v0, p0, Lslr/rfidlib/SLRLib;->Alstr:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1023
    :cond_b
    iget-object v0, p0, Lslr/rfidlib/SLRLib;->lockobj:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    :cond_c
    :goto_3
    return-object v6
.end method

.method public readTagGB(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public readTagGJB(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public readTagModeGet()I
    .locals 1

    .line 1633
    iget v0, p0, Lslr/rfidlib/SLRLib;->readTagMode:I

    return v0
.end method

.method public readTagModeSet(IIII)Z
    .locals 5

    const/4 p4, 0x0

    if-ltz p1, :cond_5

    const/4 v0, 0x3

    if-le p1, v0, :cond_0

    goto :goto_1

    .line 1604
    :cond_0
    iput p1, p0, Lslr/rfidlib/SLRLib;->readTagMode:I

    .line 1605
    new-instance v1, Lcom/uhf/api/cls/Reader$EmbededData_ST;

    iget-object v2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v1, v2}, Lcom/uhf/api/cls/Reader$EmbededData_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-ne p1, v2, :cond_1

    .line 1607
    iput-object v3, v1, Lcom/uhf/api/cls/Reader$EmbededData_ST;->accesspwd:[B

    .line 1608
    iput v4, v1, Lcom/uhf/api/cls/Reader$EmbededData_ST;->bank:I

    .line 1609
    iput p4, v1, Lcom/uhf/api/cls/Reader$EmbededData_ST;->startaddr:I

    const/16 p1, 0xc

    .line 1610
    iput p1, v1, Lcom/uhf/api/cls/Reader$EmbededData_ST;->bytecnt:I

    goto :goto_0

    :cond_1
    if-ne p1, v4, :cond_4

    .line 1612
    iput-object v3, v1, Lcom/uhf/api/cls/Reader$EmbededData_ST;->accesspwd:[B

    .line 1613
    iput v0, v1, Lcom/uhf/api/cls/Reader$EmbededData_ST;->bank:I

    .line 1614
    iput p2, v1, Lcom/uhf/api/cls/Reader$EmbededData_ST;->startaddr:I

    const/16 p1, 0x20

    if-le p3, p1, :cond_2

    move p3, p1

    :cond_2
    if-nez p3, :cond_3

    const/4 p3, 0x6

    :cond_3
    mul-int/2addr p3, v4

    .line 1619
    iput p3, v1, Lcom/uhf/api/cls/Reader$EmbededData_ST;->bytecnt:I

    goto :goto_0

    :cond_4
    move-object v1, v3

    .line 1623
    :goto_0
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object p2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_TAG_EMBEDEDDATA:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p1, p2, v1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    return v2

    :cond_5
    :goto_1
    return p4
.end method

.method public sessionModeGet()I
    .locals 5

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, -0x1

    const/4 v2, 0x0

    aput v1, v0, v2

    .line 1658
    iget-object v3, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v4, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_SESSION:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {v3, v4, v0}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v3

    .line 1659
    sget-object v4, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v3, v4, :cond_0

    return v1

    .line 1662
    :cond_0
    aget v0, v0, v2

    return v0
.end method

.method public sessionModeSet(I)Z
    .locals 5

    const/4 v0, 0x0

    if-ltz p1, :cond_0

    const/4 v1, 0x4

    if-ge p1, v1, :cond_0

    .line 1644
    iget-object v1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_SESSION:Lcom/uhf/api/cls/Reader$Mtr_Param;

    const/4 v3, 0x1

    new-array v4, v3, [I

    aput p1, v4, v0

    invoke-virtual {v1, v2, v4}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 1645
    sget-object v1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne p1, v1, :cond_0

    move v0, v3

    :cond_0
    return v0
.end method

.method public setBaud(I)Z
    .locals 3

    .line 131
    new-instance v0, Lcom/uhf/api/cls/Reader$Default_Param;

    iget-object v1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v0, v1}, Lcom/uhf/api/cls/Reader$Default_Param;-><init>(Lcom/uhf/api/cls/Reader;)V

    const/4 v1, 0x0

    .line 132
    iput-boolean v1, v0, Lcom/uhf/api/cls/Reader$Default_Param;->isdefault:Z

    .line 133
    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_SAVEINMODULE_BAUD:Lcom/uhf/api/cls/Reader$Mtr_Param;

    iput-object v2, v0, Lcom/uhf/api/cls/Reader$Default_Param;->key:Lcom/uhf/api/cls/Reader$Mtr_Param;

    .line 134
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ""

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Lcom/uhf/api/cls/Reader$Default_Param;->val:Ljava/lang/Object;

    .line 136
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_SAVEINMODULE:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p1, v2, v0}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 137
    sget-object v0, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    const-string v2, "UHFSDK"

    if-ne p1, v0, :cond_0

    const-string p1, "setBaud: MT_OK_ERR"

    .line 138
    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    return p1

    :cond_0
    const-string p1, "setBaud: error"

    .line 141
    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method public setCustomParameter(IIIIII)Z
    .locals 0

    .line 294
    iget-object p5, p0, Lslr/rfidlib/SLRLib;->mCustomParameter:Lslr/rfidlib/CustomParameter;

    invoke-virtual {p5, p1}, Lslr/rfidlib/CustomParameter;->setLowTagNum(I)V

    .line 295
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->mCustomParameter:Lslr/rfidlib/CustomParameter;

    invoke-virtual {p1, p2}, Lslr/rfidlib/CustomParameter;->setLowMode(I)V

    .line 296
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->mCustomParameter:Lslr/rfidlib/CustomParameter;

    invoke-virtual {p1, p3}, Lslr/rfidlib/CustomParameter;->setMiddleTagNum(I)V

    .line 297
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->mCustomParameter:Lslr/rfidlib/CustomParameter;

    invoke-virtual {p1, p4}, Lslr/rfidlib/CustomParameter;->setMiddleMode(I)V

    .line 299
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->mCustomParameter:Lslr/rfidlib/CustomParameter;

    invoke-virtual {p1, p6}, Lslr/rfidlib/CustomParameter;->setHighMode(I)V

    const/4 p1, 0x1

    return p1
.end method

.method public setFasTidMode(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setGen2Decode(I)Z
    .locals 8

    .line 153
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setGen2Decode: mode = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UHFSDK"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    new-array v2, v0, [I

    const/4 v3, 0x0

    aput p1, v2, v3

    .line 156
    sget-object v4, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    const/4 v5, 0x3

    if-gt p1, v5, :cond_0

    .line 158
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v4, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_TAGENCODING:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p1, v4, v2}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v4

    goto/16 :goto_1

    :cond_0
    const/16 v6, 0x10

    const/16 v7, 0x9

    if-le p1, v5, :cond_1

    if-gt p1, v7, :cond_1

    .line 161
    aget p1, v2, v3

    add-int/2addr p1, v6

    add-int/lit8 p1, p1, -0x4

    aput p1, v2, v3

    .line 162
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v4, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_TAGENCODING:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p1, v4, v2}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v4

    goto/16 :goto_1

    :cond_1
    if-le p1, v7, :cond_d

    .line 166
    aget p1, v2, v3

    const/16 v4, 0xa

    if-ne p1, v4, :cond_2

    const/16 p1, 0x65

    aput p1, v2, v3

    goto/16 :goto_0

    .line 168
    :cond_2
    aget p1, v2, v3

    const/16 v4, 0xb

    if-ne p1, v4, :cond_3

    const/16 p1, 0x67

    aput p1, v2, v3

    goto :goto_0

    .line 170
    :cond_3
    aget p1, v2, v3

    const/16 v4, 0xc

    if-ne p1, v4, :cond_4

    const/16 p1, 0x69

    aput p1, v2, v3

    goto :goto_0

    .line 172
    :cond_4
    aget p1, v2, v3

    const/16 v4, 0xd

    if-ne p1, v4, :cond_5

    const/16 p1, 0x6b

    aput p1, v2, v3

    goto :goto_0

    .line 174
    :cond_5
    aget p1, v2, v3

    const/16 v4, 0xe

    if-ne p1, v4, :cond_6

    const/16 p1, 0x6f

    aput p1, v2, v3

    goto :goto_0

    .line 176
    :cond_6
    aget p1, v2, v3

    const/16 v4, 0xf

    if-ne p1, v4, :cond_7

    const/16 p1, 0x70

    aput p1, v2, v3

    goto :goto_0

    .line 178
    :cond_7
    aget p1, v2, v3

    if-ne p1, v6, :cond_8

    const/16 p1, 0x71

    aput p1, v2, v3

    goto :goto_0

    .line 180
    :cond_8
    aget p1, v2, v3

    const/16 v4, 0x11

    if-ne p1, v4, :cond_9

    const/16 p1, 0x73

    aput p1, v2, v3

    goto :goto_0

    .line 182
    :cond_9
    aget p1, v2, v3

    const/16 v4, 0x12

    if-ne p1, v4, :cond_a

    const/16 p1, 0xcb

    aput p1, v2, v3

    goto :goto_0

    .line 184
    :cond_a
    aget p1, v2, v3

    const/16 v4, 0x13

    if-ne p1, v4, :cond_b

    const/16 p1, 0x2d

    aput p1, v2, v3

    goto :goto_0

    .line 186
    :cond_b
    aget p1, v2, v3

    const/16 v4, 0x14

    if-ne p1, v4, :cond_c

    const/16 p1, 0xdc

    aput p1, v2, v3

    .line 188
    :cond_c
    :goto_0
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v4, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_TAGENCODING:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p1, v4, v2}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v4

    .line 192
    :cond_d
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setGen2Decode: er ="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    sget-object p1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v4, p1, :cond_e

    goto :goto_2

    :cond_e
    move v0, v3

    :goto_2
    return v0
.end method

.method public setGen2Target(I)Z
    .locals 5

    .line 240
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setGen2Target: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UHFSDK"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    new-array v2, v0, [I

    const/4 v3, 0x0

    aput p1, v2, v3

    .line 243
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v4, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_TARGET:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p1, v4, v2}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 244
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setGen2Target: er ="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 245
    sget-object v1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    return v0
.end method

.method public setGroupReadMode(I)Z
    .locals 3

    const/4 v0, 0x2

    const/4 v1, 0x0

    if-nez p1, :cond_0

    const/16 v2, 0xe

    .line 263
    invoke-virtual {p0, v2}, Lslr/rfidlib/SLRLib;->setGen2Decode(I)Z

    move-result v2

    .line 264
    invoke-virtual {p0, v1}, Lslr/rfidlib/SLRLib;->sessionModeSet(I)Z

    .line 265
    invoke-virtual {p0, v0}, Lslr/rfidlib/SLRLib;->setGen2Target(I)Z

    .line 266
    iput p1, p0, Lslr/rfidlib/SLRLib;->mGroupReadMode:I

    return v2

    :cond_0
    const/4 v2, 0x1

    if-ne p1, v2, :cond_1

    const/16 v0, 0xd

    .line 269
    invoke-virtual {p0, v0}, Lslr/rfidlib/SLRLib;->setGen2Decode(I)Z

    move-result v0

    .line 270
    invoke-virtual {p0, v2}, Lslr/rfidlib/SLRLib;->sessionModeSet(I)Z

    .line 271
    invoke-virtual {p0, v1}, Lslr/rfidlib/SLRLib;->setGen2Target(I)Z

    .line 272
    iput p1, p0, Lslr/rfidlib/SLRLib;->mGroupReadMode:I

    return v0

    :cond_1
    if-ne p1, v0, :cond_2

    const/16 v2, 0x10

    .line 275
    invoke-virtual {p0, v2}, Lslr/rfidlib/SLRLib;->setGen2Decode(I)Z

    move-result v2

    .line 276
    invoke-virtual {p0, v0}, Lslr/rfidlib/SLRLib;->sessionModeSet(I)Z

    .line 277
    invoke-virtual {p0, v1}, Lslr/rfidlib/SLRLib;->setGen2Target(I)Z

    .line 278
    iput p1, p0, Lslr/rfidlib/SLRLib;->mGroupReadMode:I

    return v2

    :cond_2
    const/4 v0, 0x3

    if-ne p1, v0, :cond_3

    .line 281
    iput p1, p0, Lslr/rfidlib/SLRLib;->mGroupReadMode:I

    return v2

    :cond_3
    return v1
.end method

.method public setPowerCompensationr(IIIIII)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setQuickModeParams(IIIII)Z
    .locals 2

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/Object;

    .line 1062
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 1063
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v0, p2

    .line 1064
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p3, 0x2

    aput-object p1, v0, p3

    .line 1065
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p3, 0x3

    aput-object p1, v0, p3

    .line 1066
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p3, 0x4

    aput-object p1, v0, p3

    .line 1068
    :try_start_0
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object p3, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7CT:Lcom/uhf/api/cls/Reader$IT_MODE;

    invoke-virtual {p1, p3, v0}, Lcom/uhf/api/cls/Reader;->Set_IT_Params(Lcom/uhf/api/cls/Reader$IT_MODE;[Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p2

    :catch_0
    move-exception p1

    .line 1070
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return v1
.end method

.method public setRFIDProtocolStandard(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setReadWritePower(II)Z
    .locals 8

    const/4 v0, 0x5

    if-ge p1, v0, :cond_0

    move p1, v0

    :cond_0
    const/16 v1, 0x21

    const/4 v2, 0x0

    if-le p1, v1, :cond_1

    return v2

    :cond_1
    if-ge p2, v0, :cond_2

    move p2, v0

    :cond_2
    if-le p2, v1, :cond_3

    return v2

    .line 1086
    :cond_3
    new-instance v0, Lcom/uhf/api/cls/Reader$AntPowerConf;

    iget-object v1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v0, v1}, Lcom/uhf/api/cls/Reader$AntPowerConf;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 1087
    iget v1, p0, Lslr/rfidlib/SLRLib;->rtype:I

    iput v1, v0, Lcom/uhf/api/cls/Reader$AntPowerConf;->antcnt:I

    .line 1088
    iget v1, v0, Lcom/uhf/api/cls/Reader$AntPowerConf;->antcnt:I

    new-array v1, v1, [I

    .line 1089
    iget v3, v0, Lcom/uhf/api/cls/Reader$AntPowerConf;->antcnt:I

    new-array v3, v3, [I

    move v4, v2

    .line 1090
    :goto_0
    iget v5, v0, Lcom/uhf/api/cls/Reader$AntPowerConf;->antcnt:I

    if-ge v4, v5, :cond_4

    .line 1091
    new-instance v5, Lcom/uhf/api/cls/Reader$AntPower;

    iget-object v6, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v5, v6}, Lcom/uhf/api/cls/Reader$AntPower;-><init>(Lcom/uhf/api/cls/Reader;)V

    add-int/lit8 v6, v4, 0x1

    .line 1092
    iput v6, v5, Lcom/uhf/api/cls/Reader$AntPower;->antid:I

    mul-int/lit8 v7, p1, 0x64

    int-to-short v7, v7

    .line 1093
    iput-short v7, v5, Lcom/uhf/api/cls/Reader$AntPower;->readPower:S

    .line 1094
    iget-short v7, v5, Lcom/uhf/api/cls/Reader$AntPower;->readPower:S

    aput v7, v1, v4

    mul-int/lit8 v7, p2, 0x64

    int-to-short v7, v7

    .line 1096
    iput-short v7, v5, Lcom/uhf/api/cls/Reader$AntPower;->writePower:S

    .line 1097
    iget-short v7, v5, Lcom/uhf/api/cls/Reader$AntPower;->writePower:S

    aput v7, v3, v4

    .line 1098
    iget-object v7, v0, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aput-object v5, v7, v4

    move v4, v6

    goto :goto_0

    .line 1101
    :cond_4
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object p2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_RF_ANTPOWER:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p1, p2, v0}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 1104
    sget-object p2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne p1, p2, :cond_5

    const/4 v2, 0x1

    :cond_5
    return v2
.end method

.method public setRestartTime(I)Z
    .locals 0

    .line 305
    iput p1, p0, Lslr/rfidlib/SLRLib;->restartTime:I

    const/4 p1, 0x1

    return p1
.end method

.method public setTidRepetition(Z)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setWriteMode(I)Z
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    aput p1, v1, v2

    .line 1719
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v3, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_WRITEMODE:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p1, v3, v1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 1721
    sget-object v1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    return v0
.end method

.method public slrInventoryModeSet(I)Z
    .locals 1

    if-ltz p1, :cond_1

    const/4 v0, 0x6

    if-le p1, v0, :cond_0

    goto :goto_0

    .line 1680
    :cond_0
    iput p1, p0, Lslr/rfidlib/SLRLib;->inventoryModel:I

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public slrInventoryModelGet()I
    .locals 1

    .line 1686
    iget v0, p0, Lslr/rfidlib/SLRLib;->inventoryModel:I

    return v0
.end method

.method public startInventoryTag()Z
    .locals 35

    move-object/from16 v0, p0

    .line 570
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startInventoryTag: inventoryModel=  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Lslr/rfidlib/SLRLib;->inventoryModel:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UHFSDK"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 571
    invoke-direct/range {p0 .. p0}, Lslr/rfidlib/SLRLib;->ControlT2XPowerConsumption()V

    .line 572
    iget-object v1, v0, Lslr/rfidlib/SLRLib;->lockobj:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 573
    iget-object v1, v0, Lslr/rfidlib/SLRLib;->Alstr:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 574
    iget-object v1, v0, Lslr/rfidlib/SLRLib;->lockobj:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    const/4 v1, 0x1

    new-array v3, v1, [I

    .line 575
    iget v4, v0, Lslr/rfidlib/SLRLib;->opant:I

    const/4 v5, 0x0

    aput v4, v3, v5

    .line 576
    new-instance v4, Lcom/uhf/api/cls/BackReadOption;

    invoke-direct {v4}, Lcom/uhf/api/cls/BackReadOption;-><init>()V

    .line 577
    sget-object v6, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 578
    iget v7, v0, Lslr/rfidlib/SLRLib;->inventoryModel:I

    if-nez v7, :cond_0

    .line 579
    invoke-virtual {v0, v5}, Lslr/rfidlib/SLRLib;->sessionModeSet(I)Z

    .line 580
    iput-boolean v5, v4, Lcom/uhf/api/cls/BackReadOption;->IsFastRead:Z

    .line 581
    iget v2, v0, Lslr/rfidlib/SLRLib;->readtimout:I

    int-to-short v2, v2

    iput-short v2, v4, Lcom/uhf/api/cls/BackReadOption;->ReadDuration:S

    .line 582
    iget v2, v0, Lslr/rfidlib/SLRLib;->sleep:I

    iput v2, v4, Lcom/uhf/api/cls/BackReadOption;->ReadInterval:I

    .line 584
    iget-object v2, v0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-virtual {v2, v3, v1, v4}, Lcom/uhf/api/cls/Reader;->StartReading([IILcom/uhf/api/cls/BackReadOption;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v6

    goto/16 :goto_7

    :cond_0
    const/4 v8, 0x6

    const/4 v9, 0x4

    const/4 v10, 0x3

    const/4 v11, 0x5

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    const-wide v16, 0x3fdccccccccccccdL    # 0.45

    const-wide v18, 0x3fd999999999999aL    # 0.4

    const-wide v20, 0x3fd6666666666666L    # 0.35

    const-wide v22, 0x3fd3333333333333L    # 0.3

    const-wide/high16 v24, 0x3fd0000000000000L    # 0.25

    const-wide v26, 0x3fc999999999999aL    # 0.2

    const-wide v28, 0x3fc3333333333333L    # 0.15

    const-wide v30, 0x3fb999999999999aL    # 0.1

    const-wide v32, 0x3fa999999999999aL    # 0.05

    const/4 v14, 0x2

    if-ne v7, v1, :cond_c

    .line 586
    invoke-virtual {v0, v1}, Lslr/rfidlib/SLRLib;->sessionModeSet(I)Z

    .line 587
    iput-boolean v1, v4, Lcom/uhf/api/cls/BackReadOption;->IsFastRead:Z

    .line 588
    iget-object v2, v4, Lcom/uhf/api/cls/BackReadOption;->TMFlags:Lcom/uhf/api/cls/TagMetaFlags;

    iput-boolean v1, v2, Lcom/uhf/api/cls/TagMetaFlags;->IsEmdData:Z

    .line 589
    iget-object v2, v4, Lcom/uhf/api/cls/BackReadOption;->TMFlags:Lcom/uhf/api/cls/TagMetaFlags;

    iput-boolean v1, v2, Lcom/uhf/api/cls/TagMetaFlags;->IsRSSI:Z

    .line 590
    iget v2, v0, Lslr/rfidlib/SLRLib;->sleep:I

    int-to-double v6, v2

    mul-double/2addr v6, v12

    iget v2, v0, Lslr/rfidlib/SLRLib;->readtimout:I

    int-to-double v12, v2

    div-double/2addr v6, v12

    cmpg-double v2, v6, v32

    if-gez v2, :cond_1

    .line 592
    iput-char v5, v4, Lcom/uhf/api/cls/BackReadOption;->FastReadDutyRation:C

    goto/16 :goto_0

    :cond_1
    cmpl-double v2, v6, v32

    if-ltz v2, :cond_2

    cmpg-double v2, v6, v30

    if-gez v2, :cond_2

    .line 594
    iput-char v1, v4, Lcom/uhf/api/cls/BackReadOption;->FastReadDutyRation:C

    goto/16 :goto_0

    :cond_2
    cmpl-double v2, v6, v30

    if-ltz v2, :cond_3

    cmpg-double v2, v6, v28

    if-gez v2, :cond_3

    .line 596
    iput-char v14, v4, Lcom/uhf/api/cls/BackReadOption;->FastReadDutyRation:C

    goto :goto_0

    :cond_3
    cmpl-double v2, v6, v28

    if-ltz v2, :cond_4

    cmpg-double v2, v6, v26

    if-gez v2, :cond_4

    .line 598
    iput-char v10, v4, Lcom/uhf/api/cls/BackReadOption;->FastReadDutyRation:C

    goto :goto_0

    :cond_4
    cmpl-double v2, v6, v26

    if-ltz v2, :cond_5

    cmpg-double v2, v6, v24

    if-gez v2, :cond_5

    .line 600
    iput-char v9, v4, Lcom/uhf/api/cls/BackReadOption;->FastReadDutyRation:C

    goto :goto_0

    :cond_5
    cmpl-double v2, v6, v24

    if-ltz v2, :cond_6

    cmpg-double v2, v6, v22

    if-gez v2, :cond_6

    .line 602
    iput-char v11, v4, Lcom/uhf/api/cls/BackReadOption;->FastReadDutyRation:C

    goto :goto_0

    :cond_6
    cmpl-double v2, v6, v22

    if-ltz v2, :cond_7

    cmpg-double v2, v6, v20

    if-gez v2, :cond_7

    .line 604
    iput-char v8, v4, Lcom/uhf/api/cls/BackReadOption;->FastReadDutyRation:C

    goto :goto_0

    :cond_7
    cmpl-double v2, v6, v20

    if-ltz v2, :cond_8

    cmpg-double v2, v6, v18

    if-gez v2, :cond_8

    const/4 v2, 0x7

    .line 606
    iput-char v2, v4, Lcom/uhf/api/cls/BackReadOption;->FastReadDutyRation:C

    goto :goto_0

    :cond_8
    cmpl-double v2, v6, v18

    if-ltz v2, :cond_9

    cmpg-double v2, v6, v16

    if-gez v2, :cond_9

    const/16 v2, 0x8

    .line 608
    iput-char v2, v4, Lcom/uhf/api/cls/BackReadOption;->FastReadDutyRation:C

    goto :goto_0

    :cond_9
    cmpl-double v2, v6, v16

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    if-ltz v2, :cond_a

    cmpg-double v2, v6, v8

    if-gez v2, :cond_a

    const/16 v2, 0x9

    .line 610
    iput-char v2, v4, Lcom/uhf/api/cls/BackReadOption;->FastReadDutyRation:C

    goto :goto_0

    :cond_a
    cmpl-double v2, v6, v8

    if-ltz v2, :cond_b

    const/16 v2, 0xa

    .line 612
    iput-char v2, v4, Lcom/uhf/api/cls/BackReadOption;->FastReadDutyRation:C

    .line 614
    :cond_b
    :goto_0
    iget-object v2, v0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-virtual {v2, v3, v1, v4}, Lcom/uhf/api/cls/Reader;->StartReading([IILcom/uhf/api/cls/BackReadOption;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v6

    goto/16 :goto_7

    :cond_c
    const v4, 0x8200

    if-eq v7, v14, :cond_1f

    if-ne v7, v11, :cond_d

    goto/16 :goto_4

    :cond_d
    const/16 v2, 0x14

    if-ne v7, v10, :cond_10

    .line 650
    new-instance v6, Lcom/uhf/api/cls/Reader$CustomParam_ST;

    iget-object v7, v0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-static {v7}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v6, v7}, Lcom/uhf/api/cls/Reader$CustomParam_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    const-string v7, "Reader/Ex10fastmode"

    .line 651
    iput-object v7, v6, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamName:Ljava/lang/String;

    const/16 v7, 0x16

    new-array v7, v7, [B

    aput-byte v1, v7, v5

    aput-byte v2, v7, v1

    move v8, v5

    :goto_1
    if-ge v8, v2, :cond_e

    add-int/lit8 v9, v8, 0x2

    .line 656
    aput-byte v5, v7, v9

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 657
    :cond_e
    iput-object v7, v6, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    .line 658
    iget-object v2, v0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v7, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_CUSTOM:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {v2, v7, v6}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 662
    iput v4, v0, Lslr/rfidlib/SLRLib;->option:I

    or-int/lit8 v2, v4, 0x10

    .line 663
    iput v2, v0, Lslr/rfidlib/SLRLib;->option:I

    .line 664
    iget-object v4, v0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-virtual {v4, v3, v1, v2}, Lcom/uhf/api/cls/Reader;->AsyncStartReading([III)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v6

    .line 665
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v6, v2, :cond_f

    .line 666
    iput-boolean v1, v0, Lslr/rfidlib/SLRLib;->ifPost:Z

    .line 670
    :cond_f
    iget-object v2, v0, Lslr/rfidlib/SLRLib;->threadPoolExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v3, Lslr/rfidlib/SLRLib$2;

    invoke-direct {v3, v0}, Lslr/rfidlib/SLRLib$2;-><init>(Lslr/rfidlib/SLRLib;)V

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    goto/16 :goto_7

    :cond_10
    if-ne v7, v9, :cond_11

    .line 727
    iput-boolean v1, v0, Lslr/rfidlib/SLRLib;->ifPost:Z

    .line 728
    iget-object v2, v0, Lslr/rfidlib/SLRLib;->threadPoolExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v4, Lslr/rfidlib/SLRLib$3;

    invoke-direct {v4, v0, v3}, Lslr/rfidlib/SLRLib$3;-><init>(Lslr/rfidlib/SLRLib;[I)V

    invoke-virtual {v2, v4}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    goto/16 :goto_7

    :cond_11
    if-ne v7, v8, :cond_2c

    .line 768
    new-instance v6, Lcom/uhf/api/cls/Reader$CustomParam_ST;

    iget-object v7, v0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-static {v7}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v6, v7}, Lcom/uhf/api/cls/Reader$CustomParam_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    const-string v7, "Reader/Ex10fastmode"

    .line 769
    iput-object v7, v6, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamName:Ljava/lang/String;

    const/16 v7, 0x16

    new-array v7, v7, [B

    aput-byte v5, v7, v5

    aput-byte v2, v7, v1

    move v15, v5

    :goto_2
    if-ge v15, v2, :cond_12

    add-int/lit8 v34, v15, 0x2

    .line 774
    aput-byte v5, v7, v34

    add-int/lit8 v15, v15, 0x1

    goto :goto_2

    .line 775
    :cond_12
    iput-object v7, v6, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    .line 776
    iget-object v2, v0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v7, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_CUSTOM:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {v2, v7, v6}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 781
    iget v2, v0, Lslr/rfidlib/SLRLib;->sleep:I

    int-to-double v6, v2

    mul-double/2addr v6, v12

    iget v2, v0, Lslr/rfidlib/SLRLib;->readtimout:I

    int-to-double v12, v2

    div-double/2addr v6, v12

    cmpg-double v2, v6, v32

    if-gez v2, :cond_14

    :cond_13
    move v8, v5

    goto/16 :goto_3

    :cond_14
    cmpl-double v2, v6, v32

    if-ltz v2, :cond_15

    cmpg-double v2, v6, v30

    if-gez v2, :cond_15

    move v8, v1

    goto/16 :goto_3

    :cond_15
    cmpl-double v2, v6, v30

    if-ltz v2, :cond_16

    cmpg-double v2, v6, v28

    if-gez v2, :cond_16

    move v8, v14

    goto :goto_3

    :cond_16
    cmpl-double v2, v6, v28

    if-ltz v2, :cond_17

    cmpg-double v2, v6, v26

    if-gez v2, :cond_17

    move v8, v10

    goto :goto_3

    :cond_17
    cmpl-double v2, v6, v26

    if-ltz v2, :cond_18

    cmpg-double v2, v6, v24

    if-gez v2, :cond_18

    move v8, v9

    goto :goto_3

    :cond_18
    cmpl-double v2, v6, v24

    if-ltz v2, :cond_19

    cmpg-double v2, v6, v22

    if-gez v2, :cond_19

    move v8, v11

    goto :goto_3

    :cond_19
    cmpl-double v2, v6, v22

    if-ltz v2, :cond_1a

    cmpg-double v2, v6, v20

    if-gez v2, :cond_1a

    goto :goto_3

    :cond_1a
    cmpl-double v2, v6, v20

    if-ltz v2, :cond_1b

    cmpg-double v2, v6, v18

    if-gez v2, :cond_1b

    const/4 v8, 0x7

    goto :goto_3

    :cond_1b
    cmpl-double v2, v6, v18

    if-ltz v2, :cond_1c

    cmpg-double v2, v6, v16

    if-gez v2, :cond_1c

    const/16 v8, 0x8

    goto :goto_3

    :cond_1c
    cmpl-double v2, v6, v16

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    if-ltz v2, :cond_1d

    cmpg-double v2, v6, v8

    if-gez v2, :cond_1d

    const/16 v8, 0x9

    goto :goto_3

    :cond_1d
    cmpl-double v2, v6, v8

    if-ltz v2, :cond_13

    const/16 v8, 0xa

    :goto_3
    or-int v2, v4, v8

    .line 805
    iput v2, v0, Lslr/rfidlib/SLRLib;->option:I

    .line 808
    iget-object v4, v0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-virtual {v4, v3, v1, v2}, Lcom/uhf/api/cls/Reader;->AsyncStartReading([III)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v6

    .line 809
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v6, v2, :cond_1e

    .line 810
    iput-boolean v1, v0, Lslr/rfidlib/SLRLib;->ifPost:Z

    .line 812
    :cond_1e
    iget-object v2, v0, Lslr/rfidlib/SLRLib;->threadPoolExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v3, Lslr/rfidlib/SLRLib$4;

    invoke-direct {v3, v0}, Lslr/rfidlib/SLRLib$4;-><init>(Lslr/rfidlib/SLRLib;)V

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    goto/16 :goto_7

    .line 620
    :cond_1f
    :goto_4
    iget v6, v0, Lslr/rfidlib/SLRLib;->sleep:I

    int-to-double v6, v6

    mul-double/2addr v6, v12

    iget v8, v0, Lslr/rfidlib/SLRLib;->readtimout:I

    int-to-double v8, v8

    div-double/2addr v6, v8

    cmpg-double v8, v6, v32

    if-gez v8, :cond_20

    goto :goto_5

    :cond_20
    cmpl-double v8, v6, v32

    if-ltz v8, :cond_21

    cmpg-double v8, v6, v30

    if-gez v8, :cond_21

    goto :goto_5

    :cond_21
    cmpl-double v8, v6, v30

    if-ltz v8, :cond_22

    cmpg-double v8, v6, v28

    if-gez v8, :cond_22

    goto :goto_5

    :cond_22
    cmpl-double v8, v6, v28

    if-ltz v8, :cond_23

    cmpg-double v8, v6, v26

    if-gez v8, :cond_23

    goto :goto_5

    :cond_23
    cmpl-double v8, v6, v26

    if-ltz v8, :cond_24

    cmpg-double v8, v6, v24

    if-gez v8, :cond_24

    goto :goto_5

    :cond_24
    cmpl-double v8, v6, v24

    if-ltz v8, :cond_25

    cmpg-double v8, v6, v22

    if-gez v8, :cond_25

    goto :goto_5

    :cond_25
    cmpl-double v8, v6, v22

    if-ltz v8, :cond_26

    cmpg-double v8, v6, v20

    if-gez v8, :cond_26

    goto :goto_5

    :cond_26
    cmpl-double v8, v6, v20

    if-ltz v8, :cond_27

    cmpg-double v8, v6, v18

    if-gez v8, :cond_27

    goto :goto_5

    :cond_27
    cmpl-double v8, v6, v18

    if-ltz v8, :cond_28

    cmpg-double v8, v6, v16

    if-gez v8, :cond_28

    goto :goto_5

    :cond_28
    cmpl-double v8, v6, v16

    if-ltz v8, :cond_29

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    cmpg-double v10, v6, v8

    if-gez v10, :cond_2a

    goto :goto_5

    :cond_29
    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    :cond_2a
    cmpl-double v6, v6, v8

    .line 644
    :goto_5
    iput v4, v0, Lslr/rfidlib/SLRLib;->option:I

    or-int/lit8 v4, v4, 0x10

    .line 645
    iput v4, v0, Lslr/rfidlib/SLRLib;->option:I

    .line 646
    invoke-virtual {v0, v1}, Lslr/rfidlib/SLRLib;->sessionModeSet(I)Z

    .line 647
    iget-object v4, v0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    iget v6, v0, Lslr/rfidlib/SLRLib;->inventoryModel:I

    if-ne v6, v14, :cond_2b

    sget-object v6, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_CT:Lcom/uhf/api/cls/Reader$IT_MODE;

    goto :goto_6

    :cond_2b
    sget-object v6, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7v2:Lcom/uhf/api/cls/Reader$IT_MODE;

    :goto_6
    iget v7, v0, Lslr/rfidlib/SLRLib;->option:I

    invoke-virtual {v4, v6, v3, v1, v7}, Lcom/uhf/api/cls/Reader;->AsyncStartReading_IT(Lcom/uhf/api/cls/Reader$IT_MODE;[III)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v6

    .line 648
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "startInventoryTag: CT  inventoryModel "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lslr/rfidlib/SLRLib;->inventoryModel:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " er "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 852
    :cond_2c
    :goto_7
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v6, v2, :cond_2d

    goto :goto_8

    :cond_2d
    move v1, v5

    :goto_8
    return v1
.end method

.method public stopInventory()Z
    .locals 7

    .line 966
    sget-object v0, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 967
    iget v1, p0, Lslr/rfidlib/SLRLib;->inventoryModel:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_5

    if-eq v1, v2, :cond_5

    const/4 v4, 0x4

    if-ne v1, v4, :cond_0

    goto :goto_2

    :cond_0
    const/4 v4, 0x2

    if-eq v1, v4, :cond_4

    const/4 v4, 0x5

    if-ne v1, v4, :cond_1

    goto :goto_1

    :cond_1
    const/4 v4, 0x3

    if-eq v1, v4, :cond_2

    const/4 v4, 0x6

    if-ne v1, v4, :cond_6

    .line 974
    :cond_2
    new-instance v0, Lcom/uhf/api/cls/Reader$CustomParam_ST;

    iget-object v1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v0, v1}, Lcom/uhf/api/cls/Reader$CustomParam_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    const-string v1, "Reader/Ex10fastmode"

    .line 975
    iput-object v1, v0, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamName:Ljava/lang/String;

    const/16 v1, 0x16

    new-array v1, v1, [B

    aput-byte v3, v1, v3

    const/16 v4, 0x14

    aput-byte v4, v1, v2

    move v5, v3

    :goto_0
    if-ge v5, v4, :cond_3

    add-int/lit8 v6, v5, 0x2

    .line 980
    aput-byte v3, v1, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 981
    :cond_3
    iput-object v1, v0, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    .line 982
    iget-object v1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    sget-object v4, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_CUSTOM:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {v1, v4, v0}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 983
    iget-object v0, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-virtual {v0}, Lcom/uhf/api/cls/Reader;->AsyncStopReading()Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    .line 984
    iput-boolean v3, p0, Lslr/rfidlib/SLRLib;->ifPost:Z

    goto :goto_3

    .line 972
    :cond_4
    :goto_1
    iget-object v0, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-virtual {v0}, Lcom/uhf/api/cls/Reader;->AsyncStopReading_IT()Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    goto :goto_3

    .line 968
    :cond_5
    :goto_2
    iget-object v0, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-virtual {v0}, Lcom/uhf/api/cls/Reader;->StopReading()Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    .line 969
    iput-boolean v3, p0, Lslr/rfidlib/SLRLib;->ifPost:Z

    .line 988
    :cond_6
    :goto_3
    invoke-direct {p0}, Lslr/rfidlib/SLRLib;->cancelControlT2XPowerConsumption()V

    .line 989
    sget-object v1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v0, v1, :cond_7

    goto :goto_4

    :cond_7
    move v2, v3

    :goto_4
    return v2
.end method

.method public unlockGBTag(Ljava/lang/String;IIILjava/lang/String;III)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public unlockMen(Ljava/lang/String;IIILjava/lang/String;II)Z
    .locals 13

    move-object v6, p0

    move-object v7, p1

    move/from16 v8, p6

    const/4 v5, 0x1

    move-object v0, p0

    move v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move-object/from16 v4, p5

    .line 1315
    invoke-virtual/range {v0 .. v5}, Lslr/rfidlib/SLRLib;->filterSet(IIILjava/lang/String;I)Z

    move-result v0

    const/4 v9, 0x0

    if-nez v0, :cond_0

    return v9

    :cond_0
    const/4 v0, 0x4

    const/4 v10, 0x1

    const/4 v1, 0x0

    if-ne v8, v10, :cond_1

    .line 1323
    sget-object v1, Lcom/uhf/api/cls/Reader$Lock_Obj;->LOCK_OBJECT_ACCESS_PASSWD:Lcom/uhf/api/cls/Reader$Lock_Obj;

    .line 1325
    sget-object v2, Lcom/uhf/api/cls/Reader$Lock_Type;->ACCESS_PASSWD_UNLOCK:Lcom/uhf/api/cls/Reader$Lock_Type;

    :goto_0
    move-object v8, v1

    move-object v11, v2

    goto :goto_1

    :cond_1
    if-nez v8, :cond_2

    .line 1332
    sget-object v1, Lcom/uhf/api/cls/Reader$Lock_Obj;->LOCK_OBJECT_KILL_PASSWORD:Lcom/uhf/api/cls/Reader$Lock_Obj;

    .line 1334
    sget-object v2, Lcom/uhf/api/cls/Reader$Lock_Type;->KILL_PASSWORD_UNLOCK:Lcom/uhf/api/cls/Reader$Lock_Type;

    goto :goto_0

    :cond_2
    const/4 v2, 0x2

    if-ne v8, v2, :cond_3

    .line 1340
    sget-object v1, Lcom/uhf/api/cls/Reader$Lock_Obj;->LOCK_OBJECT_BANK1:Lcom/uhf/api/cls/Reader$Lock_Obj;

    .line 1342
    sget-object v2, Lcom/uhf/api/cls/Reader$Lock_Type;->BANK1_UNLOCK:Lcom/uhf/api/cls/Reader$Lock_Type;

    goto :goto_0

    :cond_3
    const/4 v2, 0x3

    if-ne v8, v2, :cond_4

    .line 1348
    sget-object v1, Lcom/uhf/api/cls/Reader$Lock_Obj;->LOCK_OBJECT_BANK2:Lcom/uhf/api/cls/Reader$Lock_Obj;

    .line 1350
    sget-object v2, Lcom/uhf/api/cls/Reader$Lock_Type;->BANK2_UNLOCK:Lcom/uhf/api/cls/Reader$Lock_Type;

    goto :goto_0

    :cond_4
    if-ne v8, v0, :cond_5

    .line 1356
    sget-object v1, Lcom/uhf/api/cls/Reader$Lock_Obj;->LOCK_OBJECT_BANK3:Lcom/uhf/api/cls/Reader$Lock_Obj;

    .line 1358
    sget-object v2, Lcom/uhf/api/cls/Reader$Lock_Type;->BANK3_UNLOCK:Lcom/uhf/api/cls/Reader$Lock_Type;

    goto :goto_0

    :cond_5
    move-object v8, v1

    move-object v11, v8

    :goto_1
    new-array v12, v0, [B

    const-string v0, ""

    .line 1366
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 1367
    iget-object v0, v6, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    .line 1368
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 1367
    invoke-virtual {v0, p1, v1, v12}, Lcom/uhf/api/cls/Reader;->Str2Hex(Ljava/lang/String;I[B)V

    :cond_6
    const/4 v3, 0x0

    const/4 v5, 0x1

    const-string v4, ""

    move-object v0, p0

    move v1, p2

    move/from16 v2, p3

    .line 1370
    invoke-virtual/range {v0 .. v5}, Lslr/rfidlib/SLRLib;->filterSet(IIILjava/lang/String;I)Z

    .line 1372
    iget-object v0, v6, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    iget v1, v6, Lslr/rfidlib/SLRLib;->opant:I

    .line 1373
    invoke-virtual {v8}, Lcom/uhf/api/cls/Reader$Lock_Obj;->value()I

    move-result v2

    int-to-byte v2, v2

    invoke-virtual {v11}, Lcom/uhf/api/cls/Reader$Lock_Type;->value()I

    move-result v3

    int-to-short v3, v3

    iget v4, v6, Lslr/rfidlib/SLRLib;->optime:I

    int-to-short v4, v4

    move-object p1, v0

    move p2, v1

    move/from16 p3, v2

    move/from16 p4, v3

    move-object/from16 p5, v12

    move/from16 p6, v4

    .line 1372
    invoke-virtual/range {p1 .. p6}, Lcom/uhf/api/cls/Reader;->LockTag(IBS[BS)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    .line 1376
    sget-object v1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v0, v1, :cond_7

    move v9, v10

    :cond_7
    return v9
.end method

.method public updateFirmware(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 1554
    sget-object p2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 1556
    iget-object p2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    if-eqz p2, :cond_0

    .line 1557
    invoke-virtual {p2}, Lcom/uhf/api/cls/Reader;->CloseReader()V

    .line 1558
    :cond_0
    iget-object p2, p0, Lslr/rfidlib/SLRLib;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {p2}, Lcom/uhf/bean/DeviceInfo;->getSerialPortName()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p1}, Lcom/uhf/api/cls/Reader;->FirmwareLoadFromSerialPort(Ljava/lang/String;Ljava/lang/String;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 1559
    sget-object p2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    const/4 v0, 0x0

    if-eq p1, p2, :cond_1

    return v0

    .line 1587
    :cond_1
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    iget-object p2, p0, Lslr/rfidlib/SLRLib;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {p2}, Lcom/uhf/bean/DeviceInfo;->getSerialPortName()Ljava/lang/String;

    move-result-object p2

    iget v1, p0, Lslr/rfidlib/SLRLib;->rtype:I

    invoke-virtual {p1, p2, v1}, Lcom/uhf/api/cls/Reader;->InitReader_Notype(Ljava/lang/String;I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 1588
    sget-object p2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne p1, p2, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method public updateFirmwareRm(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public writeDataToEpc(Ljava/lang/String;IILjava/lang/String;)Z
    .locals 6

    const/4 p2, 0x4

    new-array v4, p2, [B

    const-string p2, ""

    .line 1392
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 1393
    iget-object p2, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    .line 1394
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p3

    .line 1393
    invoke-virtual {p2, p1, p3, v4}, Lcom/uhf/api/cls/Reader;->Str2Hex(Ljava/lang/String;I[B)V

    .line 1396
    :cond_0
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p1

    rem-int/lit8 p1, p1, 0x2

    const/4 p2, 0x0

    if-eqz p1, :cond_1

    return p2

    .line 1398
    :cond_1
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p1

    div-int/lit8 v3, p1, 0x2

    new-array v2, v3, [B

    .line 1399
    iget-object p1, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p3

    invoke-virtual {p1, p4, p3, v2}, Lcom/uhf/api/cls/Reader;->Str2Hex(Ljava/lang/String;I[B)V

    .line 1401
    iget-object v0, p0, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    iget v1, p0, Lslr/rfidlib/SLRLib;->opant:I

    iget p1, p0, Lslr/rfidlib/SLRLib;->optime:I

    int-to-short v5, p1

    invoke-virtual/range {v0 .. v5}, Lcom/uhf/api/cls/Reader;->WriteTagEpcEx(I[BI[BS)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 1403
    sget-object p3, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne p1, p3, :cond_2

    const/4 p2, 0x1

    :cond_2
    return p2
.end method

.method public writeGBTag(Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public writeTag(Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/String;)Z
    .locals 15

    move-object v6, p0

    move-object/from16 v7, p1

    const/4 v5, 0x1

    move-object v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move-object/from16 v4, p5

    .line 1421
    invoke-virtual/range {v0 .. v5}, Lslr/rfidlib/SLRLib;->filterSet(IIILjava/lang/String;I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x4

    new-array v13, v0, [B

    const-string v0, ""

    .line 1425
    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1426
    iget-object v0, v6, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    .line 1427
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v2

    .line 1426
    invoke-virtual {v0, v7, v2, v13}, Lcom/uhf/api/cls/Reader;->Str2Hex(Ljava/lang/String;I[B)V

    .line 1429
    :cond_1
    invoke-virtual/range {p9 .. p9}, Ljava/lang/String;->length()I

    move-result v0

    rem-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_2

    return v1

    .line 1431
    :cond_2
    invoke-virtual/range {p9 .. p9}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v12, v0, 0x2

    new-array v11, v12, [B

    .line 1432
    iget-object v0, v6, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    invoke-virtual/range {p9 .. p9}, Ljava/lang/String;->length()I

    move-result v2

    move-object/from16 v3, p9

    invoke-virtual {v0, v3, v2, v11}, Lcom/uhf/api/cls/Reader;->Str2Hex(Ljava/lang/String;I[B)V

    .line 1434
    iget-object v7, v6, Lslr/rfidlib/SLRLib;->slreader:Lcom/uhf/api/cls/Reader;

    iget v8, v6, Lslr/rfidlib/SLRLib;->opant:I

    move/from16 v0, p6

    int-to-char v9, v0

    iget v0, v6, Lslr/rfidlib/SLRLib;->optime:I

    int-to-short v14, v0

    move/from16 v10, p7

    invoke-virtual/range {v7 .. v14}, Lcom/uhf/api/cls/Reader;->WriteTagData(ICI[BI[BS)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    .line 1435
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "writeTag: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UHFSDK"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x0

    const/4 v3, 0x1

    const-string v4, ""

    move-object/from16 p4, p0

    move/from16 p5, p2

    move/from16 p6, p3

    move/from16 p7, v2

    move-object/from16 p8, v4

    move/from16 p9, v3

    .line 1436
    invoke-virtual/range {p4 .. p9}, Lslr/rfidlib/SLRLib;->filterSet(IIILjava/lang/String;I)Z

    .line 1437
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v0, v2, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method public writeTag6B(ILjava/lang/String;Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public writeTagGB(Ljava/lang/String;IIILjava/lang/String;IILjava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public writeTagGJB(Ljava/lang/String;IIILjava/lang/String;IILjava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
