.class Lgx/rfidlib/GXLib$17;
.super Ljava/lang/Object;
.source "GXLib.java"

# interfaces
.implements Lcom/idata/gg/reader/api/dal/HandlerTagGbOver;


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


# direct methods
.method constructor <init>(Lgx/rfidlib/GXLib;)V
    .locals 0

    .line 286
    iput-object p1, p0, Lgx/rfidlib/GXLib$17;->this$0:Lgx/rfidlib/GXLib;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public log(Ljava/lang/String;Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbOver;)V
    .locals 0

    const-string p1, "LogBaseGbOver"

    const-string p2, "LogBaseGbOver"

    .line 289
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    iget-object p1, p0, Lgx/rfidlib/GXLib$17;->this$0:Lgx/rfidlib/GXLib;

    invoke-static {p1}, Lgx/rfidlib/GXLib;->access$300(Lgx/rfidlib/GXLib;)[Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 291
    :try_start_0
    iget-object p2, p0, Lgx/rfidlib/GXLib$17;->this$0:Lgx/rfidlib/GXLib;

    invoke-static {p2}, Lgx/rfidlib/GXLib;->access$300(Lgx/rfidlib/GXLib;)[Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->notify()V

    .line 292
    monitor-exit p1

    return-void

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2
.end method
