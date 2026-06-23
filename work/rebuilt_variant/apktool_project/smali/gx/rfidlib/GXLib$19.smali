.class Lgx/rfidlib/GXLib$19;
.super Ljava/lang/Object;
.source "GXLib.java"

# interfaces
.implements Lcom/idata/gg/reader/api/dal/HandlerTag6bLog;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgx/rfidlib/GXLib;->call6BAnd6CTagEvent()V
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

    .line 309
    iput-object p1, p0, Lgx/rfidlib/GXLib$19;->this$0:Lgx/rfidlib/GXLib;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public log(Ljava/lang/String;Lcom/idata/gg/reader/api/protocol/gx/LogBase6bInfo;)V
    .locals 3

    .line 312
    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/LogBase6bInfo;->getResult()I

    move-result p1

    if-nez p1, :cond_0

    .line 313
    iget-object p1, p0, Lgx/rfidlib/GXLib$19;->this$0:Lgx/rfidlib/GXLib;

    invoke-static {p1}, Lgx/rfidlib/GXLib;->access$100(Lgx/rfidlib/GXLib;)Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object p1

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "6B"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/LogBase6bInfo;->getTid()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, ""

    aput-object v2, v0, v1

    const/4 v1, 0x3

    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/LogBase6bInfo;->getUserdata()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v0, v1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method
