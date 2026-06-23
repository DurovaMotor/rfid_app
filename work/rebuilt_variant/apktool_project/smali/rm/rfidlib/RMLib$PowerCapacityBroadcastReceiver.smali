.class public Lrm/rfidlib/RMLib$PowerCapacityBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "RMLib.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lrm/rfidlib/RMLib;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "PowerCapacityBroadcastReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lrm/rfidlib/RMLib;


# direct methods
.method public constructor <init>(Lrm/rfidlib/RMLib;)V
    .locals 0

    .line 1138
    iput-object p1, p0, Lrm/rfidlib/RMLib$PowerCapacityBroadcastReceiver;->this$0:Lrm/rfidlib/RMLib;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    const-string p1, "level"

    const/4 v0, 0x0

    .line 1142
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 1143
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onReceive: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "UHFSDK"

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p2, 0x19

    if-ge p1, p2, :cond_0

    .line 1145
    iget-object p1, p0, Lrm/rfidlib/RMLib$PowerCapacityBroadcastReceiver;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1}, Lrm/rfidlib/RMLib;->access$2800(Lrm/rfidlib/RMLib;)I

    move-result p1

    const/4 v0, 0x4

    if-ge p1, v0, :cond_1

    .line 1146
    iget-object p1, p0, Lrm/rfidlib/RMLib$PowerCapacityBroadcastReceiver;->this$0:Lrm/rfidlib/RMLib;

    invoke-virtual {p1, p2}, Lrm/rfidlib/RMLib;->powerTransmitted(I)Z

    .line 1147
    iget-object p1, p0, Lrm/rfidlib/RMLib$PowerCapacityBroadcastReceiver;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v0}, Lrm/rfidlib/RMLib;->access$2802(Lrm/rfidlib/RMLib;I)I

    goto :goto_0

    :cond_0
    const/16 p2, 0x28

    if-ge p1, p2, :cond_1

    .line 1152
    iget-object p1, p0, Lrm/rfidlib/RMLib$PowerCapacityBroadcastReceiver;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1}, Lrm/rfidlib/RMLib;->access$2800(Lrm/rfidlib/RMLib;)I

    move-result p1

    const/4 v0, 0x3

    if-ge p1, v0, :cond_1

    .line 1153
    iget-object p1, p0, Lrm/rfidlib/RMLib$PowerCapacityBroadcastReceiver;->this$0:Lrm/rfidlib/RMLib;

    invoke-virtual {p1, p2}, Lrm/rfidlib/RMLib;->powerTransmitted(I)Z

    .line 1154
    iget-object p1, p0, Lrm/rfidlib/RMLib$PowerCapacityBroadcastReceiver;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1, v0}, Lrm/rfidlib/RMLib;->access$2802(Lrm/rfidlib/RMLib;I)I

    :cond_1
    :goto_0
    return-void
.end method
