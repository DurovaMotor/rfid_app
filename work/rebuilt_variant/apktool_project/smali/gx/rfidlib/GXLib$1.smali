.class Lgx/rfidlib/GXLib$1;
.super Lcom/idata/gg/reader/api/dal/HandlerDebugLog;
.source "GXLib.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lgx/rfidlib/GXLib;->powerOn()Z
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

    .line 46
    iput-object p1, p0, Lgx/rfidlib/GXLib$1;->this$0:Lgx/rfidlib/GXLib;

    invoke-direct {p0}, Lcom/idata/gg/reader/api/dal/HandlerDebugLog;-><init>()V

    return-void
.end method


# virtual methods
.method public crcErrorLog(Ljava/lang/String;)V
    .locals 1

    const-string v0, "crcError"

    .line 59
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public receiveDebugLog(Ljava/lang/String;)V
    .locals 1

    const-string v0, "receive"

    .line 54
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public sendDebugLog(Ljava/lang/String;)V
    .locals 1

    const-string v0, "send"

    .line 49
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
