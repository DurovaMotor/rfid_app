.class public Lcom/idata/peripheral/ble/BluetoothCentralManager;
.super Ljava/lang/Object;
.source "BluetoothCentralManager.java"


# static fields
.field private static final CANNOT_CONNECT_TO_PERIPHERAL_BECAUSE_BLUETOOTH_IS_OFF:Ljava/lang/String; = "cannot connect to peripheral because Bluetooth is off"

.field private static final DEFAULT_TRANSPORT:Lcom/idata/peripheral/ble/Transport;

.field private static final MAX_CONNECTION_RETRIES:I = 0x1

.field private static final NO_PERIPHERAL_ADDRESS_PROVIDED:Ljava/lang/String; = "no peripheral address provided"

.field private static final NO_VALID_PERIPHERAL_CALLBACK_SPECIFIED:Ljava/lang/String; = "no valid peripheral callback specified"

.field private static final NO_VALID_PERIPHERAL_PROVIDED:Ljava/lang/String; = "no valid peripheral provided"

.field private static final SCAN_RESTART_DELAY:I = 0x3e8

.field private static final SCAN_TIMEOUT:J = 0x2bf20L

.field private static final TAG:Ljava/lang/String;


# instance fields
.field protected final adapterStateReceiver:Landroid/content/BroadcastReceiver;

.field private autoConnectRunnable:Ljava/lang/Runnable;

.field private final autoConnectScanCallback:Landroid/bluetooth/le/ScanCallback;

.field private final autoConnectScanSettings:Landroid/bluetooth/le/ScanSettings;

.field private autoConnectScanner:Landroid/bluetooth/le/BluetoothLeScanner;

.field private final bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private final bluetoothCentralManagerCallback:Lcom/idata/peripheral/ble/BluetoothCentralManagerCallback;

.field private bluetoothScanner:Landroid/bluetooth/le/BluetoothLeScanner;

.field private final callBackHandler:Landroid/os/Handler;

.field private final connectLock:Ljava/lang/Object;

.field private final connectedPeripherals:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/idata/peripheral/ble/BluetoothPeripheral;",
            ">;"
        }
    .end annotation
.end field

.field private final connectionRetries:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private currentCallback:Landroid/bluetooth/le/ScanCallback;

.field private currentFilters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/bluetooth/le/ScanFilter;",
            ">;"
        }
    .end annotation
.end field

.field private final defaultScanCallback:Landroid/bluetooth/le/ScanCallback;

.field private disconnectRunnable:Ljava/lang/Runnable;

.field private expectingBluetoothOffDisconnects:Z

.field protected final internalCallback:Lcom/idata/peripheral/ble/BluetoothPeripheral$InternalCallback;

.field private final mainHandler:Landroid/os/Handler;

.field private final pinCodes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final reconnectCallbacks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final reconnectPeripheralAddresses:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final scanByNameCallback:Landroid/bluetooth/le/ScanCallback;

.field private scanPeripheralNames:[Ljava/lang/String;

.field private scanSettings:Landroid/bluetooth/le/ScanSettings;

.field private final scannedPeripherals:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/idata/peripheral/ble/BluetoothPeripheral;",
            ">;"
        }
    .end annotation
.end field

.field private timeoutRunnable:Ljava/lang/Runnable;

.field private transport:Lcom/idata/peripheral/ble/Transport;

