.class Lgx/rfidlib/GXLib$15;
.super Ljava/lang/Object;
.source "GXLib.java"

# interfaces
.implements Lcom/idata/gg/reader/api/dal/HandlerTagGJbOver;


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

    .line 258
    iput-object p1, p0, Lgx/rfidlib/GXLib$15;->this$0:Lgx/rfidlib/GXLib;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public log(Ljava/lang/String;Lcom/idata/gg/reader/api/protocol/gx/LogBaseGJbOver;)V
    .locals 0

    const-string p1, "LogBaseGJbOver"

    const-string p2, "LogBaseGJbOver"

    .line 261
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    iget-object p1, p0, Lgx/rfidlib/GXLib$15;->this$0:Lgx/rfidlib/GXLib;

    invoke-static {p1}, Lgx/rfidlib/GXLib;->access$300(Lgx/rfidlib/GXLib;)[Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 263
    :try_start_0
    iget-object p2, p0, Lgx/rfidlib/GXLib$15;->this$0:Lgx/rfidlib/GXLib;

    invoke-static {p2}, Lgx/rfidlib/GXLib;->access$300(Lgx/rfidlib/GXLib;)[Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->notify()V

    .line 264
    monitor-exit p1

    return-void

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2
.end method
