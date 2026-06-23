.class Lgx/rfidlib/GXLib$8;
.super Ljava/lang/Object;
.source "GXLib.java"

# interfaces
.implements Lcom/idata/gg/reader/api/dal/HandlerTagGbLog;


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

    .line 158
    iput-object p1, p0, Lgx/rfidlib/GXLib$8;->this$0:Lgx/rfidlib/GXLib;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public log(Ljava/lang/String;Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbInfo;)V
    .locals 5

    .line 161
    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbInfo;->getResult()I

    move-result p1

    if-nez p1, :cond_3

    .line 162
    iget-object p1, p0, Lgx/rfidlib/GXLib$8;->this$0:Lgx/rfidlib/GXLib;

    invoke-static {p1}, Lgx/rfidlib/GXLib;->access$200(Lgx/rfidlib/GXLib;)I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz p1, :cond_2

    if-eq p1, v3, :cond_1

    if-eq p1, v2, :cond_0

    goto :goto_0

    .line 170
    :cond_0
    iget-object p1, p0, Lgx/rfidlib/GXLib$8;->this$0:Lgx/rfidlib/GXLib;

    invoke-static {p1}, Lgx/rfidlib/GXLib;->access$100(Lgx/rfidlib/GXLib;)Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbInfo;->getUserdata()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v0

    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbInfo;->getEpc()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v3

    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbInfo;->getRssi()I

    move-result p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v1, v2

    invoke-virtual {p1, v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    goto :goto_0

    .line 167
    :cond_1
    iget-object p1, p0, Lgx/rfidlib/GXLib$8;->this$0:Lgx/rfidlib/GXLib;

    invoke-static {p1}, Lgx/rfidlib/GXLib;->access$100(Lgx/rfidlib/GXLib;)Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbInfo;->getTid()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v0

    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbInfo;->getEpc()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v3

    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbInfo;->getRssi()I

    move-result p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v1, v2

    invoke-virtual {p1, v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    goto :goto_0

    .line 164
    :cond_2
    iget-object p1, p0, Lgx/rfidlib/GXLib$8;->this$0:Lgx/rfidlib/GXLib;

    invoke-static {p1}, Lgx/rfidlib/GXLib;->access$100(Lgx/rfidlib/GXLib;)Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v4, v1, v0

    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbInfo;->getEpc()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v3

    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbInfo;->getRssi()I

    move-result p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v1, v2

    invoke-virtual {p1, v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    :cond_3
    :goto_0
    return-void
.end method