.field private final unconnectedPeripherals:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/idata/peripheral/ble/BluetoothPeripheral;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 67
    const-class v0, Lcom/idata/peripheral/ble/BluetoothCentralManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    .line 71
    sget-object v0, Lcom/idata/peripheral/ble/Transport;->LE:Lcom/idata/peripheral/ble/Transport;

    sput-object v0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->DEFAULT_TRANSPORT:Lcom/idata/peripheral/ble/Transport;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/idata/peripheral/ble/BluetoothCentralManagerCallback;Landroid/os/Handler;)V
    .locals 3

    .line 312
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->connectedPeripherals:Ljava/util/Map;

    .line 85
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->unconnectedPeripherals:Ljava/util/Map;

    .line 86
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scannedPeripherals:Ljava/util/Map;

    .line 87
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->reconnectPeripheralAddresses:Ljava/util/List;

    .line 88
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->reconnectCallbacks:Ljava/util/Map;

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/String;

    .line 89
    iput-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scanPeripheralNames:[Ljava/lang/String;

    .line 90
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->mainHandler:Landroid/os/Handler;

    .line 93
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->connectLock:Ljava/lang/Object;

    .line 98
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->connectionRetries:Ljava/util/Map;

    .line 99
    iput-boolean v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->expectingBluetoothOffDisconnects:Z

    .line 101
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->pinCodes:Ljava/util/Map;

    .line 102
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->DEFAULT_TRANSPORT:Lcom/idata/peripheral/ble/Transport;

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->transport:Lcom/idata/peripheral/ble/Transport;

    .line 106
    new-instance v0, Lcom/idata/peripheral/ble/BluetoothCentralManager$1;

    invoke-direct {v0, p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager$1;-><init>(Lcom/idata/peripheral/ble/BluetoothCentralManager;)V

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scanByNameCallback:Landroid/bluetooth/le/ScanCallback;

    .line 129
    new-instance v0, Lcom/idata/peripheral/ble/BluetoothCentralManager$2;

    invoke-direct {v0, p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager$2;-><init>(Lcom/idata/peripheral/ble/BluetoothCentralManager;)V

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->defaultScanCallback:Landroid/bluetooth/le/ScanCallback;

    .line 169
    new-instance v0, Lcom/idata/peripheral/ble/BluetoothCentralManager$5;

    invoke-direct {v0, p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager$5;-><init>(Lcom/idata/peripheral/ble/BluetoothCentralManager;)V

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->autoConnectScanCallback:Landroid/bluetooth/le/ScanCallback;

    .line 210
    new-instance v0, Lcom/idata/peripheral/ble/BluetoothCentralManager$6;

    invoke-direct {v0, p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager$6;-><init>(Lcom/idata/peripheral/ble/BluetoothCentralManager;)V

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->internalCallback:Lcom/idata/peripheral/ble/BluetoothPeripheral$InternalCallback;

    .line 1116
    new-instance v0, Lcom/idata/peripheral/ble/BluetoothCentralManager$12;

    invoke-direct {v0, p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager$12;-><init>(Lcom/idata/peripheral/ble/BluetoothCentralManager;)V

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->adapterStateReceiver:Landroid/content/BroadcastReceiver;

    const-string v0, "no valid context provided"

    .line 313
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->context:Landroid/content/Context;

    const-string v0, "no valid bluetoothCallback provided"

    .line 314
    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/idata/peripheral/ble/BluetoothCentralManagerCallback;

    iput-object p2, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bluetoothCentralManagerCallback:Lcom/idata/peripheral/ble/BluetoothCentralManagerCallback;

    const-string p2, "no valid handler provided"

    .line 315
    invoke-static {p3, p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/Handler;

    iput-object p2, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->callBackHandler:Landroid/os/Handler;

    const-string p2, "bluetooth"

    .line 316
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/bluetooth/BluetoothManager;

    const-string p3, "cannot get BluetoothManager"

    invoke-static {p2, p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/bluetooth/BluetoothManager;

    .line 317
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p2

    const-string p3, "no bluetooth adapter found"

    invoke-static {p2, p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/bluetooth/BluetoothAdapter;

    iput-object p2, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 318
    sget-object p2, Lcom/idata/peripheral/ble/ScanMode;->LOW_POWER:Lcom/idata/peripheral/ble/ScanMode;

    invoke-direct {p0, p2}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->getScanSettings(Lcom/idata/peripheral/ble/ScanMode;)Landroid/bluetooth/le/ScanSettings;

    move-result-object p2

    iput-object p2, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->autoConnectScanSettings:Landroid/bluetooth/le/ScanSettings;

    .line 319
    sget-object p2, Lcom/idata/peripheral/ble/ScanMode;->LOW_LATENCY:Lcom/idata/peripheral/ble/ScanMode;

    invoke-direct {p0, p2}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->getScanSettings(Lcom/idata/peripheral/ble/ScanMode;)Landroid/bluetooth/le/ScanSettings;

    move-result-object p2

    iput-object p2, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scanSettings:Landroid/bluetooth/le/ScanSettings;

    .line 322
    new-instance p2, Landroid/content/IntentFilter;

    const-string p3, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-direct {p2, p3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 323
    iget-object p3, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->adapterStateReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, p3, p2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method static synthetic access$000(Lcom/idata/peripheral/ble/BluetoothCentralManager;)[Ljava/lang/String;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scanPeripheralNames:[Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/idata/peripheral/ble/BluetoothCentralManager;Landroid/bluetooth/le/ScanResult;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->sendScanResult(Landroid/bluetooth/le/ScanResult;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/idata/peripheral/ble/BluetoothCentralManager;Ljava/lang/String;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->removePeripheralFromCaches(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/idata/peripheral/ble/BluetoothCentralManager;)V
    .locals 0

    .line 65
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scanForAutoConnectPeripherals()V

    return-void
.end method

.method static synthetic access$1200(Lcom/idata/peripheral/ble/BluetoothCentralManager;)Landroid/os/Handler;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->callBackHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/idata/peripheral/ble/BluetoothCentralManager;)Ljava/util/Map;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->connectedPeripherals:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/idata/peripheral/ble/BluetoothCentralManager;)Ljava/util/Map;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->connectionRetries:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/idata/peripheral/ble/BluetoothCentralManager;)Z
    .locals 0

    .line 65
    iget-boolean p0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->expectingBluetoothOffDisconnects:Z

    return p0
.end method

.method static synthetic access$1502(Lcom/idata/peripheral/ble/BluetoothCentralManager;Z)Z
    .locals 0

    .line 65
    iput-boolean p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->expectingBluetoothOffDisconnects:Z

    return p1
.end method

.method static synthetic access$1600(Lcom/idata/peripheral/ble/BluetoothCentralManager;)V
    .locals 0

    .line 65
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->cancelDisconnectionTimer()V

    return-void
.end method

.method static synthetic access$1700(Lcom/idata/peripheral/ble/BluetoothCentralManager;)Ljava/util/Map;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->pinCodes:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/idata/peripheral/ble/BluetoothCentralManager;)Landroid/bluetooth/le/ScanCallback;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->currentCallback:Landroid/bluetooth/le/ScanCallback;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/idata/peripheral/ble/BluetoothCentralManager;)Ljava/util/List;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->currentFilters:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$200(Lcom/idata/peripheral/ble/BluetoothCentralManager;Lcom/idata/peripheral/ble/ScanFailure;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->sendScanFailed(Lcom/idata/peripheral/ble/ScanFailure;)V

    return-void
.end method

.method static synthetic access$2000(Lcom/idata/peripheral/ble/BluetoothCentralManager;)Landroid/bluetooth/le/ScanSettings;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scanSettings:Landroid/bluetooth/le/ScanSettings;

    return-object p0
.end method

.method static synthetic access$2100(Lcom/idata/peripheral/ble/BluetoothCentralManager;Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p2, p3}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->startScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V

    return-void
.end method

.method static synthetic access$2200(Lcom/idata/peripheral/ble/BluetoothCentralManager;)Landroid/bluetooth/le/BluetoothLeScanner;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->autoConnectScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    return-object p0
.end method

.method static synthetic access$2202(Lcom/idata/peripheral/ble/BluetoothCentralManager;Landroid/bluetooth/le/BluetoothLeScanner;)Landroid/bluetooth/le/BluetoothLeScanner;
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->autoConnectScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    return-object p1
.end method

.method static synthetic access$2300(Lcom/idata/peripheral/ble/BluetoothCentralManager;)Landroid/bluetooth/le/ScanCallback;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->autoConnectScanCallback:Landroid/bluetooth/le/ScanCallback;

    return-object p0
.end method

.method static synthetic access$2400(Lcom/idata/peripheral/ble/BluetoothCentralManager;)Landroid/os/Handler;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->mainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$2500(Lcom/idata/peripheral/ble/BluetoothCentralManager;)Landroid/bluetooth/BluetoothAdapter;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    return-object p0
.end method

.method static synthetic access$2600(Lcom/idata/peripheral/ble/BluetoothCentralManager;)V
    .locals 0

    .line 65
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->cancelAllConnectionsWhenBluetoothOff()V

    return-void
.end method

.method static synthetic access$2702(Lcom/idata/peripheral/ble/BluetoothCentralManager;Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->disconnectRunnable:Ljava/lang/Runnable;

    return-object p1
.end method

.method static synthetic access$2800(Lcom/idata/peripheral/ble/BluetoothCentralManager;I)V
    .locals 0

    .line 65
    invoke-direct {p0, p1}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->handleAdapterState(I)V

    return-void
.end method

.method static synthetic access$300(Lcom/idata/peripheral/ble/BluetoothCentralManager;)Lcom/idata/peripheral/ble/BluetoothCentralManagerCallback;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bluetoothCentralManagerCallback:Lcom/idata/peripheral/ble/BluetoothCentralManagerCallback;

    return-object p0
.end method

.method static synthetic access$400()Ljava/lang/String;
    .locals 1

    .line 65
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$500(Lcom/idata/peripheral/ble/BluetoothCentralManager;)Z
    .locals 0

    .line 65
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->isAutoScanning()Z

    move-result p0

    return p0
.end method

.method static synthetic access$600(Lcom/idata/peripheral/ble/BluetoothCentralManager;)V
    .locals 0

    .line 65
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->stopAutoconnectScan()V

    return-void
.end method

.method static synthetic access$700(Lcom/idata/peripheral/ble/BluetoothCentralManager;)Ljava/util/Map;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->unconnectedPeripherals:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$800(Lcom/idata/peripheral/ble/BluetoothCentralManager;)Ljava/util/Map;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->reconnectCallbacks:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$900(Lcom/idata/peripheral/ble/BluetoothCentralManager;)Ljava/util/List;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->reconnectPeripheralAddresses:Ljava/util/List;

    return-object p0
.end method

.method private autoConnectPeripheralByScan(Ljava/lang/String;Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;)V
    .locals 1

    .line 712
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->reconnectPeripheralAddresses:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 713
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string p2, "peripheral already on list for reconnection"

    invoke-static {p1, p2}, Lcom/idata/peripheral/ble/Logger;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 717
    :cond_0
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->reconnectPeripheralAddresses:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 718
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->reconnectCallbacks:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 719
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scanForAutoConnectPeripherals()V

    return-void
.end method

.method private bleNotReady()Z
    .locals 2

    .line 835
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->isBleSupported()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 836
    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->isBluetoothEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 837
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->permissionsGranted()Z

    move-result v0

    xor-int/2addr v0, v1

    return v0

    :cond_0
    return v1
.end method

.method private cancelAllConnectionsWhenBluetoothOff()V
    .locals 2

    .line 1071
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string v1, "disconnect all peripherals because bluetooth is off"

    invoke-static {v0, v1}, Lcom/idata/peripheral/ble/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1073
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->connectedPeripherals:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/idata/peripheral/ble/BluetoothPeripheral;

    .line 1074
    invoke-virtual {v1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->disconnectWhenBluetoothOff()V

    goto :goto_0

    .line 1076
    :cond_0
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->connectedPeripherals:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1079
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->unconnectedPeripherals:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/idata/peripheral/ble/BluetoothPeripheral;

    .line 1080
    invoke-virtual {v1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->disconnectWhenBluetoothOff()V

    goto :goto_1

    .line 1082
    :cond_1
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->unconnectedPeripherals:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1085
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->reconnectPeripheralAddresses:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1086
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->reconnectCallbacks:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method private cancelAutoConnectTimer()V
    .locals 2

    .line 963
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->autoConnectRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 964
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 965
    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->autoConnectRunnable:Ljava/lang/Runnable;

    :cond_0
    return-void
.end method

.method private cancelDisconnectionTimer()V
    .locals 2

    .line 1110
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->disconnectRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 1111
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 1112
    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->disconnectRunnable:Ljava/lang/Runnable;

    :cond_0
    return-void
.end method

.method private cancelTimeoutTimer()V
    .locals 2

    .line 922
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->timeoutRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 923
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->mainHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 924
    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->timeoutRunnable:Ljava/lang/Runnable;

    :cond_0
    return-void
.end method

.method private getScanSettings(Lcom/idata/peripheral/ble/ScanMode;)Landroid/bluetooth/le/ScanSettings;
    .locals 4

    const-string v0, "scanMode is null"

    .line 355
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 357
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const-wide/16 v1, 0x0

    const/16 v3, 0x17

    if-lt v0, v3, :cond_0

    .line 358
    new-instance v0, Landroid/bluetooth/le/ScanSettings$Builder;

    invoke-direct {v0}, Landroid/bluetooth/le/ScanSettings$Builder;-><init>()V

    iget p1, p1, Lcom/idata/peripheral/ble/ScanMode;->value:I

    .line 359
    invoke-virtual {v0, p1}, Landroid/bluetooth/le/ScanSettings$Builder;->setScanMode(I)Landroid/bluetooth/le/ScanSettings$Builder;

    move-result-object p1

    const/4 v0, 0x1

    .line 360
    invoke-virtual {p1, v0}, Landroid/bluetooth/le/ScanSettings$Builder;->setCallbackType(I)Landroid/bluetooth/le/ScanSettings$Builder;

    move-result-object p1

    .line 361
    invoke-virtual {p1, v0}, Landroid/bluetooth/le/ScanSettings$Builder;->setMatchMode(I)Landroid/bluetooth/le/ScanSettings$Builder;

    move-result-object p1

    .line 362
    invoke-virtual {p1, v0}, Landroid/bluetooth/le/ScanSettings$Builder;->setNumOfMatches(I)Landroid/bluetooth/le/ScanSettings$Builder;

    move-result-object p1

    .line 363
    invoke-virtual {p1, v1, v2}, Landroid/bluetooth/le/ScanSettings$Builder;->setReportDelay(J)Landroid/bluetooth/le/ScanSettings$Builder;

    move-result-object p1

    .line 364
    invoke-virtual {p1}, Landroid/bluetooth/le/ScanSettings$Builder;->build()Landroid/bluetooth/le/ScanSettings;

    move-result-object p1

    return-object p1

    .line 366
    :cond_0
    new-instance v0, Landroid/bluetooth/le/ScanSettings$Builder;

    invoke-direct {v0}, Landroid/bluetooth/le/ScanSettings$Builder;-><init>()V

    iget p1, p1, Lcom/idata/peripheral/ble/ScanMode;->value:I

    .line 367
    invoke-virtual {v0, p1}, Landroid/bluetooth/le/ScanSettings$Builder;->setScanMode(I)Landroid/bluetooth/le/ScanSettings$Builder;

    move-result-object p1

    .line 368
    invoke-virtual {p1, v1, v2}, Landroid/bluetooth/le/ScanSettings$Builder;->setReportDelay(J)Landroid/bluetooth/le/ScanSettings$Builder;

    move-result-object p1

    .line 369
    invoke-virtual {p1}, Landroid/bluetooth/le/ScanSettings$Builder;->build()Landroid/bluetooth/le/ScanSettings;

    move-result-object p1

    return-object p1
.end method

.method private handleAdapterState(I)V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 1150
    :pswitch_0
    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->isScanning()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1155
    :try_start_0
    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->stopScan()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1159
    :catch_0
    :cond_0
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->isAutoScanning()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1161
    :try_start_1
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->stopAutoconnectScan()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 1165
    :catch_1
    :cond_1
    iput-boolean v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->expectingBluetoothOffDisconnects:Z

    .line 1167
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->cancelTimeoutTimer()V

    .line 1168
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->cancelAutoConnectTimer()V

    const/4 p1, 0x0

    .line 1169
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->currentCallback:Landroid/bluetooth/le/ScanCallback;

    .line 1170
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->currentFilters:Ljava/util/List;

    .line 1171
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->autoConnectScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    .line 1172
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bluetoothScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    .line 1173
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string v0, "bluetooth turning off"

    invoke-static {p1, v0}, Lcom/idata/peripheral/ble/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 1176
    :pswitch_1
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string v0, "bluetooth turned on"

    invoke-static {p1, v0}, Lcom/idata/peripheral/ble/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1180
    iget-object p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothLeScanner()Landroid/bluetooth/le/BluetoothLeScanner;

    move-result-object p1

    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bluetoothScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    .line 1181
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->defaultScanCallback:Landroid/bluetooth/le/ScanCallback;

    invoke-virtual {p1, v0}, Landroid/bluetooth/le/BluetoothLeScanner;->stopScan(Landroid/bluetooth/le/ScanCallback;)V

    .line 1183
    iput-boolean v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->expectingBluetoothOffDisconnects:Z

    goto :goto_0

    .line 1186
    :pswitch_2
    iput-boolean v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->expectingBluetoothOffDisconnects:Z

    .line 1187
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string v0, "bluetooth turning on"

    invoke-static {p1, v0}, Lcom/idata/peripheral/ble/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 1141
    :pswitch_3
    iget-object p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->connectedPeripherals:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result p1

    if-gtz p1, :cond_2

    iget-object p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->unconnectedPeripherals:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result p1

    if-lez p1, :cond_3

    .line 1143
    :cond_2
    iput-boolean v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->expectingBluetoothOffDisconnects:Z

    .line 1144
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->startDisconnectionTimer()V

    .line 1146
    :cond_3
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string v0, "bluetooth turned off"

    invoke-static {p1, v0}, Lcom/idata/peripheral/ble/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private isAutoScanning()Z
    .locals 1

    .line 557
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->autoConnectScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isBleSupported()Z
    .locals 2

    .line 844
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.bluetooth_le"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    .line 848
    :cond_0
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string v1, "BLE not supported"

    invoke-static {v0, v1}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method private permissionsGranted()Z
    .locals 4

    .line 866
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    .line 867
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    const/4 v3, 0x1

    if-lt v1, v2, :cond_2

    if-lt v0, v2, :cond_2

    .line 868
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->context:Landroid/content/Context;

    const-string v1, "android.permission.BLUETOOTH_SCAN"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    .line 871
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->context:Landroid/content/Context;

    const-string v1, "android.permission.BLUETOOTH_CONNECT"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    return v3

    .line 872
    :cond_0
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "app does not have BLUETOOTH_CONNECT permission, cannot connect"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 869
    :cond_1
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "app does not have BLUETOOTH_SCAN permission, cannot start scan"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 875
    :cond_2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v1, v2, :cond_4

    if-lt v0, v2, :cond_4

    .line 876
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->context:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_3

    return v3

    .line 877
    :cond_3
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "app does not have ACCESS_FINE_LOCATION permission, cannot start scan"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 879
    :cond_4
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_6

    .line 880
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->context:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_5

    return v3

    .line 881
    :cond_5
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "app does not have ACCESS_COARSE_LOCATION permission, cannot start scan"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    return v3
.end method

.method private removePeripheralFromCaches(Ljava/lang/String;)V
    .locals 1

    .line 297
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->connectedPeripherals:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->unconnectedPeripherals:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 299
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scannedPeripherals:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 300
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->connectionRetries:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private scanForAutoConnectPeripherals()V
    .locals 4

    .line 522
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bleNotReady()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 524
    :cond_0
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->autoConnectScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    if-eqz v0, :cond_1

    .line 525
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->stopAutoconnectScan()V

    .line 528
    :cond_1
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothLeScanner()Landroid/bluetooth/le/BluetoothLeScanner;

    move-result-object v0

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->autoConnectScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    if-eqz v0, :cond_3

    .line 530
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 531
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->reconnectPeripheralAddresses:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 532
    new-instance v3, Landroid/bluetooth/le/ScanFilter$Builder;

    invoke-direct {v3}, Landroid/bluetooth/le/ScanFilter$Builder;-><init>()V

    .line 533
    invoke-virtual {v3, v2}, Landroid/bluetooth/le/ScanFilter$Builder;->setDeviceAddress(Ljava/lang/String;)Landroid/bluetooth/le/ScanFilter$Builder;

    move-result-object v2

    .line 534
    invoke-virtual {v2}, Landroid/bluetooth/le/ScanFilter$Builder;->build()Landroid/bluetooth/le/ScanFilter;

    move-result-object v2

    .line 535
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 538
    :cond_2
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->autoConnectScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    iget-object v2, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->autoConnectScanSettings:Landroid/bluetooth/le/ScanSettings;

    iget-object v3, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->autoConnectScanCallback:Landroid/bluetooth/le/ScanCallback;

    invoke-virtual {v1, v0, v2, v3}, Landroid/bluetooth/le/BluetoothLeScanner;->startScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V

    .line 539
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "started scanning to autoconnect peripherals ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->reconnectPeripheralAddresses:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/idata/peripheral/ble/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 540
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->setAutoConnectTimer()V

    goto :goto_1

    .line 542
    :cond_3
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string v1, "starting autoconnect scan failed"

    invoke-static {v0, v1}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method private sendScanFailed(Lcom/idata/peripheral/ble/ScanFailure;)V
    .locals 2

    const/4 v0, 0x0

    .line 158
    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->currentCallback:Landroid/bluetooth/le/ScanCallback;

    .line 159
    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->currentFilters:Ljava/util/List;

    .line 160
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->callBackHandler:Landroid/os/Handler;

    new-instance v1, Lcom/idata/peripheral/ble/BluetoothCentralManager$4;

    invoke-direct {v1, p0, p1}, Lcom/idata/peripheral/ble/BluetoothCentralManager$4;-><init>(Lcom/idata/peripheral/ble/BluetoothCentralManager;Lcom/idata/peripheral/ble/ScanFailure;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private sendScanResult(Landroid/bluetooth/le/ScanResult;)V
    .locals 2

    .line 145
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->callBackHandler:Landroid/os/Handler;

    new-instance v1, Lcom/idata/peripheral/ble/BluetoothCentralManager$3;

    invoke-direct {v1, p0, p1}, Lcom/idata/peripheral/ble/BluetoothCentralManager$3;-><init>(Lcom/idata/peripheral/ble/BluetoothCentralManager;Landroid/bluetooth/le/ScanResult;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private setAutoConnectTimer()V
    .locals 4

    .line 933
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->cancelAutoConnectTimer()V

    .line 934
    new-instance v0, Lcom/idata/peripheral/ble/BluetoothCentralManager$9;

    invoke-direct {v0, p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager$9;-><init>(Lcom/idata/peripheral/ble/BluetoothCentralManager;)V

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->autoConnectRunnable:Ljava/lang/Runnable;

    .line 956
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->mainHandler:Landroid/os/Handler;

    const-wide/32 v2, 0x2bf20

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private setScanTimer()V
    .locals 4

    .line 893
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->cancelTimeoutTimer()V

    .line 895
    new-instance v0, Lcom/idata/peripheral/ble/BluetoothCentralManager$8;

    invoke-direct {v0, p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager$8;-><init>(Lcom/idata/peripheral/ble/BluetoothCentralManager;)V

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->timeoutRunnable:Ljava/lang/Runnable;

    .line 915
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->mainHandler:Landroid/os/Handler;

    const-wide/32 v2, 0x2bf20

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private startDisconnectionTimer()V
    .locals 4

    .line 1093
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->cancelDisconnectionTimer()V

    .line 1094
    new-instance v0, Lcom/idata/peripheral/ble/BluetoothCentralManager$11;

    invoke-direct {v0, p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager$11;-><init>(Lcom/idata/peripheral/ble/BluetoothCentralManager;)V

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->disconnectRunnable:Ljava/lang/Runnable;

    .line 1103
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->mainHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private startScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/bluetooth/le/ScanFilter;",
            ">;",
            "Landroid/bluetooth/le/ScanSettings;",
            "Landroid/bluetooth/le/ScanCallback;",
            ")V"
        }
    .end annotation

    .line 404
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bleNotReady()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 406
    :cond_0
    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->isScanning()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 407
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string v1, "other scan still active, stopping scan"

    invoke-static {v0, v1}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 408
    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->stopScan()V

    .line 411
    :cond_1
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bluetoothScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    if-nez v0, :cond_2

    .line 412
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothLeScanner()Landroid/bluetooth/le/BluetoothLeScanner;

    move-result-object v0

    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bluetoothScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    .line 415
    :cond_2
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bluetoothScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    if-eqz v0, :cond_3

    .line 416
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->setScanTimer()V

    .line 417
    iput-object p3, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->currentCallback:Landroid/bluetooth/le/ScanCallback;

    .line 418
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->currentFilters:Ljava/util/List;

    .line 419
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bluetoothScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    invoke-virtual {v0, p1, p2, p3}, Landroid/bluetooth/le/BluetoothLeScanner;->startScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V

    .line 420
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string p2, "scan started"

    invoke-static {p1, p2}, Lcom/idata/peripheral/ble/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 422
    :cond_3
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string p2, "starting scan failed"

    invoke-static {p1, p2}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private stopAutoconnectScan()V
    .locals 2

    .line 548
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->cancelAutoConnectTimer()V

    .line 549
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->autoConnectScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    if-eqz v0, :cond_0

    .line 550
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->autoConnectScanCallback:Landroid/bluetooth/le/ScanCallback;

    invoke-virtual {v0, v1}, Landroid/bluetooth/le/BluetoothLeScanner;->stopScan(Landroid/bluetooth/le/ScanCallback;)V

    const/4 v0, 0x0

    .line 551
    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->autoConnectScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    .line 552
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string v1, "autoscan stopped"

    invoke-static {v0, v1}, Lcom/idata/peripheral/ble/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public autoConnectPeripheral(Lcom/idata/peripheral/ble/BluetoothPeripheral;Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;)V
    .locals 6

    .line 671
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->connectLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    const-string v1, "no valid peripheral provided"

    .line 672
    invoke-static {p1, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v1, "no valid peripheral callback specified"

    .line 673
    invoke-static {p2, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 675
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->connectedPeripherals:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    .line 676
    sget-object p2, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string v1, "already connected to %s\'"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v2

    invoke-static {p2, v1, v3}, Lcom/idata/peripheral/ble/Logger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 677
    monitor-exit v0

    return-void

    .line 680
    :cond_0
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->unconnectedPeripherals:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 681
    sget-object p2, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string v1, "already issued autoconnect for \'%s\' "

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v2

    invoke-static {p2, v1, v3}, Lcom/idata/peripheral/ble/Logger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 682
    monitor-exit v0

    return-void

    .line 685
    :cond_1
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_2

    .line 686
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string p2, "cannot connect to peripheral because Bluetooth is off"

    invoke-static {p1, p2}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 687
    monitor-exit v0

    return-void

    .line 691
    :cond_2
    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->isUncached()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 692
    sget-object v1, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string v4, "peripheral with address \'%s\' not in Bluetooth cache, autoconnecting by scanning"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v2

    invoke-static {v1, v4, v3}, Lcom/idata/peripheral/ble/Logger;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 693
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scannedPeripherals:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 694
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->unconnectedPeripherals:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 695
    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->autoConnectPeripheralByScan(Ljava/lang/String;Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;)V

    .line 696
    monitor-exit v0

    return-void

    .line 699
    :cond_3
    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getType()Lcom/idata/peripheral/ble/PeripheralType;

    move-result-object v1

    sget-object v2, Lcom/idata/peripheral/ble/PeripheralType;->CLASSIC:Lcom/idata/peripheral/ble/PeripheralType;

    if-ne v1, v2, :cond_4

    .line 700
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string p2, "peripheral does not support Bluetooth LE"

    invoke-static {p1, p2}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 701
    monitor-exit v0

    return-void

    .line 704
    :cond_4
    invoke-virtual {p1, p2}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->setPeripheralCallback(Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;)V

    .line 705
    iget-object p2, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scannedPeripherals:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 706
    iget-object p2, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->unconnectedPeripherals:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 707
    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->autoConnect()V

    .line 708
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public autoConnectPeripheralsBatch(Ljava/util/Map;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lcom/idata/peripheral/ble/BluetoothPeripheral;",
            "Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;",
            ">;)V"
        }
    .end annotation

    const-string v0, "no valid batch provided"

    .line 769
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 771
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 772
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string v0, "cannot connect to peripheral because Bluetooth is off"

    invoke-static {p1, v0}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 777
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 778
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/idata/peripheral/ble/BluetoothPeripheral;

    .line 779
    invoke-virtual {v2}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->isUncached()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 780
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 782
    :cond_1
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;

    invoke-virtual {p0, v2, v3}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->autoConnectPeripheral(Lcom/idata/peripheral/ble/BluetoothPeripheral;Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;)V

    goto :goto_0

    .line 787
    :cond_2
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    .line 788
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/idata/peripheral/ble/BluetoothPeripheral;

    .line 789
    invoke-virtual {v1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v2

    .line 790
    iget-object v3, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->reconnectPeripheralAddresses:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 791
    iget-object v3, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->reconnectCallbacks:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;

    invoke-interface {v3, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 792
    iget-object v3, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->unconnectedPeripherals:Ljava/util/Map;

    invoke-interface {v3, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 794
    :cond_3
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scanForAutoConnectPeripherals()V

    :cond_4
    return-void
.end method

.method public cancelConnection(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V
    .locals 4

    const-string v0, "no valid peripheral provided"

    .line 728
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 731
    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v0

    .line 732
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->reconnectPeripheralAddresses:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    .line 733
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->reconnectPeripheralAddresses:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 734
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->reconnectCallbacks:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 735
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->unconnectedPeripherals:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 736
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->stopAutoconnectScan()V

    .line 737
    sget-object v1, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v2

    const-string v0, "cancelling autoconnect for %s"

    invoke-static {v1, v0, v3}, Lcom/idata/peripheral/ble/Logger;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 738
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->callBackHandler:Landroid/os/Handler;

    new-instance v1, Lcom/idata/peripheral/ble/BluetoothCentralManager$7;

    invoke-direct {v1, p0, p1}, Lcom/idata/peripheral/ble/BluetoothCentralManager$7;-><init>(Lcom/idata/peripheral/ble/BluetoothCentralManager;Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 746
    iget-object p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->reconnectPeripheralAddresses:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_0

    .line 747
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scanForAutoConnectPeripherals()V

    :cond_0
    return-void

    .line 753
    :cond_1
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->unconnectedPeripherals:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->connectedPeripherals:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    .line 756
    :cond_2
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    new-array v1, v3, [Ljava/lang/Object;

    aput-object v0, v1, v2

    const-string v0, "cannot cancel connection to unknown peripheral %s"

    invoke-static {p1, v0, v1}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1

    .line 754
    :cond_3
    :goto_0
    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->cancelConnection()V

    :goto_1
    return-void
.end method

.method public close()V
    .locals 2

    .line 330
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scannedPeripherals:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 331
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->unconnectedPeripherals:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 332
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->connectedPeripherals:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 333
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->reconnectCallbacks:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 334
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->reconnectPeripheralAddresses:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 335
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->connectionRetries:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 336
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->pinCodes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 337
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->adapterStateReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public connectPeripheral(Lcom/idata/peripheral/ble/BluetoothPeripheral;Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;)V
    .locals 6

    .line 596
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->connectLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    const-string v1, "no valid peripheral provided"

    .line 597
    invoke-static {p1, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v1, "no valid peripheral callback specified"

    .line 598
    invoke-static {p2, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 600
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->connectedPeripherals:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    .line 601
    sget-object p2, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string v1, "already connected to %s\'"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v2

    invoke-static {p2, v1, v3}, Lcom/idata/peripheral/ble/Logger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 602
    monitor-exit v0

    return-void

    .line 605
    :cond_0
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->unconnectedPeripherals:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 606
    sget-object p2, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string v1, "already connecting to %s\'"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v2

    invoke-static {p2, v1, v3}, Lcom/idata/peripheral/ble/Logger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 607
    monitor-exit v0

    return-void

    .line 610
    :cond_1
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_2

    .line 611
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string p2, "cannot connect to peripheral because Bluetooth is off"

    invoke-static {p1, p2}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 612
    monitor-exit v0

    return-void

    .line 617
    :cond_2
    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->isUncached()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 618
    sget-object v1, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string v4, "peripheral with address \'%s\' is not in the Bluetooth cache, hence connection may fail"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v2

    invoke-static {v1, v4, v3}, Lcom/idata/peripheral/ble/Logger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 621
    :cond_3
    invoke-virtual {p1, p2}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->setPeripheralCallback(Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;)V

    .line 622
    iget-object p2, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scannedPeripherals:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 623
    iget-object p2, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->unconnectedPeripherals:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 624
    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->connect()V

    .line 625
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public createBond(Lcom/idata/peripheral/ble/BluetoothPeripheral;Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;)V
    .locals 6

    .line 635
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->connectLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    const-string v1, "no valid peripheral provided"

    .line 636
    invoke-static {p1, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v1, "no valid peripheral callback specified"

    .line 637
    invoke-static {p2, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 639
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->connectedPeripherals:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    .line 640
    sget-object p2, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string v1, "already connected to %s\'"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v2

    invoke-static {p2, v1, v3}, Lcom/idata/peripheral/ble/Logger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 641
    monitor-exit v0

    return-void

    .line 644
    :cond_0
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->unconnectedPeripherals:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 645
    sget-object p2, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string v1, "already connecting to %s\'"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v2

    invoke-static {p2, v1, v3}, Lcom/idata/peripheral/ble/Logger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 646
    monitor-exit v0

    return-void

    .line 649
    :cond_1
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_2

    .line 650
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string p2, "cannot connect to peripheral because Bluetooth is off"

    invoke-static {p1, p2}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 651
    monitor-exit v0

    return-void

    .line 656
    :cond_2
    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->isUncached()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 657
    sget-object v1, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string v4, "peripheral with address \'%s\' is not in the Bluetooth cache, hence connection may fail"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getAddress()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v2

    invoke-static {v1, v4, v3}, Lcom/idata/peripheral/ble/Logger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 660
    :cond_3
    invoke-virtual {p1, p2}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->setPeripheralCallback(Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;)V

    .line 661
    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->createBond()Z

    .line 662
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public disableLogging()V
    .locals 1

    const/4 v0, 0x0

    .line 351
    sput-boolean v0, Lcom/idata/peripheral/ble/Logger;->enabled:Z

    return-void
.end method

.method public enableLogging()V
    .locals 1

    const/4 v0, 0x1

    .line 344
    sput-boolean v0, Lcom/idata/peripheral/ble/Logger;->enabled:Z

    return-void
.end method

.method public getConnectedPeripherals()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/idata/peripheral/ble/BluetoothPeripheral;",
            ">;"
        }
    .end annotation

    .line 831
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->connectedPeripherals:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getPeripheral(Ljava/lang/String;)Lcom/idata/peripheral/ble/BluetoothPeripheral;
    .locals 8

    const-string v0, "no peripheral address provided"

    .line 805
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 807
    invoke-static {p1}, Landroid/bluetooth/BluetoothAdapter;->checkBluetoothAddress(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 812
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->connectedPeripherals:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 813
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->connectedPeripherals:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/idata/peripheral/ble/BluetoothPeripheral;

    return-object p1

    .line 814
    :cond_0
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->unconnectedPeripherals:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 815
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->unconnectedPeripherals:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/idata/peripheral/ble/BluetoothPeripheral;

    return-object p1

    .line 816
    :cond_1
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scannedPeripherals:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 817
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scannedPeripherals:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/idata/peripheral/ble/BluetoothPeripheral;

    return-object p1

    .line 819
    :cond_2
    new-instance v7, Lcom/idata/peripheral/ble/BluetoothPeripheral;

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->context:Landroid/content/Context;

    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0, p1}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object v2

    iget-object v3, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->internalCallback:Lcom/idata/peripheral/ble/BluetoothPeripheral$InternalCallback;

    new-instance v4, Lcom/idata/peripheral/ble/BluetoothPeripheralCallback$NULL;

    invoke-direct {v4}, Lcom/idata/peripheral/ble/BluetoothPeripheralCallback$NULL;-><init>()V

    iget-object v5, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->callBackHandler:Landroid/os/Handler;

    iget-object v6, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->transport:Lcom/idata/peripheral/ble/Transport;

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/idata/peripheral/ble/BluetoothPeripheral;-><init>(Landroid/content/Context;Landroid/bluetooth/BluetoothDevice;Lcom/idata/peripheral/ble/BluetoothPeripheral$InternalCallback;Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;Landroid/os/Handler;Lcom/idata/peripheral/ble/Transport;)V

    .line 820
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scannedPeripherals:Ljava/util/Map;

    invoke-interface {v0, p1, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v7

    :cond_3
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "%s is not a valid bluetooth address. Make sure all alphabetic characters are uppercase."

    .line 808
    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 809
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getTransport()Lcom/idata/peripheral/ble/Transport;
    .locals 1

    .line 390
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->transport:Lcom/idata/peripheral/ble/Transport;

    return-object v0
.end method

.method public isBluetoothEnabled()Z
    .locals 2

    .line 858
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    .line 861
    :cond_0
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string v1, "Bluetooth disabled"

    invoke-static {v0, v1}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method public isScanning()Z
    .locals 1

    .line 586
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bluetoothScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->currentCallback:Landroid/bluetooth/le/ScanCallback;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public removeBond(Ljava/lang/String;)Z
    .locals 6

    const-string v0, "no peripheral address provided"

    .line 1006
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1010
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getBondedDevices()Ljava/util/Set;

    move-result-object v0

    .line 1014
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    const/4 v2, 0x1

    if-lez v1, :cond_3

    .line 1015
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move-object v3, v1

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/bluetooth/BluetoothDevice;

    .line 1016
    invoke-virtual {v4}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    move-object v3, v4

    goto :goto_0

    :cond_1
    if-eqz v3, :cond_3

    const/4 p1, 0x0

    .line 1027
    :try_start_0
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v4, "removeBond"

    move-object v5, v1

    check-cast v5, [Ljava/lang/Class;

    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 1028
    check-cast v1, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1030
    sget-object v1, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string v4, "Succesfully removed bond for \'%s\'"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v3}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, p1

    invoke-static {v1, v4, v2}, Lcom/idata/peripheral/ble/Logger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    return v0

    :catch_0
    move-exception v0

    .line 1034
    sget-object v1, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string v2, "could not remove bond"

    invoke-static {v1, v2}, Lcom/idata/peripheral/ble/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1035
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return p1

    :cond_3
    return v2
.end method

.method public scanForPeripherals()V
    .locals 3

    .line 514
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scanSettings:Landroid/bluetooth/le/ScanSettings;

    iget-object v2, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->defaultScanCallback:Landroid/bluetooth/le/ScanCallback;

    invoke-direct {p0, v0, v1, v2}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->startScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V

    return-void
.end method

.method public scanForPeripheralsUsingFilters(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/bluetooth/le/ScanFilter;",
            ">;)V"
        }
    .end annotation

    const-string v0, "no filters supplied"

    .line 501
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 503
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 507
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scanSettings:Landroid/bluetooth/le/ScanSettings;

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->defaultScanCallback:Landroid/bluetooth/le/ScanCallback;

    invoke-direct {p0, p1, v0, v1}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->startScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V

    return-void

    .line 504
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "at least one scan filter must be supplied"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public scanForPeripheralsWithAddresses([Ljava/lang/String;)V
    .locals 7

    const-string v0, "no peripheral addresses supplied"

    .line 474
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 476
    array-length v0, p1

    if-eqz v0, :cond_2

    .line 480
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 481
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p1, v3

    .line 482
    invoke-static {v4}, Landroid/bluetooth/BluetoothAdapter;->checkBluetoothAddress(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 483
    new-instance v5, Landroid/bluetooth/le/ScanFilter$Builder;

    invoke-direct {v5}, Landroid/bluetooth/le/ScanFilter$Builder;-><init>()V

    .line 484
    invoke-virtual {v5, v4}, Landroid/bluetooth/le/ScanFilter$Builder;->setDeviceAddress(Ljava/lang/String;)Landroid/bluetooth/le/ScanFilter$Builder;

    move-result-object v4

    .line 485
    invoke-virtual {v4}, Landroid/bluetooth/le/ScanFilter$Builder;->build()Landroid/bluetooth/le/ScanFilter;

    move-result-object v4

    .line 486
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 488
    :cond_0
    sget-object v5, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v4, v6, v2

    const-string v4, "%s is not a valid address. Make sure all alphabetic characters are uppercase."

    invoke-static {v5, v4, v6}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 492
    :cond_1
    iget-object p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scanSettings:Landroid/bluetooth/le/ScanSettings;

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->defaultScanCallback:Landroid/bluetooth/le/ScanCallback;

    invoke-direct {p0, v0, p1, v1}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->startScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V

    return-void

    .line 477
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "at least one peripheral address must be supplied"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public scanForPeripheralsWithNames([Ljava/lang/String;)V
    .locals 2

    const-string v0, "no peripheral names supplied"

    .line 457
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 459
    array-length v0, p1

    if-eqz v0, :cond_0

    .line 464
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scanPeripheralNames:[Ljava/lang/String;

    .line 465
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scanSettings:Landroid/bluetooth/le/ScanSettings;

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scanByNameCallback:Landroid/bluetooth/le/ScanCallback;

    invoke-direct {p0, p1, v0, v1}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->startScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V

    return-void

    .line 460
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "at least one peripheral name must be supplied"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public scanForPeripheralsWithServices([Ljava/util/UUID;)V
    .locals 6

    const-string v0, "no service UUIDs supplied"

    .line 432
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 434
    array-length v0, p1

    if-eqz v0, :cond_1

    .line 438
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 439
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p1, v2

    .line 440
    new-instance v4, Landroid/bluetooth/le/ScanFilter$Builder;

    invoke-direct {v4}, Landroid/bluetooth/le/ScanFilter$Builder;-><init>()V

    new-instance v5, Landroid/os/ParcelUuid;

    invoke-direct {v5, v3}, Landroid/os/ParcelUuid;-><init>(Ljava/util/UUID;)V

    .line 441
    invoke-virtual {v4, v5}, Landroid/bluetooth/le/ScanFilter$Builder;->setServiceUuid(Landroid/os/ParcelUuid;)Landroid/bluetooth/le/ScanFilter$Builder;

    move-result-object v3

    .line 442
    invoke-virtual {v3}, Landroid/bluetooth/le/ScanFilter$Builder;->build()Landroid/bluetooth/le/ScanFilter;

    move-result-object v3

    .line 443
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 446
    :cond_0
    iget-object p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scanSettings:Landroid/bluetooth/le/ScanSettings;

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->defaultScanCallback:Landroid/bluetooth/le/ScanCallback;

    invoke-direct {p0, v0, p1, v1}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->startScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V

    return-void

    .line 435
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "at least one service UUID  must be supplied"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setPinCodeForPeripheral(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    const-string v0, "no peripheral address provided"

    .line 981
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v0, "no pin provided"

    .line 982
    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 984
    invoke-static {p1}, Landroid/bluetooth/BluetoothAdapter;->checkBluetoothAddress(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 985
    sget-object p2, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    new-array v0, v1, [Ljava/lang/Object;

    aput-object p1, v0, v2

    const-string p1, "%s is not a valid address. Make sure all alphabetic characters are uppercase."

    invoke-static {p2, p1, v0}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v2

    .line 989
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v3, 0x6

    if-eq v0, v3, :cond_1

    .line 990
    sget-object p1, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    new-array v0, v1, [Ljava/lang/Object;

    aput-object p2, v0, v2

    const-string p2, "%s is not 6 digits long"

    invoke-static {p1, p2, v0}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v2

    .line 994
    :cond_1
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->pinCodes:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return v1
.end method

.method public setScanMode(Lcom/idata/peripheral/ble/ScanMode;)V
    .locals 0

    .line 379
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 381
    invoke-direct {p0, p1}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->getScanSettings(Lcom/idata/peripheral/ble/ScanMode;)Landroid/bluetooth/le/ScanSettings;

    move-result-object p1

    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scanSettings:Landroid/bluetooth/le/ScanSettings;

    return-void
.end method

.method public setTransport(Lcom/idata/peripheral/ble/Transport;)V
    .locals 1

    const-string v0, "not a valid transport"

    .line 399
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/idata/peripheral/ble/Transport;

    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->transport:Lcom/idata/peripheral/ble/Transport;

    return-void
.end method

.method public startPairingPopupHack()V
    .locals 4

    .line 1051
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const-string v1, "samsung"

    .line 1052
    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1053
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bleNotReady()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1055
    :cond_0
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->startDiscovery()Z

    .line 1057
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->callBackHandler:Landroid/os/Handler;

    new-instance v1, Lcom/idata/peripheral/ble/BluetoothCentralManager$10;

    invoke-direct {v1, p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager$10;-><init>(Lcom/idata/peripheral/ble/BluetoothCentralManager;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method

.method public stopScan()V
    .locals 2

    .line 565
    invoke-direct {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->cancelTimeoutTimer()V

    .line 566
    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->isScanning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 567
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bluetoothScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    if-eqz v0, :cond_1

    .line 568
    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->currentCallback:Landroid/bluetooth/le/ScanCallback;

    invoke-virtual {v0, v1}, Landroid/bluetooth/le/BluetoothLeScanner;->stopScan(Landroid/bluetooth/le/ScanCallback;)V

    .line 569
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string v1, "scan stopped"

    invoke-static {v0, v1}, Lcom/idata/peripheral/ble/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 572
    :cond_0
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->TAG:Ljava/lang/String;

    const-string v1, "no scan to stop because no scan is running"

    invoke-static {v0, v1}, Lcom/idata/peripheral/ble/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    const/4 v0, 0x0

    .line 574
    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->currentCallback:Landroid/bluetooth/le/ScanCallback;

    .line 575
    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->currentFilters:Ljava/util/List;

    .line 576
    iput-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->bluetoothScanner:Landroid/bluetooth/le/BluetoothLeScanner;

    .line 577
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager;->scannedPeripherals:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method
