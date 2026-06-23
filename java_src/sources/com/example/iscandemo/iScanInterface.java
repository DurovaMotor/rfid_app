package com.example.iscandemo;

import android.content.Context;
import android.os.IScanImageCallBackListener;
import android.os.IScanListener;
import android.os.IScanListener2;
import com.idata.IDataManager;

/* JADX INFO: loaded from: classes.dex */
public class iScanInterface {
    private IDataManager iDataManager;
    private Context mContext;

    public iScanInterface(Context context) {
        this.mContext = context;
        this.iDataManager = (IDataManager) context.getSystemService("idata");
    }

    public int getEngineType() {
        IDataManager iDataManager = this.iDataManager;
        if (iDataManager != null) {
            return iDataManager.getEngineType();
        }
        return 0;
    }

    public void open() {
        IDataManager iDataManager = this.iDataManager;
        if (iDataManager != null) {
            iDataManager.openScan();
        }
    }

    public void close() {
        IDataManager iDataManager = this.iDataManager;
        if (iDataManager != null) {
            iDataManager.closeScan();
        }
    }

    public void scan_start() {
        IDataManager iDataManager = this.iDataManager;
        if (iDataManager != null) {
            iDataManager.startScan();
        }
    }

    public void scan_stop() {
        IDataManager iDataManager = this.iDataManager;
        if (iDataManager != null) {
            iDataManager.stopScan();
        }
    }

    public void lockScanKey(boolean z) {
        this.iDataManager.SetBooleanValue(ConstantUtil.key_lock_Scankey, z);
    }

    public void setOutputMode(int i) {
        this.iDataManager.SetIntValue(ConstantUtil.key_broadcast, i);
    }

    public void enablePlayBeep(boolean z) {
        this.iDataManager.SetBooleanValue(ConstantUtil.key_beep, z);
    }

    public void enableFailurePlayBeep(boolean z) {
        this.iDataManager.SetBooleanValue(ConstantUtil.key_beep_bad, z);
    }

    public void enablePlayVibrate(boolean z) {
        this.iDataManager.SetBooleanValue(ConstantUtil.key_vibrate, z);
    }

    public void lightSet(boolean z) {
        this.iDataManager.SetBooleanValue(ConstantUtil.key_light, z);
    }

    public void enableAddKeyValue(int i) {
        this.iDataManager.SetIntValue(ConstantUtil.key_terminator, i);
    }

    public void addPrefix(String str) {
        this.iDataManager.SetStringValue(ConstantUtil.key_prefix, str);
    }

    public void addSuffix(String str) {
        this.iDataManager.SetStringValue(ConstantUtil.key_suffix, str);
    }

    public void filterCharacter(String str) {
        this.iDataManager.SetStringValue(ConstantUtil.key_filter_character, str);
    }

    public void continuousScan(boolean z) {
        this.iDataManager.SetBooleanValue(ConstantUtil.key_continus_scan, z);
    }

    public void effortScan(boolean z) {
        this.iDataManager.SetBooleanValue(ConstantUtil.key_scan_stop, z);
    }

    public void setTimeOut(int i) {
        this.iDataManager.SetIntValue(ConstantUtil.key_outtime, i);
    }

    public void setIntervalTime(int i) {
        this.iDataManager.SetIntValue(ConstantUtil.key_interval_time, i);
    }

    public void setEncodeFormart(int i) {
        this.iDataManager.SetIntValue(ConstantUtil.key_charset, i);
    }

    public void setDelete(boolean z) {
        this.iDataManager.SetBooleanValue(ConstantUtil.key_deletect, z);
    }

    public void resetScan() {
        this.iDataManager.resetScan();
    }

    public void setCenterMode(int i) {
        this.iDataManager.SetIntValue(ConstantUtil.key_center_mode, i);
    }

    public void setAimLightMode(int i) {
        this.iDataManager.SetIntValue(ConstantUtil.key_aim_light, i);
    }

    public void setMultiBarEnable(boolean z) {
        this.iDataManager.SetBooleanValue(ConstantUtil.key_decode_multi_enable, z);
    }

    public void setMultiBarPreciseStatus(boolean z) {
        this.iDataManager.SetBooleanValue(ConstantUtil.key_decode_multy_exactlynbarcodes, z);
    }

    public void setMultiBarNumber(int i) {
        this.iDataManager.SetIntValue(ConstantUtil.key_multi_number, i);
    }

    public void setEnableAimID(boolean z) {
        this.iDataManager.SetBooleanValue(ConstantUtil.key_enable_aimid, z);
    }

    public boolean getEnableAimID() {
        return this.iDataManager.GetBooleanValue(ConstantUtil.key_enable_aimid, false);
    }

