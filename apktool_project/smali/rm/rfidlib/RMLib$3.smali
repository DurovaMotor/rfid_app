.class Lrm/rfidlib/RMLib$3;
.super Ljava/lang/Object;
.source "RMLib.java"

# interfaces
.implements Landroid/rmapi/listener/RFID_Callbacklistener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lrm/rfidlib/RMLib;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lrm/rfidlib/RMLib;


# direct methods
.method constructor <init>(Lrm/rfidlib/RMLib;)V
    .locals 0

    .line 1105
    iput-object p1, p0, Lrm/rfidlib/RMLib$3;->this$0:Lrm/rfidlib/RMLib;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public rfid_Callback(ZLjava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "\u76d8\u70b9\u7ed3\u675f"

    .line 1111
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 1112
    iget-object p1, p0, Lrm/rfidlib/RMLib$3;->this$0:Lrm/rfidlib/RMLib;

    iget-object p1, p1, Lrm/rfidlib/RMLib;->lockobj:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 1113
    iget-object p1, p0, Lrm/rfidlib/RMLib$3;->this$0:Lrm/rfidlib/RMLib;

    invoke-static {p1}, Lrm/rfidlib/RMLib;->access$2700(Lrm/rfidlib/RMLib;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1114
    iget-object p1, p0, Lrm/rfidlib/RMLib$3;->this$0:Lrm/rfidlib/RMLib;

    iget-object p1, p1, Lrm/rfidlib/RMLib;->lockobj:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    :cond_1
    :goto_0
    return-void
.end method
