.class Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;

.field final synthetic val$intent:Landroid/content/Intent;


# direct methods
.method constructor <init>(Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;Landroid/content/Intent;)V
    .locals 0

    .line 216
    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck$1;->this$0:Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;

    iput-object p2, p0, Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck$1;->val$intent:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 219
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck$1;->val$intent:Landroid/content/Intent;

    const/4 v1, -0x1

    const-string v2, "uhfPowerSupply"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 220
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "uhfPowerSupply = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " currentPowerStatus = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck$1;->this$0:Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;

    invoke-static {v4}, Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;->access$400(Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;)Ljava/lang/ref/WeakReference;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {v4}, Lcom/uhf/uhfdemo/MainActivity;->access$500(Lcom/uhf/uhfdemo/MainActivity;)I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    if-lt v0, v1, :cond_0

    .line 221
    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck$1;->this$0:Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;

    invoke-static {v1}, Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;->access$400(Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;)Ljava/lang/ref/WeakReference;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {v1}, Lcom/uhf/uhfdemo/MainActivity;->access$500(Lcom/uhf/uhfdemo/MainActivity;)I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 222
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/event/GetRFIDThread;->isIfPostMsg()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 223
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/uhf/event/GetRFIDThread;->setIfPostMsg(Z)V

    .line 224
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/base/UHFManager;->stopInventory()Z

    .line 225
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/base/UHFManager;->powerOff()Z

    const-wide/16 v4, 0x64

    .line 226
    invoke-static {v4, v5}, Landroid/os/SystemClock;->sleep(J)V

    .line 227
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/base/UHFManager;->powerOn()Z

    .line 228
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/base/UHFManager;->getRFIDProtocolStandard()I

    .line 229
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/base/UHFManager;->startInventoryTag()Z

    .line 230
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    sget v4, Lcom/uhf/uhfdemo/MyApp;->currentInvtDataType:I

    invoke-virtual {v1, v4, v2, v2, v2}, Lcom/uhf/base/UHFManager;->readTagModeSet(IIII)Z

    .line 231
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/uhf/event/GetRFIDThread;->setIfPostMsg(Z)V

    .line 234
    :cond_0
    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck$1;->this$0:Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;

    invoke-static {v1}, Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;->access$400(Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;)Ljava/lang/ref/WeakReference;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {v1, v0}, Lcom/uhf/uhfdemo/MainActivity;->access$502(Lcom/uhf/uhfdemo/MainActivity;I)I

    .line 235
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    return-void
.end method
