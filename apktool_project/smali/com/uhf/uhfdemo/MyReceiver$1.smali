.class Lcom/uhf/uhfdemo/MyReceiver$1;
.super Ljava/lang/Object;
.source "MyReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/uhfdemo/MyReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/uhf/uhfdemo/MyReceiver;

.field final synthetic val$alertDialog:Landroid/app/AlertDialog;

.field final synthetic val$fileName:Ljava/lang/String;

.field final synthetic val$filePath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/uhf/uhfdemo/MyReceiver;Ljava/lang/String;Ljava/lang/String;Landroid/app/AlertDialog;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/uhf/uhfdemo/MyReceiver$1;->this$0:Lcom/uhf/uhfdemo/MyReceiver;

    iput-object p2, p0, Lcom/uhf/uhfdemo/MyReceiver$1;->val$filePath:Ljava/lang/String;

    iput-object p3, p0, Lcom/uhf/uhfdemo/MyReceiver$1;->val$fileName:Ljava/lang/String;

    iput-object p4, p0, Lcom/uhf/uhfdemo/MyReceiver$1;->val$alertDialog:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 42
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->powerOff()Z

    const-wide/16 v0, 0x3e8

    .line 43
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 44
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v2

    invoke-virtual {v2}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/uhf/base/UHFManager;->powerOn()Z

    const-wide/16 v2, 0x9c4

    .line 45
    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    .line 47
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v2

    invoke-virtual {v2}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v2

    iget-object v3, p0, Lcom/uhf/uhfdemo/MyReceiver$1;->val$filePath:Ljava/lang/String;

    iget-object v4, p0, Lcom/uhf/uhfdemo/MyReceiver$1;->val$fileName:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lcom/uhf/base/UHFManager;->updateFirmware(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    .line 48
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " ifSuccess"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "TAG"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 50
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->powerOff()Z

    .line 51
    iget-object v0, p0, Lcom/uhf/uhfdemo/MyReceiver$1;->val$alertDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->cancel()V

    return-void
.end method