    public void setBarcodeEnable(int i, boolean z) {
        this.iDataManager.SetBarcodeStatus(i, z);
    }

    public void setBarcodePropertyEnable(int i, boolean z) {
        this.iDataManager.SetBarcodeStatus(i, z);
    }

    public void setBatchReadingEnable(boolean z) {
        this.iDataManager.SetBooleanValue(ConstantUtil.key_batch_reading, z);
    }

    public void enableBackKey(Boolean bool) {
        if (bool.booleanValue()) {
            this.iDataManager.SetSystemProperties("persist.sys.udef.backkey", "1");
        } else {
            this.iDataManager.SetSystemProperties("persist.sys.udef.backkey", "0");
        }
    }

    public void importQRConfig(String str) {
        this.iDataManager.SetStringValue(ConstantUtil.key_custom_import_config, str);
    }

    public void saveImageMode(int i) {
        this.iDataManager.SetIntValue(ConstantUtil.key_save_image, i);
    }

    public void setBroadcastAction(String str) {
        this.iDataManager.SetStringValue(ConstantUtil.key_broad_action, str);
    }

    public void setBroadcastExtra(String str) {
        this.iDataManager.SetStringValue(ConstantUtil.key_broad_lable, str);
    }

    public String getBroadcastAction() {
        return this.iDataManager.GetStringValue(ConstantUtil.key_broad_action, "");
    }

    public String getBroadcastExtra() {
        return this.iDataManager.GetStringValue(ConstantUtil.key_broad_lable, "");
    }

    public String getDecodeVersion(int i) {
        return this.iDataManager.getDecodeVersion(i);
    }

    public void setReleaseDecode(boolean z) {
        if (z) {
            this.iDataManager.SetBooleanValue(ConstantUtil.key_continus_scan, false);
            this.iDataManager.SetBooleanValue(ConstantUtil.key_beep_bad, false);
        }
        this.iDataManager.SetBooleanValue(ConstantUtil.decode_enable_laseronly, z);
    }

    public void setOCREnable(boolean z, int i) {
        if (z) {
            this.iDataManager.setProperty(3009, 1);
            this.iDataManager.setProperty(3008, i);
        } else {
            this.iDataManager.setProperty(3009, 0);
            this.iDataManager.setProperty(3008, 0);
        }
    }

    public void setBooleanValue(String str, boolean z) {
        this.iDataManager.SetBooleanValue(str, z);
    }

    public boolean getBooleanValue(String str) {
        return this.iDataManager.GetBooleanValue(str, false);
    }

    public void setIntValue(String str, int i) {
        this.iDataManager.SetIntValue(str, i);
    }

    public int getIntValue(String str) {
        return this.iDataManager.GetIntValue(str, 0);
    }

    public void setStringValue(String str, String str2) {
        this.iDataManager.SetStringValue(str, str2);
    }

    public String getStringValue(String str) {
        return this.iDataManager.GetStringValue(str, "");
    }

    public void registerScan(IScanListener iScanListener) {
        this.iDataManager.registerScanListener(iScanListener);
    }

    public void unregisterScan(IScanListener iScanListener) {
        this.iDataManager.unregisterScanListener(iScanListener);
    }

    public void registerScan2(IScanListener2 iScanListener2) {
        this.iDataManager.registerScanListener2(iScanListener2);
    }

    public void unregisterScan2(IScanListener2 iScanListener2) {
        this.iDataManager.unregisterScanListener2(iScanListener2);
    }

    public void registerScanImage(IScanImageCallBackListener iScanImageCallBackListener) {
        this.iDataManager.registerScanImageListener(iScanImageCallBackListener);
    }

    public void unregisterScanImage(IScanImageCallBackListener iScanImageCallBackListener) {
        this.iDataManager.unregisterScanImageListener(iScanImageCallBackListener);
    }

    public void setProperty(String str, String str2) {
        this.iDataManager.SetSystemProperties(str, str2);
    }

    public boolean userImportConfig(String str) {
        return this.iDataManager.importConfig(str) != -1;
    }

    public boolean userExportConfig(String str) {
        return this.iDataManager.exportConfig(str) != -1;
    }

    public byte[] getLastImage() {
        return this.iDataManager.GetLastImage();
    }

    public boolean isIScanPlus() {
        return Class.forName("com.idata.IDataManager").getMethod("registerScanResultListener", Class.forName("android.os.IScanResultListener")) != null;
    }

    public String decodeImage(String str) {
        return this.iDataManager.getImageDecode(str);
    }

    public String decodeImagePlus(String str) {
        return getStringValue("get_idata_image_decode," + str);
    }
}
