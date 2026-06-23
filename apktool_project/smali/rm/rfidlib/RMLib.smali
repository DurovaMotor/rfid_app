.class public Lrm/rfidlib/RMLib;
.super Lcom/uhf/base/UHFManager;
.source "RMLib.java"

# interfaces
.implements Lcom/uhf/base/UHFFunction;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lrm/rfidlib/RMLib$PowerCapacityBroadcastReceiver;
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

.field private Type:I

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

.field lockobj:Ljava/util/concurrent/locks/Lock;

.field private lossPower:I

.field public powerCapacity:Lrm/rfidlib/RMLib$PowerCapacityBroadcastReceiver;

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
    iput v0, p0, Lrm/rfidlib/RMLib;->RESERVED:I

    const/4 v1, 0x1

    .line 32
    iput v1, p0, Lrm/rfidlib/RMLib;->EPC:I

    const/4 v1, 0x2

    .line 36
    iput v1, p0, Lrm/rfidlib/RMLib;->TID:I

    const/4 v2, 0x3

    .line 40
    iput v2, p0, Lrm/rfidlib/RMLib;->USR:I

    .line 42
    new-instance v2, Landroid/rmapi/RmMoudleApi;

    invoke-direct {v2}, Landroid/rmapi/RmMoudleApi;-><init>()V

    iput-object v2, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    const/4 v2, -0x1

    .line 44
    iput v2, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 47
    iput v0, p0, Lrm/rfidlib/RMLib;->protocolType:I

    .line 57
    new-instance v3, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v3}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v3, p0, Lrm/rfidlib/RMLib;->lockobj:Ljava/util/concurrent/locks/Lock;

    .line 865
    iput v2, p0, Lrm/rfidlib/RMLib;->writeType:I

    .line 866
    iput v2, p0, Lrm/rfidlib/RMLib;->getPower:I

    .line 867
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->setPower:Z

    .line 868
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->SetfrequencyMode:Z

    .line 869
    iput v2, p0, Lrm/rfidlib/RMLib;->GetfrequencyMode:I

    .line 870
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->filter:Z

    .line 871
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->Lock:Z

    .line 872
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->write:Z

    .line 873
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->kill:Z

    .line 876
    iput v2, p0, Lrm/rfidlib/RMLib;->Type:I

    .line 877
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->ifUpgrade:Z

    .line 879
    iput v0, p0, Lrm/rfidlib/RMLib;->setFrequenceRange:I

    .line 880
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->setInventoryWaitTime:Z

    new-array v1, v1, [I

    .line 881
    iput-object v1, p0, Lrm/rfidlib/RMLib;->getInventoryWaitTime:[I

    .line 884
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->setPowercompensationr:Z

    .line 886
    iput v2, p0, Lrm/rfidlib/RMLib;->inventoryModel:I

    .line 887
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->setInventoryModel:Z

    .line 888
    iput v2, p0, Lrm/rfidlib/RMLib;->getProtocolType:I

    .line 889
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->setProtocolType:Z

    .line 890
    new-instance v1, Lrm/rfidlib/RMLib$1;

    invoke-direct {v1, p0}, Lrm/rfidlib/RMLib$1;-><init>(Lrm/rfidlib/RMLib;)V

    iput-object v1, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    .line 1090
    new-instance v1, Lrm/rfidlib/RMLib$2;

    invoke-direct {v1, p0}, Lrm/rfidlib/RMLib$2;-><init>(Lrm/rfidlib/RMLib;)V

    iput-object v1, p0, Lrm/rfidlib/RMLib;->read_callbacklistener:Landroid/rmapi/listener/Read_Callbacklistener;

    .line 1104
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lrm/rfidlib/RMLib;->Alstr:Ljava/util/ArrayList;

    .line 1105
    new-instance v1, Lrm/rfidlib/RMLib$3;

    invoke-direct {v1, p0}, Lrm/rfidlib/RMLib$3;-><init>(Lrm/rfidlib/RMLib;)V

    iput-object v1, p0, Lrm/rfidlib/RMLib;->rfid_callbacklistener:Landroid/rmapi/listener/RFID_Callbacklistener;

    .line 1122
    iput v0, p0, Lrm/rfidlib/RMLib;->electricQuantityFlag:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 49
    invoke-direct {p0}, Lcom/uhf/base/UHFManager;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput v0, p0, Lrm/rfidlib/RMLib;->RESERVED:I

    const/4 v1, 0x1

    .line 32
    iput v1, p0, Lrm/rfidlib/RMLib;->EPC:I

    const/4 v1, 0x2

    .line 36
    iput v1, p0, Lrm/rfidlib/RMLib;->TID:I

    const/4 v2, 0x3

    .line 40
    iput v2, p0, Lrm/rfidlib/RMLib;->USR:I

    .line 42
    new-instance v2, Landroid/rmapi/RmMoudleApi;

    invoke-direct {v2}, Landroid/rmapi/RmMoudleApi;-><init>()V

    iput-object v2, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    const/4 v2, -0x1

    .line 44
    iput v2, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 47
    iput v0, p0, Lrm/rfidlib/RMLib;->protocolType:I

    .line 57
    new-instance v3, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v3}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v3, p0, Lrm/rfidlib/RMLib;->lockobj:Ljava/util/concurrent/locks/Lock;

    .line 865
    iput v2, p0, Lrm/rfidlib/RMLib;->writeType:I

    .line 866
    iput v2, p0, Lrm/rfidlib/RMLib;->getPower:I

    .line 867
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->setPower:Z

    .line 868
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->SetfrequencyMode:Z

    .line 869
    iput v2, p0, Lrm/rfidlib/RMLib;->GetfrequencyMode:I

    .line 870
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->filter:Z

    .line 871
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->Lock:Z

    .line 872
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->write:Z

    .line 873
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->kill:Z

    .line 876
    iput v2, p0, Lrm/rfidlib/RMLib;->Type:I

    .line 877
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->ifUpgrade:Z

    .line 879
    iput v0, p0, Lrm/rfidlib/RMLib;->setFrequenceRange:I

    .line 880
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->setInventoryWaitTime:Z

    new-array v1, v1, [I

    .line 881
    iput-object v1, p0, Lrm/rfidlib/RMLib;->getInventoryWaitTime:[I

    .line 884
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->setPowercompensationr:Z

    .line 886
    iput v2, p0, Lrm/rfidlib/RMLib;->inventoryModel:I

    .line 887
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->setInventoryModel:Z

    .line 888
    iput v2, p0, Lrm/rfidlib/RMLib;->getProtocolType:I

    .line 889
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->setProtocolType:Z

    .line 890
    new-instance v1, Lrm/rfidlib/RMLib$1;

    invoke-direct {v1, p0}, Lrm/rfidlib/RMLib$1;-><init>(Lrm/rfidlib/RMLib;)V

    iput-object v1, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    .line 1090
    new-instance v1, Lrm/rfidlib/RMLib$2;

    invoke-direct {v1, p0}, Lrm/rfidlib/RMLib$2;-><init>(Lrm/rfidlib/RMLib;)V

    iput-object v1, p0, Lrm/rfidlib/RMLib;->read_callbacklistener:Landroid/rmapi/listener/Read_Callbacklistener;

    .line 1104
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lrm/rfidlib/RMLib;->Alstr:Ljava/util/ArrayList;

    .line 1105
    new-instance v1, Lrm/rfidlib/RMLib$3;

    invoke-direct {v1, p0}, Lrm/rfidlib/RMLib$3;-><init>(Lrm/rfidlib/RMLib;)V

    iput-object v1, p0, Lrm/rfidlib/RMLib;->rfid_callbacklistener:Landroid/rmapi/listener/RFID_Callbacklistener;

    .line 1122
    iput v0, p0, Lrm/rfidlib/RMLib;->electricQuantityFlag:I

    .line 50
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    sput-object p1, Lcom/uhf/base/UHFManager;->con:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lrm/rfidlib/RMLib;)I
    .locals 0

    .line 23
    iget p0, p0, Lrm/rfidlib/RMLib;->CmdType:I

    return p0
.end method

.method static synthetic access$1002(Lrm/rfidlib/RMLib;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 23
    iput-object p1, p0, Lrm/rfidlib/RMLib;->hardwareVer:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$102(Lrm/rfidlib/RMLib;I)I
    .locals 0

    .line 23
    iput p1, p0, Lrm/rfidlib/RMLib;->getPower:I

    return p1
.end method

.method static synthetic access$1102(Lrm/rfidlib/RMLib;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 23
    iput-object p1, p0, Lrm/rfidlib/RMLib;->firmwareVer:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1202(Lrm/rfidlib/RMLib;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lrm/rfidlib/RMLib;->ifUpgrade:Z

    return p1
.end method

.method static synthetic access$1302(Lrm/rfidlib/RMLib;I)I
    .locals 0

    .line 23
    iput p1, p0, Lrm/rfidlib/RMLib;->Type:I

    return p1
.end method

.method static synthetic access$1400(Lrm/rfidlib/RMLib;)[I
    .locals 0

    .line 23
    iget-object p0, p0, Lrm/rfidlib/RMLib;->getFrequenceRange:[I

    return-object p0
.end method

.method static synthetic access$1402(Lrm/rfidlib/RMLib;[I)[I
    .locals 0

    .line 23
    iput-object p1, p0, Lrm/rfidlib/RMLib;->getFrequenceRange:[I

    return-object p1
.end method

.method static synthetic access$1502(Lrm/rfidlib/RMLib;I)I
    .locals 0

    .line 23
    iput p1, p0, Lrm/rfidlib/RMLib;->setFrequenceRange:I

    return p1
.end method

.method static synthetic access$1602(Lrm/rfidlib/RMLib;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lrm/rfidlib/RMLib;->setInventoryWaitTime:Z

    return p1
.end method

.method static synthetic access$1700(Lrm/rfidlib/RMLib;)[I
    .locals 0

    .line 23
    iget-object p0, p0, Lrm/rfidlib/RMLib;->getInventoryWaitTime:[I

    return-object p0
.end method

.method static synthetic access$1702(Lrm/rfidlib/RMLib;[I)[I
    .locals 0

    .line 23
    iput-object p1, p0, Lrm/rfidlib/RMLib;->getInventoryWaitTime:[I

    return-object p1
.end method

.method static synthetic access$1802(Lrm/rfidlib/RMLib;I)I
    .locals 0

    .line 23
    iput p1, p0, Lrm/rfidlib/RMLib;->lossPower:I

    return p1
.end method

.method static synthetic access$1900(Lrm/rfidlib/RMLib;)[I
    .locals 0

    .line 23
    iget-object p0, p0, Lrm/rfidlib/RMLib;->getPowercompensationr:[I

    return-object p0
.end method

.method static synthetic access$1902(Lrm/rfidlib/RMLib;[I)[I
    .locals 0

    .line 23
    iput-object p1, p0, Lrm/rfidlib/RMLib;->getPowercompensationr:[I

    return-object p1
.end method

.method static synthetic access$2002(Lrm/rfidlib/RMLib;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lrm/rfidlib/RMLib;->setPowercompensationr:Z

    return p1
.end method

.method static synthetic access$202(Lrm/rfidlib/RMLib;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lrm/rfidlib/RMLib;->setPower:Z

    return p1
.end method

.method static synthetic access$2102(Lrm/rfidlib/RMLib;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 23
    iput-object p1, p0, Lrm/rfidlib/RMLib;->getTemp:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2202(Lrm/rfidlib/RMLib;I)I
    .locals 0

    .line 23
    iput p1, p0, Lrm/rfidlib/RMLib;->inventoryModel:I

    return p1
.end method

.method static synthetic access$2302(Lrm/rfidlib/RMLib;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lrm/rfidlib/RMLib;->setInventoryModel:Z

    return p1
.end method

.method static synthetic access$2402(Lrm/rfidlib/RMLib;I)I
    .locals 0

    .line 23
    iput p1, p0, Lrm/rfidlib/RMLib;->getProtocolType:I

    return p1
.end method

.method static synthetic access$2502(Lrm/rfidlib/RMLib;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lrm/rfidlib/RMLib;->setProtocolType:Z

    return p1
.end method

.method static synthetic access$2602(Lrm/rfidlib/RMLib;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 23
    iput-object p1, p0, Lrm/rfidlib/RMLib;->ReadBuf:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2700(Lrm/rfidlib/RMLib;)Ljava/util/ArrayList;
    .locals 0

    .line 23
    iget-object p0, p0, Lrm/rfidlib/RMLib;->Alstr:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$2800(Lrm/rfidlib/RMLib;)I
    .locals 0

    .line 23
    iget p0, p0, Lrm/rfidlib/RMLib;->electricQuantityFlag:I

    return p0
.end method

.method static synthetic access$2802(Lrm/rfidlib/RMLib;I)I
    .locals 0

    .line 23
    iput p1, p0, Lrm/rfidlib/RMLib;->electricQuantityFlag:I

    return p1
.end method

.method static synthetic access$302(Lrm/rfidlib/RMLib;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lrm/rfidlib/RMLib;->SetfrequencyMode:Z

    return p1
.end method

.method static synthetic access$402(Lrm/rfidlib/RMLib;I)I
    .locals 0

    .line 23
    iput p1, p0, Lrm/rfidlib/RMLib;->GetfrequencyMode:I

    return p1
.end method

.method static synthetic access$502(Lrm/rfidlib/RMLib;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lrm/rfidlib/RMLib;->filter:Z

    return p1
.end method

.method static synthetic access$602(Lrm/rfidlib/RMLib;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lrm/rfidlib/RMLib;->Lock:Z

    return p1
.end method

.method static synthetic access$702(Lrm/rfidlib/RMLib;I)I
    .locals 0

    .line 23
    iput p1, p0, Lrm/rfidlib/RMLib;->writeType:I

    return p1
.end method

.method static synthetic access$802(Lrm/rfidlib/RMLib;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lrm/rfidlib/RMLib;->write:Z

    return p1
.end method

.method static synthetic access$902(Lrm/rfidlib/RMLib;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lrm/rfidlib/RMLib;->kill:Z

    return p1
.end method

.method private registerPowerCapacity()V
    .locals 3

    .line 1125
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 1126
    new-instance v1, Lrm/rfidlib/RMLib$PowerCapacityBroadcastReceiver;

    invoke-direct {v1, p0}, Lrm/rfidlib/RMLib$PowerCapacityBroadcastReceiver;-><init>(Lrm/rfidlib/RMLib;)V

    iput-object v1, p0, Lrm/rfidlib/RMLib;->powerCapacity:Lrm/rfidlib/RMLib$PowerCapacityBroadcastReceiver;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    .line 1127
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1128
    sget-object v1, Lcom/uhf/base/UHFManager;->con:Landroid/content/Context;

    iget-object v2, p0, Lrm/rfidlib/RMLib;->powerCapacity:Lrm/rfidlib/RMLib$PowerCapacityBroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private unRegisterPowerCapacity()V
    .locals 2

    .line 1132
    iget-object v0, p0, Lrm/rfidlib/RMLib;->powerCapacity:Lrm/rfidlib/RMLib$PowerCapacityBroadcastReceiver;

    if-eqz v0, :cond_0

    .line 1133
    sget-object v0, Lcom/uhf/base/UHFManager;->con:Landroid/content/Context;

    iget-object v1, p0, Lrm/rfidlib/RMLib;->powerCapacity:Lrm/rfidlib/RMLib$PowerCapacityBroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 1134
    iput-object v0, p0, Lrm/rfidlib/RMLib;->powerCapacity:Lrm/rfidlib/RMLib$PowerCapacityBroadcastReceiver;

    :cond_0
    return-void
.end method


# virtual methods
.method public acquireWakeLock()V
    .locals 3

    .line 1166
    iget-object v0, p0, Lrm/rfidlib/RMLib;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-nez v0, :cond_0

    .line 1167
    sget-object v0, Lcom/uhf/base/UHFManager;->con:Landroid/content/Context;

    const-string v1, "power"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    const/4 v1, 0x6

    .line 1168
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lrm/rfidlib/RMLib;->wakeLock:Landroid/os/PowerManager$WakeLock;

    .line 1169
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

    .line 183
    iput p2, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 184
    iget p2, p0, Lrm/rfidlib/RMLib;->protocolType:I

    if-nez p2, :cond_0

    .line 185
    iget-object p2, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object p3, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {p2, p4, p1, p3}, Landroid/rmapi/RmMoudleApi;->HSURM_SELECTMASK(Ljava/lang/String;ILandroid/rmapi/listener/CallbackListener;)V

    goto :goto_0

    .line 187
    :cond_0
    iget-object p2, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object p3, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {p2, p4, p1, p3}, Landroid/rmapi/RmMoudleApi;->IDATA_SET_SELECTMASK(Ljava/lang/String;ILandroid/rmapi/listener/CallbackListener;)V

    :goto_0
    const-wide/16 p1, 0x64

    .line 188
    invoke-static {p1, p2}, Landroid/os/SystemClock;->sleep(J)V

    .line 189
    iget-boolean p1, p0, Lrm/rfidlib/RMLib;->filter:Z

    const/4 p2, 0x0

    .line 190
    iput-boolean p2, p0, Lrm/rfidlib/RMLib;->filter:Z

    return p1
.end method

.method public filterSetGB(ILjava/lang/String;)Z
    .locals 4

    .line 589
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, v1}, Landroid/rmapi/RmMoudleApi;->GET_PROTO_MASK(Landroid/rmapi/listener/CallbackListener;)V

    const-wide/16 v0, 0x64

    .line 590
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    const/4 v2, 0x4

    .line 591
    iput v2, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 592
    iget-object v2, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v3, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v2, p2, p1, v3}, Landroid/rmapi/RmMoudleApi;->IDATA_SET_SELECTMASK(Ljava/lang/String;ILandroid/rmapi/listener/CallbackListener;)V

    .line 593
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 594
    iget-boolean p1, p0, Lrm/rfidlib/RMLib;->filter:Z

    const/4 p2, 0x0

    .line 595
    iput-boolean p2, p0, Lrm/rfidlib/RMLib;->filter:Z

    return p1
.end method

.method public firmwareVerGet()Ljava/lang/String;
    .locals 2

    const/16 v0, 0x9

    .line 392
    iput v0, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 393
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, v1}, Landroid/rmapi/RmMoudleApi;->HSURM_GET_INFO(Landroid/rmapi/listener/CallbackListener;)V

    const-wide/16 v0, 0x64

    .line 394
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 395
    iget-object v0, p0, Lrm/rfidlib/RMLib;->firmwareVer:Ljava/lang/String;

    const/4 v1, 0x0

    .line 396
    iput-object v1, p0, Lrm/rfidlib/RMLib;->firmwareVer:Ljava/lang/String;

    return-object v0
.end method

.method public frequenceRange_Get()[I
    .locals 3

    const/16 v0, 0xb

    .line 538
    iput v0, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 539
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, v1}, Landroid/rmapi/RmMoudleApi;->HSURM_GETFREQUENCY_POINT(Landroid/rmapi/listener/CallbackListener;)V

    const-wide/16 v0, 0xc8

    .line 540
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 541
    iget-object v0, p0, Lrm/rfidlib/RMLib;->getFrequenceRange:[I

    .line 542
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "frequenceRange_Set: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UHFSDK"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    .line 543
    iput-object v1, p0, Lrm/rfidlib/RMLib;->getFrequenceRange:[I

    return-object v0
.end method

.method public frequenceRange_Set(II[II)I
    .locals 4

    const/16 p1, 0xc

    .line 511
    iput p1, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 512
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

    .line 527
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "frequenceRange_Set: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "UHFSDK"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 528
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v3, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, p3, p2, p4, v3}, Landroid/rmapi/RmMoudleApi;->HSURM_SETFREQUENCY_POINT([IIILandroid/rmapi/listener/CallbackListener;)V

    const-wide/16 p2, 0x64

    .line 529
    invoke-static {p2, p3}, Landroid/os/SystemClock;->sleep(J)V

    .line 530
    iget p2, p0, Lrm/rfidlib/RMLib;->setFrequenceRange:I

    .line 531
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v2, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 532
    iput p1, p0, Lrm/rfidlib/RMLib;->setFrequenceRange:I

    return p2
.end method

.method public frequencyModeGet()I
    .locals 1

    const/4 v0, 0x3

    .line 129
    iput v0, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 130
    invoke-virtual {p0}, Lrm/rfidlib/RMLib;->frequencyModeGetNotFixedFreq()I

    move-result v0

    return v0
.end method

.method public frequencyModeGetNotFixedFreq()I
    .locals 2

    const/4 v0, 0x3

    .line 135
    iput v0, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 136
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, v1}, Landroid/rmapi/RmMoudleApi;->HSURM_Multi_Get_Fre(Landroid/rmapi/listener/CallbackListener;)V

    const-wide/16 v0, 0x64

    .line 137
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 138
    iget v0, p0, Lrm/rfidlib/RMLib;->GetfrequencyMode:I

    const/4 v1, -0x1

    .line 139
    iput v1, p0, Lrm/rfidlib/RMLib;->GetfrequencyMode:I

    return v0
.end method

.method public frequencyModeSet(I)Z
    .locals 14

    const/4 v0, 0x2

    .line 111
    iput v0, p0, Lrm/rfidlib/RMLib;->CmdType:I

    if-nez p1, :cond_0

    .line 113
    iget-object v1, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    const/4 v2, 0x5

    const/16 v4, 0xfa

    const/16 v5, 0x14

    iget-object v6, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    const-string v3, "840.125"

    invoke-virtual/range {v1 .. v6}, Landroid/rmapi/RmMoudleApi;->HSURM_Multi_Set_Fre(ILjava/lang/String;IILandroid/rmapi/listener/CallbackListener;)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, v1, :cond_1

    .line 115
    iget-object v2, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    const/4 v3, 0x0

    const/16 v5, 0xfa

    const/16 v6, 0x14

    iget-object v7, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    const-string v4, "920.125"

    invoke-virtual/range {v2 .. v7}, Landroid/rmapi/RmMoudleApi;->HSURM_Multi_Set_Fre(ILjava/lang/String;IILandroid/rmapi/listener/CallbackListener;)V

    goto :goto_0

    :cond_1
    if-ne p1, v0, :cond_2

    .line 117
    iget-object v8, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    const/4 v9, 0x4

    const/16 v11, 0x258

    const/4 v12, 0x4

    iget-object v13, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    const-string v10, "865.700"

    invoke-virtual/range {v8 .. v13}, Landroid/rmapi/RmMoudleApi;->HSURM_Multi_Set_Fre(ILjava/lang/String;IILandroid/rmapi/listener/CallbackListener;)V

    goto :goto_0

    :cond_2
    const/4 v0, 0x3

    if-ne p1, v0, :cond_3

    .line 119
    iget-object v1, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    const/4 v2, 0x1

    const/16 v4, 0x1f4

    const/16 v5, 0x32

    iget-object v6, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    const-string v3, "902.750"

    invoke-virtual/range {v1 .. v6}, Landroid/rmapi/RmMoudleApi;->HSURM_Multi_Set_Fre(ILjava/lang/String;IILandroid/rmapi/listener/CallbackListener;)V

    :cond_3
    :goto_0
    const-wide/16 v0, 0x64

    .line 121
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 122
    iget-boolean p1, p0, Lrm/rfidlib/RMLib;->SetfrequencyMode:Z

    const/4 v0, 0x0

    .line 123
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->SetfrequencyMode:Z

    return p1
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
    .locals 2

    const/16 v0, 0xf

    .line 680
    iput v0, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 681
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, p1, v1}, Landroid/rmapi/RmMoudleApi;->HSURM_LOSSPOWER_TEST(ILandroid/rmapi/listener/CallbackListener;)V

    const-wide/16 v0, 0xc8

    .line 682
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 683
    iget p1, p0, Lrm/rfidlib/RMLib;->lossPower:I

    const/4 v0, 0x0

    .line 684
    iput v0, p0, Lrm/rfidlib/RMLib;->lossPower:I

    return p1
.end method

.method public getModuleTemp()Ljava/lang/String;
    .locals 2

    const/16 v0, 0x12

    .line 857
    iput v0, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 858
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, v1}, Landroid/rmapi/RmMoudleApi;->HSURM_TEMPERATURE_GET(Landroid/rmapi/listener/CallbackListener;)V

    const-wide/16 v0, 0xc8

    .line 859
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 860
    iget-object v0, p0, Lrm/rfidlib/RMLib;->getTemp:Ljava/lang/String;

    const/4 v1, 0x0

    .line 861
    iput-object v1, p0, Lrm/rfidlib/RMLib;->getTemp:Ljava/lang/String;

    return-object v0
.end method

.method public getPowerCompensationr()[I
    .locals 2

    const/16 v0, 0x10

    .line 690
    iput v0, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 691
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, v1}, Landroid/rmapi/RmMoudleApi;->HSURM_POWER_SCALE_GET_TEST(Landroid/rmapi/listener/CallbackListener;)V

    const-wide/16 v0, 0xc8

    .line 692
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 693
    iget-object v0, p0, Lrm/rfidlib/RMLib;->getPowercompensationr:[I

    const/4 v1, 0x0

    .line 694
    iput-object v1, p0, Lrm/rfidlib/RMLib;->getPowercompensationr:[I

    return-object v0
.end method

.method public getRFIDProtocolStandard()I
    .locals 2

    const/16 v0, 0x15

    .line 554
    iput v0, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 555
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, v1}, Landroid/rmapi/RmMoudleApi;->GET_PROTO_MASK(Landroid/rmapi/listener/CallbackListener;)V

    const-wide/16 v0, 0x64

    .line 556
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 557
    iget v0, p0, Lrm/rfidlib/RMLib;->getProtocolType:I

    const/4 v1, -0x1

    .line 558
    iput v1, p0, Lrm/rfidlib/RMLib;->getProtocolType:I

    return v0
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
    .locals 2

    const/16 v0, 0x8

    .line 382
    iput v0, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 383
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, v1}, Landroid/rmapi/RmMoudleApi;->HSURM_GET_INFO(Landroid/rmapi/listener/CallbackListener;)V

    const-wide/16 v0, 0x64

    .line 384
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 385
    iget-object v0, p0, Lrm/rfidlib/RMLib;->hardwareVer:Ljava/lang/String;

    const/4 v1, 0x0

    .line 386
    iput-object v1, p0, Lrm/rfidlib/RMLib;->hardwareVer:Ljava/lang/String;

    return-object v0
.end method

.method public inventoryISO6BAnd6CTag(ZII)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public inventoryModelGet()I
    .locals 2

    const/16 v0, 0x13

    .line 459
    iput v0, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 460
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, v1}, Landroid/rmapi/RmMoudleApi;->IDATA_INVENTORY_MODEL_GET(Landroid/rmapi/listener/CallbackListener;)V

    const-wide/16 v0, 0xc8

    .line 461
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 462
    iget v0, p0, Lrm/rfidlib/RMLib;->inventoryModel:I

    const/4 v1, -0x1

    .line 463
    iput v1, p0, Lrm/rfidlib/RMLib;->inventoryModel:I

    return v0
.end method

.method public inventoryModelSet(IZ)Z
    .locals 1

    const/16 p2, 0x14

    .line 448
    iput p2, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 449
    iget-object p2, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v0, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {p2, p1, v0}, Landroid/rmapi/RmMoudleApi;->IDATA_INVENTORY_MODEL_SET(ILandroid/rmapi/listener/CallbackListener;)V

    const-wide/16 p1, 0x64

    .line 450
    invoke-static {p1, p2}, Landroid/os/SystemClock;->sleep(J)V

    .line 451
    iget-boolean p1, p0, Lrm/rfidlib/RMLib;->setInventoryModel:Z

    const/4 p2, 0x0

    .line 452
    iput-boolean p2, p0, Lrm/rfidlib/RMLib;->setInventoryModel:Z

    return p1
.end method

.method public inventoryWaitTime_Get()[I
    .locals 2

    const/16 v0, 0xe

    .line 501
    iput v0, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 502
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, v1}, Landroid/rmapi/RmMoudleApi;->HSURM_GET_DUTY_CYCLE(Landroid/rmapi/listener/CallbackListener;)V

    const-wide/16 v0, 0x64

    .line 503
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 504
    iget-object v0, p0, Lrm/rfidlib/RMLib;->getInventoryWaitTime:[I

    const/4 v1, 0x0

    .line 505
    iput-object v1, p0, Lrm/rfidlib/RMLib;->getInventoryWaitTime:[I

    return-object v0
.end method

.method public inventoryWaitTime_Set(IIZ)Z
    .locals 2

    const/16 v0, 0xd

    .line 484
    iput v0, p0, Lrm/rfidlib/RMLib;->CmdType:I

    const/16 v0, 0x1388

    if-le p1, v0, :cond_0

    move p1, v0

    :cond_0
    if-le p2, v0, :cond_1

    move p2, v0

    .line 492
    :cond_1
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, p1, p2, p3, v1}, Landroid/rmapi/RmMoudleApi;->HSURM_SET_DUTY_CYCLE(IIZLandroid/rmapi/listener/CallbackListener;)V

    const-wide/16 p1, 0x64

    .line 493
    invoke-static {p1, p2}, Landroid/os/SystemClock;->sleep(J)V

    .line 494
    iget-boolean p1, p0, Lrm/rfidlib/RMLib;->setInventoryWaitTime:Z

    const/4 p2, 0x0

    .line 495
    iput-boolean p2, p0, Lrm/rfidlib/RMLib;->setInventoryWaitTime:Z

    return p1
.end method

.method public killGBTag(Ljava/lang/String;IIILjava/lang/String;)Z
    .locals 6

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p2

    move-object v4, p5

    .line 662
    invoke-virtual/range {v0 .. v5}, Lrm/rfidlib/RMLib;->filterSet(IIILjava/lang/String;I)Z

    move-result p2

    const/4 p3, 0x0

    if-nez p2, :cond_0

    return p3

    :cond_0
    const-wide/16 p4, 0x64

    .line 664
    invoke-static {p4, p5}, Landroid/os/SystemClock;->sleep(J)V

    const/4 p2, 0x7

    .line 665
    iput p2, p0, Lrm/rfidlib/RMLib;->CmdType:I

    const/4 p2, -0x1

    .line 666
    iput p2, p0, Lrm/rfidlib/RMLib;->writeType:I

    .line 667
    iput-boolean p3, p0, Lrm/rfidlib/RMLib;->write:Z

    .line 668
    iget-object p4, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object p5, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {p4, p1, p5}, Landroid/rmapi/RmMoudleApi;->IDATA_KILL_GB_TAG(Ljava/lang/String;Landroid/rmapi/listener/CallbackListener;)V

    .line 669
    :goto_0
    iget p1, p0, Lrm/rfidlib/RMLib;->writeType:I

    if-gez p1, :cond_1

    const-wide/16 p4, 0x2

    .line 670
    invoke-static {p4, p5}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_0

    .line 672
    :cond_1
    iput p2, p0, Lrm/rfidlib/RMLib;->writeType:I

    .line 673
    iget-boolean p1, p0, Lrm/rfidlib/RMLib;->kill:Z

    .line 674
    iput-boolean p3, p0, Lrm/rfidlib/RMLib;->kill:Z

    return p1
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

    .line 364
    invoke-virtual/range {v0 .. v5}, Lrm/rfidlib/RMLib;->filterSet(IIILjava/lang/String;I)Z

    move-result p2

    const/4 p4, 0x0

    if-nez p2, :cond_4

    return p4

    :cond_4
    const-wide/16 v0, 0x64

    .line 366
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 367
    iput p3, p0, Lrm/rfidlib/RMLib;->CmdType:I

    const/4 p2, -0x1

    .line 368
    iput p2, p0, Lrm/rfidlib/RMLib;->writeType:I

    .line 369
    iput-boolean p4, p0, Lrm/rfidlib/RMLib;->write:Z

    .line 370
    iget-object p3, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object p5, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {p3, p1, p5}, Landroid/rmapi/RmMoudleApi;->HSURM_KILLISO_TAG(Ljava/lang/String;Landroid/rmapi/listener/CallbackListener;)V

    .line 371
    :goto_2
    iget p1, p0, Lrm/rfidlib/RMLib;->writeType:I

    if-gez p1, :cond_5

    const-wide/16 v0, 0x2

    .line 372
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_2

    .line 374
    :cond_5
    iput p2, p0, Lrm/rfidlib/RMLib;->writeType:I

    .line 375
    iget-boolean p1, p0, Lrm/rfidlib/RMLib;->kill:Z

    .line 376
    iput-boolean p4, p0, Lrm/rfidlib/RMLib;->kill:Z

    return p1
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

    .line 601
    invoke-virtual/range {v0 .. v5}, Lrm/rfidlib/RMLib;->filterSet(IIILjava/lang/String;I)Z

    move-result p2

    const/4 p3, 0x0

    if-nez p2, :cond_0

    return p3

    :cond_0
    const-wide/16 p4, 0x64

    .line 603
    invoke-static {p4, p5}, Landroid/os/SystemClock;->sleep(J)V

    const/4 p2, -0x1

    .line 604
    iput p2, p0, Lrm/rfidlib/RMLib;->writeType:I

    const/4 p4, 0x5

    .line 605
    iput p4, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 606
    iput-boolean p3, p0, Lrm/rfidlib/RMLib;->Lock:Z

    .line 607
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v5, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    move-object v1, p1

    move v2, p6

    move v3, p7

    move v4, p8

    invoke-virtual/range {v0 .. v5}, Landroid/rmapi/RmMoudleApi;->IDATA_LOCK_GB_TAG(Ljava/lang/String;IIILandroid/rmapi/listener/CallbackListener;)V

    .line 608
    :goto_0
    iget p1, p0, Lrm/rfidlib/RMLib;->writeType:I

    if-gez p1, :cond_1

    const-wide/16 p4, 0x2

    .line 609
    invoke-static {p4, p5}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_0

    .line 611
    :cond_1
    iput p2, p0, Lrm/rfidlib/RMLib;->writeType:I

    .line 612
    iget-boolean p1, p0, Lrm/rfidlib/RMLib;->Lock:Z

    .line 613
    iput-boolean p3, p0, Lrm/rfidlib/RMLib;->Lock:Z

    return p1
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

    .line 210
    invoke-virtual/range {v0 .. v5}, Lrm/rfidlib/RMLib;->filterSet(IIILjava/lang/String;I)Z

    move-result p2

    const/4 p4, 0x0

    if-nez p2, :cond_4

    return p4

    :cond_4
    const-wide/16 v0, 0x64

    .line 212
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    const/4 p2, -0x1

    .line 213
    iput p2, p0, Lrm/rfidlib/RMLib;->writeType:I

    const/4 p5, 0x5

    .line 214
    iput p5, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 215
    iput-boolean p4, p0, Lrm/rfidlib/RMLib;->Lock:Z

    .line 216
    iget-object p5, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object p7, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {p5, p1, p6, p3, p7}, Landroid/rmapi/RmMoudleApi;->HSURM_LOCKISO_TAG(Ljava/lang/String;IILandroid/rmapi/listener/CallbackListener;)V

    .line 217
    :goto_2
    iget p1, p0, Lrm/rfidlib/RMLib;->writeType:I

    if-gez p1, :cond_5

    const-wide/16 p5, 0x2

    .line 218
    invoke-static {p5, p6}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_2

    .line 220
    :cond_5
    iput p2, p0, Lrm/rfidlib/RMLib;->writeType:I

    .line 221
    iget-boolean p1, p0, Lrm/rfidlib/RMLib;->Lock:Z

    .line 222
    iput-boolean p4, p0, Lrm/rfidlib/RMLib;->Lock:Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const-string v4, ""

    move-object v0, p0

    .line 223
    invoke-virtual/range {v0 .. v5}, Lrm/rfidlib/RMLib;->filterSet(IIILjava/lang/String;I)Z

    return p1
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
    .locals 2

    const/4 v0, 0x0

    .line 91
    iput v0, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 92
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, v1}, Landroid/rmapi/RmMoudleApi;->HSURM_Get_ANT_PWR(Landroid/rmapi/listener/CallbackListener;)V

    const-wide/16 v0, 0x64

    .line 93
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 94
    iget v0, p0, Lrm/rfidlib/RMLib;->getPower:I

    const/4 v1, -0x1

    .line 95
    iput v1, p0, Lrm/rfidlib/RMLib;->getPower:I

    return v0
.end method

.method public powerOff()Z
    .locals 1

    .line 83
    invoke-super {p0}, Lcom/uhf/base/UHFManager;->powerOff()Z

    .line 84
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    invoke-virtual {v0}, Landroid/rmapi/RmMoudleApi;->close()V

    const/4 v0, 0x1

    return v0
.end method

.method public powerOn()Z
    .locals 3

    .line 65
    invoke-super {p0}, Lcom/uhf/base/UHFManager;->powerOn()Z

    move-result v0

    .line 66
    iget-object v1, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v2, p0, Lrm/rfidlib/RMLib;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v2}, Lcom/uhf/bean/DeviceInfo;->getSerialPortName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/rmapi/RmMoudleApi;->setPort(Ljava/lang/String;)Z

    .line 67
    iget-object v1, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    const v2, 0x1c200

    invoke-virtual {v1, v2}, Landroid/rmapi/RmMoudleApi;->setBaudRate(I)Z

    .line 68
    iget-object v1, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    invoke-virtual {v1}, Landroid/rmapi/RmMoudleApi;->open()V

    return v0
.end method

.method public powerSet(I)Z
    .locals 2

    const/4 v0, 0x1

    .line 101
    iput v0, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 102
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, p1, v1}, Landroid/rmapi/RmMoudleApi;->HSURM_Set_ANT_PWR(ILandroid/rmapi/listener/CallbackListener;)V

    const-wide/16 v0, 0x64

    .line 103
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 104
    iget-boolean p1, p0, Lrm/rfidlib/RMLib;->setPower:Z

    const/4 v0, 0x0

    .line 105
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->setPower:Z

    return p1
.end method

.method public powerTransmitted(I)Z
    .locals 1

    .line 725
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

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

    .line 625
    invoke-virtual/range {v0 .. v5}, Lrm/rfidlib/RMLib;->filterSet(IIILjava/lang/String;I)Z

    move-result p2

    const/4 p3, 0x0

    if-nez p2, :cond_0

    return-object p3

    :cond_0
    const-wide/16 p4, 0x64

    .line 627
    invoke-static {p4, p5}, Landroid/os/SystemClock;->sleep(J)V

    const/4 p2, -0x1

    .line 628
    iput p2, p0, Lrm/rfidlib/RMLib;->writeType:I

    .line 629
    iput-object p3, p0, Lrm/rfidlib/RMLib;->ReadBuf:Ljava/lang/String;

    .line 630
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v5, p0, Lrm/rfidlib/RMLib;->read_callbacklistener:Landroid/rmapi/listener/Read_Callbacklistener;

    move-object v1, p1

    move v2, p6

    move v3, p7

    move v4, p8

    invoke-virtual/range {v0 .. v5}, Landroid/rmapi/RmMoudleApi;->IDATA_READ_GB_TAG(Ljava/lang/String;IIILandroid/rmapi/listener/Read_Callbacklistener;)V

    .line 631
    :goto_0
    iget p1, p0, Lrm/rfidlib/RMLib;->writeType:I

    if-gez p1, :cond_1

    const-wide/16 p4, 0x2

    .line 632
    invoke-static {p4, p5}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_0

    .line 634
    :cond_1
    iput p2, p0, Lrm/rfidlib/RMLib;->writeType:I

    .line 635
    iget-object p1, p0, Lrm/rfidlib/RMLib;->ReadBuf:Ljava/lang/String;

    .line 636
    iput-object p3, p0, Lrm/rfidlib/RMLib;->ReadBuf:Ljava/lang/String;

    return-object p1
.end method

.method public readTag(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;
    .locals 6

    .line 317
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "readTag: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string p4, "UHFSDK"

    invoke-static {p4, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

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

    .line 332
    invoke-virtual/range {v0 .. v5}, Lrm/rfidlib/RMLib;->filterSet(IIILjava/lang/String;I)Z

    move-result p2

    const/4 p3, 0x0

    if-nez p2, :cond_4

    return-object p3

    :cond_4
    const-wide/16 p4, 0x32

    .line 334
    invoke-static {p4, p5}, Landroid/os/SystemClock;->sleep(J)V

    const/4 p2, -0x1

    .line 335
    iput p2, p0, Lrm/rfidlib/RMLib;->writeType:I

    .line 336
    iput-object p3, p0, Lrm/rfidlib/RMLib;->ReadBuf:Ljava/lang/String;

    .line 337
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v5, p0, Lrm/rfidlib/RMLib;->read_callbacklistener:Landroid/rmapi/listener/Read_Callbacklistener;

    move-object v1, p1

    move v2, p6

    move v3, p7

    move v4, p8

    invoke-virtual/range {v0 .. v5}, Landroid/rmapi/RmMoudleApi;->HSURM_READ_TAG(Ljava/lang/String;IIILandroid/rmapi/listener/Read_Callbacklistener;)V

    .line 338
    :goto_2
    iget p1, p0, Lrm/rfidlib/RMLib;->writeType:I

    if-gez p1, :cond_5

    const-wide/16 p4, 0x2

    .line 339
    invoke-static {p4, p5}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_2

    .line 341
    :cond_5
    iput p2, p0, Lrm/rfidlib/RMLib;->writeType:I

    .line 342
    iget-object p1, p0, Lrm/rfidlib/RMLib;->ReadBuf:Ljava/lang/String;

    .line 343
    iput-object p3, p0, Lrm/rfidlib/RMLib;->ReadBuf:Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const-string v4, ""

    move-object v0, p0

    .line 344
    invoke-virtual/range {v0 .. v5}, Lrm/rfidlib/RMLib;->filterSet(IIILjava/lang/String;I)Z

    return-object p1
.end method

.method public readTag6B(IIILjava/lang/String;)Ljava/lang/String;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public readTagFromBuffer()[Ljava/lang/String;
    .locals 3

    .line 168
    iget-object v0, p0, Lrm/rfidlib/RMLib;->Alstr:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 171
    :cond_0
    iget-object v0, p0, Lrm/rfidlib/RMLib;->lockobj:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 172
    iget-object v0, p0, Lrm/rfidlib/RMLib;->Alstr:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 173
    iget-object v2, p0, Lrm/rfidlib/RMLib;->Alstr:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 174
    iget-object v1, p0, Lrm/rfidlib/RMLib;->lockobj:Ljava/util/concurrent/locks/Lock;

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
    .locals 2

    const/16 v0, 0x13

    .line 417
    iput v0, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 418
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, v1}, Landroid/rmapi/RmMoudleApi;->IDATA_GET_READ_MODE(Landroid/rmapi/listener/CallbackListener;)V

    const-wide/16 v0, 0x64

    .line 419
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 420
    iget v0, p0, Lrm/rfidlib/RMLib;->inventoryModel:I

    const/4 v1, -0x1

    .line 421
    iput v1, p0, Lrm/rfidlib/RMLib;->inventoryModel:I

    return v0
.end method

.method public readTagModeSet(IIII)Z
    .locals 1

    const/16 p4, 0x14

    .line 407
    iput p4, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 408
    iget-object p4, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v0, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {p4, p1, p2, p3, v0}, Landroid/rmapi/RmMoudleApi;->IDATA_SET_READ_MODE(IIILandroid/rmapi/listener/CallbackListener;)V

    const-wide/16 p1, 0xc8

    .line 409
    invoke-static {p1, p2}, Landroid/os/SystemClock;->sleep(J)V

    .line 410
    iget-boolean p1, p0, Lrm/rfidlib/RMLib;->setInventoryModel:Z

    const/4 p2, 0x0

    .line 411
    iput-boolean p2, p0, Lrm/rfidlib/RMLib;->setInventoryModel:Z

    return p1
.end method

.method public releaseWakeLock()V
    .locals 1

    .line 1177
    iget-object v0, p0, Lrm/rfidlib/RMLib;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1178
    iget-object v0, p0, Lrm/rfidlib/RMLib;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    const/4 v0, 0x0

    .line 1179
    iput-object v0, p0, Lrm/rfidlib/RMLib;->wakeLock:Landroid/os/PowerManager$WakeLock;

    :cond_0
    return-void
.end method

.method public sessionModeGet()I
    .locals 3

    const/16 v0, 0x18

    .line 438
    iput v0, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 439
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/rmapi/RmMoudleApi;->IDATA_GET_QUERY(ILandroid/rmapi/listener/CallbackListener;)V

    const-wide/16 v0, 0xc8

    .line 440
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 441
    iget v0, p0, Lrm/rfidlib/RMLib;->inventoryModel:I

    const/4 v1, -0x1

    .line 442
    iput v1, p0, Lrm/rfidlib/RMLib;->inventoryModel:I

    return v0
.end method

.method public sessionModeSet(I)Z
    .locals 7

    const/16 v0, 0x17

    .line 428
    iput v0, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 429
    iget-object v1, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v6, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move v4, p1

    invoke-virtual/range {v1 .. v6}, Landroid/rmapi/RmMoudleApi;->IDATA_SET_QUERY(IIIILandroid/rmapi/listener/CallbackListener;)V

    const-wide/16 v0, 0x64

    .line 430
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 431
    iget-boolean p1, p0, Lrm/rfidlib/RMLib;->setInventoryModel:Z

    const/4 v0, 0x0

    .line 432
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->setInventoryModel:Z

    return p1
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

    .line 700
    iput v0, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 701
    iget-object v1, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v8, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-virtual/range {v1 .. v8}, Landroid/rmapi/RmMoudleApi;->HSURM_POWER_SCALE_SET_TEST(IIIIIILandroid/rmapi/listener/CallbackListener;)V

    const-wide/16 p1, 0xc8

    .line 702
    invoke-static {p1, p2}, Landroid/os/SystemClock;->sleep(J)V

    .line 703
    iget-boolean p1, p0, Lrm/rfidlib/RMLib;->setPowercompensationr:Z

    const/4 p2, 0x0

    .line 704
    iput-boolean p2, p0, Lrm/rfidlib/RMLib;->setPowercompensationr:Z

    return p1
.end method

.method public setQuickModeParams(IIIII)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setRFIDProtocolStandard(I)Z
    .locals 2

    const/16 v0, 0x16

    .line 564
    iput v0, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 565
    iput p1, p0, Lrm/rfidlib/RMLib;->protocolType:I

    .line 566
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, p1, v1}, Landroid/rmapi/RmMoudleApi;->SET_PROTO_MASK(ILandroid/rmapi/listener/CallbackListener;)V

    const-wide/16 v0, 0x64

    .line 567
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 568
    iget-boolean p1, p0, Lrm/rfidlib/RMLib;->setProtocolType:Z

    const/4 v0, 0x0

    .line 569
    iput-boolean v0, p0, Lrm/rfidlib/RMLib;->setProtocolType:Z

    return p1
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

    .line 145
    iget-object v0, p0, Lrm/rfidlib/RMLib;->lockobj:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 146
    iget-object v0, p0, Lrm/rfidlib/RMLib;->Alstr:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 147
    iget-object v0, p0, Lrm/rfidlib/RMLib;->lockobj:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 150
    iget v0, p0, Lrm/rfidlib/RMLib;->protocolType:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 151
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    const/4 v2, 0x2

    iget-object v3, p0, Lrm/rfidlib/RMLib;->rfid_callbacklistener:Landroid/rmapi/listener/RFID_Callbacklistener;

    invoke-virtual {v0, v2, v1, v3}, Landroid/rmapi/RmMoudleApi;->HSURM_INVENTORYISO_CONTINUE(IILandroid/rmapi/listener/RFID_Callbacklistener;)V

    goto :goto_0

    .line 152
    :cond_0
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v2, p0, Lrm/rfidlib/RMLib;->rfid_callbacklistener:Landroid/rmapi/listener/RFID_Callbacklistener;

    invoke-virtual {v0, v1, v1, v2}, Landroid/rmapi/RmMoudleApi;->IDATA_INVENTORY_GB(IILandroid/rmapi/listener/RFID_Callbacklistener;)V

    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public stopInventory()Z
    .locals 2

    .line 158
    iget v0, p0, Lrm/rfidlib/RMLib;->protocolType:I

    if-nez v0, :cond_0

    .line 159
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    invoke-virtual {v0}, Landroid/rmapi/RmMoudleApi;->HSURM_STOP_INVENTORY()V

    goto :goto_0

    .line 160
    :cond_0
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    invoke-virtual {v0}, Landroid/rmapi/RmMoudleApi;->IDATA_STOP_INVENTORY_GB()V

    :goto_0
    const-wide/16 v0, 0x64

    .line 161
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

    .line 243
    invoke-virtual/range {v0 .. v5}, Lrm/rfidlib/RMLib;->filterSet(IIILjava/lang/String;I)Z

    move-result p2

    const/4 p3, 0x0

    if-nez p2, :cond_4

    return p3

    :cond_4
    const-wide/16 p4, 0x32

    .line 245
    invoke-static {p4, p5}, Landroid/os/SystemClock;->sleep(J)V

    const/4 p2, -0x1

    .line 246
    iput p2, p0, Lrm/rfidlib/RMLib;->writeType:I

    const/4 p4, 0x5

    .line 247
    iput p4, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 248
    iput-boolean p3, p0, Lrm/rfidlib/RMLib;->Lock:Z

    .line 249
    iget-object p4, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object p5, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {p4, p1, p6, p3, p5}, Landroid/rmapi/RmMoudleApi;->HSURM_LOCKISO_TAG(Ljava/lang/String;IILandroid/rmapi/listener/CallbackListener;)V

    .line 250
    :goto_2
    iget p1, p0, Lrm/rfidlib/RMLib;->writeType:I

    if-gez p1, :cond_5

    const-wide/16 p4, 0x2

    .line 251
    invoke-static {p4, p5}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_2

    .line 253
    :cond_5
    iput p2, p0, Lrm/rfidlib/RMLib;->writeType:I

    .line 254
    iget-boolean p1, p0, Lrm/rfidlib/RMLib;->Lock:Z

    .line 255
    iput-boolean p3, p0, Lrm/rfidlib/RMLib;->Lock:Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const-string v4, ""

    move-object v0, p0

    .line 256
    invoke-virtual/range {v0 .. v5}, Lrm/rfidlib/RMLib;->filterSet(IIILjava/lang/String;I)Z

    return p1
.end method

.method public updateFirmware(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public updateFirmwareRm(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    const/16 v0, 0xa

    .line 575
    iput v0, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 576
    iget-object v0, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v1, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    invoke-virtual {v0, p2, p1, v1}, Landroid/rmapi/RmMoudleApi;->HSURM_Down_LoadFw(Ljava/lang/String;Ljava/lang/String;Landroid/rmapi/listener/CallbackListener;)V

    .line 577
    :goto_0
    iget p1, p0, Lrm/rfidlib/RMLib;->Type:I

    if-gez p1, :cond_0

    const-wide/16 p1, 0x64

    .line 578
    invoke-static {p1, p2}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    .line 580
    iput p1, p0, Lrm/rfidlib/RMLib;->Type:I

    .line 581
    iget-boolean p1, p0, Lrm/rfidlib/RMLib;->ifUpgrade:Z

    const/4 p2, 0x0

    .line 582
    iput-boolean p2, p0, Lrm/rfidlib/RMLib;->ifUpgrade:Z

    return p1
.end method

.method public writeDataToEpc(Ljava/lang/String;IILjava/lang/String;)Z
    .locals 10

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-string v4, "0"

    const/4 v5, 0x0

    move-object v0, p0

    .line 262
    invoke-virtual/range {v0 .. v5}, Lrm/rfidlib/RMLib;->filterSet(IIILjava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const-wide/16 v2, 0x32

    .line 264
    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    const/4 v0, -0x1

    .line 265
    iput v0, p0, Lrm/rfidlib/RMLib;->writeType:I

    .line 266
    iput-boolean v1, p0, Lrm/rfidlib/RMLib;->write:Z

    const/4 v2, 0x6

    .line 267
    iput v2, p0, Lrm/rfidlib/RMLib;->CmdType:I

    .line 268
    iget-object v3, p0, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    const/4 v5, 0x1

    iget-object v9, p0, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    move-object v4, p1

    move v6, p2

    move v7, p3

    move-object v8, p4

    invoke-virtual/range {v3 .. v9}, Landroid/rmapi/RmMoudleApi;->HSURM_WRITEISO_TAG(Ljava/lang/String;IIILjava/lang/String;Landroid/rmapi/listener/CallbackListener;)V

    .line 269
    :goto_0
    iget p1, p0, Lrm/rfidlib/RMLib;->writeType:I

    if-gez p1, :cond_1

    const-wide/16 p1, 0x2

    .line 270
    invoke-static {p1, p2}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_0

    .line 272
    :cond_1
    iget-boolean p1, p0, Lrm/rfidlib/RMLib;->write:Z

    .line 273
    iput-boolean v1, p0, Lrm/rfidlib/RMLib;->write:Z

    .line 274
    iput v0, p0, Lrm/rfidlib/RMLib;->writeType:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const-string v6, ""

    move-object v2, p0

    .line 275
    invoke-virtual/range {v2 .. v7}, Lrm/rfidlib/RMLib;->filterSet(IIILjava/lang/String;I)Z

    return p1
.end method

.method public writeGBTag(Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/String;)Z
    .locals 14

    move-object v6, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move/from16 v1, p2

    move-object/from16 v4, p5

    .line 642
    invoke-virtual/range {v0 .. v5}, Lrm/rfidlib/RMLib;->filterSet(IIILjava/lang/String;I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const-wide/16 v2, 0x64

    .line 644
    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    const/4 v0, -0x1

    .line 645
    iput v0, v6, Lrm/rfidlib/RMLib;->writeType:I

    .line 646
    iput-boolean v1, v6, Lrm/rfidlib/RMLib;->write:Z

    const/4 v2, 0x6

    .line 647
    iput v2, v6, Lrm/rfidlib/RMLib;->CmdType:I

    .line 649
    iget-object v7, v6, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v13, v6, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    move-object v8, p1

    move/from16 v9, p6

    move/from16 v10, p7

    move/from16 v11, p8

    move-object/from16 v12, p9

    invoke-virtual/range {v7 .. v13}, Landroid/rmapi/RmMoudleApi;->IDATA_WRITE_GB_TAG(Ljava/lang/String;IIILjava/lang/String;Landroid/rmapi/listener/CallbackListener;)V

    .line 650
    :goto_0
    iget v2, v6, Lrm/rfidlib/RMLib;->writeType:I

    if-gez v2, :cond_1

    const-wide/16 v2, 0x1

    .line 651
    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_0

    .line 653
    :cond_1
    iget-boolean v2, v6, Lrm/rfidlib/RMLib;->write:Z

    .line 654
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "writeTag: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, v6, Lrm/rfidlib/RMLib;->write:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "UHFSDK"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 655
    iput-boolean v1, v6, Lrm/rfidlib/RMLib;->write:Z

    .line 656
    iput v0, v6, Lrm/rfidlib/RMLib;->writeType:I

    return v2
.end method

.method public writeTag(Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/String;)Z
    .locals 14

    move-object v6, p0

    move/from16 v0, p2

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    :goto_0
    move v1, v0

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
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object/from16 v4, p5

    .line 295
    invoke-virtual/range {v0 .. v5}, Lrm/rfidlib/RMLib;->filterSet(IIILjava/lang/String;I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_4

    return v1

    :cond_4
    const-wide/16 v2, 0x32

    .line 297
    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    const/4 v0, -0x1

    .line 298
    iput v0, v6, Lrm/rfidlib/RMLib;->writeType:I

    .line 299
    iput-boolean v1, v6, Lrm/rfidlib/RMLib;->write:Z

    const/4 v2, 0x6

    .line 300
    iput v2, v6, Lrm/rfidlib/RMLib;->CmdType:I

    .line 302
    iget-object v7, v6, Lrm/rfidlib/RMLib;->serialHelper:Landroid/rmapi/RmMoudleApi;

    iget-object v13, v6, Lrm/rfidlib/RMLib;->callbackListener:Landroid/rmapi/listener/CallbackListener;

    move-object v8, p1

    move/from16 v9, p6

    move/from16 v10, p7

    move/from16 v11, p8

    move-object/from16 v12, p9

    invoke-virtual/range {v7 .. v13}, Landroid/rmapi/RmMoudleApi;->HSURM_WRITEISO_TAG(Ljava/lang/String;IIILjava/lang/String;Landroid/rmapi/listener/CallbackListener;)V

    .line 303
    :goto_2
    iget v2, v6, Lrm/rfidlib/RMLib;->writeType:I

    if-gez v2, :cond_5

    const-wide/16 v2, 0x1

    .line 305
    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_2

    .line 307
    :cond_5
    iget-boolean v2, v6, Lrm/rfidlib/RMLib;->write:Z

    .line 308
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "writeTag: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, v6, Lrm/rfidlib/RMLib;->write:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "UHFSDK"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    iput-boolean v1, v6, Lrm/rfidlib/RMLib;->write:Z

    .line 310
    iput v0, v6, Lrm/rfidlib/RMLib;->writeType:I

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, ""

    move-object p1, p0

    move/from16 p2, v0

    move/from16 p3, v1

    move/from16 p4, v3

    move-object/from16 p5, v5

    move/from16 p6, v4

    .line 311
    invoke-virtual/range {p1 .. p6}, Lrm/rfidlib/RMLib;->filterSet(IIILjava/lang/String;I)Z

    return v2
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
