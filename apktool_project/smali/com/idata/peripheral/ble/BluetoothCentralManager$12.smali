.class Lcom/idata/peripheral/ble/BluetoothCentralManager$12;
.super Landroid/content/BroadcastReceiver;
.source "BluetoothCentralManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/idata/peripheral/ble/BluetoothCentralManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/idata/peripheral/ble/BluetoothCentralManager;


# direct methods
.method constructor <init>(Lcom/idata/peripheral/ble/BluetoothCentralManager;)V
    .locals 0

    .line 1116
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$12;->this$0:Lcom/idata/peripheral/ble/BluetoothCentralManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 1119
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string v0, "android.bluetooth.adapter.action.STATE_CHANGED"

    .line 1122
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/high16 p1, -0x80000000

    const-string v0, "android.bluetooth.adapter.extra.STATE"

    .line 1123
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 1124
    iget-object p2, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$12;->this$0:Lcom/idata/peripheral/ble/BluetoothCentralManager;

    invoke-static {p2}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->access$1200(Lcom/idata/peripheral/ble/BluetoothCentralManager;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/idata/peripheral/ble/BluetoothCentralManager$12$1;

    invoke-direct {v0, p0, p1}, Lcom/idata/peripheral/ble/BluetoothCentralManager$12$1;-><init>(Lcom/idata/peripheral/ble/BluetoothCentralManager$12;I)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1131
    iget-object p2, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$12;->this$0:Lcom/idata/peripheral/ble/BluetoothCentralManager;

    invoke-static {p2, p1}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->access$2800(Lcom/idata/peripheral/ble/BluetoothCentralManager;I)V

    :cond_1
    return-void
.end method
