.class public Lrm/rfidlib/RMTestLib$PowerCapacityBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "RMTestLib.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lrm/rfidlib/RMTestLib;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "PowerCapacityBroadcastReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lrm/rfidlib/RMTestLib;


# direct methods
.method public constructor <init>(Lrm/rfidlib/RMTestLib;)V
    .locals 0

    .line 1311
    iput-object p1, p0, Lrm/rfidlib/RMTestLib$PowerCapacityBroadcastReceiver;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    const-string p1, "level"

    const/4 v0, 0x0

    .line 1315
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 1316
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onReceive: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "UHFSDK"

    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p2, 0x19

    if-ge p1, p2, :cond_0

    .line 1318
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$PowerCapacityBroadcastReceiver;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1}, Lrm/rfidlib/RMTestLib;->access$2700(Lrm/rfidlib/RMTestLib;)I

    move-result p1

    const/4 v0, 0x4

    if-ge p1, v0, :cond_1

    .line 1319
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$PowerCapacityBroadcastReceiver;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-virtual {p1, p2}, Lrm/rfidlib/RMTestLib;->powerTransmitted(I)Z

    .line 1320
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$PowerCapacityBroadcastReceiver;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v0}, Lrm/rfidlib/RMTestLib;->access$2702(Lrm/rfidlib/RMTestLib;I)I

    goto :goto_0

    :cond_0
    const/16 p2, 0x28

    if-ge p1, p2, :cond_1

    .line 1325
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$PowerCapacityBroadcastReceiver;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1}, Lrm/rfidlib/RMTestLib;->access$2700(Lrm/rfidlib/RMTestLib;)I

    move-result p1

    const/4 v0, 0x3

    if-ge p1, v0, :cond_1

    .line 1326
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$PowerCapacityBroadcastReceiver;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-virtual {p1, p2}, Lrm/rfidlib/RMTestLib;->powerTransmitted(I)Z

    .line 1327
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$PowerCapacityBroadcastReceiver;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v0}, Lrm/rfidlib/RMTestLib;->access$2702(Lrm/rfidlib/RMTestLib;I)I

    :cond_1
    :goto_0
    return-void
.end method
