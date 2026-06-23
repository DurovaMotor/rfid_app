package com.idata.gg.reader.api.dal.communication;

/* JADX INFO: loaded from: classes.dex */
public interface OnUsbHidDeviceListener {
    void onDeviceConnectFailed(AndroidUsbHidClient androidUsbHidClient);

    void onDeviceConnected(AndroidUsbHidClient androidUsbHidClient);
}
