.class Lcom/idata/gg/reader/api/dal/GClient$26;
.super Ljava/lang/Object;
.source "GClient.java"

# interfaces
.implements Lcom/idata/gg/reader/api/dal/communication/HandlerDisconnected;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/gg/reader/api/dal/GClient;->createBluetooth(Ljava/lang/String;Ljava/lang/String;IILcom/idata/gg/reader/api/dal/communication/BluetoothClient;)Z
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

    .line 1085
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient$26;->this$0:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public log()V
    .locals 1

    .line 1088
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient$26;->this$0:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/dal/GClient;->triggerDisconnected()V

    return-void
.end method
