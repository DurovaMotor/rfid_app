.class Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient$3;
.super Ljava/lang/Object;
.source "AndroidUsbHidClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;->onConnectFailed()V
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

    .line 290
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient$3;->this$0:Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 293
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient$3;->this$0:Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;

    iget-object v0, v0, Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;->deviceListener:Lcom/idata/gg/reader/api/dal/communication/OnUsbHidDeviceListener;

    if-eqz v0, :cond_0

    .line 294
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient$3;->this$0:Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;

    iget-object v0, v0, Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;->deviceListener:Lcom/idata/gg/reader/api/dal/communication/OnUsbHidDeviceListener;

    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient$3;->this$0:Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;

    invoke-interface {v0, v1}, Lcom/idata/gg/reader/api/dal/communication/OnUsbHidDeviceListener;->onDeviceConnectFailed(Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;)V

    :cond_0
    return-void
.end method
