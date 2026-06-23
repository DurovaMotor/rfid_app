.class public Lcom/example/iscandemo/iScanInterface;
.super Ljava/lang/Object;
.source "iScanInterface.java"


# instance fields
.field private iDataManager:Lcom/idata/IDataManager;

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/example/iscandemo/iScanInterface;->mContext:Landroid/content/Context;

    const-string v0, "idata"

    .line 19
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/idata/IDataManager;

    iput-object p1, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    return-void
.end method


# virtual methods
.method public addPrefix(Ljava/lang/String;)V
    .locals 2

    .line 82
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_prefix"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetStringValue(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public addSuffix(Ljava/lang/String;)V
    .locals 2

    .line 86
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_suffix"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetStringValue(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public close()V
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    if-eqz v0, :cond_0

    .line 37
    invoke-virtual {v0}, Lcom/idata/IDataManager;->closeScan()V

    :cond_0
    return-void
.end method

.method public continuousScan(Z)V
    .locals 2

    .line 94
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_continus_scan"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetBooleanValue(Ljava/lang/String;Z)V

    return-void
.end method

.method public decodeImage(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 301
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    invoke-virtual {v0, p1}, Lcom/idata/IDataManager;->getImageDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public decodeImagePlus(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 308
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "get_idata_image_decode,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 309
    invoke-virtual {p0, p1}, Lcom/example/iscandemo/iScanInterface;->getStringValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public effortScan(Z)V
    .locals 2

    .line 98
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_effort"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetBooleanValue(Ljava/lang/String;Z)V

    return-void
.end method

.method public enableAddKeyValue(I)V
    .locals 2

    .line 78
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_terminator"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetIntValue(Ljava/lang/String;I)V

    return-void
.end method

.method public enableBackKey(Ljava/lang/Boolean;)V
    .locals 2

    .line 164
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const-string v0, "persist.sys.udef.backkey"

    if-eqz p1, :cond_0

    .line 165
    iget-object p1, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "1"

    invoke-virtual {p1, v0, v1}, Lcom/idata/IDataManager;->SetSystemProperties(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 167
    :cond_0
    iget-object p1, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "0"

    invoke-virtual {p1, v0, v1}, Lcom/idata/IDataManager;->SetSystemProperties(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public enableFailurePlayBeep(Z)V
    .locals 2

    .line 66
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_fail_beep"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetBooleanValue(Ljava/lang/String;Z)V

    return-void
.end method

.method public enablePlayBeep(Z)V
    .locals 2

    .line 62
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_beep"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetBooleanValue(Ljava/lang/String;Z)V

    return-void
.end method

.method public enablePlayVibrate(Z)V
    .locals 2

    .line 70
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_vibrate"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetBooleanValue(Ljava/lang/String;Z)V

    return-void
.end method

.method public filterCharacter(Ljava/lang/String;)V
    .locals 2

    .line 90
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_filter_character"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetStringValue(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public getBooleanValue(Ljava/lang/String;)Z
    .locals 2

    .line 222
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/idata/IDataManager;->GetBooleanValue(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public getBroadcastAction()Ljava/lang/String;
    .locals 3

    .line 188
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_broad_action"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/idata/IDataManager;->GetStringValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getBroadcastExtra()Ljava/lang/String;
    .locals 3

    .line 192
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_broad_lable"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/idata/IDataManager;->GetStringValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDecodeVersion(I)Ljava/lang/String;
    .locals 1

    .line 196
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    invoke-virtual {v0, p1}, Lcom/idata/IDataManager;->getDecodeVersion(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getEnableAimID()Z
    .locals 3

    .line 147
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_enable_aimid"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/idata/IDataManager;->GetBooleanValue(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getEngineType()I
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    if-eqz v0, :cond_0

    .line 24
    invoke-virtual {v0}, Lcom/idata/IDataManager;->getEngineType()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getIntValue(Ljava/lang/String;)I
    .locals 2

    .line 230
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/idata/IDataManager;->GetIntValue(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public getLastImage()[B
    .locals 1

    .line 280
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    invoke-virtual {v0}, Lcom/idata/IDataManager;->GetLastImage()[B

    move-result-object v0

    return-object v0
.end method

.method public getStringValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 238
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, ""

    invoke-virtual {v0, p1, v1}, Lcom/idata/IDataManager;->GetStringValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public importQRConfig(Ljava/lang/String;)V
    .locals 2

    .line 172
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "custom_import_config"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetStringValue(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public isIScanPlus()Z
    .locals 6

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.idata.IDataManager"

    .line 285
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "android.os.IScanResultListener"

    .line 286
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "registerScanResultListener"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    aput-object v2, v5, v0

    .line 287
    invoke-virtual {v1, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    return v4

    :catch_0
    :cond_0
    return v0
.end method

.method public lightSet(Z)V
    .locals 2

    .line 74
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_light"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetBooleanValue(Ljava/lang/String;Z)V

    return-void
.end method

.method public lockScanKey(Z)V
    .locals 2

    .line 54
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_lock_Scankey"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetBooleanValue(Ljava/lang/String;Z)V

    return-void
.end method

.method public open()V
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    if-eqz v0, :cond_0

    .line 31
    invoke-virtual {v0}, Lcom/idata/IDataManager;->openScan()V

    :cond_0
    return-void
.end method

.method public registerScan(Landroid/os/IScanListener;)V
    .locals 1

    .line 242
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    invoke-virtual {v0, p1}, Lcom/idata/IDataManager;->registerScanListener(Landroid/os/IScanListener;)V

    return-void
.end method

.method public registerScan2(Landroid/os/IScanListener2;)V
    .locals 1

    .line 250
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    invoke-virtual {v0, p1}, Lcom/idata/IDataManager;->registerScanListener2(Landroid/os/IScanListener2;)V

    return-void
.end method

.method public registerScanImage(Landroid/os/IScanImageCallBackListener;)V
    .locals 1

    .line 258
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    invoke-virtual {v0, p1}, Lcom/idata/IDataManager;->registerScanImageListener(Landroid/os/IScanImageCallBackListener;)V

    return-void
.end method

.method public resetScan()V
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    invoke-virtual {v0}, Lcom/idata/IDataManager;->resetScan()V

    return-void
.end method

.method public saveImageMode(I)V
    .locals 2

    .line 176
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_save_image"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetIntValue(Ljava/lang/String;I)V

    return-void
.end method

.method public scan_start()V
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    if-eqz v0, :cond_0

    .line 43
    invoke-virtual {v0}, Lcom/idata/IDataManager;->startScan()V

    :cond_0
    return-void
.end method

.method public scan_stop()V
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    if-eqz v0, :cond_0

    .line 49
    invoke-virtual {v0}, Lcom/idata/IDataManager;->stopScan()V

    :cond_0
    return-void
.end method

.method public setAimLightMode(I)V
    .locals 2

    .line 126
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_aim_light"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetIntValue(Ljava/lang/String;I)V

    return-void
.end method

.method public setBarcodeEnable(IZ)V
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    invoke-virtual {v0, p1, p2}, Lcom/idata/IDataManager;->SetBarcodeStatus(IZ)V

    return-void
.end method

.method public setBarcodePropertyEnable(IZ)V
    .locals 1

    .line 155
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    invoke-virtual {v0, p1, p2}, Lcom/idata/IDataManager;->SetBarcodeStatus(IZ)V

    return-void
.end method

.method public setBatchReadingEnable(Z)V
    .locals 2

    .line 159
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_batch_reading"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetBooleanValue(Ljava/lang/String;Z)V

    return-void
.end method

.method public setBooleanValue(Ljava/lang/String;Z)V
    .locals 1

    .line 218
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    invoke-virtual {v0, p1, p2}, Lcom/idata/IDataManager;->SetBooleanValue(Ljava/lang/String;Z)V

    return-void
.end method

.method public setBroadcastAction(Ljava/lang/String;)V
    .locals 2

    .line 180
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_broad_action"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetStringValue(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setBroadcastExtra(Ljava/lang/String;)V
    .locals 2

    .line 184
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_broad_lable"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetStringValue(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setCenterMode(I)V
    .locals 2

    .line 122
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_center_mode"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetIntValue(Ljava/lang/String;I)V

    return-void
.end method

.method public setDelete(Z)V
    .locals 2

    .line 114
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_deletect"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetBooleanValue(Ljava/lang/String;Z)V

    return-void
.end method

.method public setEnableAimID(Z)V
    .locals 2

    .line 143
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_enable_aimid"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetBooleanValue(Ljava/lang/String;Z)V

    return-void
.end method

.method public setEncodeFormart(I)V
    .locals 2

    .line 110
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_charset"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetIntValue(Ljava/lang/String;I)V

    return-void
.end method

.method public setIntValue(Ljava/lang/String;I)V
    .locals 1

    .line 226
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    invoke-virtual {v0, p1, p2}, Lcom/idata/IDataManager;->SetIntValue(Ljava/lang/String;I)V

    return-void
.end method

.method public setIntervalTime(I)V
    .locals 2

    .line 106
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_interval_time"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetIntValue(Ljava/lang/String;I)V

    return-void
.end method

.method public setMultiBarEnable(Z)V
    .locals 2

    .line 130
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_decode_multi_enable"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetBooleanValue(Ljava/lang/String;Z)V

    return-void
.end method

.method public setMultiBarNumber(I)V
    .locals 2

    .line 139
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_multi_number"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetIntValue(Ljava/lang/String;I)V

    return-void
.end method

.method public setMultiBarPreciseStatus(Z)V
    .locals 2

    .line 135
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_decode_multy_exactlynbarcodes"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetBooleanValue(Ljava/lang/String;Z)V

    return-void
.end method

.method public setOCREnable(ZI)V
    .locals 3

    const/16 v0, 0xbc0

    const/16 v1, 0xbc1

    if-eqz p1, :cond_0

    .line 208
    iget-object p1, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v2}, Lcom/idata/IDataManager;->setProperty(II)I

    .line 209
    iget-object p1, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    invoke-virtual {p1, v0, p2}, Lcom/idata/IDataManager;->setProperty(II)I

    goto :goto_0

    .line 211
    :cond_0
    iget-object p1, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const/4 p2, 0x0

    invoke-virtual {p1, v1, p2}, Lcom/idata/IDataManager;->setProperty(II)I

    .line 212
    iget-object p1, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    invoke-virtual {p1, v0, p2}, Lcom/idata/IDataManager;->setProperty(II)I

    :goto_0
    return-void
.end method

.method public setOutputMode(I)V
    .locals 2

    .line 58
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_broadcast"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetIntValue(Ljava/lang/String;I)V

    return-void
.end method

.method public setProperty(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 267
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    invoke-virtual {v0, p1, p2}, Lcom/idata/IDataManager;->SetSystemProperties(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setReleaseDecode(Z)V
    .locals 3

    if-eqz p1, :cond_0

    .line 201
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const/4 v1, 0x0

    const-string v2, "key_continus_scan"

    invoke-virtual {v0, v2, v1}, Lcom/idata/IDataManager;->SetBooleanValue(Ljava/lang/String;Z)V

    .line 202
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v2, "key_fail_beep"

    invoke-virtual {v0, v2, v1}, Lcom/idata/IDataManager;->SetBooleanValue(Ljava/lang/String;Z)V

    .line 204
    :cond_0
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "decode_enable_laseronly"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetBooleanValue(Ljava/lang/String;Z)V

    return-void
.end method

.method public setStringValue(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 234
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    invoke-virtual {v0, p1, p2}, Lcom/idata/IDataManager;->SetStringValue(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setTimeOut(I)V
    .locals 2

    .line 102
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    const-string v1, "key_outtime"

    invoke-virtual {v0, v1, p1}, Lcom/idata/IDataManager;->SetIntValue(Ljava/lang/String;I)V

    return-void
.end method

.method public unregisterScan(Landroid/os/IScanListener;)V
    .locals 1

    .line 246
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    invoke-virtual {v0, p1}, Lcom/idata/IDataManager;->unregisterScanListener(Landroid/os/IScanListener;)V

    return-void
.end method

.method public unregisterScan2(Landroid/os/IScanListener2;)V
    .locals 1

    .line 254
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    invoke-virtual {v0, p1}, Lcom/idata/IDataManager;->unregisterScanListener2(Landroid/os/IScanListener2;)V

    return-void
.end method

.method public unregisterScanImage(Landroid/os/IScanImageCallBackListener;)V
    .locals 1

    .line 262
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    invoke-virtual {v0, p1}, Lcom/idata/IDataManager;->unregisterScanImageListener(Landroid/os/IScanImageCallBackListener;)V

    return-void
.end method

.method public userExportConfig(Ljava/lang/String;)Z
    .locals 1

    .line 276
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    invoke-virtual {v0, p1}, Lcom/idata/IDataManager;->exportConfig(Ljava/lang/String;)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public userImportConfig(Ljava/lang/String;)Z
    .locals 1

    .line 272
    iget-object v0, p0, Lcom/example/iscandemo/iScanInterface;->iDataManager:Lcom/idata/IDataManager;

    invoke-virtual {v0, p1}, Lcom/idata/IDataManager;->importConfig(Ljava/lang/String;)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
