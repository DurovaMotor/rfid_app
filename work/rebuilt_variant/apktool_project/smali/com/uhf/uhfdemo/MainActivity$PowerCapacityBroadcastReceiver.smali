.class public Lcom/uhf/uhfdemo/MainActivity$PowerCapacityBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/uhf/uhfdemo/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "PowerCapacityBroadcastReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/uhf/uhfdemo/MainActivity;


# direct methods
.method public constructor <init>(Lcom/uhf/uhfdemo/MainActivity;)V
    .locals 0

    .line 262
    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity$PowerCapacityBroadcastReceiver;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5

    const/4 p1, 0x0

    const-string v0, "level"

    .line 266
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, -0x1

    const-string v2, "voltage"

    .line 267
    invoke-virtual {p2, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    const-string v2, "status"

    .line 268
    invoke-virtual {p2, v2, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    const-string v3, "ext_power_state"

    .line 269
    invoke-virtual {p2, v3, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    .line 270
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "currentElectricQuantity "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " status "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " ext_power_state "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "TAG"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x1

    if-le p2, v1, :cond_0

    .line 271
    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity$PowerCapacityBroadcastReceiver;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {v1}, Lcom/uhf/uhfdemo/MainActivity;->access$600(Lcom/uhf/uhfdemo/MainActivity;)I

    move-result v1

    if-eq v1, p2, :cond_0

    .line 272
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/event/GetRFIDThread;->isIfPostMsg()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 273
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/uhf/event/GetRFIDThread;->setIfPostMsg(Z)V

    .line 274
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/base/UHFManager;->stopInventory()Z

    .line 275
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/base/UHFManager;->powerOff()Z

    const-wide/16 v3, 0x64

    .line 276
    invoke-static {v3, v4}, Landroid/os/SystemClock;->sleep(J)V

    .line 277
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/base/UHFManager;->powerOn()Z

    .line 278
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/base/UHFManager;->getRFIDProtocolStandard()I

    .line 279
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/base/UHFManager;->startInventoryTag()Z

    .line 280
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    sget v3, Lcom/uhf/uhfdemo/MyApp;->currentInvtDataType:I

    invoke-virtual {v1, v3, p1, p1, p1}, Lcom/uhf/base/UHFManager;->readTagModeSet(IIII)Z

    .line 281
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/uhf/event/GetRFIDThread;->setIfPostMsg(Z)V

    .line 284
    :cond_0
    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity$PowerCapacityBroadcastReceiver;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {v1, p2}, Lcom/uhf/uhfdemo/MainActivity;->access$602(Lcom/uhf/uhfdemo/MainActivity;I)I

    const/4 p2, 0x5

    if-ge v0, p2, :cond_2

    .line 286
    sget-boolean p1, Lcom/uhf/uhfdemo/MyApp;->isLowPower:Z

    if-nez p1, :cond_3

    .line 287
    sput-boolean v2, Lcom/uhf/uhfdemo/MyApp;->isLowPower:Z

    .line 288
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity$PowerCapacityBroadcastReceiver;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {p1}, Lcom/uhf/uhfdemo/MainActivity;->access$700(Lcom/uhf/uhfdemo/MainActivity;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity$PowerCapacityBroadcastReceiver;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {p1}, Lcom/uhf/uhfdemo/MainActivity;->access$700(Lcom/uhf/uhfdemo/MainActivity;)Ljava/lang/Object;

    move-result-object p1

    instance-of p1, p1, Lcom/uhf/event/OnLowPower;

    if-eqz p1, :cond_1

    .line 289
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity$PowerCapacityBroadcastReceiver;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {p1}, Lcom/uhf/uhfdemo/MainActivity;->access$700(Lcom/uhf/uhfdemo/MainActivity;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/uhf/event/OnLowPower;

    invoke-static {p1, p2}, Lcom/uhf/uhfdemo/MainActivity;->access$802(Lcom/uhf/uhfdemo/MainActivity;Lcom/uhf/event/OnLowPower;)Lcom/uhf/event/OnLowPower;

    .line 290
    :cond_1
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity$PowerCapacityBroadcastReceiver;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {p1}, Lcom/uhf/uhfdemo/MainActivity;->access$800(Lcom/uhf/uhfdemo/MainActivity;)Lcom/uhf/event/OnLowPower;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 291
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity$PowerCapacityBroadcastReceiver;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {p1}, Lcom/uhf/uhfdemo/MainActivity;->access$800(Lcom/uhf/uhfdemo/MainActivity;)Lcom/uhf/event/OnLowPower;

    move-result-object p1

    invoke-interface {p1, v2}, Lcom/uhf/event/OnLowPower;->chargeChange(Z)V

    goto :goto_0

    .line 294
    :cond_2
    sget-boolean p2, Lcom/uhf/uhfdemo/MyApp;->isLowPower:Z

    if-eqz p2, :cond_3

    .line 295
    sput-boolean p1, Lcom/uhf/uhfdemo/MyApp;->isLowPower:Z

    :cond_3
    :goto_0
    return-void
.end method
