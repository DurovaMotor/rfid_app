.class Lcom/idata/peripheral/ble/BluetoothCentralManager$12$1;
.super Ljava/lang/Object;
.source "BluetoothCentralManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/peripheral/ble/BluetoothCentralManager$12;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/idata/peripheral/ble/BluetoothCentralManager$12;

.field final synthetic val$state:I


# direct methods
.method constructor <init>(Lcom/idata/peripheral/ble/BluetoothCentralManager$12;I)V
    .locals 0

    .line 1124
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$12$1;->this$1:Lcom/idata/peripheral/ble/BluetoothCentralManager$12;

    iput p2, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$12$1;->val$state:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1127
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$12$1;->this$1:Lcom/idata/peripheral/ble/BluetoothCentralManager$12;

    iget-object v0, v0, Lcom/idata/peripheral/ble/BluetoothCentralManager$12;->this$0:Lcom/idata/peripheral/ble/BluetoothCentralManager;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->access$300(Lcom/idata/peripheral/ble/BluetoothCentralManager;)Lcom/idata/peripheral/ble/BluetoothCentralManagerCallback;

    move-result-object v0

    iget v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$12$1;->val$state:I

    invoke-virtual {v0, v1}, Lcom/idata/peripheral/ble/BluetoothCentralManagerCallback;->onBluetoothAdapterStateChanged(I)V

    return-void
.end method
