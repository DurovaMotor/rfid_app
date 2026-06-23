.class public Lcom/uhf/uhfdemo/MainActivity$EmshStatusBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/uhf/uhfdemo/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "EmshStatusBroadcastReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/uhf/uhfdemo/MainActivity;


# direct methods
.method public constructor <init>(Lcom/uhf/uhfdemo/MainActivity;)V
    .locals 0

    .line 725
    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity$EmshStatusBroadcastReceiver;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .line 730
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.intent.extra.EMSH_STATUS"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    const/4 p1, 0x0

    const-string v0, "SessionStatus"

    .line 732
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, -0x1

    const-string v2, "BatteryPowerMode"

    .line 733
    invoke-virtual {p2, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_5

    .line 740
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity$EmshStatusBroadcastReceiver;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {v0}, Lcom/uhf/uhfdemo/MainActivity;->access$1100(Lcom/uhf/uhfdemo/MainActivity;)I

    move-result v0

    if-ne p2, v0, :cond_0

    .line 741
    invoke-static {}, Lcom/uhf/util/MUtil;->cancelWaringDialog()V

    return-void

    .line 744
    :cond_0
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity$EmshStatusBroadcastReceiver;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {v0, p2}, Lcom/uhf/uhfdemo/MainActivity;->access$1102(Lcom/uhf/uhfdemo/MainActivity;I)I

    if-eqz p2, :cond_4

    const/4 v0, 0x2

    if-eq p2, v0, :cond_3

    const/4 v0, 0x3

    const/4 v1, 0x1

    if-eq p2, v0, :cond_2

    const/4 v0, 0x4

    if-eq p2, v0, :cond_2

    const/4 p1, 0x5

    if-eq p2, p1, :cond_1

    goto :goto_0

    .line 775
    :cond_1
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity$EmshStatusBroadcastReceiver;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {p1, v1}, Lcom/uhf/uhfdemo/MainActivity;->access$1202(Lcom/uhf/uhfdemo/MainActivity;Z)Z

    const-string p1, "charging full status"

    .line 776
    invoke-static {p1}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    const p1, 0x7f0f002b

    .line 777
    invoke-static {p1}, Lcom/uhf/util/MUtil;->show(I)V

    goto :goto_0

    .line 769
    :cond_2
    iget-object p2, p0, Lcom/uhf/uhfdemo/MainActivity$EmshStatusBroadcastReceiver;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {p2, v1}, Lcom/uhf/uhfdemo/MainActivity;->access$1202(Lcom/uhf/uhfdemo/MainActivity;Z)Z

    .line 770
    iget-object p2, p0, Lcom/uhf/uhfdemo/MainActivity$EmshStatusBroadcastReceiver;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {p2, p1}, Lcom/uhf/uhfdemo/MainActivity;->access$002(Lcom/uhf/uhfdemo/MainActivity;Z)Z

    const-string p1, "charging status"

    .line 771
    invoke-static {p1}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    const p1, 0x7f0f002a

    .line 772
    invoke-static {p1}, Lcom/uhf/util/MUtil;->show(I)V

    goto :goto_0

    :cond_3
    const-string p1, "DSG_UHF status"

    .line 756
    invoke-static {p1}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    const p1, 0x7f0f007d

    .line 765
    invoke-static {p1}, Lcom/uhf/util/MUtil;->show(I)V

    goto :goto_0

    .line 747
    :cond_4
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "standby status 1 ifPowerOn = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/uhf/uhfdemo/MainActivity$EmshStatusBroadcastReceiver;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {p2}, Lcom/uhf/uhfdemo/MainActivity;->access$000(Lcom/uhf/uhfdemo/MainActivity;)Z

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    goto :goto_0

    .line 783
    :cond_5
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity$EmshStatusBroadcastReceiver;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    const/16 p2, 0x11

    invoke-static {p1, p2}, Lcom/uhf/uhfdemo/MainActivity;->access$1102(Lcom/uhf/uhfdemo/MainActivity;I)I

    const-string p1, "unknown status"

    .line 784
    invoke-static {p1}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    .line 785
    iget-object p1, p0, Lcom/uhf/uhfdemo/MainActivity$EmshStatusBroadcastReceiver;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {p1}, Lcom/uhf/util/MUtil;->warningDialog(Landroid/content/Context;)V

    :cond_6
    :goto_0
    return-void
.end method
