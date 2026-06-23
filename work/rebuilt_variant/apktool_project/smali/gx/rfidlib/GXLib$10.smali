.class Lgx/rfidlib/GXLib$10;
.super Ljava/lang/Object;
.source "GXLib.java"

# interfaces
.implements Lcom/idata/gg/reader/api/dal/HandlerTagEpcLog;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgx/rfidlib/GXLib;->callSingleTagEvent(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lgx/rfidlib/GXLib;

.field final synthetic val$area:I


# direct methods
.method constructor <init>(Lgx/rfidlib/GXLib;I)V
    .locals 0

    .line 187
    iput-object p1, p0, Lgx/rfidlib/GXLib$10;->this$0:Lgx/rfidlib/GXLib;

    iput p2, p0, Lgx/rfidlib/GXLib$10;->val$area:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public log(Ljava/lang/String;Lcom/idata/gg/reader/api/protocol/gx/LogBaseEpcInfo;)V
    .locals 3

    .line 190
    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseEpcInfo;->getResult()I

    move-result p1

    if-nez p1, :cond_4

    .line 191
    iget p1, p0, Lgx/rfidlib/GXLib$10;->val$area:I

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_3

    if-eq p1, v1, :cond_2

    const/4 v2, 0x2

    if-eq p1, v2, :cond_1

    const/4 v2, 0x3

    if-eq p1, v2, :cond_0

    goto :goto_0

    .line 202
    :cond_0
    iget-object p1, p0, Lgx/rfidlib/GXLib$10;->this$0:Lgx/rfidlib/GXLib;

    invoke-static {p1}, Lgx/rfidlib/GXLib;->access$100(Lgx/rfidlib/GXLib;)Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseEpcInfo;->getUserdata()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v1, v0

    invoke-virtual {p1, v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    goto :goto_0

    .line 199
    :cond_1
    iget-object p1, p0, Lgx/rfidlib/GXLib$10;->this$0:Lgx/rfidlib/GXLib;

    invoke-static {p1}, Lgx/rfidlib/GXLib;->access$100(Lgx/rfidlib/GXLib;)Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseEpcInfo;->getTid()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v1, v0

    invoke-virtual {p1, v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    goto :goto_0

    .line 196
    :cond_2
    iget-object p1, p0, Lgx/rfidlib/GXLib$10;->this$0:Lgx/rfidlib/GXLib;

    invoke-static {p1}, Lgx/rfidlib/GXLib;->access$100(Lgx/rfidlib/GXLib;)Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseEpcInfo;->getEpcData()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v1, v0

    invoke-virtual {p1, v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    goto :goto_0

    .line 193
    :cond_3
    iget-object p1, p0, Lgx/rfidlib/GXLib$10;->this$0:Lgx/rfidlib/GXLib;

    invoke-static {p1}, Lgx/rfidlib/GXLib;->access$100(Lgx/rfidlib/GXLib;)Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseEpcInfo;->getReserved()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v1, v0

    invoke-virtual {p1, v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    :cond_4
    :goto_0
    return-void
.end method
