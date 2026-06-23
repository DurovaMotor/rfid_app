.class Lcom/idata/gg/reader/api/dal/GClient$28;
.super Ljava/lang/Object;
.source "GClient.java"

# interfaces
.implements Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/gg/reader/api/dal/GClient;->createBleBluetooth(Ljava/lang/String;Ljava/lang/String;ILcom/idata/gg/reader/api/dal/communication/BleBluetoothClient;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/idata/gg/reader/api/dal/GClient;


# direct methods
.method constructor <init>(Lcom/idata/gg/reader/api/dal/GClient;)V
    .locals 0

    .line 1136
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient$28;->this$0:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public crcLog(Ljava/lang/String;)V
    .locals 1

    .line 1144
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient$28;->this$0:Lcom/idata/gg/reader/api/dal/GClient;

    iget-object v0, v0, Lcom/idata/gg/reader/api/dal/GClient;->debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

    if-eqz v0, :cond_0

    .line 1145
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient$28;->this$0:Lcom/idata/gg/reader/api/dal/GClient;

    iget-object v0, v0, Lcom/idata/gg/reader/api/dal/GClient;->debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/dal/HandlerDebugLog;->crcErrorLog(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public received(Lcom/idata/gg/reader/api/protocol/gx/Message;)V
    .locals 1

    .line 1139
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient$28;->this$0:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-static {v0, p1}, Lcom/idata/gg/reader/api/dal/GClient;->access$000(Lcom/idata/gg/reader/api/dal/GClient;Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    return-void
.end method
