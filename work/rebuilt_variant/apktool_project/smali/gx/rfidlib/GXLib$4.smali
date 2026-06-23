.class Lgx/rfidlib/GXLib$4;
.super Ljava/lang/Object;
.source "GXLib.java"

# interfaces
.implements Lcom/idata/gg/reader/api/dal/HandlerTag6bLog;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgx/rfidlib/GXLib;->callTagEvent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgx/rfidlib/GXLib;


# direct methods
.method constructor <init>(Lgx/rfidlib/GXLib;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lgx/rfidlib/GXLib$4;->this$0:Lgx/rfidlib/GXLib;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public log(Ljava/lang/String;Lcom/idata/gg/reader/api/protocol/gx/LogBase6bInfo;)V
    .locals 6

    .line 116
    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/LogBase6bInfo;->getResult()I

    move-result p1

    if-nez p1, :cond_2

    .line 117
    iget-object p1, p0, Lgx/rfidlib/GXLib$4;->this$0:Lgx/rfidlib/GXLib;

    invoke-static {p1}, Lgx/rfidlib/GXLib;->access$200(Lgx/rfidlib/GXLib;)I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-nez p1, :cond_0

    .line 118
    iget-object p1, p0, Lgx/rfidlib/GXLib$4;->this$0:Lgx/rfidlib/GXLib;

    invoke-static {p1}, Lgx/rfidlib/GXLib;->access$100(Lgx/rfidlib/GXLib;)Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object p1

    new-array v2, v2, [Ljava/lang/String;

    aput-object v0, v2, v1

    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/LogBase6bInfo;->getTid()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v4

    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/LogBase6bInfo;->getRssi()I

    move-result p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v2, v3

    invoke-virtual {p1, v2}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    goto :goto_0

    .line 119
    :cond_0
    iget-object p1, p0, Lgx/rfidlib/GXLib$4;->this$0:Lgx/rfidlib/GXLib;

    invoke-static {p1}, Lgx/rfidlib/GXLib;->access$200(Lgx/rfidlib/GXLib;)I

    move-result p1

    if-ne p1, v4, :cond_1

    .line 120
    iget-object p1, p0, Lgx/rfidlib/GXLib$4;->this$0:Lgx/rfidlib/GXLib;

    invoke-static {p1}, Lgx/rfidlib/GXLib;->access$100(Lgx/rfidlib/GXLib;)Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object p1

    new-array v0, v2, [Ljava/lang/String;

    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/LogBase6bInfo;->getUserdata()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/LogBase6bInfo;->getTid()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/LogBase6bInfo;->getRssi()I

    move-result p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v0, v3

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    goto :goto_0

    .line 121
    :cond_1
    iget-object p1, p0, Lgx/rfidlib/GXLib$4;->this$0:Lgx/rfidlib/GXLib;

    invoke-static {p1}, Lgx/rfidlib/GXLib;->access$200(Lgx/rfidlib/GXLib;)I

    move-result p1

    if-ne p1, v3, :cond_2

    .line 122
    iget-object p1, p0, Lgx/rfidlib/GXLib$4;->this$0:Lgx/rfidlib/GXLib;

    invoke-static {p1}, Lgx/rfidlib/GXLib;->access$100(Lgx/rfidlib/GXLib;)Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object p1

    new-array v2, v2, [Ljava/lang/String;

    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/LogBase6bInfo;->getUserdata()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v1

    aput-object v0, v2, v4

    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/LogBase6bInfo;->getRssi()I

    move-result p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v2, v3

    invoke-virtual {p1, v2}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    :cond_2
    :goto_0
    return-void
.end method
