.class public Lcom/idata/peripheral/ble/BluetoothPeripheral;
.super Ljava/lang/Object;
.source "BluetoothPeripheral.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/idata/peripheral/ble/BluetoothPeripheral$InternalCallback;
    }
.end annotation


# static fields
.field private static final AVG_REQUEST_CONNECTION_PRIORITY_DURATION:J = 0x1f4L

.field private static final CCC_DESCRIPTOR_UUID:Ljava/util/UUID;

.field private static final CONNECTION_TIMEOUT_IN_MS:I = 0x88b8

.field private static final DEFAULT_MTU:I = 0x17

.field private static final DELAY_AFTER_BOND_LOST:J = 0x3e8L

.field private static final DIRECT_CONNECTION_DELAY_IN_MS:I = 0x64

.field private static final IDLE:I = 0x0

.field public static final MAX_MTU:I = 0x205

.field private static final MAX_TRIES:I = 0x2

.field private static final NO_VALID_CHARACTERISTIC_PROVIDED:Ljava/lang/String; = "no valid characteristic provided"

.field private static final NO_VALID_CHARACTERISTIC_UUID_PROVIDED:Ljava/lang/String; = "no valid characteristic UUID provided"

.field private static final NO_VALID_DESCRIPTOR_PROVIDED:Ljava/lang/String; = "no valid descriptor provided"

.field private static final NO_VALID_DEVICE_PROVIDED:Ljava/lang/String; = "no valid device provided"

.field private static final NO_VALID_PERIPHERAL_CALLBACK_PROVIDED:Ljava/lang/String; = "no valid peripheral callback provided"

.field private static final NO_VALID_PRIORITY_PROVIDED:Ljava/lang/String; = "no valid priority provided"

.field private static final NO_VALID_SERVICE_UUID_PROVIDED:Ljava/lang/String; = "no valid service UUID provided"

.field private static final NO_VALID_VALUE_PROVIDED:Ljava/lang/String; = "no valid value provided"

.field private static final NO_VALID_WRITE_TYPE_PROVIDED:Ljava/lang/String; = "no valid writeType provided"

.field private static final PAIRING_VARIANT_CONSENT:I = 0x3

.field private static final PAIRING_VARIANT_DISPLAY_PASSKEY:I = 0x4

.field private static final PAIRING_VARIANT_DISPLAY_PIN:I = 0x5

.field private static final PAIRING_VARIANT_OOB_CONSENT:I = 0x6

.field private static final PAIRING_VARIANT_PASSKEY:I = 0x1

.field private static final PAIRING_VARIANT_PASSKEY_CONFIRMATION:I = 0x2

.field private static final PAIRING_VARIANT_PIN:I = 0x0

.field private static final PERIPHERAL_NOT_CONNECTED:Ljava/lang/String; = "peripheral not connected"

.field private static final REQUEST_MTU_COMMAND:I = 0x1

.field private static final SET_PHY_TYPE_COMMAND:I = 0x2

.field private static final TAG:Ljava/lang/String;

.field private static final TIMEOUT_THRESHOLD_DEFAULT:I = 0x61a8

.field private static final TIMEOUT_THRESHOLD_SAMSUNG:I = 0x1194

.field private static final VALUE_BYTE_ARRAY_IS_EMPTY:Ljava/lang/String; = "value byte array is empty"

.field private static final VALUE_BYTE_ARRAY_IS_TOO_LONG:Ljava/lang/String; = "value byte array is too long"


# instance fields
.field private volatile bluetoothGatt:Landroid/bluetooth/BluetoothGatt;

.field private final bluetoothGattCallback:Landroid/bluetooth/BluetoothGattCallback;

.field private bondLost:Z

.field private final bondStateReceiver:Landroid/content/BroadcastReceiver;

.field private cachedName:Ljava/lang/String;

.field private final callbackHandler:Landroid/os/Handler;

.field private final commandQueue:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private volatile commandQueueBusy:Z

.field private connectTimestamp:J

.field private final context:Landroid/content/Context;

.field private currentCommand:I

.field private currentMtu:I

.field private currentWriteBytes:[B

.field private device:Landroid/bluetooth/BluetoothDevice;

.field private discoverServicesRunnable:Ljava/lang/Runnable;

.field private discoveryStarted:Z

.field private isRetrying:Z

.field private final listener:Lcom/idata/peripheral/ble/BluetoothPeripheral$InternalCallback;

.field private final mainHandler:Landroid/os/Handler;

.field private manuallyBonding:Z

.field private final notifyingCharacteristics:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/bluetooth/BluetoothGattCharacteristic;",
            ">;"
        }
    .end annotation
.end field

.field private nrTries:I

.field private final pairingRequestBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field protected peripheralCallback:Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;

.field private volatile peripheralInitiatedBonding:Z

.field private volatile state:I

.field private timeoutRunnable:Ljava/lang/Runnable;

