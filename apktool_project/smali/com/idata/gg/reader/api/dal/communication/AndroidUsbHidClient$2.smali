.class Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient$2;
.super Ljava/lang/Object;
.source "AndroidUsbHidClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;->openDevice()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;


# direct methods
.method constructor <init>(Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;)V
    .locals 0

    .line 274
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient$2;->this$0:Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 277
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient$2;->this$0:Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;

    iget-object v0, v0, Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;->deviceListener:Lcom/idata/gg/reader/api/dal/communication/OnUsbHidDeviceListener;

    if-eqz v0, :cond_1

    .line 278
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient$2;->this$0:Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;

    new-instance v1, Lcom/idata/gg/reader/api/protocol/gx/MsgAppGetBaseVersion;

    invoke-direct {v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgAppGetBaseVersion;-><init>()V

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;->send(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 279
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient$2;->this$0:Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;

    new-instance v1, Lcom/idata/gg/reader/api/protocol/gx/MsgAppGetBaseVersion;

    invoke-direct {v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgAppGetBaseVersion;-><init>()V

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;->send(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 280
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient$2;->this$0:Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;

    invoke-static {v0}, Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;->access$200(Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 281
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient$2;->this$0:Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;

    new-instance v1, Lcom/idata/gg/reader/api/protocol/gx/MsgTestWorkModeInit;

    invoke-static {v0}, Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;->access$200(Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/idata/gg/reader/api/protocol/gx/MsgTestWorkModeInit;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;->send(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 283
    :cond_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient$2;->this$0:Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;

    iget-object v0, v0, Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;->deviceListener:Lcom/idata/gg/reader/api/dal/communication/OnUsbHidDeviceListener;

    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient$2;->this$0:Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;

    invoke-interface {v0, v1}, Lcom/idata/gg/reader/api/dal/communication/OnUsbHidDeviceListener;->onDeviceConnected(Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;)V

    :cond_1
    return-void
.end method
