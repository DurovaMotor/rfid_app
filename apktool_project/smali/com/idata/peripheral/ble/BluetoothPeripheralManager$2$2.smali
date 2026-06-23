.class Lcom/idata/peripheral/ble/BluetoothPeripheralManager$2$2;
.super Ljava/lang/Object;
.source "BluetoothPeripheralManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/peripheral/ble/BluetoothPeripheralManager$2;->onStartFailure(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/idata/peripheral/ble/BluetoothPeripheralManager$2;

.field final synthetic val$advertiseError:Lcom/idata/peripheral/ble/AdvertiseError;


# direct methods
.method constructor <init>(Lcom/idata/peripheral/ble/BluetoothPeripheralManager$2;Lcom/idata/peripheral/ble/AdvertiseError;)V
    .locals 0

    .line 414
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$2$2;->this$1:Lcom/idata/peripheral/ble/BluetoothPeripheralManager$2;

    iput-object p2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$2$2;->val$advertiseError:Lcom/idata/peripheral/ble/AdvertiseError;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 417
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$2$2;->this$1:Lcom/idata/peripheral/ble/BluetoothPeripheralManager$2;

    iget-object v0, v0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$2;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheralManager;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothPeripheralManager;->access$300(Lcom/idata/peripheral/ble/BluetoothPeripheralManager;)Lcom/idata/peripheral/ble/BluetoothPeripheralManagerCallback;

    move-result-object v0

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$2$2;->val$advertiseError:Lcom/idata/peripheral/ble/AdvertiseError;

    invoke-virtual {v0, v1}, Lcom/idata/peripheral/ble/BluetoothPeripheralManagerCallback;->onAdvertiseFailure(Lcom/idata/peripheral/ble/AdvertiseError;)V

    return-void
.end method
