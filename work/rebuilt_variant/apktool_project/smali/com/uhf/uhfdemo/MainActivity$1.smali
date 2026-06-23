.class Lcom/uhf/uhfdemo/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/uhfdemo/MainActivity;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/uhf/uhfdemo/MainActivity;


# direct methods
.method constructor <init>(Lcom/uhf/uhfdemo/MainActivity;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity$1;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 120
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->getDeviceInfo()Lcom/uhf/bean/DeviceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/bean/DeviceInfo;->isIfHaveTrigger()Z

    move-result v0

    const/4 v1, 0x1

    const-string v2, "powerOn = "

    if-eqz v0, :cond_0

    .line 121
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity$1;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v3

    invoke-virtual {v3}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/uhf/base/UHFManager;->powerOn()Z

    move-result v3

    invoke-static {v0, v3}, Lcom/uhf/uhfdemo/MainActivity;->access$002(Lcom/uhf/uhfdemo/MainActivity;Z)Z

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/uhf/uhfdemo/MainActivity$1;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {v2}, Lcom/uhf/uhfdemo/MainActivity;->access$000(Lcom/uhf/uhfdemo/MainActivity;)Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    .line 123
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/uhf/base/UHFManager;->changeConfig(Z)V

    .line 124
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity$1;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {v0}, Lcom/uhf/uhfdemo/MainActivity;->access$100(Lcom/uhf/uhfdemo/MainActivity;)V

    goto :goto_1

    .line 126
    :cond_0
    sget-boolean v0, Lcom/uhf/uhfdemo/MyApp;->isChangeBaud:Z

    if-eqz v0, :cond_2

    .line 127
    invoke-static {}, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;

    move-result-object v0

    const-string v3, "baud"

    invoke-virtual {v0, v3}, Lcom/tencent/mmkv/MMKV;->decodeString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "921600"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v0

    sget-object v4, Lcom/uhf/base/UHFModuleType;->SLR_MODULE:Lcom/uhf/base/UHFModuleType;

    if-ne v0, v4, :cond_1

    .line 128
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/uhf/base/UHFManager;->isHighUHFBaud(Z)V

    goto :goto_0

    .line 129
    :cond_1
    invoke-static {}, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/tencent/mmkv/MMKV;->decodeString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "115200"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v0

    sget-object v1, Lcom/uhf/base/UHFModuleType;->SLR_MODULE:Lcom/uhf/base/UHFModuleType;

    if-ne v0, v1, :cond_2

    .line 130
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/uhf/base/UHFManager;->isHighUHFBaud(Z)V

    .line 132
    :cond_2
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/base/UHFManager;->powerOn()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    .line 134
    :goto_1
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity$1;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {v0}, Lcom/uhf/uhfdemo/MainActivity;->access$200(Lcom/uhf/uhfdemo/MainActivity;)V

    .line 135
    iget-object v0, p0, Lcom/uhf/uhfdemo/MainActivity$1;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-static {v0}, Lcom/uhf/uhfdemo/MainActivity;->access$300(Lcom/uhf/uhfdemo/MainActivity;)V

    return-void
.end method
