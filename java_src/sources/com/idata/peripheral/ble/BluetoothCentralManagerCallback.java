package com.idata.peripheral.ble;

import android.bluetooth.le.ScanResult;

/* JADX INFO: loaded from: classes.dex */
public abstract class BluetoothCentralManagerCallback {
    public void onBluetoothAdapterStateChanged(int i) {
    }

    public void onConnectedPeripheral(BluetoothPeripheral bluetoothPeripheral) {
    }

    public void onConnectingPeripheral(BluetoothPeripheral bluetoothPeripheral) {
    }

    public void onConnectionFailed(BluetoothPeripheral bluetoothPeripheral, HciStatus hciStatus) {
    }

    public void onDisconnectedPeripheral(BluetoothPeripheral bluetoothPeripheral, HciStatus hciStatus) {
    }

    public void onDisconnectingPeripheral(BluetoothPeripheral bluetoothPeripheral) {
    }

    public void onDiscoveredPeripheral(BluetoothPeripheral bluetoothPeripheral, ScanResult scanResult) {
    }

    public void onScanFailed(ScanFailure scanFailure) {
    }
}
