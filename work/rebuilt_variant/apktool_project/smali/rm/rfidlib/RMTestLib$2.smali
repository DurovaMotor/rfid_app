.class Lrm/rfidlib/RMTestLib$2;
.super Ljava/lang/Object;
.source "RMTestLib.java"

# interfaces
.implements Landroid/rmapi/listener/Read_Callbacklistener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lrm/rfidlib/RMTestLib;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lrm/rfidlib/RMTestLib;


# direct methods
.method constructor <init>(Lrm/rfidlib/RMTestLib;)V
    .locals 0

    .line 1261
    iput-object p1, p0, Lrm/rfidlib/RMTestLib$2;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public read_Callback(Ljava/lang/Boolean;Ljava/lang/String;)V
    .locals 1

    .line 1264
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 1265
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$2;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, p2}, Lrm/rfidlib/RMTestLib;->access$2502(Lrm/rfidlib/RMTestLib;Ljava/lang/String;)Ljava/lang/String;

    .line 1266
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$2;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v0}, Lrm/rfidlib/RMTestLib;->access$702(Lrm/rfidlib/RMTestLib;I)I

    goto :goto_0

    .line 1268
    :cond_0
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$2;->this$0:Lrm/rfidlib/RMTestLib;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lrm/rfidlib/RMTestLib;->access$2502(Lrm/rfidlib/RMTestLib;Ljava/lang/String;)Ljava/lang/String;

    .line 1269
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$2;->this$0:Lrm/rfidlib/RMTestLib;

    invoke-static {p1, v0}, Lrm/rfidlib/RMTestLib;->access$702(Lrm/rfidlib/RMTestLib;I)I

    .line 1271
    :goto_0
    iget-object p1, p0, Lrm/rfidlib/RMTestLib$2;->this$0:Lrm/rfidlib/RMTestLib;

    iget-object p1, p1, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    monitor-enter p1

    .line 1272
    :try_start_0
    iget-object p2, p0, Lrm/rfidlib/RMTestLib$2;->this$0:Lrm/rfidlib/RMTestLib;

    iget-object p2, p2, Lrm/rfidlib/RMTestLib;->lock:Ljava/lang/Object;

    invoke-virtual {p2}, Ljava/lang/Object;->notify()V

    .line 1273
    monitor-exit p1

    return-void

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2
.end method
