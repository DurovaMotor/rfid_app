.class public Lrm/rfidlib/RMTestLib;
.super Lcom/uhf/base/UHFManager;
.source "RMTestLib.java"

# interfaces
.implements Lcom/uhf/base/UHFFunction;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lrm/rfidlib/RMTestLib$PowerCapacityBroadcastReceiver;
    }
.end annotation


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

.field private Buffer:[Ljava/lang/String;

.field private CmdType:I

.field public final EPC:I

.field private GetfrequencyMode:I

.field private Lock:Z

.field public final RESERVED:I

.field private ReadBuf:Ljava/lang/String;

.field private SetfrequencyMode:Z

.field public final TID:I

.field public final USR:I

.field callbackListener:Landroid/rmapi/listener/CallbackListener;

.field private electricQuantityFlag:I

.field private filter:Z

.field private firmwareVer:Ljava/lang/String;

.field private getFrequenceRange:[I

.field private getInventoryWaitTime:[I

.field private getPower:I

.field private getPowercompensationr:[I

.field private getProtocolType:I

.field private getTemp:Ljava/lang/String;

.field private hardwareVer:Ljava/lang/String;

.field private ifUpgrade:Z

.field private inventoryModel:I

.field private kill:Z

.field final lock:Ljava/lang/Object;

.field lockobj:Ljava/util/concurrent/locks/Lock;

.field private lossPower:I

.field public powerCapacity:Lrm/rfidlib/RMTestLib$PowerCapacityBroadcastReceiver;

.field private protocolType:I

.field read_callbacklistener:Landroid/rmapi/listener/Read_Callbacklistener;

.field rfid_callbacklistener:Landroid/rmapi/listener/RFID_Callbacklistener;

.field private serialHelper:Landroid/rmapi/RmMoudleApi;

.field private setFrequenceRange:I

.field private setInventoryModel:Z

.field private setInventoryWaitTime:Z

.field private setPower:Z

.field private setPowercompensationr:Z

.field private setProtocolType:Z

.field wakeLock:Landroid/os/PowerManager$WakeLock;

.field private write:Z

.field private writeType:I


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 53
    invoke-direct {p0}, Lcom/uhf/base/UHFManager;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput v0, p0, Lrm/rfidlib/RMTestLib;->RESERVED:I

    const/4 v1, 0x1

    .line 32
    iput v1, p0, Lrm/rfidlib/RMTestLib;->EPC:I

    const/4 v1, 0x2

    .line 36
    iput v1, p0, Lrm/rfidlib/RMTestLib;->TID:I

    const/4 v2, 0x3

    .line 40
    iput v2, p0, Lrm/rfidlib/RMTestLib;->USR:I

    .line 42
    new-instance v2, Landroid/rmapi/RmMoudleApi;

    invoke-direct {v2}, Landroid/rmapi/RmMoudleApi;-><init>()V

    iput-object v2, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    const/4 v2, -0x1

    .line 44
    iput v2, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 47
    iput v0, p0, Lrm/rfidlib/RMTestLib;->protocolType:I

    .line 57
    new-instance v3, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v3}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v3, p0, Lrm/rfidlib/RMTestLib;->lockobj:Ljava/util/concurrent/locks/Lock;

    .line 59
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    .line 1035
    iput v2, p0, Lrm/rfidlib/RMTestLib;->writeType:I

    .line 1036
    iput v2, p0, Lrm/rfidlib/RMTestLib;->getPower:I

    .line 1037
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->setPower:Z

    .line 1038
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->SetfrequencyMode:Z

    .line 1039
    iput v2, p0, Lrm/rfidlib/RMTestLib;->GetfrequencyMode:I

    .line 1040
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->filter:Z

    .line 1041
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->Lock:Z

    .line 1042
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->write:Z

    .line 1043
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->kill:Z

    .line 1046
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->ifUpgrade:Z

    .line 1048
    iput v0, p0, Lrm/rfidlib/RMTestLib;->setFrequenceRange:I

    .line 1049
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->setInventoryWaitTime:Z

    new-array v1, v1, [I

    .line 1050
    iput-object v1, p0, Lrm/rfidlib/RMTestLib;->getInventoryWaitTime:[I

    .line 1053
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->setPowercompensationr:Z

    .line 1055
    iput v2, p0, Lrm/rfidlib/RMTestLib;->inventoryModel:I

    .line 1056
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->setInventoryModel:Z

    .line 1057
    iput v2, p0, Lrm/rfidlib/RMTestLib;->getProtocolType:I

    .line 1058
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->setProtocolType:Z

    .line 1059
    new-instance v1, Lrm/rfidlib/RMTestLib$1;

    invoke-direct {v1, p0}, Lrm/rfidlib/RMTestLib$1;-><init>(Lrm/rfidlib/RMTestLib;)V

    iput-object v1, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    .line 1261
    new-instance v1, Lrm/rfidlib/RMTestLib$2;

    invoke-direct {v1, p0}, Lrm/rfidlib/RMTestLib$2;-><init>(Lrm/rfidlib/RMTestLib;)V

    iput-object v1, p0, Lrm/rfidlib/RMTestLib;->read_callbacklistener:Landroid/rmapi/listener/Read_Callbacklistener;

    .line 1277
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lrm/rfidlib/RMTestLib;->Alstr:Ljava/util/ArrayList;

    .line 1278
    new-instance v1, Lrm/rfidlib/RMTestLib$3;

    invoke-direct {v1, p0}, Lrm/rfidlib/RMTestLib$3;-><init>(Lrm/rfidlib/RMTestLib;)V

    iput-object v1, p0, Lrm/rfidlib/RMTestLib;->rfid_callbacklistener:Landroid/rmapi/listener/RFID_Callbacklistener;

    .line 1295
    iput v0, p0, Lrm/rfidlib/RMTestLib;->electricQuantityFlag:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 49
    invoke-direct {p0}, Lcom/uhf/base/UHFManager;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput v0, p0, Lrm/rfidlib/RMTestLib;->RESERVED:I

    const/4 v1, 0x1

    .line 32
    iput v1, p0, Lrm/rfidlib/RMTestLib;->EPC:I

    const/4 v1, 0x2

    .line 36
    iput v1, p0, Lrm/rfidlib/RMTestLib;->TID:I

    const/4 v2, 0x3

    .line 40
    iput v2, p0, Lrm/rfidlib/RMTestLib;->USR:I

    .line 42
    new-instance v2, Landroid/rmapi/RmMoudleApi;

    invoke-direct {v2}, Landroid/rmapi/RmMoudleApi;-><init>()V

    iput-object v2, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    const/4 v2, -0x1

    .line 44
    iput v2, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 47
    iput v0, p0, Lrm/rfidlib/RMTestLib;->protocolType:I

    .line 57
    new-instance v3, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v3}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v3, p0, Lrm/rfidlib/RMTestLib;->lockobj:Ljava/util/concurrent/locks/Lock;

    .line 59
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    .line 1035
    iput v2, p0, Lrm/rfidlib/RMTestLib;->writeType:I

    .line 1036
    iput v2, p0, Lrm/rfidlib/RMTestLib;->getPower:I

    .line 1037
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->setPower:Z

    .line 1038
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->SetfrequencyMode:Z

    .line 1039
    iput v2, p0, Lrm/rfidlib/RMTestLib;->GetfrequencyMode:I

    .line 1040
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->filter:Z

    .line 1041
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->Lock:Z

    .line 1042
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->write:Z

    .line 1043
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->kill:Z

    .line 1046
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->ifUpgrade:Z

    .line 1048
    iput v0, p0, Lrm/rfidlib/RMTestLib;->setFrequenceRange:I

    .line 1049
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->setInventoryWaitTime:Z

    new-array v1, v1, [I

    .line 1050
    iput-object v1, p0, Lrm/rfidlib/RMTestLib;->getInventoryWaitTime:[I

    .line 1053
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->setPowercompensationr:Z

    .line 1055
    iput v2, p0, Lrm/rfidlib/RMTestLib;->inventoryModel:I

    .line 1056
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->setInventoryModel:Z

    .line 1057
    iput v2, p0, Lrm/rfidlib/RMTestLib;->getProtocolType:I

    .line 1058
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->setProtocolType:Z

    .line 1059
    new-instance v1, Lrm/rfidlib/RMTestLib$1;

    invoke-direct {v1, p0}, Lrm/rfidlib/RMTestLib$1;-><init>(Lrm/rfidlib/RMTestLib;)V

    iput-object v1, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    .line 1261
    new-instance v1, Lrm/rfidlib/RMTestLib$2;

    invoke-direct {v1, p0}, Lrm/rfidlib/RMTestLib$2;-><init>(Lrm/rfidlib/RMTestLib;)V

    iput-object v1, p0, Lrm/rfidlib/RMTestLib;->read_callbacklistener:Landroid/rmapi/listener/Read_Callbacklistener;

    .line 1277
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lrm/rfidlib/RMTestLib;->Alstr:Ljava/util/ArrayList;

    .line 1278
    new-instance v1, Lrm/rfidlib/RMTestLib$3;

    invoke-direct {v1, p0}, Lrm/rfidlib/RMTestLib$3;-><init>(Lrm/rfidlib/RMTestLib;)V

    iput-object v1, p0, Lrm/rfidlib/RMTestLib;->rfid_callbacklistener:Landroid/rmapi/listener/RFID_Callbacklistener;

    .line 1295
    iput v0, p0, Lrm/rfidlib/RMTestLib;->electricQuantityFlag:I

    .line 50
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    sput-object p1, Lcom/uhf/base/UHFManager;->con:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lrm/rfidlib/RMTestLib;)I
    .locals 0

    .line 23
    iget p0, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    return p0
.end method

.method static synthetic access$1002(Lrm/rfidlib/RMTestLib;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 23
    iput-object p1, p0, Lrm/rfidlib/RMTestLib;->hardwareVer:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$102(Lrm/rfidlib/RMTestLib;I)I
    .locals 0

    .line 23
    iput p1, p0, Lrm/rfidlib/RMTestLib;->getPower:I

    return p1
.end method

.method static synthetic access$1102(Lrm/rfidlib/RMTestLib;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 23
    iput-object p1, p0, Lrm/rfidlib/RMTestLib;->firmwareVer:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1202(Lrm/rfidlib/RMTestLib;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lrm/rfidlib/RMTestLib;->ifUpgrade:Z

    return p1
.end method

.method static synthetic access$1300(Lrm/rfidlib/RMTestLib;)[I
    .locals 0

    .line 23
    iget-object p0, p0, Lrm/rfidlib/RMTestLib;->getFrequenceRange:[I

    return-object p0
.end method

.method static synthetic access$1302(Lrm/rfidlib/RMTestLib;[I)[I
    .locals 0

    .line 23
    iput-object p1, p0, Lrm/rfidlib/RMTestLib;->getFrequenceRange:[I

    return-object p1
.end method

.method static synthetic access$1402(Lrm/rfidlib/RMTestLib;I)I
    .locals 0

    .line 23
    iput p1, p0, Lrm/rfidlib/RMTestLib;->setFrequenceRange:I

    return p1
.end method

.method static synthetic access$1502(Lrm/rfidlib/RMTestLib;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lrm/rfidlib/RMTestLib;->setInventoryWaitTime:Z

    return p1
.end method

.method static synthetic access$1600(Lrm/rfidlib/RMTestLib;)[I
    .locals 0

    .line 23
    iget-object p0, p0, Lrm/rfidlib/RMTestLib;->getInventoryWaitTime:[I

    return-object p0
.end method

.method static synthetic access$1602(Lrm/rfidlib/RMTestLib;[I)[I
    .locals 0

    .line 23
    iput-object p1, p0, Lrm/rfidlib/RMTestLib;->getInventoryWaitTime:[I

    return-object p1
.end method

.method static synthetic access$1702(Lrm/rfidlib/RMTestLib;I)I
    .locals 0

    .line 23
    iput p1, p0, Lrm/rfidlib/RMTestLib;->lossPower:I

    return p1
.end method

.method static synthetic access$1800(Lrm/rfidlib/RMTestLib;)[I
    .locals 0

    .line 23
    iget-object p0, p0, Lrm/rfidlib/RMTestLib;->getPowercompensationr:[I

    return-object p0
.end method

.method static synthetic access$1802(Lrm/rfidlib/RMTestLib;[I)[I
    .locals 0

    .line 23
    iput-object p1, p0, Lrm/rfidlib/RMTestLib;->getPowercompensationr:[I

    return-object p1
.end method

.method static synthetic access$1902(Lrm/rfidlib/RMTestLib;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lrm/rfidlib/RMTestLib;->setPowercompensationr:Z

    return p1
.end method

.method static synthetic access$2002(Lrm/rfidlib/RMTestLib;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 23
    iput-object p1, p0, Lrm/rfidlib/RMTestLib;->getTemp:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$202(Lrm/rfidlib/RMTestLib;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lrm/rfidlib/RMTestLib;->setPower:Z

    return p1
.end method

.method static synthetic access$2102(Lrm/rfidlib/RMTestLib;I)I
    .locals 0

    .line 23
    iput p1, p0, Lrm/rfidlib/RMTestLib;->inventoryModel:I

    return p1
.end method

.method static synthetic access$2202(Lrm/rfidlib/RMTestLib;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lrm/rfidlib/RMTestLib;->setInventoryModel:Z

    return p1
.end method

.method static synthetic access$2302(Lrm/rfidlib/RMTestLib;I)I
    .locals 0

    .line 23
    iput p1, p0, Lrm/rfidlib/RMTestLib;->getProtocolType:I

    return p1
.end method

.method static synthetic access$2402(Lrm/rfidlib/RMTestLib;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lrm/rfidlib/RMTestLib;->setProtocolType:Z

    return p1
.end method

.method static synthetic access$2502(Lrm/rfidlib/RMTestLib;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 23
    iput-object p1, p0, Lrm/rfidlib/RMTestLib;->ReadBuf:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2600(Lrm/rfidlib/RMTestLib;)Ljava/util/ArrayList;
    .locals 0

    .line 23
    iget-object p0, p0, Lrm/rfidlib/RMTestLib;->Alstr:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$2700(Lrm/rfidlib/RMTestLib;)I
    .locals 0

    .line 23
    iget p0, p0, Lrm/rfidlib/RMTestLib;->electricQuantityFlag:I

    return p0
.end method

.method static synthetic access$2702(Lrm/rfidlib/RMTestLib;I)I
    .locals 0

    .line 23
    iput p1, p0, Lrm/rfidlib/RMTestLib;->electricQuantityFlag:I

    return p1
.end method

.method static synthetic access$302(Lrm/rfidlib/RMTestLib;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lrm/rfidlib/RMTestLib;->SetfrequencyMode:Z

    return p1
.end method

.method static synthetic access$402(Lrm/rfidlib/RMTestLib;I)I
    .locals 0

    .line 23
    iput p1, p0, Lrm/rfidlib/RMTestLib;->GetfrequencyMode:I

    return p1
.end method

.method static synthetic access$502(Lrm/rfidlib/RMTestLib;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lrm/rfidlib/RMTestLib;->filter:Z

    return p1
.end method

.method static synthetic access$602(Lrm/rfidlib/RMTestLib;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lrm/rfidlib/RMTestLib;->Lock:Z

    return p1
.end method

.method static synthetic access$702(Lrm/rfidlib/RMTestLib;I)I
    .locals 0

    .line 23
    iput p1, p0, Lrm/rfidlib/RMTestLib;->writeType:I

    return p1
.end method

.method static synthetic access$802(Lrm/rfidlib/RMTestLib;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lrm/rfidlib/RMTestLib;->write:Z

    return p1
.end method

.method static synthetic access$902(Lrm/rfidlib/RMTestLib;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lrm/rfidlib/RMTestLib;->kill:Z

    return p1
.end method

.method private registerPowerCapacity()V
    .locals 3

    .line 1298
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 1299
    new-instance v1, Lrm/rfidlib/RMTestLib$PowerCapacityBroadcastReceiver;

    invoke-direct {v1, p0}, Lrm/rfidlib/RMTestLib$PowerCapacityBroadcastReceiver;-><init>(Lrm/rfidlib/RMTestLib;)V

    iput-object v1, p0, Lrm/rfidlib/RMTestLib;->powerCapacity:Lrm/rfidlib/RMTestLib$PowerCapacityBroadcastReceiver;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    .line 1300
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1301
    sget-object v1, Lcom/uhf/base/UHFManager;->con:Landroid/content/Context;

    iget-object v2, p0, Lrm/rfidlib/RMTestLib;->powerCapacity:Lrm/rfidlib/RMTestLib$PowerCapacityBroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private unRegisterPowerCapacity()V
    .locals 2

    .line 1305
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->powerCapacity:Lrm/rfidlib/RMTestLib$PowerCapacityBroadcastReceiver;

    if-eqz v0, :cond_0

    .line 1306
    sget-object v0, Lcom/uhf/base/UHFManager;->con:Landroid/content/Context;

    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->powerCapacity:Lrm/rfidlib/RMTestLib$PowerCapacityBroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 1307
    iput-object v0, p0, Lrm/rfidlib/RMTestLib;->powerCapacity:Lrm/rfidlib/RMTestLib$PowerCapacityBroadcastReceiver;

    :cond_0
    return-void
.end method


# virtual methods
.method public acquireWakeLock()V
    .locals 3

    .line 1339
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-nez v0, :cond_0

    .line 1340
    sget-object v0, Lcom/uhf/base/UHFManager;->con:Landroid/content/Context;

    const-string v1, "power"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    const/4 v1, 0x6

    .line 1341
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lrm/rfidlib/RMTestLib;->wakeLock:Landroid/os/PowerManager$WakeLock;

    .line 1342
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    :cond_0
    return-void
.end method

.method public checkLockTag6B(ILjava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public filterSet(IIILjava/lang/String;I)Z
    .locals 0

    const/4 p2, 0x4

    .line 209
    iput p2, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 210
    iget p2, p0, Lrm/rfidlib/RMTestLib;->protocolType:I

    if-nez p2, :cond_0

    .line 211
    iget-object p2, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object p3, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {p2, p4, p1, p3}, Landroid/rmapi/RmMoudleApi;->HSURM_SELECTMASK(Ljava/lang/String;ILandroid/rmapi/listener/CallbackListener;)V

    goto :goto_0

    .line 213
    :cond_0
    iget-object p2, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object p3, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {p2, p4, p1, p3}, Landroid/rmapi/RmMoudleApi;->IDATA_SET_SELECTMASK(Ljava/lang/String;ILandroid/rmapi/listener/CallbackListener;)V

    .line 214
    :goto_0
    iget-object p1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter p1

    .line 216
    :try_start_0
    iget-object p2, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 p3, 0x3e8

    invoke-virtual {p2, p3, p4}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p2

    goto :goto_2

    :catch_0
    move-exception p2

    .line 218
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 220
    :goto_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 221
    iget-boolean p1, p0, Lrm/rfidlib/RMTestLib;->filter:Z

    const/4 p2, 0x0

    .line 222
    iput-boolean p2, p0, Lrm/rfidlib/RMTestLib;->filter:Z

    return p1

    .line 220
    :goto_2
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p2
.end method

.method public filterSetGB(ILjava/lang/String;)Z
    .locals 4

    .line 714
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, v1}, Landroid/rmapi/RmMoudleApi;->GET_PROTO_MASK(Landroid/rmapi/listener/CallbackListener;)V

    .line 715
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter v0

    const-wide/32 v1, 0x186a0

    .line 717
    :try_start_0
    iget-object v3, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    invoke-virtual {v3, v1, v2}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_3

    :catch_0
    move-exception v3

    .line 719
    :try_start_1
    invoke-virtual {v3}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 721
    :goto_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v0, 0x4

    .line 722
    iput v0, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 723
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v3, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, p2, p1, v3}, Landroid/rmapi/RmMoudleApi;->IDATA_SET_SELECTMASK(Ljava/lang/String;ILandroid/rmapi/listener/CallbackListener;)V

    .line 724
    iget-object p1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter p1

    .line 726
    :try_start_2
    iget-object p2, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    invoke-virtual {p2, v1, v2}, Ljava/lang/Object;->wait(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p2

    goto :goto_2

    :catch_1
    move-exception p2

    .line 728
    :try_start_3
    invoke-virtual {p2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 730
    :goto_1
    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 731
    iget-boolean p1, p0, Lrm/rfidlib/RMTestLib;->filter:Z

    const/4 p2, 0x0

    .line 732
    iput-boolean p2, p0, Lrm/rfidlib/RMTestLib;->filter:Z

    return p1

    .line 730
    :goto_2
    :try_start_4
    monitor-exit p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p2

    .line 721
    :goto_3
    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p1
.end method

.method public firmwareVerGet()Ljava/lang/String;
    .locals 4

    const/16 v0, 0x9

    .line 436
    iput v0, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 437
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, v1}, Landroid/rmapi/RmMoudleApi;->HSURM_GET_INFO(Landroid/rmapi/listener/CallbackListener;)V

    .line 438
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 440
    :try_start_0
    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 442
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 444
    :goto_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 445
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->firmwareVer:Ljava/lang/String;

    const/4 v1, 0x0

    .line 446
    iput-object v1, p0, Lrm/rfidlib/RMTestLib;->firmwareVer:Ljava/lang/String;

    return-object v0

    .line 444
    :goto_1
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public frequenceRange_Get()[I
    .locals 4

    const/16 v0, 0xb

    .line 642
    iput v0, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 643
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, v1}, Landroid/rmapi/RmMoudleApi;->HSURM_GETFREQUENCY_POINT(Landroid/rmapi/listener/CallbackListener;)V

    .line 644
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 646
    :try_start_0
    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 648
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 650
    :goto_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 651
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->getFrequenceRange:[I

    .line 652
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "frequenceRange_Set: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UHFSDK"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    .line 653
    iput-object v1, p0, Lrm/rfidlib/RMTestLib;->getFrequenceRange:[I

    return-object v0

    .line 650
    :goto_1
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public frequenceRange_Set(II[II)I
    .locals 2

    const/16 p1, 0xc

    .line 609
    iput p1, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 610
    invoke-static {p3}, Ljava/util/Arrays;->sort([I)V

    const/4 p1, 0x0

    const/4 v0, 0x1

    if-eqz p4, :cond_3

    if-eq p4, v0, :cond_2

    const/4 v1, 0x2

    if-eq p4, v1, :cond_1

    const/4 v1, 0x3

    if-eq p4, v1, :cond_0

    goto :goto_0

    :cond_0
    move p4, v0

    goto :goto_0

    :cond_1
    const/4 p4, 0x4

    goto :goto_0

    :cond_2
    move p4, p1

    goto :goto_0

    :cond_3
    const/4 p4, 0x5

    .line 625
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "frequenceRange_Set: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UHFSDK"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 626
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, p3, p2, p4, v1}, Landroid/rmapi/RmMoudleApi;->HSURM_SETFREQUENCY_POINT([IIILandroid/rmapi/listener/CallbackListener;)V

    .line 627
    iget-object p2, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter p2

    .line 629
    :try_start_0
    iget-object p3, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 v0, 0x3e8

    invoke-virtual {p3, v0, v1}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p3

    .line 631
    :try_start_1
    invoke-virtual {p3}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 633
    :goto_1
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 634
    iget p2, p0, Lrm/rfidlib/RMTestLib;->setFrequenceRange:I

    .line 635
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "frequenceRange_Set: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string p4, "UHFSDK"

    invoke-static {p4, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 636
    iput p1, p0, Lrm/rfidlib/RMTestLib;->setFrequenceRange:I

    return p2

    .line 633
    :goto_2
    :try_start_2
    monitor-exit p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public frequencyModeGet()I
    .locals 1

    const/4 v0, 0x3

    .line 149
    iput v0, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 150
    invoke-virtual {p0}, Lrm/rfidlib/RMTestLib;->frequencyModeGetNotFixedFreq()I

    move-result v0

    return v0
.end method

.method public frequencyModeGetNotFixedFreq()I
    .locals 4

    const/4 v0, 0x3

    .line 155
    iput v0, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 156
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, v1}, Landroid/rmapi/RmMoudleApi;->HSURM_Multi_Get_Fre(Landroid/rmapi/listener/CallbackListener;)V

    .line 157
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 159
    :try_start_0
    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 161
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 163
    :goto_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 164
    iget v0, p0, Lrm/rfidlib/RMTestLib;->GetfrequencyMode:I

    const/4 v1, -0x1

    .line 165
    iput v1, p0, Lrm/rfidlib/RMTestLib;->GetfrequencyMode:I

    return v0

    .line 163
    :goto_1
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public frequencyModeSet(I)Z
    .locals 14

    const/4 v0, 0x2

    .line 125
    iput v0, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    if-nez p1, :cond_0

    .line 127
    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    const/4 v2, 0x5

    const/16 v4, 0xfa

    const/16 v5, 0x14

    iget-object v6, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    const-string v3, "840.125"

    invoke-virtual/range {v1 .. v6}, Landroid/rmapi/RmMoudleApi;->HSURM_Multi_Set_Fre(ILjava/lang/String;IILandroid/rmapi/listener/CallbackListener;)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, v1, :cond_1

    .line 129
    iget-object v2, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    const/4 v3, 0x0

    const/16 v5, 0xfa

    const/16 v6, 0x14

    iget-object v7, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    const-string v4, "920.125"

    invoke-virtual/range {v2 .. v7}, Landroid/rmapi/RmMoudleApi;->HSURM_Multi_Set_Fre(ILjava/lang/String;IILandroid/rmapi/listener/CallbackListener;)V

    goto :goto_0

    :cond_1
    if-ne p1, v0, :cond_2

    .line 131
    iget-object v8, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    const/4 v9, 0x4

    const/16 v11, 0x258

    const/4 v12, 0x4

    iget-object v13, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    const-string v10, "865.700"

    invoke-virtual/range {v8 .. v13}, Landroid/rmapi/RmMoudleApi;->HSURM_Multi_Set_Fre(ILjava/lang/String;IILandroid/rmapi/listener/CallbackListener;)V

    goto :goto_0

    :cond_2
    const/4 v0, 0x3

    if-ne p1, v0, :cond_3

    .line 133
    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    const/4 v2, 0x1

    const/16 v4, 0x1f4

    const/16 v5, 0x32

    iget-object v6, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    const-string v3, "902.750"

    invoke-virtual/range {v1 .. v6}, Landroid/rmapi/RmMoudleApi;->HSURM_Multi_Set_Fre(ILjava/lang/String;IILandroid/rmapi/listener/CallbackListener;)V

    .line 135
    :cond_3
    :goto_0
    iget-object p1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter p1

    .line 137
    :try_start_0
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, v1, v2}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 139
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 141
    :goto_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 142
    iget-boolean p1, p0, Lrm/rfidlib/RMTestLib;->SetfrequencyMode:Z

    const/4 v0, 0x0

    .line 143
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->SetfrequencyMode:Z

    return p1

    .line 141
    :goto_2
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public getGen2Decode()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getGen2Target()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getGroupReadMode()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getLibVer()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getLossPower(I)I
    .locals 3

    const/16 v0, 0xf

    .line 826
    iput v0, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 827
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, p1, v1}, Landroid/rmapi/RmMoudleApi;->HSURM_LOSSPOWER_TEST(ILandroid/rmapi/listener/CallbackListener;)V

    .line 828
    iget-object p1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter p1

    .line 830
    :try_start_0
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, v1, v2}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 832
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 834
    :goto_0
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 835
    iget p1, p0, Lrm/rfidlib/RMTestLib;->lossPower:I

    const/4 v0, 0x0

    .line 836
    iput v0, p0, Lrm/rfidlib/RMTestLib;->lossPower:I

    return p1

    .line 834
    :goto_1
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public getModuleTemp()Ljava/lang/String;
    .locals 4

    const/16 v0, 0x12

    .line 1021
    iput v0, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 1022
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, v1}, Landroid/rmapi/RmMoudleApi;->HSURM_TEMPERATURE_GET(Landroid/rmapi/listener/CallbackListener;)V

    .line 1023
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 1025
    :try_start_0
    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 1027
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 1029
    :goto_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1030
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->getTemp:Ljava/lang/String;

    const/4 v1, 0x0

    .line 1031
    iput-object v1, p0, Lrm/rfidlib/RMTestLib;->getTemp:Ljava/lang/String;

    return-object v0

    .line 1029
    :goto_1
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public getPowerCompensationr()[I
    .locals 4

    const/16 v0, 0x10

    .line 842
    iput v0, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 843
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, v1}, Landroid/rmapi/RmMoudleApi;->HSURM_POWER_SCALE_GET_TEST(Landroid/rmapi/listener/CallbackListener;)V

    .line 844
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 846
    :try_start_0
    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 848
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 850
    :goto_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 851
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->getPowercompensationr:[I

    const/4 v1, 0x0

    .line 852
    iput-object v1, p0, Lrm/rfidlib/RMTestLib;->getPowercompensationr:[I

    return-object v0

    .line 850
    :goto_1
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public getRFIDProtocolStandard()I
    .locals 4

    const/16 v0, 0x15

    .line 664
    iput v0, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 665
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, v1}, Landroid/rmapi/RmMoudleApi;->GET_PROTO_MASK(Landroid/rmapi/listener/CallbackListener;)V

    .line 666
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 668
    :try_start_0
    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 670
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 672
    :goto_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 673
    iget v0, p0, Lrm/rfidlib/RMTestLib;->getProtocolType:I

    const/4 v1, -0x1

    .line 674
    iput v1, p0, Lrm/rfidlib/RMTestLib;->getProtocolType:I

    return v0

    .line 672
    :goto_1
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public getReadWritePower()[I
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [I

    return-object v0
.end method

.method public getUHFModuleType()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public hardwareVerGet()Ljava/lang/String;
    .locals 4

    const/16 v0, 0x8

    .line 420
    iput v0, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 421
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, v1}, Landroid/rmapi/RmMoudleApi;->HSURM_GET_INFO(Landroid/rmapi/listener/CallbackListener;)V

    .line 422
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 424
    :try_start_0
    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 426
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 428
    :goto_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 429
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->hardwareVer:Ljava/lang/String;

    const/4 v1, 0x0

    .line 430
    iput-object v1, p0, Lrm/rfidlib/RMTestLib;->hardwareVer:Ljava/lang/String;

    return-object v0

    .line 428
    :goto_1
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public inventoryISO6BAnd6CTag(ZII)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public inventoryModelGet()I
    .locals 4

    const/16 v0, 0x13

    .line 539
    iput v0, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 540
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, v1}, Landroid/rmapi/RmMoudleApi;->IDATA_INVENTORY_MODEL_GET(Landroid/rmapi/listener/CallbackListener;)V

    .line 541
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 543
    :try_start_0
    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 545
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 547
    :goto_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 548
    iget v0, p0, Lrm/rfidlib/RMTestLib;->inventoryModel:I

    const/4 v1, -0x1

    .line 549
    iput v1, p0, Lrm/rfidlib/RMTestLib;->inventoryModel:I

    return v0

    .line 547
    :goto_1
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public inventoryModelSet(IZ)Z
    .locals 2

    const/16 p2, 0x14

    .line 522
    iput p2, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 523
    iget-object p2, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {p2, p1, v0}, Landroid/rmapi/RmMoudleApi;->IDATA_INVENTORY_MODEL_SET(ILandroid/rmapi/listener/CallbackListener;)V

    .line 524
    iget-object p1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter p1

    .line 526
    :try_start_0
    iget-object p2, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 v0, 0x3e8

    invoke-virtual {p2, v0, v1}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    goto :goto_1

    :catch_0
    move-exception p2

    .line 528
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 530
    :goto_0
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 531
    iget-boolean p1, p0, Lrm/rfidlib/RMTestLib;->setInventoryModel:Z

    const/4 p2, 0x0

    .line 532
    iput-boolean p2, p0, Lrm/rfidlib/RMTestLib;->setInventoryModel:Z

    return p1

    .line 530
    :goto_1
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p2
.end method

.method public inventoryWaitTime_Get()[I
    .locals 4

    const/16 v0, 0xe

    .line 593
    iput v0, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 594
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, v1}, Landroid/rmapi/RmMoudleApi;->HSURM_GET_DUTY_CYCLE(Landroid/rmapi/listener/CallbackListener;)V

    .line 595
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 597
    :try_start_0
    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 599
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 601
    :goto_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 602
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->getInventoryWaitTime:[I

    const/4 v1, 0x0

    .line 603
    iput-object v1, p0, Lrm/rfidlib/RMTestLib;->getInventoryWaitTime:[I

    return-object v0

    .line 601
    :goto_1
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public inventoryWaitTime_Set(IIZ)Z
    .locals 2

    const/16 v0, 0xd

    .line 570
    iput v0, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    const/16 v0, 0x1388

    if-le p1, v0, :cond_0

    move p1, v0

    :cond_0
    if-le p2, v0, :cond_1

    move p2, v0

    .line 578
    :cond_1
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, p1, p2, p3, v1}, Landroid/rmapi/RmMoudleApi;->HSURM_SET_DUTY_CYCLE(IIZLandroid/rmapi/listener/CallbackListener;)V

    .line 579
    iget-object p1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter p1

    .line 581
    :try_start_0
    iget-object p2, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 v0, 0x3e8

    invoke-virtual {p2, v0, v1}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    goto :goto_1

    :catch_0
    move-exception p2

    .line 583
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 585
    :goto_0
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 586
    iget-boolean p1, p0, Lrm/rfidlib/RMTestLib;->setInventoryWaitTime:Z

    const/4 p2, 0x0

    .line 587
    iput-boolean p2, p0, Lrm/rfidlib/RMTestLib;->setInventoryWaitTime:Z

    return p1

    .line 585
    :goto_1
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p2
.end method

.method public killGBTag(Ljava/lang/String;IIILjava/lang/String;)Z
    .locals 6

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p2

    move-object v4, p5

    .line 807
    invoke-virtual/range {v0 .. v5}, Lrm/rfidlib/RMTestLib;->filterSet(IIILjava/lang/String;I)Z

    move-result p2

    const/4 p3, 0x0

    if-nez p2, :cond_0

    return p3

    :cond_0
    const/4 p2, 0x7

    .line 809
    iput p2, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 810
    iput-boolean p3, p0, Lrm/rfidlib/RMTestLib;->kill:Z

    .line 811
    iget-object p2, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object p4, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {p2, p1, p4}, Landroid/rmapi/RmMoudleApi;->IDATA_KILL_GB_TAG(Ljava/lang/String;Landroid/rmapi/listener/CallbackListener;)V

    .line 812
    iget-object p1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter p1

    .line 814
    :try_start_0
    iget-object p2, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/32 p4, 0x186a0

    invoke-virtual {p2, p4, p5}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    goto :goto_1

    :catch_0
    move-exception p2

    .line 816
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 818
    :goto_0
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 819
    iget-boolean p1, p0, Lrm/rfidlib/RMTestLib;->kill:Z

    .line 820
    iput-boolean p3, p0, Lrm/rfidlib/RMTestLib;->kill:Z

    return p1

    .line 818
    :goto_1
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p2
.end method

.method public killTag(Ljava/lang/String;IIILjava/lang/String;)Z
    .locals 6

    const/4 p3, 0x7

    if-eqz p2, :cond_3

    const/4 p4, 0x1

    if-eq p2, p4, :cond_2

    const/4 p4, 0x2

    if-eq p2, p4, :cond_1

    const/4 p4, 0x3

    if-eq p2, p4, :cond_0

    :goto_0
    move v1, p2

    goto :goto_1

    :cond_0
    move v1, p3

    goto :goto_1

    :cond_1
    const/4 p2, 0x6

    goto :goto_0

    :cond_2
    const/4 p2, 0x5

    goto :goto_0

    :cond_3
    const/4 p2, 0x4

    goto :goto_0

    :goto_1
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v4, p5

    .line 397
    invoke-virtual/range {v0 .. v5}, Lrm/rfidlib/RMTestLib;->filterSet(IIILjava/lang/String;I)Z

    move-result p2

    const/4 p4, 0x0

    if-nez p2, :cond_4

    return p4

    .line 400
    :cond_4
    iput p3, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    const/4 p2, -0x1

    .line 401
    iput p2, p0, Lrm/rfidlib/RMTestLib;->writeType:I

    .line 402
    iput-boolean p4, p0, Lrm/rfidlib/RMTestLib;->write:Z

    .line 403
    iget-object p3, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object p5, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {p3, p1, p5}, Landroid/rmapi/RmMoudleApi;->HSURM_KILLISO_TAG(Ljava/lang/String;Landroid/rmapi/listener/CallbackListener;)V

    .line 404
    iget-object p1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter p1

    .line 406
    :try_start_0
    iget-object p3, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 v0, 0x3e8

    invoke-virtual {p3, v0, v1}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p2

    goto :goto_3

    :catch_0
    move-exception p3

    .line 408
    :try_start_1
    invoke-virtual {p3}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 410
    :goto_2
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 411
    iput p2, p0, Lrm/rfidlib/RMTestLib;->writeType:I

    .line 412
    iget-boolean p1, p0, Lrm/rfidlib/RMTestLib;->kill:Z

    .line 413
    iput-boolean p4, p0, Lrm/rfidlib/RMTestLib;->kill:Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const-string v4, ""

    move-object v0, p0

    .line 414
    invoke-virtual/range {v0 .. v5}, Lrm/rfidlib/RMTestLib;->filterSet(IIILjava/lang/String;I)Z

    return p1

    .line 410
    :goto_3
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p2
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
    .locals 6

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p2

    move-object v4, p5

    .line 738
    invoke-virtual/range {v0 .. v5}, Lrm/rfidlib/RMTestLib;->filterSet(IIILjava/lang/String;I)Z

    move-result p2

    const/4 p3, 0x0

    if-nez p2, :cond_0

    return p3

    :cond_0
    const/4 p2, -0x1

    .line 740
    iput p2, p0, Lrm/rfidlib/RMTestLib;->writeType:I

    const/4 p4, 0x5

    .line 741
    iput p4, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 742
    iput-boolean p3, p0, Lrm/rfidlib/RMTestLib;->Lock:Z

    .line 743
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v5, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    move-object v1, p1

    move v2, p6

    move v3, p7

    move v4, p8

    invoke-virtual/range {v0 .. v5}, Landroid/rmapi/RmMoudleApi;->IDATA_LOCK_GB_TAG(Ljava/lang/String;IIILandroid/rmapi/listener/CallbackListener;)V

    .line 744
    iget-object p1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter p1

    .line 746
    :try_start_0
    iget-object p4, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/32 p5, 0x186a0

    invoke-virtual {p4, p5, p6}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    goto :goto_1

    :catch_0
    move-exception p4

    .line 748
    :try_start_1
    invoke-virtual {p4}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 750
    :goto_0
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 751
    iput p2, p0, Lrm/rfidlib/RMTestLib;->writeType:I

    .line 752
    iget-boolean p1, p0, Lrm/rfidlib/RMTestLib;->Lock:Z

    .line 753
    iput-boolean p3, p0, Lrm/rfidlib/RMTestLib;->Lock:Z

    return p1

    .line 750
    :goto_1
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p2
.end method

.method public lockMen(Ljava/lang/String;IIILjava/lang/String;II)Z
    .locals 6

    const/4 p3, 0x2

    if-eqz p2, :cond_3

    const/4 p4, 0x1

    if-eq p2, p4, :cond_2

    if-eq p2, p3, :cond_1

    const/4 p4, 0x3

    if-eq p2, p4, :cond_0

    :goto_0
    move v1, p2

    goto :goto_1

    :cond_0
    const/16 p2, 0xb

    goto :goto_0

    :cond_1
    const/16 p2, 0xa

    goto :goto_0

    :cond_2
    const/16 p2, 0x9

    goto :goto_0

    :cond_3
    const/16 p2, 0x8

    goto :goto_0

    :goto_1
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v4, p5

    .line 242
    invoke-virtual/range {v0 .. v5}, Lrm/rfidlib/RMTestLib;->filterSet(IIILjava/lang/String;I)Z

    move-result p2

    const/4 p4, 0x0

    if-nez p2, :cond_4

    return p4

    :cond_4
    const/4 p2, 0x5

    .line 244
    iput p2, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 245
    iput-boolean p4, p0, Lrm/rfidlib/RMTestLib;->Lock:Z

    .line 246
    iget-object p2, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object p5, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {p2, p1, p6, p3, p5}, Landroid/rmapi/RmMoudleApi;->HSURM_LOCKISO_TAG(Ljava/lang/String;IILandroid/rmapi/listener/CallbackListener;)V

    .line 247
    iget-object p1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter p1

    .line 249
    :try_start_0
    iget-object p2, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 p5, 0x3e8

    invoke-virtual {p2, p5, p6}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p2

    goto :goto_3

    :catch_0
    move-exception p2

    .line 251
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 253
    :goto_2
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 254
    iget-boolean p1, p0, Lrm/rfidlib/RMTestLib;->Lock:Z

    .line 255
    iput-boolean p4, p0, Lrm/rfidlib/RMTestLib;->Lock:Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const-string v4, ""

    move-object v0, p0

    .line 256
    invoke-virtual/range {v0 .. v5}, Lrm/rfidlib/RMTestLib;->filterSet(IIILjava/lang/String;I)Z

    return p1

    .line 253
    :goto_3
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p2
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

    const/4 v0, 0x0

    .line 93
    iput v0, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 94
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, v1}, Landroid/rmapi/RmMoudleApi;->HSURM_Get_ANT_PWR(Landroid/rmapi/listener/CallbackListener;)V

    .line 95
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 97
    :try_start_0
    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 99
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 101
    :goto_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 102
    iget v0, p0, Lrm/rfidlib/RMTestLib;->getPower:I

    const/4 v1, -0x1

    .line 103
    iput v1, p0, Lrm/rfidlib/RMTestLib;->getPower:I

    return v0

    .line 101
    :goto_1
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public powerOff()Z
    .locals 1

    .line 85
    invoke-super {p0}, Lcom/uhf/base/UHFManager;->powerOff()Z

    .line 86
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    invoke-virtual {v0}, Landroid/rmapi/RmMoudleApi;->close()V

    const/4 v0, 0x1

    return v0
.end method

.method public powerOn()Z
    .locals 3

    .line 67
    invoke-super {p0}, Lcom/uhf/base/UHFManager;->powerOn()Z

    move-result v0

    .line 68
    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v2, p0, Lrm/rfidlib/RMTestLib;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v2}, Lcom/uhf/bean/DeviceInfo;->getSerialPortName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/rmapi/RmMoudleApi;->setPort(Ljava/lang/String;)Z

    .line 69
    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    const v2, 0x1c200

    invoke-virtual {v1, v2}, Landroid/rmapi/RmMoudleApi;->setBaudRate(I)Z

    .line 70
    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    invoke-virtual {v1}, Landroid/rmapi/RmMoudleApi;->open()V

    return v0
.end method

.method public powerSet(I)Z
    .locals 3

    const/4 v0, 0x1

    .line 109
    iput v0, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 110
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, p1, v1}, Landroid/rmapi/RmMoudleApi;->HSURM_Set_ANT_PWR(ILandroid/rmapi/listener/CallbackListener;)V

    .line 111
    iget-object p1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter p1

    .line 113
    :try_start_0
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, v1, v2}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 115
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 117
    :goto_0
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 118
    iget-boolean p1, p0, Lrm/rfidlib/RMTestLib;->setPower:Z

    const/4 v0, 0x0

    .line 119
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->setPower:Z

    return p1

    .line 117
    :goto_1
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public powerTransmitted(I)Z
    .locals 1

    .line 889
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    invoke-virtual {v0, p1}, Landroid/rmapi/RmMoudleApi;->IDATA_Quantity_Notification(I)V

    const/4 p1, 0x1

    return p1
.end method

.method public readGBTag(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;
    .locals 6

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p2

    move-object v4, p5

    .line 765
    invoke-virtual/range {v0 .. v5}, Lrm/rfidlib/RMTestLib;->filterSet(IIILjava/lang/String;I)Z

    move-result p2

    const/4 p3, 0x0

    if-nez p2, :cond_0

    return-object p3

    :cond_0
    const/4 p2, -0x1

    .line 768
    iput p2, p0, Lrm/rfidlib/RMTestLib;->writeType:I

    .line 769
    iput-object p3, p0, Lrm/rfidlib/RMTestLib;->ReadBuf:Ljava/lang/String;

    .line 770
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v5, p0, Lrm/rfidlib/RMTestLib;->read_callbacklistener:Landroid/rmapi/listener/Read_Callbacklistener;

    move-object v1, p1

    move v2, p6

    move v3, p7

    move v4, p8

    invoke-virtual/range {v0 .. v5}, Landroid/rmapi/RmMoudleApi;->IDATA_READ_GB_TAG(Ljava/lang/String;IIILandroid/rmapi/listener/Read_Callbacklistener;)V

    .line 771
    iget-object p1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter p1

    .line 773
    :try_start_0
    iget-object p4, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/32 p5, 0x186a0

    invoke-virtual {p4, p5, p6}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    goto :goto_1

    :catch_0
    move-exception p4

    .line 775
    :try_start_1
    invoke-virtual {p4}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 777
    :goto_0
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 778
    iput p2, p0, Lrm/rfidlib/RMTestLib;->writeType:I

    .line 779
    iget-object p1, p0, Lrm/rfidlib/RMTestLib;->ReadBuf:Ljava/lang/String;

    .line 780
    iput-object p3, p0, Lrm/rfidlib/RMTestLib;->ReadBuf:Ljava/lang/String;

    return-object p1

    .line 777
    :goto_1
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p2
.end method

.method public readTag(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;
    .locals 6

    const/4 p3, 0x3

    const/4 p4, 0x2

    const/4 v0, 0x1

    if-eqz p2, :cond_3

    if-eq p2, v0, :cond_2

    if-eq p2, p4, :cond_1

    if-eq p2, p3, :cond_0

    :goto_0
    move v1, p2

    goto :goto_1

    :cond_0
    move v1, p3

    goto :goto_1

    :cond_1
    move v1, p4

    goto :goto_1

    :cond_2
    move v1, v0

    goto :goto_1

    :cond_3
    const/4 p2, 0x0

    goto :goto_0

    :goto_1
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v4, p5

    .line 364
    invoke-virtual/range {v0 .. v5}, Lrm/rfidlib/RMTestLib;->filterSet(IIILjava/lang/String;I)Z

    move-result p2

    const/4 p3, 0x0

    if-nez p2, :cond_4

    return-object p3

    .line 366
    :cond_4
    iput-object p3, p0, Lrm/rfidlib/RMTestLib;->ReadBuf:Ljava/lang/String;

    .line 367
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v5, p0, Lrm/rfidlib/RMTestLib;->read_callbacklistener:Landroid/rmapi/listener/Read_Callbacklistener;

    move-object v1, p1

    move v2, p6

    move v3, p7

    move v4, p8

    invoke-virtual/range {v0 .. v5}, Landroid/rmapi/RmMoudleApi;->HSURM_READ_TAG(Ljava/lang/String;IIILandroid/rmapi/listener/Read_Callbacklistener;)V

    .line 368
    iget-object p1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter p1

    .line 370
    :try_start_0
    iget-object p2, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 p4, 0x3e8

    invoke-virtual {p2, p4, p5}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p2

    goto :goto_3

    :catch_0
    move-exception p2

    .line 372
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 374
    :goto_2
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 375
    iget-object p1, p0, Lrm/rfidlib/RMTestLib;->ReadBuf:Ljava/lang/String;

    .line 376
    iput-object p3, p0, Lrm/rfidlib/RMTestLib;->ReadBuf:Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const-string v4, ""

    move-object v0, p0

    .line 377
    invoke-virtual/range {v0 .. v5}, Lrm/rfidlib/RMTestLib;->filterSet(IIILjava/lang/String;I)Z

    return-object p1

    .line 374
    :goto_3
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p2
.end method

.method public readTag6B(IIILjava/lang/String;)Ljava/lang/String;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public readTagFromBuffer()[Ljava/lang/String;
    .locals 3

    .line 194
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->Alstr:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 197
    :cond_0
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->lockobj:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 198
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->Alstr:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 199
    iget-object v2, p0, Lrm/rfidlib/RMTestLib;->Alstr:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 200
    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->lockobj:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v0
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
    .locals 4

    const/16 v0, 0x13

    .line 473
    iput v0, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 474
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, v1}, Landroid/rmapi/RmMoudleApi;->IDATA_GET_READ_MODE(Landroid/rmapi/listener/CallbackListener;)V

    .line 475
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 477
    :try_start_0
    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 479
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 481
    :goto_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 482
    iget v0, p0, Lrm/rfidlib/RMTestLib;->inventoryModel:I

    const/4 v1, -0x1

    .line 483
    iput v1, p0, Lrm/rfidlib/RMTestLib;->inventoryModel:I

    return v0

    .line 481
    :goto_1
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public readTagModeSet(IIII)Z
    .locals 1

    const/16 p4, 0x14

    .line 457
    iput p4, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 458
    iget-object p4, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {p4, p1, p2, p3, v0}, Landroid/rmapi/RmMoudleApi;->IDATA_SET_READ_MODE(IIILandroid/rmapi/listener/CallbackListener;)V

    .line 459
    iget-object p1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter p1

    .line 461
    :try_start_0
    iget-object p2, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 p3, 0x3e8

    invoke-virtual {p2, p3, p4}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    goto :goto_1

    :catch_0
    move-exception p2

    .line 463
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 465
    :goto_0
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 466
    iget-boolean p1, p0, Lrm/rfidlib/RMTestLib;->setInventoryModel:Z

    const/4 p2, 0x0

    .line 467
    iput-boolean p2, p0, Lrm/rfidlib/RMTestLib;->setInventoryModel:Z

    return p1

    .line 465
    :goto_1
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p2
.end method

.method public releaseWakeLock()V
    .locals 1

    .line 1350
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1351
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    const/4 v0, 0x0

    .line 1352
    iput-object v0, p0, Lrm/rfidlib/RMTestLib;->wakeLock:Landroid/os/PowerManager$WakeLock;

    :cond_0
    return-void
.end method

.method public sessionModeGet()I
    .locals 4

    const/16 v0, 0x18

    .line 506
    iput v0, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 507
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/rmapi/RmMoudleApi;->IDATA_GET_QUERY(ILandroid/rmapi/listener/CallbackListener;)V

    .line 508
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 510
    :try_start_0
    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 512
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 514
    :goto_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 515
    iget v0, p0, Lrm/rfidlib/RMTestLib;->inventoryModel:I

    const/4 v1, -0x1

    .line 516
    iput v1, p0, Lrm/rfidlib/RMTestLib;->inventoryModel:I

    return v0

    .line 514
    :goto_1
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public sessionModeSet(I)Z
    .locals 7

    const/16 v0, 0x17

    .line 490
    iput v0, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 491
    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v6, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move v4, p1

    invoke-virtual/range {v1 .. v6}, Landroid/rmapi/RmMoudleApi;->IDATA_SET_QUERY(IIIILandroid/rmapi/listener/CallbackListener;)V

    .line 492
    iget-object p1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter p1

    .line 494
    :try_start_0
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, v1, v2}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 496
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 498
    :goto_0
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 499
    iget-boolean p1, p0, Lrm/rfidlib/RMTestLib;->setInventoryModel:Z

    const/4 v0, 0x0

    .line 500
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->setInventoryModel:Z

    return p1

    .line 498
    :goto_1
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public setBaud(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setCustomParameter(IIIIII)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setFasTidMode(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setGen2Decode(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setGen2Target(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setGroupReadMode(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setPowerCompensationr(IIIIII)Z
    .locals 9

    const/16 v0, 0x11

    .line 858
    iput v0, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 859
    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v8, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-virtual/range {v1 .. v8}, Landroid/rmapi/RmMoudleApi;->HSURM_POWER_SCALE_SET_TEST(IIIIIILandroid/rmapi/listener/CallbackListener;)V

    .line 860
    iget-object p1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter p1

    .line 862
    :try_start_0
    iget-object p2, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 p3, 0x3e8

    invoke-virtual {p2, p3, p4}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    goto :goto_1

    :catch_0
    move-exception p2

    .line 864
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 866
    :goto_0
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 867
    iget-boolean p1, p0, Lrm/rfidlib/RMTestLib;->setPowercompensationr:Z

    const/4 p2, 0x0

    .line 868
    iput-boolean p2, p0, Lrm/rfidlib/RMTestLib;->setPowercompensationr:Z

    return p1

    .line 866
    :goto_1
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p2
.end method

.method public setQuickModeParams(IIIII)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setRFIDProtocolStandard(I)Z
    .locals 3

    const/16 v0, 0x16

    .line 680
    iput v0, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 681
    iput p1, p0, Lrm/rfidlib/RMTestLib;->protocolType:I

    .line 682
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, p1, v1}, Landroid/rmapi/RmMoudleApi;->SET_PROTO_MASK(ILandroid/rmapi/listener/CallbackListener;)V

    .line 683
    iget-object p1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter p1

    .line 685
    :try_start_0
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, v1, v2}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 687
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 689
    :goto_0
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 690
    iget-boolean p1, p0, Lrm/rfidlib/RMTestLib;->setProtocolType:Z

    const/4 v0, 0x0

    .line 691
    iput-boolean v0, p0, Lrm/rfidlib/RMTestLib;->setProtocolType:Z

    return p1

    .line 689
    :goto_1
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public setReadWritePower(II)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setRestartTime(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setTidRepetition(Z)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setWriteMode(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public slrInventoryModeSet(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public slrInventoryModelGet()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public startInventoryTag()Z
    .locals 4

    .line 171
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->lockobj:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 172
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->Alstr:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 173
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->lockobj:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 176
    iget v0, p0, Lrm/rfidlib/RMTestLib;->protocolType:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 177
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    const/4 v2, 0x2

    iget-object v3, p0, Lrm/rfidlib/RMTestLib;->rfid_callbacklistener:Landroid/rmapi/listener/RFID_Callbacklistener;

    invoke-virtual {v0, v2, v1, v3}, Landroid/rmapi/RmMoudleApi;->HSURM_INVENTORYISO_CONTINUE(IILandroid/rmapi/listener/RFID_Callbacklistener;)V

    goto :goto_0

    .line 178
    :cond_0
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v2, p0, Lrm/rfidlib/RMTestLib;->rfid_callbacklistener:Landroid/rmapi/listener/RFID_Callbacklistener;

    invoke-virtual {v0, v1, v1, v2}, Landroid/rmapi/RmMoudleApi;->IDATA_INVENTORY_GB(IILandroid/rmapi/listener/RFID_Callbacklistener;)V

    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public stopInventory()Z
    .locals 2

    .line 184
    iget v0, p0, Lrm/rfidlib/RMTestLib;->protocolType:I

    if-nez v0, :cond_0

    .line 185
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    invoke-virtual {v0}, Landroid/rmapi/RmMoudleApi;->HSURM_STOP_INVENTORY()V

    goto :goto_0

    .line 186
    :cond_0
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    invoke-virtual {v0}, Landroid/rmapi/RmMoudleApi;->IDATA_STOP_INVENTORY_GB()V

    :goto_0
    const-wide/16 v0, 0x64

    .line 187
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    const/4 v0, 0x1

    return v0
.end method

.method public unlockGBTag(Ljava/lang/String;IIILjava/lang/String;III)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public unlockMen(Ljava/lang/String;IIILjava/lang/String;II)Z
    .locals 6

    if-eqz p2, :cond_3

    const/4 p3, 0x1

    if-eq p2, p3, :cond_2

    const/4 p3, 0x2

    if-eq p2, p3, :cond_1

    const/4 p3, 0x3

    if-eq p2, p3, :cond_0

    :goto_0
    move v1, p2

    goto :goto_1

    :cond_0
    const/16 p2, 0xb

    goto :goto_0

    :cond_1
    const/16 p2, 0xa

    goto :goto_0

    :cond_2
    const/16 p2, 0x9

    goto :goto_0

    :cond_3
    const/16 p2, 0x8

    goto :goto_0

    :goto_1
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v4, p5

    .line 276
    invoke-virtual/range {v0 .. v5}, Lrm/rfidlib/RMTestLib;->filterSet(IIILjava/lang/String;I)Z

    move-result p2

    const/4 p3, 0x0

    if-nez p2, :cond_4

    return p3

    :cond_4
    const/4 p2, 0x5

    .line 278
    iput p2, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 279
    iput-boolean p3, p0, Lrm/rfidlib/RMTestLib;->Lock:Z

    .line 280
    iget-object p2, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object p4, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {p2, p1, p6, p3, p4}, Landroid/rmapi/RmMoudleApi;->HSURM_LOCKISO_TAG(Ljava/lang/String;IILandroid/rmapi/listener/CallbackListener;)V

    .line 281
    iget-object p1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter p1

    .line 283
    :try_start_0
    iget-object p2, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 p4, 0x3e8

    invoke-virtual {p2, p4, p5}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p2

    goto :goto_3

    :catch_0
    move-exception p2

    .line 285
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 287
    :goto_2
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 288
    iget-boolean p1, p0, Lrm/rfidlib/RMTestLib;->Lock:Z

    .line 289
    iput-boolean p3, p0, Lrm/rfidlib/RMTestLib;->Lock:Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const-string v4, ""

    move-object v0, p0

    .line 290
    invoke-virtual/range {v0 .. v5}, Lrm/rfidlib/RMTestLib;->filterSet(IIILjava/lang/String;I)Z

    return p1

    .line 287
    :goto_3
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p2
.end method

.method public updateFirmware(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public updateFirmwareRm(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    const/16 v0, 0xa

    .line 697
    iput v0, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 698
    iget-object v0, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, p2, p1, v1}, Landroid/rmapi/RmMoudleApi;->HSURM_Down_LoadFw(Ljava/lang/String;Ljava/lang/String;Landroid/rmapi/listener/CallbackListener;)V

    .line 699
    iget-object p1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter p1

    .line 701
    :try_start_0
    iget-object p2, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/32 v0, 0x186a0

    invoke-virtual {p2, v0, v1}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    goto :goto_1

    :catch_0
    move-exception p2

    .line 703
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 705
    :goto_0
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 706
    iget-boolean p1, p0, Lrm/rfidlib/RMTestLib;->ifUpgrade:Z

    const/4 p2, 0x0

    .line 707
    iput-boolean p2, p0, Lrm/rfidlib/RMTestLib;->ifUpgrade:Z

    return p1

    .line 705
    :goto_1
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p2
.end method

.method public writeDataToEpc(Ljava/lang/String;IILjava/lang/String;)Z
    .locals 9

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-string v4, "0"

    const/4 v5, 0x0

    move-object v0, p0

    .line 296
    invoke-virtual/range {v0 .. v5}, Lrm/rfidlib/RMTestLib;->filterSet(IIILjava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    .line 298
    :cond_0
    iput-boolean v1, p0, Lrm/rfidlib/RMTestLib;->write:Z

    const/4 v0, 0x6

    .line 299
    iput v0, p0, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 300
    iget-object v2, p0, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    const/4 v4, 0x1

    iget-object v8, p0, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    move-object v3, p1

    move v5, p2

    move v6, p3

    move-object v7, p4

    invoke-virtual/range {v2 .. v8}, Landroid/rmapi/RmMoudleApi;->HSURM_WRITEISO_TAG(Ljava/lang/String;IIILjava/lang/String;Landroid/rmapi/listener/CallbackListener;)V

    .line 301
    iget-object p1, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter p1

    .line 303
    :try_start_0
    iget-object p2, p0, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 p3, 0x3e8

    invoke-virtual {p2, p3, p4}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    goto :goto_1

    :catch_0
    move-exception p2

    .line 305
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 307
    :goto_0
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 308
    iget-boolean p1, p0, Lrm/rfidlib/RMTestLib;->write:Z

    .line 309
    iput-boolean v1, p0, Lrm/rfidlib/RMTestLib;->write:Z

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const-string v6, ""

    move-object v2, p0

    .line 310
    invoke-virtual/range {v2 .. v7}, Lrm/rfidlib/RMTestLib;->filterSet(IIILjava/lang/String;I)Z

    return p1

    .line 307
    :goto_1
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p2
.end method

.method public writeGBTag(Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/String;)Z
    .locals 15

    move-object v7, p0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move/from16 v2, p2

    move-object/from16 v5, p5

    .line 786
    invoke-virtual/range {v1 .. v6}, Lrm/rfidlib/RMTestLib;->filterSet(IIILjava/lang/String;I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 788
    :cond_0
    iput-boolean v1, v7, Lrm/rfidlib/RMTestLib;->write:Z

    const/4 v0, 0x6

    .line 789
    iput v0, v7, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 790
    iget-object v8, v7, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v14, v7, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    move-object/from16 v9, p1

    move/from16 v10, p6

    move/from16 v11, p7

    move/from16 v12, p8

    move-object/from16 v13, p9

    invoke-virtual/range {v8 .. v14}, Landroid/rmapi/RmMoudleApi;->IDATA_WRITE_GB_TAG(Ljava/lang/String;IIILjava/lang/String;Landroid/rmapi/listener/CallbackListener;)V

    .line 791
    iget-object v2, v7, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter v2

    .line 793
    :try_start_0
    iget-object v0, v7, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/32 v3, 0x186a0

    invoke-virtual {v0, v3, v4}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 795
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 797
    :goto_0
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 798
    iget-boolean v0, v7, Lrm/rfidlib/RMTestLib;->write:Z

    .line 799
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "writeTag: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, v7, Lrm/rfidlib/RMTestLib;->write:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UHFSDK"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 800
    iput-boolean v1, v7, Lrm/rfidlib/RMTestLib;->write:Z

    return v0

    .line 797
    :goto_1
    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public writeTag(Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/String;)Z
    .locals 15

    move-object v7, p0

    move/from16 v0, p2

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    :goto_0
    move v2, v0

    goto :goto_1

    :cond_0
    const/16 v0, 0xf

    goto :goto_0

    :cond_1
    const/16 v0, 0xe

    goto :goto_0

    :cond_2
    const/16 v0, 0xd

    goto :goto_0

    :cond_3
    const/16 v0, 0xc

    goto :goto_0

    :goto_1
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object/from16 v5, p5

    .line 330
    invoke-virtual/range {v1 .. v6}, Lrm/rfidlib/RMTestLib;->filterSet(IIILjava/lang/String;I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_4

    return v1

    .line 332
    :cond_4
    iput-boolean v1, v7, Lrm/rfidlib/RMTestLib;->write:Z

    const/4 v0, 0x6

    .line 333
    iput v0, v7, Lrm/rfidlib/RMTestLib;->CmdType:I

    .line 334
    iget-object v8, v7, Lrm/rfidlib/RMTestLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v14, v7, Lrm/rfidlib/RMTestLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    move-object/from16 v9, p1

    move/from16 v10, p6

    move/from16 v11, p7

    move/from16 v12, p8

    move-object/from16 v13, p9

    invoke-virtual/range {v8 .. v14}, Landroid/rmapi/RmMoudleApi;->HSURM_WRITEISO_TAG(Ljava/lang/String;IIILjava/lang/String;Landroid/rmapi/listener/CallbackListener;)V

    .line 335
    iget-object v2, v7, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter v2

    .line 337
    :try_start_0
    iget-object v0, v7, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    const-wide/16 v3, 0x3e8

    invoke-virtual {v0, v3, v4}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 339
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 341
    :goto_2
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 342
    iget-boolean v0, v7, Lrm/rfidlib/RMTestLib;->write:Z

    .line 343
    iput-boolean v1, v7, Lrm/rfidlib/RMTestLib;->write:Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, ""

    move-object/from16 p1, p0

    move/from16 p2, v1

    move/from16 p3, v2

    move/from16 p4, v3

    move-object/from16 p5, v5

    move/from16 p6, v4

    .line 344
    invoke-virtual/range {p1 .. p6}, Lrm/rfidlib/RMTestLib;->filterSet(IIILjava/lang/String;I)Z

    return v0

    .line 341
    :goto_3
    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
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
