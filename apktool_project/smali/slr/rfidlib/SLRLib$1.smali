.class Lslr/rfidlib/SLRLib$1;
.super Ljava/lang/Object;
.source "SLRLib.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lslr/rfidlib/SLRLib;->restart()V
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

    .line 411
    iput-object p1, p0, Lslr/rfidlib/SLRLib$1;->this$0:Lslr/rfidlib/SLRLib;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 414
    iget-object v0, p0, Lslr/rfidlib/SLRLib$1;->this$0:Lslr/rfidlib/SLRLib;

    invoke-virtual {v0}, Lslr/rfidlib/SLRLib;->stopInventory()Z

    .line 415
    iget-object v0, p0, Lslr/rfidlib/SLRLib$1;->this$0:Lslr/rfidlib/SLRLib;

    invoke-virtual {v0}, Lslr/rfidlib/SLRLib;->startInventoryTag()Z

    .line 416
    iget-object v0, p0, Lslr/rfidlib/SLRLib$1;->this$0:Lslr/rfidlib/SLRLib;

    iget-object v0, v0, Lslr/rfidlib/SLRLib;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lslr/rfidlib/SLRLib$1;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {v1}, Lslr/rfidlib/SLRLib;->access$000(Lslr/rfidlib/SLRLib;)Ljava/lang/Runnable;

    move-result-object v1

    iget-object v2, p0, Lslr/rfidlib/SLRLib$1;->this$0:Lslr/rfidlib/SLRLib;

    invoke-static {v2}, Lslr/rfidlib/SLRLib;->access$100(Lslr/rfidlib/SLRLib;)I

    move-result v2

    mul-int/lit16 v2, v2, 0x3e8

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