.field private final transport:Lcom/idata/peripheral/ble/Transport;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 79
    const-class v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string v0, "00002902-0000-1000-8000-00805f9b34fb"

    .line 80
    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->CCC_DESCRIPTOR_UUID:Ljava/util/UUID;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/bluetooth/BluetoothDevice;Lcom/idata/peripheral/ble/BluetoothPeripheral$InternalCallback;Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;Landroid/os/Handler;Lcom/idata/peripheral/ble/Transport;)V
    .locals 3

    .line 711
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 134
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->commandQueue:Ljava/util/Queue;

    const-string v0, ""

    .line 136
    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->cachedName:Ljava/lang/String;

    const/4 v0, 0x0

    new-array v1, v0, [B

    .line 137
    iput-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->currentWriteBytes:[B

    .line 138
    iput v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->currentCommand:I

    .line 139
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->notifyingCharacteristics:Ljava/util/Set;

    .line 140
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->mainHandler:Landroid/os/Handler;

    .line 144
    iput-boolean v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->commandQueueBusy:Z

    .line 146
    iput-boolean v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bondLost:Z

    .line 147
    iput-boolean v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->manuallyBonding:Z

    .line 148
    iput-boolean v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->peripheralInitiatedBonding:Z

    .line 149
    iput-boolean v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->discoveryStarted:Z

    .line 150
    iput v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->state:I

    const/16 v0, 0x17

    .line 153
    iput v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->currentMtu:I

    .line 159
    new-instance v0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1;

    invoke-direct {v0, p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral$1;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGattCallback:Landroid/bluetooth/BluetoothGattCallback;

    .line 552
    new-instance v0, Lcom/idata/peripheral/ble/BluetoothPeripheral$4;

    invoke-direct {v0, p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral$4;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bondStateReceiver:Landroid/content/BroadcastReceiver;

    .line 679
    new-instance v0, Lcom/idata/peripheral/ble/BluetoothPeripheral$11;

    invoke-direct {v0, p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral$11;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->pairingRequestBroadcastReceiver:Landroid/content/BroadcastReceiver;

    const-string v0, "no valid context provided"

    .line 712
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->context:Landroid/content/Context;

    const-string p1, "no valid device provided"

    .line 713
    invoke-static {p2, p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothDevice;

    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->device:Landroid/bluetooth/BluetoothDevice;

    const-string p1, "no valid listener provided"

    .line 714
    invoke-static {p3, p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/idata/peripheral/ble/BluetoothPeripheral$InternalCallback;

    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->listener:Lcom/idata/peripheral/ble/BluetoothPeripheral$InternalCallback;

    const-string p1, "no valid peripheral callback provided"

    .line 715
    invoke-static {p4, p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;

    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->peripheralCallback:Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;

    const-string p1, "no valid callback handler provided"

    .line 716
    invoke-static {p5, p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->callbackHandler:Landroid/os/Handler;

    const-string p1, "no valid transport provided"

    .line 717
    invoke-static {p6, p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/idata/peripheral/ble/Transport;

    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->transport:Lcom/idata/peripheral/ble/Transport;

    return-void
.end method

.method static synthetic access$000(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V
    .locals 0

    .line 77
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->cancelConnectionTimer()V

    return-void
.end method

.method static synthetic access$100(Lcom/idata/peripheral/ble/BluetoothPeripheral;)I
    .locals 0

    .line 77
    iget p0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->state:I

    return p0
.end method

.method static synthetic access$1000()Ljava/util/UUID;
    .locals 1

    .line 77
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->CCC_DESCRIPTOR_UUID:Ljava/util/UUID;

    return-object v0
.end method

.method static synthetic access$102(Lcom/idata/peripheral/ble/BluetoothPeripheral;I)I
    .locals 0

    .line 77
    iput p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->state:I

    return p1
.end method

.method static synthetic access$1100(Lcom/idata/peripheral/ble/BluetoothPeripheral;)Ljava/util/Set;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->notifyingCharacteristics:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V
    .locals 0

    .line 77
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->completedCommand()V

    return-void
.end method

.method static synthetic access$1302(Lcom/idata/peripheral/ble/BluetoothPeripheral;I)I
    .locals 0

    .line 77
    iput p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->currentMtu:I

    return p1
.end method

.method static synthetic access$1400(Lcom/idata/peripheral/ble/BluetoothPeripheral;)I
    .locals 0

    .line 77
    iget p0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->currentCommand:I

    return p0
.end method

.method static synthetic access$1402(Lcom/idata/peripheral/ble/BluetoothPeripheral;I)I
    .locals 0

    .line 77
    iput p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->currentCommand:I

    return p1
.end method

.method static synthetic access$1500(Lcom/idata/peripheral/ble/BluetoothPeripheral;)Ljava/util/Queue;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->commandQueue:Ljava/util/Queue;

    return-object p0
.end method

.method static synthetic access$1602(Lcom/idata/peripheral/ble/BluetoothPeripheral;Z)Z
    .locals 0

    .line 77
    iput-boolean p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->commandQueueBusy:Z

    return p1
.end method

.method static synthetic access$1700(Lcom/idata/peripheral/ble/BluetoothPeripheral;J)V
    .locals 0

    .line 77
    invoke-direct {p0, p1, p2}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->delayedDiscoverServices(J)V

    return-void
.end method

.method static synthetic access$1800(Lcom/idata/peripheral/ble/BluetoothPeripheral;)Landroid/bluetooth/BluetoothGatt;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    return-object p0
.end method

.method static synthetic access$1902(Lcom/idata/peripheral/ble/BluetoothPeripheral;Z)Z
    .locals 0

    .line 77
    iput-boolean p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->discoveryStarted:Z

    return p1
.end method

.method static synthetic access$200(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V
    .locals 0

    .line 77
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->successfullyConnected()V

    return-void
.end method

.method static synthetic access$2002(Lcom/idata/peripheral/ble/BluetoothPeripheral;Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->discoverServicesRunnable:Ljava/lang/Runnable;

    return-object p1
.end method

.method static synthetic access$2100(Lcom/idata/peripheral/ble/BluetoothPeripheral;ZLcom/idata/peripheral/ble/HciStatus;)V
    .locals 0

    .line 77
    invoke-direct {p0, p1, p2}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->completeDisconnect(ZLcom/idata/peripheral/ble/HciStatus;)V

    return-void
.end method

.method static synthetic access$2200(Lcom/idata/peripheral/ble/BluetoothPeripheral;II)V
    .locals 0

    .line 77
    invoke-direct {p0, p1, p2}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->handleBondStateChange(II)V

    return-void
.end method

.method static synthetic access$2300(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V
    .locals 0

    .line 77
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->retryCommand()V

    return-void
.end method

.method static synthetic access$2400(Lcom/idata/peripheral/ble/BluetoothPeripheral;I)Ljava/lang/String;
    .locals 0

    .line 77
    invoke-direct {p0, p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->pairingVariantToString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2502(Lcom/idata/peripheral/ble/BluetoothPeripheral;Z)Z
    .locals 0

    .line 77
    iput-boolean p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->manuallyBonding:Z

    return p1
.end method

.method static synthetic access$2600(Lcom/idata/peripheral/ble/BluetoothPeripheral;)Landroid/bluetooth/BluetoothDevice;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->device:Landroid/bluetooth/BluetoothDevice;

    return-object p0
.end method

.method static synthetic access$2708(Lcom/idata/peripheral/ble/BluetoothPeripheral;)I
    .locals 2

    .line 77
    iget v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->nrTries:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->nrTries:I

    return v0
.end method

.method static synthetic access$2800(Lcom/idata/peripheral/ble/BluetoothPeripheral;)Landroid/bluetooth/BluetoothGattCallback;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGattCallback:Landroid/bluetooth/BluetoothGattCallback;

    return-object p0
.end method

.method static synthetic access$2900(Lcom/idata/peripheral/ble/BluetoothPeripheral;)Z
    .locals 0

    .line 77
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->isConnected()Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/idata/peripheral/ble/BluetoothPeripheral;I)V
    .locals 0

    .line 77
    invoke-direct {p0, p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->successfullyDisconnected(I)V

    return-void
.end method

.method static synthetic access$3000(Lcom/idata/peripheral/ble/BluetoothPeripheral;[BLcom/idata/peripheral/ble/WriteType;)Z
    .locals 0

    .line 77
    invoke-direct {p0, p1, p2}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->willCauseLongWrite([BLcom/idata/peripheral/ble/WriteType;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$3100(Lcom/idata/peripheral/ble/BluetoothPeripheral;)Z
    .locals 0

    .line 77
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->notConnected()Z

    move-result p0

    return p0
.end method

.method static synthetic access$3200(Lcom/idata/peripheral/ble/BluetoothPeripheral;Landroid/bluetooth/BluetoothGattCharacteristic;)V
    .locals 0

    .line 77
    invoke-direct {p0, p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->adjustWriteTypeIfNeeded(Landroid/bluetooth/BluetoothGattCharacteristic;)V

    return-void
.end method

.method static synthetic access$3300(Lcom/idata/peripheral/ble/BluetoothPeripheral;)Landroid/os/Handler;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->mainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$3402(Lcom/idata/peripheral/ble/BluetoothPeripheral;Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->timeoutRunnable:Ljava/lang/Runnable;

    return-object p1
.end method

.method static synthetic access$400()Ljava/lang/String;
    .locals 1

    .line 77
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$500(Lcom/idata/peripheral/ble/BluetoothPeripheral;)Lcom/idata/peripheral/ble/BluetoothPeripheral$InternalCallback;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->listener:Lcom/idata/peripheral/ble/BluetoothPeripheral$InternalCallback;

    return-object p0
.end method

.method static synthetic access$600(Lcom/idata/peripheral/ble/BluetoothPeripheral;Lcom/idata/peripheral/ble/HciStatus;II)V
    .locals 0

    .line 77
    invoke-direct {p0, p1, p2, p3}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->connectionStateChangeUnsuccessful(Lcom/idata/peripheral/ble/HciStatus;II)V

    return-void
.end method

.method static synthetic access$700(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V
    .locals 0

    .line 77
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->disconnect()V

    return-void
.end method

.method static synthetic access$800(Lcom/idata/peripheral/ble/BluetoothPeripheral;)Landroid/os/Handler;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->callbackHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$900(Lcom/idata/peripheral/ble/BluetoothPeripheral;)[B
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->currentWriteBytes:[B

    return-object p0
.end method

.method static synthetic access$902(Lcom/idata/peripheral/ble/BluetoothPeripheral;[B)[B
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->currentWriteBytes:[B

    return-object p1
.end method

.method private adjustWriteTypeIfNeeded(Landroid/bluetooth/BluetoothGattCharacteristic;)V
    .locals 2

    .line 1440
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-ge v0, v1, :cond_0

    const/4 v0, 0x2

    .line 1443
    invoke-virtual {p1, v0}, Landroid/bluetooth/BluetoothGattCharacteristic;->setWriteType(I)V

    :cond_0
    return-void
.end method

.method private cancelConnectionTimer()V
    .locals 2

    .line 1969
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->timeoutRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 1970
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 1971
    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->timeoutRunnable:Ljava/lang/Runnable;

    :cond_0
    return-void
.end method

.method private cancelPendingServiceDiscovery()V
    .locals 2

    .line 546
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->discoverServicesRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 547
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 548
    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->discoverServicesRunnable:Ljava/lang/Runnable;

    :cond_0
    return-void
.end method

.method private completeDisconnect(ZLcom/idata/peripheral/ble/HciStatus;)V
    .locals 3

    .line 888
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    if-eqz v0, :cond_0

    .line 889
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGatt;->close()V

    const/4 v0, 0x0

    .line 890
    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    .line 892
    :cond_0
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->commandQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->clear()V

    const/4 v0, 0x0

    .line 893
    iput-boolean v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->commandQueueBusy:Z

    .line 894
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->notifyingCharacteristics:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    const/16 v1, 0x17

    .line 895
    iput v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->currentMtu:I

    .line 896
    iput v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->currentCommand:I

    .line 897
    iput-boolean v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->manuallyBonding:Z

    .line 898
    iput-boolean v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->peripheralInitiatedBonding:Z

    .line 899
    iput-boolean v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->discoveryStarted:Z

    .line 901
    :try_start_0
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bondStateReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 902
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->pairingRequestBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 906
    :catch_0
    iput-boolean v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bondLost:Z

    if-eqz p1, :cond_1

    .line 908
    iget-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->listener:Lcom/idata/peripheral/ble/BluetoothPeripheral$InternalCallback;

    invoke-interface {p1, p0, p2}, Lcom/idata/peripheral/ble/BluetoothPeripheral$InternalCallback;->disconnected(Lcom/idata/peripheral/ble/BluetoothPeripheral;Lcom/idata/peripheral/ble/HciStatus;)V

    :cond_1
    return-void
.end method

.method private completedCommand()V
    .locals 2

    const/4 v0, 0x0

    .line 1671
    iput-boolean v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->isRetrying:Z

    .line 1672
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->commandQueue:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    .line 1673
    iput-boolean v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->commandQueueBusy:Z

    .line 1674
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->nextCommand()V

    return-void
.end method

.method private connectGattCompat(Landroid/bluetooth/BluetoothGattCallback;Landroid/bluetooth/BluetoothDevice;Z)Landroid/bluetooth/BluetoothGatt;
    .locals 9

    .line 1872
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_0

    .line 1873
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->transport:Lcom/idata/peripheral/ble/Transport;

    iget v1, v1, Lcom/idata/peripheral/ble/Transport;->value:I

    invoke-virtual {p2, v0, p3, p1, v1}, Landroid/bluetooth/BluetoothDevice;->connectGatt(Landroid/content/Context;ZLandroid/bluetooth/BluetoothGattCallback;I)Landroid/bluetooth/BluetoothGatt;

    move-result-object p1

    return-object p1

    .line 1877
    :cond_0
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "connectGatt"

    const/4 v2, 0x4

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    const-class v4, Landroid/bluetooth/BluetoothGattCallback;

    const/4 v7, 0x2

    aput-object v4, v3, v7

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x3

    aput-object v4, v3, v8

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_2

    :try_start_1
    new-array v1, v2, [Ljava/lang/Object;

    .line 1879
    iget-object v2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->context:Landroid/content/Context;

    aput-object v2, v1, v5

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v1, v6

    aput-object p1, v1, v7

    iget-object v2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->transport:Lcom/idata/peripheral/ble/Transport;

    iget v2, v2, Lcom/idata/peripheral/ble/Transport;->value:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v8

    invoke-virtual {v0, p2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothGatt;
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_2

    return-object v0

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    .line 1881
    :goto_0
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/ReflectiveOperationException;->printStackTrace()V
    :try_end_2
    .catch Ljava/lang/NoSuchMethodException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    :catch_2
    move-exception v0

    .line 1884
    invoke-virtual {v0}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    .line 1888
    :goto_1
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->context:Landroid/content/Context;

    invoke-virtual {p2, v0, p3, p1}, Landroid/bluetooth/BluetoothDevice;->connectGatt(Landroid/content/Context;ZLandroid/bluetooth/BluetoothGattCallback;)Landroid/bluetooth/BluetoothGatt;

    move-result-object p1

    return-object p1
.end method

.method private connectGattHelper(Landroid/bluetooth/BluetoothDevice;ZLandroid/bluetooth/BluetoothGattCallback;)Landroid/bluetooth/BluetoothGatt;
    .locals 3

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 1832
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-ge v0, v1, :cond_5

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 p2, 0x1

    .line 1837
    :try_start_0
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getIBluetoothManager()Ljava/lang/Object;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getIBluetoothGatt(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    .line 1840
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string v1, "could not get iBluetoothGatt object"

    invoke-static {v0, v1}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1841
    invoke-direct {p0, p3, p1, p2}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->connectGattCompat(Landroid/bluetooth/BluetoothGattCallback;Landroid/bluetooth/BluetoothDevice;Z)Landroid/bluetooth/BluetoothGatt;

    move-result-object p1

    return-object p1

    .line 1844
    :cond_2
    invoke-direct {p0, v0, p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->createBluetoothGatt(Ljava/lang/Object;Landroid/bluetooth/BluetoothDevice;)Landroid/bluetooth/BluetoothGatt;

    move-result-object v0

    if-nez v0, :cond_3

    .line 1847
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string v1, "could not create BluetoothGatt object"

    invoke-static {v0, v1}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1848
    invoke-direct {p0, p3, p1, p2}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->connectGattCompat(Landroid/bluetooth/BluetoothGattCallback;Landroid/bluetooth/BluetoothDevice;Z)Landroid/bluetooth/BluetoothGatt;

    move-result-object p1

    return-object p1

    .line 1851
    :cond_3
    invoke-direct {p0, p1, v0, p3, p2}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->connectUsingReflection(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCallback;Z)Z

    move-result v1

    if-nez v1, :cond_4

    .line 1854
    sget-object v1, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string v2, "connection using reflection failed, closing gatt"

    invoke-static {v1, v2}, Lcom/idata/peripheral/ble/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1855
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGatt;->close()V
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_4
    return-object v0

    .line 1865
    :catch_0
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string v1, "error during reflection"

    invoke-static {v0, v1}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1866
    invoke-direct {p0, p3, p1, p2}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->connectGattCompat(Landroid/bluetooth/BluetoothGattCallback;Landroid/bluetooth/BluetoothDevice;Z)Landroid/bluetooth/BluetoothGatt;

    move-result-object p1

    return-object p1

    .line 1833
    :cond_5
    :goto_0
    invoke-direct {p0, p3, p1, p2}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->connectGattCompat(Landroid/bluetooth/BluetoothGattCallback;Landroid/bluetooth/BluetoothDevice;Z)Landroid/bluetooth/BluetoothGatt;

    move-result-object p1

    return-object p1
.end method

.method private connectUsingReflection(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCallback;Z)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;,
            Ljava/lang/reflect/InvocationTargetException;,
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/NoSuchFieldException;
        }
    .end annotation

    .line 1894
    invoke-direct {p0, p2, p4}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->setAutoConnectValue(Landroid/bluetooth/BluetoothGatt;Z)V

    .line 1895
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const/4 p4, 0x2

    new-array v0, p4, [Ljava/lang/Class;

    const-class v1, Ljava/lang/Boolean;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-class v1, Landroid/bluetooth/BluetoothGattCallback;

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string v1, "connect"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 1896
    invoke-virtual {p1, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array p4, p4, [Ljava/lang/Object;

    .line 1897
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    aput-object v0, p4, v2

    aput-object p3, p4, v3

    invoke-virtual {p1, p2, p4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method private connectionStateChangeUnsuccessful(Lcom/idata/peripheral/ble/HciStatus;II)V
    .locals 5

    .line 518
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->cancelPendingServiceDiscovery()V

    .line 519
    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getServices()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    const/4 v2, 0x0

    if-ne p2, v1, :cond_2

    .line 523
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p2

    iget-wide v3, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->connectTimestamp:J

    sub-long/2addr p2, v3

    .line 524
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getTimoutThreshold()I

    move-result v0

    int-to-long v3, v0

    cmp-long p2, p2, v3

    if-lez p2, :cond_0

    move p2, v1

    goto :goto_0

    :cond_0
    move p2, v2

    .line 525
    :goto_0
    sget-object p3, Lcom/idata/peripheral/ble/HciStatus;->ERROR:Lcom/idata/peripheral/ble/HciStatus;

    if-ne p1, p3, :cond_1

    if-eqz p2, :cond_1

    sget-object p1, Lcom/idata/peripheral/ble/HciStatus;->CONNECTION_FAILED_ESTABLISHMENT:Lcom/idata/peripheral/ble/HciStatus;

    .line 526
    :cond_1
    sget-object p2, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    new-array p3, v1, [Ljava/lang/Object;

    aput-object p1, p3, v2

    const-string v0, "connection failed with status \'%s\'"

    invoke-static {p2, v0, p3}, Lcom/idata/peripheral/ble/Logger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 527
    invoke-direct {p0, v2, p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->completeDisconnect(ZLcom/idata/peripheral/ble/HciStatus;)V

    .line 528
    iget-object p2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->listener:Lcom/idata/peripheral/ble/BluetoothPeripheral$InternalCallback;

    invoke-interface {p2, p0, p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral$InternalCallback;->connectFailed(Lcom/idata/peripheral/ble/BluetoothPeripheral;Lcom/idata/peripheral/ble/HciStatus;)V

    goto :goto_2

    :cond_2
    const/4 v3, 0x3

    const/4 v4, 0x2

    if-ne p2, v4, :cond_3

    if-nez p3, :cond_3

    if-nez v0, :cond_3

    .line 531
    sget-object p2, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    new-array p3, v3, [Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getName()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p3, v2

    aput-object p1, p3, v1

    iget v0, p1, Lcom/idata/peripheral/ble/HciStatus;->value:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p3, v4

    const-string v0, "peripheral \'%s\' disconnected with status \'%s\' (%d) before completing service discovery"

    invoke-static {p2, v0, p3}, Lcom/idata/peripheral/ble/Logger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 532
    invoke-direct {p0, v2, p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->completeDisconnect(ZLcom/idata/peripheral/ble/HciStatus;)V

    .line 533
    iget-object p2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->listener:Lcom/idata/peripheral/ble/BluetoothPeripheral$InternalCallback;

    invoke-interface {p2, p0, p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral$InternalCallback;->connectFailed(Lcom/idata/peripheral/ble/BluetoothPeripheral;Lcom/idata/peripheral/ble/HciStatus;)V

    goto :goto_2

    :cond_3
    if-nez p3, :cond_4

    .line 537
    sget-object p2, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    new-array p3, v3, [Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getName()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p3, v2

    aput-object p1, p3, v1

    iget v0, p1, Lcom/idata/peripheral/ble/HciStatus;->value:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p3, v4

    const-string v0, "peripheral \'%s\' disconnected with status \'%s\' (%d)"

    invoke-static {p2, v0, p3}, Lcom/idata/peripheral/ble/Logger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1

    .line 539
    :cond_4
    sget-object p2, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    new-array p3, v3, [Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getName()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p3, v2

    aput-object p1, p3, v1

    iget v0, p1, Lcom/idata/peripheral/ble/HciStatus;->value:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p3, v4

    const-string v0, "unexpected connection state change for \'%s\' status \'%s\' (%d)"

    invoke-static {p2, v0, p3}, Lcom/idata/peripheral/ble/Logger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 541
    :goto_1
    invoke-direct {p0, v1, p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->completeDisconnect(ZLcom/idata/peripheral/ble/HciStatus;)V

    :goto_2
    return-void
.end method

.method private createBluetoothGatt(Ljava/lang/Object;Landroid/bluetooth/BluetoothDevice;)Landroid/bluetooth/BluetoothGatt;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/reflect/InvocationTargetException;,
            Ljava/lang/InstantiationException;
        }
    .end annotation

    .line 1902
    const-class v0, Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    const/4 v2, 0x1

    .line 1903
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 1904
    invoke-virtual {v0}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v3

    array-length v3, v3

    const/4 v4, 0x2

    const/4 v5, 0x3

    const/4 v6, 0x4

    if-ne v3, v6, :cond_0

    new-array v3, v6, [Ljava/lang/Object;

    .line 1905
    iget-object v6, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->context:Landroid/content/Context;

    aput-object v6, v3, v1

    aput-object p1, v3, v2

    aput-object p2, v3, v4

    iget-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->transport:Lcom/idata/peripheral/ble/Transport;

    iget p1, p1, Lcom/idata/peripheral/ble/Transport;->value:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v3, v5

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothGatt;

    return-object p1

    :cond_0
    new-array v3, v5, [Ljava/lang/Object;

    .line 1907
    iget-object v5, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->context:Landroid/content/Context;

    aput-object v5, v3, v1

    aput-object p1, v3, v2

    aput-object p2, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothGatt;

    return-object p1
.end method

.method private delayedDiscoverServices(J)V
    .locals 2

    .line 460
    new-instance v0, Lcom/idata/peripheral/ble/BluetoothPeripheral$2;

    invoke-direct {v0, p0, p1, p2}, Lcom/idata/peripheral/ble/BluetoothPeripheral$2;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;J)V

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->discoverServicesRunnable:Ljava/lang/Runnable;

    .line 473
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private disconnect()V
    .locals 4

    .line 861
    iget v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->state:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->state:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 874
    :cond_0
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->listener:Lcom/idata/peripheral/ble/BluetoothPeripheral$InternalCallback;

    sget-object v1, Lcom/idata/peripheral/ble/HciStatus;->SUCCESS:Lcom/idata/peripheral/ble/HciStatus;

    invoke-interface {v0, p0, v1}, Lcom/idata/peripheral/ble/BluetoothPeripheral$InternalCallback;->disconnected(Lcom/idata/peripheral/ble/BluetoothPeripheral;Lcom/idata/peripheral/ble/HciStatus;)V

    goto :goto_1

    .line 862
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGattCallback:Landroid/bluetooth/BluetoothGattCallback;

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    sget-object v2, Lcom/idata/peripheral/ble/HciStatus;->SUCCESS:Lcom/idata/peripheral/ble/HciStatus;

    iget v2, v2, Lcom/idata/peripheral/ble/HciStatus;->value:I

    const/4 v3, 0x3

    invoke-virtual {v0, v1, v2, v3}, Landroid/bluetooth/BluetoothGattCallback;->onConnectionStateChange(Landroid/bluetooth/BluetoothGatt;II)V

    .line 863
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/idata/peripheral/ble/BluetoothPeripheral$14;

    invoke-direct {v1, p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral$14;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_1
    return-void
.end method

.method private doesNotSupportReading(Landroid/bluetooth/BluetoothGattCharacteristic;)Z
    .locals 0

    .line 1159
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I

    move-result p1

    and-int/lit8 p1, p1, 0x2

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private doesNotSupportWriteType(Landroid/bluetooth/BluetoothGattCharacteristic;Lcom/idata/peripheral/ble/WriteType;)Z
    .locals 0

    .line 1265
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I

    move-result p1

    iget p2, p2, Lcom/idata/peripheral/ble/WriteType;->property:I

    and-int/2addr p1, p2

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private enqueue(Ljava/lang/Runnable;)Z
    .locals 2

    .line 1658
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->commandQueue:Ljava/util/Queue;

    invoke-interface {v0, p1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1660
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->nextCommand()V

    goto :goto_0

    .line 1662
    :cond_0
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string v1, "could not enqueue command"

    invoke-static {v0, v1}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return p1
.end method

.method private getIBluetoothGatt(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;,
            Ljava/lang/reflect/InvocationTargetException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 1918
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getBluetoothGatt"

    invoke-direct {p0, v0, v1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getMethodFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    .line 1919
    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method private getIBluetoothManager()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;,
            Ljava/lang/reflect/InvocationTargetException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 1924
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 1930
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getBluetoothManager"

    invoke-direct {p0, v1, v2}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getMethodFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    .line 1931
    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private getMethodFromClass(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Class;

    .line 1935
    invoke-virtual {p1, p2, v0}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    const/4 p2, 0x1

    .line 1936
    invoke-virtual {p1, p2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    return-object p1
.end method

.method private getServiceDiscoveryDelay(Lcom/idata/peripheral/ble/BondState;)J
    .locals 5

    .line 478
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const-wide/16 v1, 0x0

    const/16 v3, 0x18

    if-gt v0, v3, :cond_0

    const-wide/16 v3, 0x3e8

    goto :goto_0

    :cond_0
    move-wide v3, v1

    .line 485
    :goto_0
    sget-object v0, Lcom/idata/peripheral/ble/BondState;->BONDED:Lcom/idata/peripheral/ble/BondState;

    if-ne p1, v0, :cond_1

    move-wide v1, v3

    :cond_1
    return-wide v1
.end method

.method private getTimoutThreshold()I
    .locals 2

    .line 1976
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const-string v1, "samsung"

    .line 1977
    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1194

    return v0

    :cond_0
    const/16 v0, 0x61a8

    return v0
.end method

.method private handleBondStateChange(II)V
    .locals 3

    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_1

    .line 583
    :pswitch_0
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    new-array p2, v0, [Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getName()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p2, v2

    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p2, v1

    const-string v0, "bonded with \'%s\' (%s)"

    invoke-static {p1, v0, p2}, Lcom/idata/peripheral/ble/Logger;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 584
    iget-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->callbackHandler:Landroid/os/Handler;

    new-instance p2, Lcom/idata/peripheral/ble/BluetoothPeripheral$6;

    invoke-direct {p2, p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral$6;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 592
    iget-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    if-nez p1, :cond_0

    .line 594
    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->connect()V

    return-void

    .line 600
    :cond_0
    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getServices()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->discoveryStarted:Z

    if-nez p1, :cond_1

    const-wide/16 p1, 0x0

    .line 601
    invoke-direct {p0, p1, p2}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->delayedDiscoverServices(J)V

    .line 605
    :cond_1
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1a

    if-ge p1, p2, :cond_2

    .line 606
    iget-boolean p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->commandQueueBusy:Z

    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->manuallyBonding:Z

    if-nez p1, :cond_2

    .line 607
    iget-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->mainHandler:Landroid/os/Handler;

    new-instance p2, Lcom/idata/peripheral/ble/BluetoothPeripheral$7;

    invoke-direct {p2, p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral$7;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    const-wide/16 v0, 0x32

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 618
    :cond_2
    iget-boolean p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->manuallyBonding:Z

    if-eqz p1, :cond_3

    .line 619
    iput-boolean v2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->manuallyBonding:Z

    .line 620
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->completedCommand()V

    .line 624
    :cond_3
    iget-boolean p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->peripheralInitiatedBonding:Z

    if-eqz p1, :cond_5

    .line 625
    iput-boolean v2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->peripheralInitiatedBonding:Z

    .line 626
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->nextCommand()V

    goto :goto_1

    .line 574
    :pswitch_1
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    new-array p2, v0, [Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getName()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p2, v2

    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p2, v1

    const-string v0, "starting bonding with \'%s\' (%s)"

    invoke-static {p1, v0, p2}, Lcom/idata/peripheral/ble/Logger;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 575
    iget-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->callbackHandler:Landroid/os/Handler;

    new-instance p2, Lcom/idata/peripheral/ble/BluetoothPeripheral$5;

    invoke-direct {p2, p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral$5;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_1

    :pswitch_2
    const/16 p1, 0xb

    if-ne p2, p1, :cond_4

    .line 632
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    new-array p2, v1, [Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getName()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p2, v2

    const-string v0, "bonding failed for \'%s\', disconnecting device"

    invoke-static {p1, v0, p2}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 633
    iget-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->callbackHandler:Landroid/os/Handler;

    new-instance p2, Lcom/idata/peripheral/ble/BluetoothPeripheral$8;

    invoke-direct {p2, p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral$8;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 640
    :cond_4
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    new-array p2, v1, [Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getName()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p2, v2

    const-string v0, "bond lost for \'%s\'"

    invoke-static {p1, v0, p2}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 641
    iput-boolean v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bondLost:Z

    .line 644
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->cancelPendingServiceDiscovery()V

    .line 646
    iget-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->callbackHandler:Landroid/os/Handler;

    new-instance p2, Lcom/idata/peripheral/ble/BluetoothPeripheral$9;

    invoke-direct {p2, p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral$9;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 664
    :goto_0
    iget-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->mainHandler:Landroid/os/Handler;

    new-instance p2, Lcom/idata/peripheral/ble/BluetoothPeripheral$10;

    invoke-direct {p2, p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral$10;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    const-wide/16 v0, 0x64

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_5
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private isConnected()Z
    .locals 2

    .line 1080
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->state:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private nextCommand()V
    .locals 6

    .line 1702
    monitor-enter p0

    .line 1704
    :try_start_0
    iget-boolean v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->commandQueueBusy:Z

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    .line 1707
    :cond_0
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->commandQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    if-nez v0, :cond_1

    .line 1708
    monitor-exit p0

    return-void

    .line 1711
    :cond_1
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_2

    .line 1712
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string v1, "gatt is \'null\' for peripheral \'%s\', clearing command queue"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v2

    invoke-static {v0, v1, v3}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1713
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->commandQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->clear()V

    .line 1714
    iput-boolean v2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->commandQueueBusy:Z

    .line 1715
    monitor-exit p0

    return-void

    .line 1719
    :cond_2
    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getBondState()Lcom/idata/peripheral/ble/BondState;

    move-result-object v1

    sget-object v4, Lcom/idata/peripheral/ble/BondState;->BONDING:Lcom/idata/peripheral/ble/BondState;

    if-ne v1, v4, :cond_3

    .line 1720
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string v1, "bonding is in progress, waiting for bonding to complete"

    invoke-static {v0, v1}, Lcom/idata/peripheral/ble/Logger;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1721
    iput-boolean v3, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->peripheralInitiatedBonding:Z

    .line 1722
    monitor-exit p0

    return-void

    .line 1726
    :cond_3
    iput-boolean v3, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->commandQueueBusy:Z

    .line 1727
    iget-boolean v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->isRetrying:Z

    if-nez v1, :cond_4

    .line 1728
    iput v2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->nrTries:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1734
    :cond_4
    :try_start_1
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1736
    :try_start_2
    sget-object v1, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string v4, "command exception for device \'%s\'"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getName()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v2

    invoke-static {v1, v4, v3}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1737
    sget-object v1, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1738
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->completedCommand()V

    .line 1742
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method private notConnected()Z
    .locals 1

    .line 1084
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->isConnected()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private pairingVariantToString(I)Ljava/lang/String;
    .locals 0

    packed-switch p1, :pswitch_data_0

    const-string p1, "UNKNOWN"

    return-object p1

    :pswitch_0
    const-string p1, "PAIRING_VARIANT_OOB_CONSENT"

    return-object p1

    :pswitch_1
    const-string p1, "PAIRING_VARIANT_DISPLAY_PIN"

    return-object p1

    :pswitch_2
    const-string p1, "PAIRING_VARIANT_DISPLAY_PASSKEY"

    return-object p1

    :pswitch_3
    const-string p1, "PAIRING_VARIANT_CONSENT"

    return-object p1

    :pswitch_4
    const-string p1, "PAIRING_VARIANT_PASSKEY_CONFIRMATION"

    return-object p1

    :pswitch_5
    const-string p1, "PAIRING_VARIANT_PASSKEY"

    return-object p1

    :pswitch_6
    const-string p1, "PAIRING_VARIANT_PIN"

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private registerBondingBroadcastReceivers()V
    .locals 4

    .line 778
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bondStateReceiver:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.bluetooth.device.action.BOND_STATE_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 779
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->pairingRequestBroadcastReceiver:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.bluetooth.device.action.PAIRING_REQUEST"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private retryCommand()V
    .locals 2

    const/4 v0, 0x0

    .line 1681
    iput-boolean v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->commandQueueBusy:Z

    .line 1682
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->commandQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    .line 1684
    iget v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->nrTries:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    .line 1686
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string v1, "max number of tries reached, not retrying operation anymore"

    invoke-static {v0, v1}, Lcom/idata/peripheral/ble/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1687
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->commandQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 1689
    iput-boolean v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->isRetrying:Z

    .line 1692
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->nextCommand()V

    return-void
.end method

.method private setAutoConnectValue(Landroid/bluetooth/BluetoothGatt;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchFieldException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 1941
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "mAutoConnect"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    .line 1942
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 1943
    invoke-virtual {v0, p1, p2}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    return-void
.end method

.method private startConnectionTimer(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V
    .locals 3

    .line 1947
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->cancelConnectionTimer()V

    .line 1948
    new-instance v0, Lcom/idata/peripheral/ble/BluetoothPeripheral$25;

    invoke-direct {v0, p0, p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral$25;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->timeoutRunnable:Ljava/lang/Runnable;

    .line 1965
    iget-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->mainHandler:Landroid/os/Handler;

    const-wide/32 v1, 0x88b8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private successfullyConnected()V
    .locals 7

    .line 447
    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getBondState()Lcom/idata/peripheral/ble/BondState;

    move-result-object v0

    .line 448
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->connectTimestamp:J

    sub-long/2addr v1, v3

    .line 449
    sget-object v3, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getName()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const/4 v5, 0x1

    aput-object v0, v4, v5

    long-to-float v1, v1

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v4, v2

    const-string v1, "connected to \'%s\' (%s) in %.1fs"

    invoke-static {v3, v1, v4}, Lcom/idata/peripheral/ble/Logger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 451
    sget-object v1, Lcom/idata/peripheral/ble/BondState;->NONE:Lcom/idata/peripheral/ble/BondState;

    if-eq v0, v1, :cond_1

    sget-object v1, Lcom/idata/peripheral/ble/BondState;->BONDED:Lcom/idata/peripheral/ble/BondState;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 453
    :cond_0
    sget-object v1, Lcom/idata/peripheral/ble/BondState;->BONDING:Lcom/idata/peripheral/ble/BondState;

    if-ne v0, v1, :cond_2

    .line 455
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string v1, "waiting for bonding to complete"

    invoke-static {v0, v1}, Lcom/idata/peripheral/ble/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 452
    :cond_1
    :goto_0
    invoke-direct {p0, v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getServiceDiscoveryDelay(Lcom/idata/peripheral/ble/BondState;)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->delayedDiscoverServices(J)V

    :cond_2
    :goto_1
    return-void
.end method

.method private successfullyDisconnected(I)V
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1

    const/4 v1, 0x3

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    if-ne p1, v0, :cond_2

    .line 492
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string v1, "cancelling connect attempt"

    invoke-static {p1, v1}, Lcom/idata/peripheral/ble/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 490
    :cond_1
    :goto_0
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const-string v2, "disconnected \'%s\' on request"

    invoke-static {p1, v2, v1}, Lcom/idata/peripheral/ble/Logger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 495
    :cond_2
    :goto_1
    iget-boolean p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bondLost:Z

    if-eqz p1, :cond_3

    .line 496
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string v0, "disconnected because of bond lost"

    invoke-static {p1, v0}, Lcom/idata/peripheral/ble/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 499
    iget-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->callbackHandler:Landroid/os/Handler;

    new-instance v0, Lcom/idata/peripheral/ble/BluetoothPeripheral$3;

    invoke-direct {v0, p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral$3;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    const-wide/16 v1, 0x3e8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_2

    .line 513
    :cond_3
    sget-object p1, Lcom/idata/peripheral/ble/HciStatus;->SUCCESS:Lcom/idata/peripheral/ble/HciStatus;

    invoke-direct {p0, v0, p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->completeDisconnect(ZLcom/idata/peripheral/ble/HciStatus;)V

    :goto_2
    return-void
.end method

.method private willCauseLongWrite([BLcom/idata/peripheral/ble/WriteType;)Z
    .locals 1

    .line 1261
    array-length p1, p1

    iget v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->currentMtu:I

    add-int/lit8 v0, v0, -0x3

    if-le p1, v0, :cond_0

    sget-object p1, Lcom/idata/peripheral/ble/WriteType;->WITH_RESPONSE:Lcom/idata/peripheral/ble/WriteType;

    if-ne p2, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method autoConnect()V
    .locals 6

    .line 759
    iget v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->state:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    .line 764
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v1

    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v2

    const/4 v4, 0x2

    iget-object v5, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->transport:Lcom/idata/peripheral/ble/Transport;

    invoke-virtual {v5}, Lcom/idata/peripheral/ble/Transport;->name()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    const-string v4, "autoConnect to \'%s\' (%s) using transport %s"

    invoke-static {v0, v4, v3}, Lcom/idata/peripheral/ble/Logger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 765
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->registerBondingBroadcastReceivers()V

    .line 766
    iput-boolean v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->discoveryStarted:Z

    .line 767
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->connectTimestamp:J

    .line 768
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->device:Landroid/bluetooth/BluetoothDevice;

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGattCallback:Landroid/bluetooth/BluetoothGattCallback;

    invoke-direct {p0, v0, v2, v1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->connectGattHelper(Landroid/bluetooth/BluetoothDevice;ZLandroid/bluetooth/BluetoothGattCallback;)Landroid/bluetooth/BluetoothGatt;

    move-result-object v0

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    .line 769
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGattCallback:Landroid/bluetooth/BluetoothGattCallback;

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    sget-object v3, Lcom/idata/peripheral/ble/HciStatus;->SUCCESS:Lcom/idata/peripheral/ble/HciStatus;

    iget v3, v3, Lcom/idata/peripheral/ble/HciStatus;->value:I

    invoke-virtual {v0, v1, v3, v2}, Landroid/bluetooth/BluetoothGattCallback;->onConnectionStateChange(Landroid/bluetooth/BluetoothGatt;II)V

    goto :goto_0

    .line 773
    :cond_0
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v1

    const-string v1, "peripheral \'%s\' not yet disconnected, will not connect"

    invoke-static {v0, v1, v2}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public cancelConnection()V
    .locals 4

    .line 824
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    if-nez v0, :cond_0

    .line 825
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string v1, "cannot cancel connection because no connection attempt is made yet"

    invoke-static {v0, v1}, Lcom/idata/peripheral/ble/Logger;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 830
    :cond_0
    iget v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->state:I

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->state:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 835
    :cond_1
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->cancelConnectionTimer()V

    .line 838
    iget v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->state:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 840
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->disconnect()V

    .line 843
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/idata/peripheral/ble/BluetoothPeripheral$13;

    invoke-direct {v1, p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral$13;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    const-wide/16 v2, 0x32

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 851
    :cond_2
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->disconnect()V

    :cond_3
    :goto_0
    return-void
.end method

.method public clearServicesCache()Z
    .locals 4

    .line 1637
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1641
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "refresh"

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1643
    iget-object v2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v1, v0

    goto :goto_0

    .line 1646
    :catch_0
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string v2, "could not invoke refresh method"

    invoke-static {v0, v2}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return v1
.end method

.method connect()V
    .locals 6

    .line 733
    iget v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->state:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 738
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v2

    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v1

    const/4 v4, 0x2

    iget-object v5, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->transport:Lcom/idata/peripheral/ble/Transport;

    invoke-virtual {v5}, Lcom/idata/peripheral/ble/Transport;->name()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    const-string v4, "connect to \'%s\' (%s) using transport %s"

    invoke-static {v0, v4, v3}, Lcom/idata/peripheral/ble/Logger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 739
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->registerBondingBroadcastReceivers()V

    .line 740
    iput-boolean v2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->discoveryStarted:Z

    .line 741
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->connectTimestamp:J

    .line 742
    invoke-direct {p0, p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->startConnectionTimer(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    .line 743
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGattCallback:Landroid/bluetooth/BluetoothGattCallback;

    iget-object v3, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    sget-object v4, Lcom/idata/peripheral/ble/HciStatus;->SUCCESS:Lcom/idata/peripheral/ble/HciStatus;

    iget v4, v4, Lcom/idata/peripheral/ble/HciStatus;->value:I

    invoke-virtual {v0, v3, v4, v1}, Landroid/bluetooth/BluetoothGattCallback;->onConnectionStateChange(Landroid/bluetooth/BluetoothGatt;II)V

    .line 744
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->device:Landroid/bluetooth/BluetoothDevice;

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGattCallback:Landroid/bluetooth/BluetoothGattCallback;

    invoke-direct {p0, v0, v2, v1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->connectGattHelper(Landroid/bluetooth/BluetoothDevice;ZLandroid/bluetooth/BluetoothGattCallback;)Landroid/bluetooth/BluetoothGatt;

    move-result-object v0

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    goto :goto_0

    .line 748
    :cond_0
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const-string v2, "peripheral \'%s\' not yet disconnected, will not connect"

    invoke-static {v0, v2, v1}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method copyOf([B)[B
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    new-array p1, p1, [B

    goto :goto_0

    .line 1992
    :cond_0
    array-length v0, p1

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public createBond()Z
    .locals 4

    .line 794
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    if-nez v0, :cond_0

    .line 796
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const-string v2, "connecting and creating bond with \'%s\'"

    invoke-static {v0, v2, v1}, Lcom/idata/peripheral/ble/Logger;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 797
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->registerBondingBroadcastReceivers()V

    .line 798
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->device:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->createBond()Z

    move-result v0

    return v0

    .line 802
    :cond_0
    new-instance v0, Lcom/idata/peripheral/ble/BluetoothPeripheral$12;

    invoke-direct {v0, p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral$12;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    invoke-direct {p0, v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->enqueue(Ljava/lang/Runnable;)Z

    move-result v0

    return v0
.end method

.method disconnectWhenBluetoothOff()V
    .locals 2

    const/4 v0, 0x0

    .line 879
    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    .line 880
    sget-object v0, Lcom/idata/peripheral/ble/HciStatus;->SUCCESS:Lcom/idata/peripheral/ble/HciStatus;

    const/4 v1, 0x1

    invoke-direct {p0, v1, v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->completeDisconnect(ZLcom/idata/peripheral/ble/HciStatus;)V

    return-void
.end method

.method public getAddress()Ljava/lang/String;
    .locals 1

    .line 919
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->device:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getBondState()Lcom/idata/peripheral/ble/BondState;
    .locals 1

    .line 958
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->device:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getBondState()I

    move-result v0

    invoke-static {v0}, Lcom/idata/peripheral/ble/BondState;->fromValue(I)Lcom/idata/peripheral/ble/BondState;

    move-result-object v0

    return-object v0
.end method

.method public getCharacteristic(Ljava/util/UUID;Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;
    .locals 1

    const-string v0, "no valid service UUID provided"

    .line 1002
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v0, "no valid characteristic UUID provided"

    .line 1003
    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1005
    invoke-virtual {p0, p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getService(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattService;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1007
    invoke-virtual {p1, p2}, Landroid/bluetooth/BluetoothGattService;->getCharacteristic(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getCurrentMtu()I
    .locals 1

    .line 1029
    iget v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->currentMtu:I

    return v0
.end method

.method public getMaximumWriteValueLength(Lcom/idata/peripheral/ble/WriteType;)I
    .locals 1

    const-string v0, "writetype is null"

    .line 1039
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1041
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral$26;->$SwitchMap$com$idata$peripheral$ble$WriteType:[I

    invoke-virtual {p1}, Lcom/idata/peripheral/ble/WriteType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    .line 1047
    iget p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->currentMtu:I

    add-int/lit8 p1, p1, -0x3

    return p1

    .line 1045
    :cond_0
    iget p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->currentMtu:I

    add-int/lit8 p1, p1, -0xf

    return p1

    :cond_1
    const/16 p1, 0x200

    return p1
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 941
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->device:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 944
    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->cachedName:Ljava/lang/String;

    return-object v0

    .line 947
    :cond_0
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->cachedName:Ljava/lang/String;

    return-object v0
.end method

.method public getNotifyingCharacteristics()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Landroid/bluetooth/BluetoothGattCharacteristic;",
            ">;"
        }
    .end annotation

    .line 1076
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->notifyingCharacteristics:Ljava/util/Set;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getService(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattService;
    .locals 1

    const-string v0, "no valid service UUID provided"

    .line 984
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 986
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    if-eqz v0, :cond_0

    .line 987
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {v0, p1}, Landroid/bluetooth/BluetoothGatt;->getService(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattService;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getServices()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/bluetooth/BluetoothGattService;",
            ">;"
        }
    .end annotation

    .line 970
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    if-eqz v0, :cond_0

    .line 971
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->bluetoothGatt:Landroid/bluetooth/BluetoothGatt;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGatt;->getServices()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 973
    :cond_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getState()Lcom/idata/peripheral/ble/ConnectionState;
    .locals 1

    .line 1020
    iget v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->state:I

    invoke-static {v0}, Lcom/idata/peripheral/ble/ConnectionState;->fromValue(I)Lcom/idata/peripheral/ble/ConnectionState;

    move-result-object v0

    return-object v0
.end method

.method public getTransport()Lcom/idata/peripheral/ble/Transport;
    .locals 1

    .line 1056
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->transport:Lcom/idata/peripheral/ble/Transport;

    return-object v0
.end method

.method public getType()Lcom/idata/peripheral/ble/PeripheralType;
    .locals 1

    .line 930
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->device:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getType()I

    move-result v0

    invoke-static {v0}, Lcom/idata/peripheral/ble/PeripheralType;->fromValue(I)Lcom/idata/peripheral/ble/PeripheralType;

    move-result-object v0

    return-object v0
.end method

.method public isNotifying(Landroid/bluetooth/BluetoothGattCharacteristic;)Z
    .locals 1

    const-string v0, "no valid characteristic provided"

    .line 1066
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1067
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->notifyingCharacteristics:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public isUncached()Z
    .locals 2

    .line 1093
    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getType()Lcom/idata/peripheral/ble/PeripheralType;

    move-result-object v0

    sget-object v1, Lcom/idata/peripheral/ble/PeripheralType;->UNKNOWN:Lcom/idata/peripheral/ble/PeripheralType;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method nonnullOf([B)[B
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    new-array p1, p1, [B

    :cond_0
    return-object p1
.end method

.method public readCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;)Z
    .locals 2

    const-string v0, "no valid characteristic provided"

    .line 1127
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1129
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->notConnected()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1130
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string v0, "peripheral not connected"

    invoke-static {p1, v0}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    .line 1134
    :cond_0
    invoke-direct {p0, p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->doesNotSupportReading(Landroid/bluetooth/BluetoothGattCharacteristic;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1139
    new-instance v0, Lcom/idata/peripheral/ble/BluetoothPeripheral$15;

    invoke-direct {v0, p0, p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral$15;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;Landroid/bluetooth/BluetoothGattCharacteristic;)V

    invoke-direct {p0, v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->enqueue(Ljava/lang/Runnable;)Z

    move-result p1

    return p1

    :cond_1
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 1135
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object p1

    aput-object p1, v0, v1

    const-string p1, "characteristic <%s> does not have read property"

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 1136
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public readCharacteristic(Ljava/util/UUID;Ljava/util/UUID;)Z
    .locals 1

    const-string v0, "no valid service UUID provided"

    .line 1107
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v0, "no valid characteristic UUID provided"

    .line 1108
    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1110
    invoke-virtual {p0, p1, p2}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getCharacteristic(Ljava/util/UUID;Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1112
    invoke-virtual {p0, p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->readCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public readDescriptor(Landroid/bluetooth/BluetoothGattDescriptor;)Z
    .locals 1

    const-string v0, "no valid descriptor provided"

    .line 1275
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1277
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->notConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1278
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string v0, "peripheral not connected"

    invoke-static {p1, v0}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1

    .line 1282
    :cond_0
    new-instance v0, Lcom/idata/peripheral/ble/BluetoothPeripheral$17;

    invoke-direct {v0, p0, p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral$17;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;Landroid/bluetooth/BluetoothGattDescriptor;)V

    invoke-direct {p0, v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->enqueue(Ljava/lang/Runnable;)Z

    move-result p1

    return p1
.end method

.method public readPhy()Z
    .locals 3

    .line 1605
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->notConnected()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1606
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string v2, "peripheral not connected"

    invoke-static {v0, v2}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    .line 1610
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-ge v0, v2, :cond_1

    .line 1611
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string v2, "setPreferredPhy requires Android 8.0 or newer"

    invoke-static {v0, v2}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    .line 1615
    :cond_1
    new-instance v0, Lcom/idata/peripheral/ble/BluetoothPeripheral$24;

    invoke-direct {v0, p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral$24;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    invoke-direct {p0, v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->enqueue(Ljava/lang/Runnable;)Z

    move-result v0

    return v0
.end method

.method public readRemoteRssi()Z
    .locals 2

    .line 1455
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->notConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1456
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string v1, "peripheral not connected"

    invoke-static {v0, v1}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0

    .line 1460
    :cond_0
    new-instance v0, Lcom/idata/peripheral/ble/BluetoothPeripheral$20;

    invoke-direct {v0, p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral$20;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    invoke-direct {p0, v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->enqueue(Ljava/lang/Runnable;)Z

    move-result v0

    return v0
.end method

.method public requestConnectionPriority(Lcom/idata/peripheral/ble/ConnectionPriority;)Z
    .locals 1

    const-string v0, "no valid priority provided"

    .line 1525
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1527
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->notConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1528
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string v0, "peripheral not connected"

    invoke-static {p1, v0}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1

    .line 1532
    :cond_0
    new-instance v0, Lcom/idata/peripheral/ble/BluetoothPeripheral$22;

    invoke-direct {v0, p0, p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral$22;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;Lcom/idata/peripheral/ble/ConnectionPriority;)V

    invoke-direct {p0, v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->enqueue(Ljava/lang/Runnable;)Z

    move-result p1

    return p1
.end method

.method public requestMtu(I)Z
    .locals 1

    const/16 v0, 0x17

    if-lt p1, v0, :cond_1

    const/16 v0, 0x205

    if-gt p1, v0, :cond_1

    .line 1494
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->notConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1495
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string v0, "peripheral not connected"

    invoke-static {p1, v0}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1

    .line 1499
    :cond_0
    new-instance v0, Lcom/idata/peripheral/ble/BluetoothPeripheral$21;

    invoke-direct {v0, p0, p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral$21;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;I)V

    invoke-direct {p0, v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->enqueue(Ljava/lang/Runnable;)Z

    move-result p1

    return p1

    .line 1491
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "mtu must be between 23 and 517"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method setDevice(Landroid/bluetooth/BluetoothDevice;)V
    .locals 1

    const-string v0, "no valid device provided"

    .line 725
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothDevice;

    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->device:Landroid/bluetooth/BluetoothDevice;

    return-void
.end method

.method public setNotify(Landroid/bluetooth/BluetoothGattCharacteristic;Z)Z
    .locals 8

    const-string v0, "no valid characteristic provided"

    .line 1382
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1384
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->notConnected()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1385
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string p2, "peripheral not connected"

    invoke-static {p1, p2}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    .line 1390
    :cond_0
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->CCC_DESCRIPTOR_UUID:Ljava/util/UUID;

    invoke-virtual {p1, v0}, Landroid/bluetooth/BluetoothGattCharacteristic;->getDescriptor(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattDescriptor;

    move-result-object v7

    const/4 v0, 0x1

    if-eqz v7, :cond_4

    .line 1398
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I

    move-result v2

    and-int/lit8 v3, v2, 0x10

    if-lez v3, :cond_1

    .line 1400
    sget-object v0, Landroid/bluetooth/BluetoothGattDescriptor;->ENABLE_NOTIFICATION_VALUE:[B

    goto :goto_0

    :cond_1
    and-int/lit8 v2, v2, 0x20

    if-lez v2, :cond_3

    .line 1402
    sget-object v0, Landroid/bluetooth/BluetoothGattDescriptor;->ENABLE_INDICATION_VALUE:[B

    :goto_0
    if-eqz p2, :cond_2

    goto :goto_1

    .line 1407
    :cond_2
    sget-object v0, Landroid/bluetooth/BluetoothGattDescriptor;->DISABLE_NOTIFICATION_VALUE:[B

    :goto_1
    move-object v6, v0

    .line 1409
    new-instance v0, Lcom/idata/peripheral/ble/BluetoothPeripheral$19;

    move-object v2, v0

    move-object v3, p0

    move-object v4, p1

    move v5, p2

    invoke-direct/range {v2 .. v7}, Lcom/idata/peripheral/ble/BluetoothPeripheral$19;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;Landroid/bluetooth/BluetoothGattCharacteristic;Z[BLandroid/bluetooth/BluetoothGattDescriptor;)V

    invoke-direct {p0, v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->enqueue(Ljava/lang/Runnable;)Z

    move-result p1

    return p1

    :cond_3
    new-array p2, v0, [Ljava/lang/Object;

    .line 1404
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object p1

    aput-object p1, p2, v1

    const-string p1, "characteristic %s does not have notify or indicate property"

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 1405
    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_4
    new-array p2, v0, [Ljava/lang/Object;

    .line 1392
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object p1

    aput-object p1, p2, v1

    const-string p1, "could not get CCC descriptor for characteristic %s"

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 1393
    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public setNotify(Ljava/util/UUID;Ljava/util/UUID;Z)Z
    .locals 1

    const-string v0, "no valid service UUID provided"

    .line 1361
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v0, "no valid characteristic UUID provided"

    .line 1362
    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1364
    invoke-virtual {p0, p1, p2}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getCharacteristic(Ljava/util/UUID;Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1366
    invoke-virtual {p0, p1, p3}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->setNotify(Landroid/bluetooth/BluetoothGattCharacteristic;Z)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method setPeripheralCallback(Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;)V
    .locals 1

    const-string v0, "no valid peripheral callback provided"

    .line 721
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;

    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->peripheralCallback:Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;

    return-void
.end method

.method public setPreferredPhy(Lcom/idata/peripheral/ble/PhyType;Lcom/idata/peripheral/ble/PhyType;Lcom/idata/peripheral/ble/PhyOptions;)Z
    .locals 3

    .line 1569
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1570
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1571
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1573
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->notConnected()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1574
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string p2, "peripheral not connected"

    invoke-static {p1, p2}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    .line 1578
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-ge v0, v2, :cond_1

    .line 1579
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string p2, "setPreferredPhy requires Android 8.0 or newer"

    invoke-static {p1, p2}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    .line 1583
    :cond_1
    new-instance v0, Lcom/idata/peripheral/ble/BluetoothPeripheral$23;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/idata/peripheral/ble/BluetoothPeripheral$23;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;Lcom/idata/peripheral/ble/PhyType;Lcom/idata/peripheral/ble/PhyType;Lcom/idata/peripheral/ble/PhyOptions;)V

    invoke-direct {p0, v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->enqueue(Ljava/lang/Runnable;)Z

    move-result p1

    return p1
.end method

.method public writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;[BLcom/idata/peripheral/ble/WriteType;)Z
    .locals 3

    const-string v0, "no valid characteristic provided"

    .line 1203
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v0, "no valid value provided"

    .line 1204
    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v0, "no valid writeType provided"

    .line 1205
    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1207
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->notConnected()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1208
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string p2, "peripheral not connected"

    invoke-static {p1, p2}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    .line 1212
    :cond_0
    array-length v0, p2

    if-eqz v0, :cond_3

    .line 1216
    array-length v0, p2

    invoke-virtual {p0, p3}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getMaximumWriteValueLength(Lcom/idata/peripheral/ble/WriteType;)I

    move-result v2

    if-gt v0, v2, :cond_2

    .line 1220
    invoke-direct {p0, p1, p3}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->doesNotSupportWriteType(Landroid/bluetooth/BluetoothGattCharacteristic;Lcom/idata/peripheral/ble/WriteType;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1226
    invoke-virtual {p0, p2}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->copyOf([B)[B

    move-result-object p2

    .line 1228
    new-instance v0, Lcom/idata/peripheral/ble/BluetoothPeripheral$16;

    invoke-direct {v0, p0, p2, p1, p3}, Lcom/idata/peripheral/ble/BluetoothPeripheral$16;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;[BLandroid/bluetooth/BluetoothGattCharacteristic;Lcom/idata/peripheral/ble/WriteType;)V

    invoke-direct {p0, v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->enqueue(Ljava/lang/Runnable;)Z

    move-result p1

    return p1

    :cond_1
    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Object;

    .line 1221
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object p1

    aput-object p1, p2, v1

    const/4 p1, 0x1

    aput-object p3, p2, p1

    const-string p1, "characteristic <%s> does not support writeType \'%s\'"

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 1222
    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1217
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "value byte array is too long"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1213
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "value byte array is empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public writeCharacteristic(Ljava/util/UUID;Ljava/util/UUID;[BLcom/idata/peripheral/ble/WriteType;)Z
    .locals 1

    const-string v0, "no valid service UUID provided"

    .line 1176
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v0, "no valid characteristic UUID provided"

    .line 1177
    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v0, "no valid value provided"

    .line 1178
    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v0, "no valid writeType provided"

    .line 1179
    invoke-static {p4, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1181
    invoke-virtual {p0, p1, p2}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getCharacteristic(Ljava/util/UUID;Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1183
    invoke-virtual {p0, p1, p3, p4}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;[BLcom/idata/peripheral/ble/WriteType;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public writeDescriptor(Landroid/bluetooth/BluetoothGattDescriptor;[B)Z
    .locals 2

    const-string v0, "no valid descriptor provided"

    .line 1311
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v0, "no valid value provided"

    .line 1312
    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1314
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->notConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1315
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothPeripheral;->TAG:Ljava/lang/String;

    const-string p2, "peripheral not connected"

    invoke-static {p1, p2}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1

    .line 1319
    :cond_0
    array-length v0, p2

    if-eqz v0, :cond_2

    .line 1323
    array-length v0, p2

    sget-object v1, Lcom/idata/peripheral/ble/WriteType;->WITH_RESPONSE:Lcom/idata/peripheral/ble/WriteType;

    invoke-virtual {p0, v1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getMaximumWriteValueLength(Lcom/idata/peripheral/ble/WriteType;)I

    move-result v1

    if-gt v0, v1, :cond_1

    .line 1328
    invoke-virtual {p0, p2}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->copyOf([B)[B

    move-result-object p2

    .line 1330
    new-instance v0, Lcom/idata/peripheral/ble/BluetoothPeripheral$18;

    invoke-direct {v0, p0, p2, p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral$18;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;[BLandroid/bluetooth/BluetoothGattDescriptor;)V

    invoke-direct {p0, v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->enqueue(Ljava/lang/Runnable;)Z

    move-result p1

    return p1

    .line 1324
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "value byte array is too long"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1320
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "value byte array is empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
