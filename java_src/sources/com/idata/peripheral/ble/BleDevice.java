package com.idata.peripheral.ble;

import android.bluetooth.BluetoothGattCharacteristic;
import android.bluetooth.BluetoothGattService;
import android.bluetooth.le.ScanResult;
import android.util.Log;
import com.idata.gg.reader.api.dal.communication.CommunicationInterface;
import com.idata.gg.reader.api.protocol.gx.Message;
import com.idata.gg.reader.api.protocol.gx.MsgTestWorkModeInit;
import com.idata.gg.reader.api.utils.HexUtils;
import com.idata.gg.reader.api.utils.ThreadPoolUtils;
import java.net.Socket;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public class BleDevice extends CommunicationInterface {
    private BluetoothCentralManager central;
    private String initParam;
    private BluetoothPeripheral mPeripheral;
    private BluetoothGattCharacteristic notifyCharacteristic;
    private BluetoothGattCharacteristic readCharacteristic;
    private ScanResult scanResult;
    private BleServiceCallback serviceCallback;
    private BluetoothGattCharacteristic writeCharacteristic;
    private String serviceUuid = null;
    private BluetoothPeripheralCallback peripheralCallback = new BluetoothPeripheralCallback() { // from class: com.idata.peripheral.ble.BleDevice.1
        @Override // com.idata.peripheral.ble.BluetoothPeripheralCallback
        public void onServicesDiscovered(BluetoothPeripheral bluetoothPeripheral) {
            if (BleDevice.this.serviceUuid != null) {
                for (BluetoothGattService bluetoothGattService : bluetoothPeripheral.getServices()) {
                    if (bluetoothGattService.getUuid().toString().equals(BleDevice.this.serviceUuid)) {
                        BleDevice.this.findCharacteristic(bluetoothGattService);
                    }
                }
            }
            if (BleDevice.this.serviceCallback != null) {
                BleDevice.this.serviceCallback.onServicesDiscovered(bluetoothPeripheral);
            }
        }

        @Override // com.idata.peripheral.ble.BluetoothPeripheralCallback
        public void onCharacteristicUpdate(BluetoothPeripheral bluetoothPeripheral, byte[] bArr, BluetoothGattCharacteristic bluetoothGattCharacteristic, GattStatus gattStatus) {
            Log.e("read-" + Thread.currentThread().getName(), HexUtils.bytes2HexString(bArr));
            try {
                synchronized (BleDevice.this.lockRingBuffer) {
                    while (bArr.length + BleDevice.this.ringBuffer.getDataCount() > 1048576) {
                        BleDevice.this.lockRingBuffer.wait(10000L);
                    }
                    BleDevice.this.ringBuffer.WriteBuffer(bArr, 0, bArr.length);
                    BleDevice.this.lockRingBuffer.notify();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        @Override // com.idata.peripheral.ble.BluetoothPeripheralCallback
        public void onConnectionUpdated(BluetoothPeripheral bluetoothPeripheral, int i, int i2, int i3, GattStatus gattStatus) {
            if (BleDevice.this.serviceCallback != null) {
                BleDevice.this.serviceCallback.onConnectionUpdated(bluetoothPeripheral, gattStatus);
            }
            if (gattStatus == GattStatus.SUCCESS) {
                if (!BleDevice.this.isNotifying()) {
                    BleDevice.this.setNotify(true);
                }
                BleDevice.this.setDataDispose();
            }
        }
    };

    @Override // com.idata.gg.reader.api.dal.communication.CommunicationInterface
    public void dispose() {
    }

    @Override // com.idata.gg.reader.api.dal.communication.CommunicationInterface
    public boolean open(String str, int i) {
        return false;
    }

    @Override // com.idata.gg.reader.api.dal.communication.CommunicationInterface
    public boolean open(String str, int i, int i2) {
        return false;
    }

    @Override // com.idata.gg.reader.api.dal.communication.CommunicationInterface
    public boolean open(Socket socket) {
        return false;
    }

    @Override // com.idata.gg.reader.api.dal.communication.CommunicationInterface
    public int receive(byte[] bArr) {
        return 0;
    }

    @Override // com.idata.gg.reader.api.dal.communication.CommunicationInterface
    public boolean setBufferSize(int i) {
        return false;
    }

    public BleDevice(BluetoothCentralManager bluetoothCentralManager, BluetoothPeripheral bluetoothPeripheral) {
        this.central = bluetoothCentralManager;
        this.mPeripheral = bluetoothPeripheral;
    }

    public BleServiceCallback getServiceCallback() {
        return this.serviceCallback;
    }

    public void setServiceCallback(BleServiceCallback bleServiceCallback) {
        this.serviceCallback = bleServiceCallback;
    }

    public boolean setMtu(int i) {
        BluetoothPeripheral bluetoothPeripheral = this.mPeripheral;
        if (bluetoothPeripheral != null) {
            return bluetoothPeripheral.requestMtu(i);
        }
        return false;
    }

    public boolean isNotifying() {
        BluetoothGattCharacteristic bluetoothGattCharacteristic;
        BluetoothPeripheral bluetoothPeripheral = this.mPeripheral;
        if (bluetoothPeripheral == null || (bluetoothGattCharacteristic = this.notifyCharacteristic) == null) {
            return false;
        }
        return bluetoothPeripheral.isNotifying(bluetoothGattCharacteristic);
    }

    public boolean setNotify(boolean z) {
        BluetoothGattCharacteristic bluetoothGattCharacteristic;
        BluetoothPeripheral bluetoothPeripheral = this.mPeripheral;
        if (bluetoothPeripheral == null || (bluetoothGattCharacteristic = this.notifyCharacteristic) == null) {
            return false;
        }
        return bluetoothPeripheral.setNotify(bluetoothGattCharacteristic, z);
    }

    public void setDataDispose() {
        if (this.keepReceived) {
            return;
        }
        this.keepReceived = true;
        startProcess();
    }

    public void findCharacteristic(BluetoothGattService bluetoothGattService) {
        for (BluetoothGattCharacteristic bluetoothGattCharacteristic : bluetoothGattService.getCharacteristics()) {
            if (CharacteristicProperty.isREAD(bluetoothGattCharacteristic.getProperties()) && this.readCharacteristic == null) {
                Logger.e(bluetoothGattCharacteristic.getUuid().toString(), "READ");
                this.readCharacteristic = bluetoothGattCharacteristic;
            }
            if ((CharacteristicProperty.isWRITE(bluetoothGattCharacteristic.getProperties()) || CharacteristicProperty.isWRITE_NO_RESPONSE(bluetoothGattCharacteristic.getProperties())) && this.writeCharacteristic == null) {
                Logger.e(bluetoothGattCharacteristic.getUuid().toString(), "WRITE");
                this.writeCharacteristic = bluetoothGattCharacteristic;
            }
            if (CharacteristicProperty.isNOTIFY(bluetoothGattCharacteristic.getProperties()) || CharacteristicProperty.isINDICATE(bluetoothGattCharacteristic.getProperties())) {
                if (this.notifyCharacteristic == null) {
                    Logger.e(bluetoothGattCharacteristic.getUuid().toString(), "NOTIFY,INDICATE");
                    this.notifyCharacteristic = bluetoothGattCharacteristic;
                }
            }
        }
        String str = this.initParam;
        if (str != null) {
            send(new MsgTestWorkModeInit(str, 0));
        }
    }

    public ScanResult getScanResult() {
        return this.scanResult;
    }

    public void setScanResult(ScanResult scanResult) {
        this.scanResult = scanResult;
    }

    public String getServiceUuid() {
        return this.serviceUuid;
    }

    public void setServiceUuid(String str) {
        this.serviceUuid = str;
    }

    public BluetoothPeripheral getmPeripheral() {
        return this.mPeripheral;
    }

    public void setmPeripheral(BluetoothPeripheral bluetoothPeripheral) {
        this.mPeripheral = bluetoothPeripheral;
    }

    public BluetoothCentralManager getCentral() {
        return this.central;
    }

    public void setCentral(BluetoothCentralManager bluetoothCentralManager) {
        this.central = bluetoothCentralManager;
    }

    public BluetoothGattCharacteristic getReadCharacteristic() {
        return this.readCharacteristic;
    }

    public void setReadCharacteristic(BluetoothGattCharacteristic bluetoothGattCharacteristic) {
        this.readCharacteristic = bluetoothGattCharacteristic;
    }

    public BluetoothGattCharacteristic getWriteCharacteristic() {
        return this.writeCharacteristic;
    }

    public void setWriteCharacteristic(BluetoothGattCharacteristic bluetoothGattCharacteristic) {
        this.writeCharacteristic = bluetoothGattCharacteristic;
    }

    public BluetoothGattCharacteristic getNotifyCharacteristic() {
        return this.notifyCharacteristic;
    }

    public void setNotifyCharacteristic(BluetoothGattCharacteristic bluetoothGattCharacteristic) {
        this.notifyCharacteristic = bluetoothGattCharacteristic;
    }

    @Override // com.idata.gg.reader.api.dal.communication.CommunicationInterface
    public boolean open(String str) {
        if (str != null) {
            this.initParam = str;
        }
        this.central.connectPeripheral(this.mPeripheral, this.peripheralCallback);
        return false;
    }

    @Override // com.idata.gg.reader.api.dal.communication.CommunicationInterface
    public void open() {
        this.central.connectPeripheral(this.mPeripheral, this.peripheralCallback);
    }

    @Override // com.idata.gg.reader.api.dal.communication.CommunicationInterface
    public void close() {
        this.keepReceived = false;
        this.writeCharacteristic = null;
        this.notifyCharacteristic = null;
        this.readCharacteristic = null;
        BluetoothPeripheral bluetoothPeripheral = this.mPeripheral;
        if (bluetoothPeripheral != null) {
            bluetoothPeripheral.cancelConnection();
        }
        synchronized (this.lockRingBuffer) {
            this.lockRingBuffer.notifyAll();
        }
    }

    @Override // com.idata.gg.reader.api.dal.communication.CommunicationInterface
    public void send(byte[] bArr) {
        synchronized (BleDevice.class) {
            try {
                if (this.writeCharacteristic != null && this.mPeripheral != null) {
                    int currentMtu = this.mPeripheral.getCurrentMtu() - 3;
                    int length = bArr.length / currentMtu;
                    if (bArr.length % currentMtu != 0) {
                        length++;
                    }
                    if (length == 1) {
                        this.mPeripheral.writeCharacteristic(this.writeCharacteristic, bArr, WriteType.WITHOUT_RESPONSE);
                        return;
                    }
                    for (int i = 0; i < length; i++) {
                        int i2 = i * currentMtu;
                        this.mPeripheral.writeCharacteristic(this.writeCharacteristic, Arrays.copyOfRange(bArr, i2, currentMtu + i2), WriteType.WITHOUT_RESPONSE);
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    @Override // com.idata.gg.reader.api.dal.communication.CommunicationInterface
    public void send(Message message) {
        try {
            message.pack();
            send(message.toBytes(this.isRs485));
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void startReceive() {
        ThreadPoolUtils.run(new Runnable() { // from class: com.idata.peripheral.ble.BleDevice.2
            @Override // java.lang.Runnable
            public void run() {
                while (BleDevice.this.keepReceived) {
                    try {
                    } catch (Exception unused) {
                        try {
                            Thread.sleep(3000L);
                        } catch (InterruptedException e) {
                            e.printStackTrace();
                        }
                    }
                    if (BleDevice.this.mPeripheral != null && BleDevice.this.readCharacteristic != null) {
                        if (!BleDevice.this.mPeripheral.readCharacteristic(BleDevice.this.readCharacteristic)) {
                            Thread.sleep(50L);
                        }
                    } else {
                        Thread.sleep(50L);
                    }
                }
            }
        });
    }
}
