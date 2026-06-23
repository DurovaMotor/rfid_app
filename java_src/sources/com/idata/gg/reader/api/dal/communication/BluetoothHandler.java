package com.idata.gg.reader.api.dal.communication;

import android.bluetooth.BluetoothDevice;

/* JADX INFO: loaded from: classes.dex */
public interface BluetoothHandler {
    void dispense(BluetoothDevice bluetoothDevice);

    void finishDiscover();

    void startDiscover();
}
