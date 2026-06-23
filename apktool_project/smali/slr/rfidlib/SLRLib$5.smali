.class Lslr/rfidlib/SLRLib$5;
.super Ljava/lang/Object;
.source "SLRLib.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lslr/rfidlib/SLRLib;->ControlT2XPowerConsumption()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lslr/rfidlib/SLRLib;


# direct methods
.method constructor <init>(Lslr/rfidlib/SLRLib;)V
    .locals 0

    .line 871
    iput-object p1, p0, Lslr/rfidlib/SLRLib$5;->this$0:Lslr/rfidlib/SLRLib;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 874
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "run: switching mode now mode ->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lslr/rfidlib/SLRLib$5;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {v1}, Lslr/rfidlib/SLRLib;->access$700(Lslr/rfidlib/SLRLib;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UHFSDK"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 875
    iget-object v0, p0, Lslr/rfidlib/SLRLib$5;->this$0:Lslr/rfidlib/SLRLib;

    invoke-virtual {v0}, Lslr/rfidlib/SLRLib;->stopInventory()Z

    .line 876
    iget-object v0, p0, Lslr/rfidlib/SLRLib$5;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {v0}, Lslr/rfidlib/SLRLib;->access$700(Lslr/rfidlib/SLRLib;)I

    move-result v1

    invoke-static {v0, v1}, Lslr/rfidlib/SLRLib;->access$802(Lslr/rfidlib/SLRLib;I)I

    .line 877
    iget-object v0, p0, Lslr/rfidlib/SLRLib$5;->this$0:Lslr/rfidlib/SLRLib;

    const/4 v1, 0x4

    invoke-static {v0, v1}, Lslr/rfidlib/SLRLib;->access$702(Lslr/rfidlib/SLRLib;I)I

    .line 878
    iget-object v0, p0, Lslr/rfidlib/SLRLib$5;->this$0:Lslr/rfidlib/SLRLib;

    invoke-virtual {v0}, Lslr/rfidlib/SLRLib;->startInventoryTag()Z

    .line 879
    iget-object v0, p0, Lslr/rfidlib/SLRLib$5;->this$0:Lslr/rfidlib/SLRLib;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lslr/rfidlib/SLRLib;->access$902(Lslr/rfidlib/SLRLib;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    return-void
.end method
