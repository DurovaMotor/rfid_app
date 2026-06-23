package com.idata.peripheral.ble;

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.bluetooth.BluetoothGattCharacteristic;
import android.bluetooth.BluetoothGattDescriptor;
import android.bluetooth.BluetoothGattServer;
import android.bluetooth.BluetoothGattServerCallback;
import android.bluetooth.BluetoothGattService;
import android.bluetooth.BluetoothManager;
import android.bluetooth.le.AdvertiseCallback;
import android.bluetooth.le.AdvertiseData;
import android.bluetooth.le.AdvertiseSettings;
import android.bluetooth.le.BluetoothLeAdvertiser;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Handler;
import android.os.Looper;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Queue;
import java.util.Set;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentLinkedQueue;

/* JADX INFO: loaded from: classes.dex */
public class BluetoothPeripheralManager {
    private static final String ADDRESS_IS_NULL = "address is null";
    private static final String BLUETOOTH_MANAGER_IS_NULL = "BluetoothManager is null";
    private static final String CENTRAL_IS_NULL = "central is null";
    private static final String CHARACTERISTIC_IS_NULL = "characteristic is null";
    private static final String CHARACTERISTIC_VALUE_IS_NULL = "characteristic value is null";
    private static final String CONTEXT_IS_NULL = "context is null";
    private static final String DEVICE_IS_NULL = "device is null";
    private static final String SERVICE_IS_NULL = "service is null";
    private final BluetoothAdapter bluetoothAdapter;
    private final BluetoothGattServer bluetoothGattServer;
    private final BluetoothLeAdvertiser bluetoothLeAdvertiser;
    private final BluetoothManager bluetoothManager;
    private final BluetoothPeripheralManagerCallback callback;
    private final Context context;
    private static final String TAG = BluetoothPeripheralManager.class.getSimpleName();
    protected static final UUID CCC_DESCRIPTOR_UUID = UUID.fromString("00002902-0000-1000-8000-00805f9b34fb");
    private final Handler mainHandler = new Handler(Looper.getMainLooper());
    protected final Queue<Runnable> commandQueue = new ConcurrentLinkedQueue();
    private final HashMap<BluetoothGattCharacteristic, byte[]> writeLongCharacteristicTemporaryBytes = new HashMap<>();
    private final HashMap<BluetoothGattDescriptor, byte[]> writeLongDescriptorTemporaryBytes = new HashMap<>();
    private final Map<String, BluetoothCentral> connectedCentralsMap = new ConcurrentHashMap();
    private BluetoothGattCharacteristic currentNotifyCharacteristic = null;
    private byte[] currentNotifyValue = new byte[0];
    private volatile boolean commandQueueBusy = false;
    protected final BluetoothGattServerCallback bluetoothGattServerCallback = new BluetoothGattServerCallback() { // from class: com.idata.peripheral.ble.BluetoothPeripheralManager.1
        @Override // android.bluetooth.BluetoothGattServerCallback
        public void onConnectionStateChange(BluetoothDevice bluetoothDevice, int i, int i2) {
            if (i != 0) {
                Logger.i(BluetoothPeripheralManager.TAG, "Device '%s' disconnected with status %d", bluetoothDevice.getName(), Integer.valueOf(i));
                handleDeviceDisconnected(bluetoothDevice);
            } else {
                if (i2 == 2) {
                    if (BluetoothPeripheralManager.this.connectedCentralsMap.containsKey(bluetoothDevice.getAddress())) {
                        return;
                    }
                    BluetoothPeripheralManager.this.bluetoothGattServer.connect(bluetoothDevice, false);
                    handleDeviceConnected(bluetoothDevice);
                    return;
                }
                if (i2 == 0 && BluetoothPeripheralManager.this.connectedCentralsMap.containsKey(bluetoothDevice.getAddress())) {
                    handleDeviceDisconnected(bluetoothDevice);
                }
            }
        }

        private void handleDeviceConnected(BluetoothDevice bluetoothDevice) {
            Logger.i(BluetoothPeripheralManager.TAG, "Central '%s' (%s) connected", bluetoothDevice.getName(), bluetoothDevice.getAddress());
            final BluetoothCentral bluetoothCentral = new BluetoothCentral(bluetoothDevice.getAddress(), bluetoothDevice.getName());
            BluetoothPeripheralManager.this.connectedCentralsMap.put(bluetoothCentral.getAddress(), bluetoothCentral);
            BluetoothPeripheralManager.this.mainHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheralManager.1.1
                @Override // java.lang.Runnable
                public void run() {
                    BluetoothPeripheralManager.this.callback.onCentralConnected(bluetoothCentral);
                }
            });
        }

        private void handleDeviceDisconnected(BluetoothDevice bluetoothDevice) {
            final BluetoothCentral central = BluetoothPeripheralManager.this.getCentral(bluetoothDevice);
            Logger.i(BluetoothPeripheralManager.TAG, "Central '%s' (%s) disconnected", central.getName(), central.getAddress());
            BluetoothPeripheralManager.this.mainHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheralManager.1.2
                @Override // java.lang.Runnable
                public void run() {
                    BluetoothPeripheralManager.this.callback.onCentralDisconnected(central);
                }
            });
            BluetoothPeripheralManager.this.removeCentral(bluetoothDevice);
        }

        @Override // android.bluetooth.BluetoothGattServerCallback
        public void onServiceAdded(final int i, final BluetoothGattService bluetoothGattService) {
            BluetoothPeripheralManager.this.mainHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheralManager.1.3
                @Override // java.lang.Runnable
                public void run() {
                    BluetoothPeripheralManager.this.callback.onServiceAdded(GattStatus.fromValue(i), bluetoothGattService);
                }
            });
            BluetoothPeripheralManager.this.completedCommand();
        }

        @Override // android.bluetooth.BluetoothGattServerCallback
        public void onCharacteristicReadRequest(final BluetoothDevice bluetoothDevice, final int i, final int i2, final BluetoothGattCharacteristic bluetoothGattCharacteristic) {
            Logger.i(BluetoothPeripheralManager.TAG, "read request for characteristic <%s> with offset %d", bluetoothGattCharacteristic.getUuid(), Integer.valueOf(i2));
            final BluetoothCentral central = BluetoothPeripheralManager.this.getCentral(bluetoothDevice);
            BluetoothPeripheralManager.this.mainHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheralManager.1.4
                @Override // java.lang.Runnable
                public void run() {
                    if (i2 == 0) {
                        BluetoothPeripheralManager.this.callback.onCharacteristicRead(central, bluetoothGattCharacteristic);
                    }
                    BluetoothPeripheralManager.this.bluetoothGattServer.sendResponse(bluetoothDevice, i, 0, i2, BluetoothPeripheralManager.this.chopValue(bluetoothGattCharacteristic.getValue(), i2));
                }
            });
        }

        @Override // android.bluetooth.BluetoothGattServerCallback
        public void onCharacteristicWriteRequest(final BluetoothDevice bluetoothDevice, final int i, final BluetoothGattCharacteristic bluetoothGattCharacteristic, final boolean z, final boolean z2, final int i2, byte[] bArr) {
            String str = BluetoothPeripheralManager.TAG;
            Object[] objArr = new Object[4];
            objArr[0] = z2 ? "WITH_RESPONSE" : "WITHOUT_RESPONSE";
            objArr[1] = BluetoothBytesParser.bytes2String(bArr);
            objArr[2] = Integer.valueOf(i2);
            objArr[3] = bluetoothGattCharacteristic.getUuid();
            Logger.i(str, "write characteristic %s request <%s> offset %d for <%s>", objArr);
            final byte[] bArrNonnullOf = BluetoothPeripheralManager.this.nonnullOf(bArr);
            final BluetoothCentral central = BluetoothPeripheralManager.this.getCentral(bluetoothDevice);
            BluetoothPeripheralManager.this.mainHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheralManager.1.5
                @Override // java.lang.Runnable
                public void run() {
                    GattStatus gattStatusOnCharacteristicWrite = GattStatus.SUCCESS;
                    if (!z) {
                        gattStatusOnCharacteristicWrite = BluetoothPeripheralManager.this.callback.onCharacteristicWrite(central, bluetoothGattCharacteristic, bArrNonnullOf);
                        if (gattStatusOnCharacteristicWrite == GattStatus.SUCCESS) {
                            bluetoothGattCharacteristic.setValue(bArrNonnullOf);
                        }
                    } else if (i2 == 0) {
                        BluetoothPeripheralManager.this.writeLongCharacteristicTemporaryBytes.put(bluetoothGattCharacteristic, bArrNonnullOf);
                    } else {
                        byte[] bArr2 = (byte[]) BluetoothPeripheralManager.this.writeLongCharacteristicTemporaryBytes.get(bluetoothGattCharacteristic);
                        if (bArr2 != null && i2 == bArr2.length) {
                            BluetoothPeripheralManager.this.writeLongCharacteristicTemporaryBytes.put(bluetoothGattCharacteristic, BluetoothBytesParser.mergeArrays(bArr2, bArrNonnullOf));
                        } else {
                            gattStatusOnCharacteristicWrite = GattStatus.INVALID_OFFSET;
                        }
                    }
                    if (z2) {
                        BluetoothPeripheralManager.this.bluetoothGattServer.sendResponse(bluetoothDevice, i, gattStatusOnCharacteristicWrite.value, i2, bArrNonnullOf);
                    }
                }
            });
        }

        @Override // android.bluetooth.BluetoothGattServerCallback
        public void onDescriptorReadRequest(final BluetoothDevice bluetoothDevice, final int i, final int i2, final BluetoothGattDescriptor bluetoothGattDescriptor) {
            Logger.i(BluetoothPeripheralManager.TAG, "read request for descriptor <%s> with offset %d", bluetoothGattDescriptor.getUuid(), Integer.valueOf(i2));
            final BluetoothCentral central = BluetoothPeripheralManager.this.getCentral(bluetoothDevice);
            BluetoothPeripheralManager.this.mainHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheralManager.1.6
                @Override // java.lang.Runnable
                public void run() {
                    if (i2 == 0) {
                        BluetoothPeripheralManager.this.callback.onDescriptorRead(central, bluetoothGattDescriptor);
                    }
                    BluetoothPeripheralManager.this.bluetoothGattServer.sendResponse(bluetoothDevice, i, 0, i2, BluetoothPeripheralManager.this.chopValue(bluetoothGattDescriptor.getValue(), i2));
                }
            });
        }

        @Override // android.bluetooth.BluetoothGattServerCallback
        public void onDescriptorWriteRequest(final BluetoothDevice bluetoothDevice, final int i, final BluetoothGattDescriptor bluetoothGattDescriptor, final boolean z, final boolean z2, final int i2, byte[] bArr) {
            final byte[] bArrNonnullOf = BluetoothPeripheralManager.this.nonnullOf(bArr);
            final BluetoothGattCharacteristic bluetoothGattCharacteristic = (BluetoothGattCharacteristic) Objects.requireNonNull(bluetoothGattDescriptor.getCharacteristic(), "Descriptor does not have characteristic");
            String str = BluetoothPeripheralManager.TAG;
            Object[] objArr = new Object[4];
            objArr[0] = z2 ? "WITH_RESPONSE" : "WITHOUT_RESPONSE";
            objArr[1] = BluetoothBytesParser.bytes2String(bArr);
            objArr[2] = Integer.valueOf(i2);
            objArr[3] = bluetoothGattDescriptor.getUuid();
            Logger.i(str, "write descriptor %s request <%s> offset %d for <%s>", objArr);
            final BluetoothCentral central = BluetoothPeripheralManager.this.getCentral(bluetoothDevice);
            BluetoothPeripheralManager.this.mainHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheralManager.1.7
                @Override // java.lang.Runnable
                public void run() {
                    GattStatus gattStatusOnDescriptorWrite = GattStatus.SUCCESS;
                    if (bluetoothGattDescriptor.getUuid().equals(BluetoothPeripheralManager.CCC_DESCRIPTOR_UUID)) {
                        gattStatusOnDescriptorWrite = checkCccDescriptorValue(bArrNonnullOf, bluetoothGattCharacteristic);
                    } else if (!z) {
                        gattStatusOnDescriptorWrite = BluetoothPeripheralManager.this.callback.onDescriptorWrite(central, bluetoothGattDescriptor, bArrNonnullOf);
                    } else if (i2 == 0) {
                        BluetoothPeripheralManager.this.writeLongDescriptorTemporaryBytes.put(bluetoothGattDescriptor, bArrNonnullOf);
                    } else {
                        byte[] bArr2 = (byte[]) BluetoothPeripheralManager.this.writeLongDescriptorTemporaryBytes.get(bluetoothGattDescriptor);
                        if (bArr2 != null && i2 == bArr2.length) {
                            BluetoothPeripheralManager.this.writeLongDescriptorTemporaryBytes.put(bluetoothGattDescriptor, BluetoothBytesParser.mergeArrays(bArr2, bArrNonnullOf));
                        } else {
                            gattStatusOnDescriptorWrite = GattStatus.INVALID_OFFSET;
                        }
                    }
                    if (gattStatusOnDescriptorWrite == GattStatus.SUCCESS && !z) {
                        bluetoothGattDescriptor.setValue(bArrNonnullOf);
                    }
                    if (z2) {
                        BluetoothPeripheralManager.this.bluetoothGattServer.sendResponse(bluetoothDevice, i, gattStatusOnDescriptorWrite.value, i2, bArrNonnullOf);
                    }
                    if (gattStatusOnDescriptorWrite == GattStatus.SUCCESS && bluetoothGattDescriptor.getUuid().equals(BluetoothPeripheralManager.CCC_DESCRIPTOR_UUID)) {
                        if (Arrays.equals(bArrNonnullOf, BluetoothGattDescriptor.ENABLE_INDICATION_VALUE) || Arrays.equals(bArrNonnullOf, BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE)) {
                            Logger.i(BluetoothPeripheralManager.TAG, "notifying enabled for <%s>", bluetoothGattCharacteristic.getUuid());
                            BluetoothPeripheralManager.this.callback.onNotifyingEnabled(central, bluetoothGattCharacteristic);
                        } else {
                            Logger.i(BluetoothPeripheralManager.TAG, "notifying disabled for <%s>", bluetoothGattCharacteristic.getUuid());
                            BluetoothPeripheralManager.this.callback.onNotifyingDisabled(central, bluetoothGattCharacteristic);
                        }
                    }
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public GattStatus checkCccDescriptorValue(byte[] bArr, BluetoothGattCharacteristic bluetoothGattCharacteristic) {
            GattStatus gattStatus = GattStatus.SUCCESS;
            if (bArr.length != 2) {
                return GattStatus.INVALID_ATTRIBUTE_VALUE_LENGTH;
            }
            if (Arrays.equals(bArr, BluetoothGattDescriptor.ENABLE_INDICATION_VALUE) || Arrays.equals(bArr, BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE) || Arrays.equals(bArr, BluetoothGattDescriptor.DISABLE_NOTIFICATION_VALUE)) {
                if (BluetoothPeripheralManager.this.supportsIndicate(bluetoothGattCharacteristic) || !Arrays.equals(bArr, BluetoothGattDescriptor.ENABLE_INDICATION_VALUE)) {
                    return (BluetoothPeripheralManager.this.supportsNotify(bluetoothGattCharacteristic) || !Arrays.equals(bArr, BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE)) ? gattStatus : GattStatus.REQUEST_NOT_SUPPORTED;
                }
                return GattStatus.REQUEST_NOT_SUPPORTED;
            }
            return GattStatus.VALUE_NOT_ALLOWED;
        }

        @Override // android.bluetooth.BluetoothGattServerCallback
        public void onExecuteWrite(final BluetoothDevice bluetoothDevice, final int i, boolean z) {
            final BluetoothCentral central = BluetoothPeripheralManager.this.getCentral(bluetoothDevice);
            if (z) {
                BluetoothPeripheralManager.this.mainHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheralManager.1.8
                    @Override // java.lang.Runnable
                    public void run() {
                        BluetoothGattDescriptor bluetoothGattDescriptor;
                        GattStatus gattStatusOnDescriptorWrite = GattStatus.SUCCESS;
                        if (!BluetoothPeripheralManager.this.writeLongCharacteristicTemporaryBytes.isEmpty()) {
                            BluetoothGattCharacteristic bluetoothGattCharacteristic = (BluetoothGattCharacteristic) BluetoothPeripheralManager.this.writeLongCharacteristicTemporaryBytes.keySet().iterator().next();
                            if (bluetoothGattCharacteristic != null && (gattStatusOnDescriptorWrite = BluetoothPeripheralManager.this.callback.onCharacteristicWrite(central, bluetoothGattCharacteristic, (byte[]) BluetoothPeripheralManager.this.writeLongCharacteristicTemporaryBytes.get(bluetoothGattCharacteristic))) == GattStatus.SUCCESS) {
                                bluetoothGattCharacteristic.setValue((byte[]) BluetoothPeripheralManager.this.writeLongCharacteristicTemporaryBytes.get(bluetoothGattCharacteristic));
                                BluetoothPeripheralManager.this.writeLongCharacteristicTemporaryBytes.clear();
                            }
                        } else if (!BluetoothPeripheralManager.this.writeLongDescriptorTemporaryBytes.isEmpty() && (bluetoothGattDescriptor = (BluetoothGattDescriptor) BluetoothPeripheralManager.this.writeLongDescriptorTemporaryBytes.keySet().iterator().next()) != null && (gattStatusOnDescriptorWrite = BluetoothPeripheralManager.this.callback.onDescriptorWrite(central, bluetoothGattDescriptor, (byte[]) BluetoothPeripheralManager.this.writeLongDescriptorTemporaryBytes.get(bluetoothGattDescriptor))) == GattStatus.SUCCESS) {
                            bluetoothGattDescriptor.setValue((byte[]) BluetoothPeripheralManager.this.writeLongDescriptorTemporaryBytes.get(bluetoothGattDescriptor));
                            BluetoothPeripheralManager.this.writeLongDescriptorTemporaryBytes.clear();
                        }
                        BluetoothPeripheralManager.this.bluetoothGattServer.sendResponse(bluetoothDevice, i, gattStatusOnDescriptorWrite.value, 0, null);
                    }
                });
                return;
            }
            BluetoothPeripheralManager.this.writeLongCharacteristicTemporaryBytes.clear();
            BluetoothPeripheralManager.this.writeLongDescriptorTemporaryBytes.clear();
            BluetoothPeripheralManager.this.bluetoothGattServer.sendResponse(bluetoothDevice, i, GattStatus.SUCCESS.value, 0, null);
        }

        @Override // android.bluetooth.BluetoothGattServerCallback
        public void onNotificationSent(BluetoothDevice bluetoothDevice, final int i) {
            final BluetoothCentral central = BluetoothPeripheralManager.this.getCentral(bluetoothDevice);
            final BluetoothGattCharacteristic bluetoothGattCharacteristic = (BluetoothGattCharacteristic) Objects.requireNonNull(BluetoothPeripheralManager.this.currentNotifyCharacteristic);
            final byte[] bArr = (byte[]) Objects.requireNonNull(BluetoothPeripheralManager.this.currentNotifyValue);
            BluetoothPeripheralManager.this.currentNotifyValue = new byte[0];
            BluetoothPeripheralManager.this.mainHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheralManager.1.9
                @Override // java.lang.Runnable
                public void run() {
                    BluetoothPeripheralManager.this.callback.onNotificationSent(central, bArr, bluetoothGattCharacteristic, GattStatus.fromValue(i));
                }
            });
            BluetoothPeripheralManager.this.completedCommand();
        }

        @Override // android.bluetooth.BluetoothGattServerCallback
        public void onMtuChanged(BluetoothDevice bluetoothDevice, int i) {
            Logger.i(BluetoothPeripheralManager.TAG, "new MTU: %d", Integer.valueOf(i));
            BluetoothPeripheralManager.this.getCentral(bluetoothDevice).setCurrentMtu(i);
        }

        @Override // android.bluetooth.BluetoothGattServerCallback
        public void onPhyUpdate(BluetoothDevice bluetoothDevice, int i, int i2, int i3) {
            super.onPhyUpdate(bluetoothDevice, i, i2, i3);
        }

        @Override // android.bluetooth.BluetoothGattServerCallback
        public void onPhyRead(BluetoothDevice bluetoothDevice, int i, int i2, int i3) {
            super.onPhyRead(bluetoothDevice, i, i2, i3);
        }
    };
    protected final AdvertiseCallback advertiseCallback = new AdvertiseCallback() { // from class: com.idata.peripheral.ble.BluetoothPeripheralManager.2
        @Override // android.bluetooth.le.AdvertiseCallback
        public void onStartSuccess(final AdvertiseSettings advertiseSettings) {
            Logger.i(BluetoothPeripheralManager.TAG, "advertising started");
            BluetoothPeripheralManager.this.mainHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheralManager.2.1
                @Override // java.lang.Runnable
                public void run() {
                    BluetoothPeripheralManager.this.callback.onAdvertisingStarted(advertiseSettings);
                }
            });
        }

        @Override // android.bluetooth.le.AdvertiseCallback
        public void onStartFailure(int i) {
            final AdvertiseError advertiseErrorFromValue = AdvertiseError.fromValue(i);
            Logger.e(BluetoothPeripheralManager.TAG, "advertising failed with error '%s'", advertiseErrorFromValue);
            BluetoothPeripheralManager.this.mainHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheralManager.2.2
                @Override // java.lang.Runnable
                public void run() {
                    BluetoothPeripheralManager.this.callback.onAdvertiseFailure(advertiseErrorFromValue);
                }
            });
        }
    };
    private final BroadcastReceiver adapterStateReceiver = new BroadcastReceiver() { // from class: com.idata.peripheral.ble.BluetoothPeripheralManager.7
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            String action = intent.getAction();
            if (action != null && action.equals("android.bluetooth.adapter.action.STATE_CHANGED")) {
                BluetoothPeripheralManager.this.handleAdapterState(intent.getIntExtra("android.bluetooth.adapter.extra.STATE", Integer.MIN_VALUE));
            }
        }
    };

    /* JADX INFO: Access modifiers changed from: private */
    public byte[] nonnullOf(byte[] bArr) {
        return bArr == null ? new byte[0] : bArr;
    }

    protected void onAdvertisingStopped() {
        Logger.i(TAG, "advertising stopped");
        this.mainHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheralManager.3
            @Override // java.lang.Runnable
            public void run() {
                BluetoothPeripheralManager.this.callback.onAdvertisingStopped();
            }
        });
    }

    public BluetoothPeripheralManager(Context context, BluetoothManager bluetoothManager, BluetoothPeripheralManagerCallback bluetoothPeripheralManagerCallback) {
        this.context = (Context) Objects.requireNonNull(context, CONTEXT_IS_NULL);
        this.callback = (BluetoothPeripheralManagerCallback) Objects.requireNonNull(bluetoothPeripheralManagerCallback, "Callback is null");
        this.bluetoothManager = (BluetoothManager) Objects.requireNonNull(bluetoothManager, BLUETOOTH_MANAGER_IS_NULL);
        BluetoothAdapter adapter = bluetoothManager.getAdapter();
        this.bluetoothAdapter = adapter;
        this.bluetoothLeAdvertiser = adapter.getBluetoothLeAdvertiser();
        this.bluetoothGattServer = bluetoothManager.openGattServer(context, this.bluetoothGattServerCallback);
        context.registerReceiver(this.adapterStateReceiver, new IntentFilter("android.bluetooth.adapter.action.STATE_CHANGED"));
    }

    public void close() {
        stopAdvertising();
        this.context.unregisterReceiver(this.adapterStateReceiver);
        this.bluetoothGattServer.close();
    }

    public void startAdvertising(AdvertiseSettings advertiseSettings, AdvertiseData advertiseData, AdvertiseData advertiseData2) {
        if (!this.bluetoothAdapter.isMultipleAdvertisementSupported()) {
            Logger.e(TAG, "device does not support advertising");
        } else {
            this.bluetoothLeAdvertiser.startAdvertising(advertiseSettings, advertiseData, advertiseData2, this.advertiseCallback);
        }
    }

    public void stopAdvertising() {
        this.bluetoothLeAdvertiser.stopAdvertising(this.advertiseCallback);
        onAdvertisingStopped();
    }

    public boolean add(final BluetoothGattService bluetoothGattService) {
        Objects.requireNonNull(bluetoothGattService, SERVICE_IS_NULL);
        return enqueue(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheralManager.4
            @Override // java.lang.Runnable
            public void run() {
                if (BluetoothPeripheralManager.this.bluetoothGattServer.addService(bluetoothGattService)) {
                    return;
                }
                Logger.e(BluetoothPeripheralManager.TAG, "adding service %s failed", bluetoothGattService.getUuid());
                BluetoothPeripheralManager.this.completedCommand();
            }
        });
    }

    public boolean remove(BluetoothGattService bluetoothGattService) {
        Objects.requireNonNull(bluetoothGattService, SERVICE_IS_NULL);
        return this.bluetoothGattServer.removeService(bluetoothGattService);
    }

    public void removeAllServices() {
        this.bluetoothGattServer.clearServices();
    }

    public List<BluetoothGattService> getServices() {
        return this.bluetoothGattServer.getServices();
    }

    public boolean notifyCharacteristicChanged(byte[] bArr, BluetoothGattCharacteristic bluetoothGattCharacteristic) {
        Objects.requireNonNull(bArr, CHARACTERISTIC_VALUE_IS_NULL);
        Objects.requireNonNull(bluetoothGattCharacteristic, CHARACTERISTIC_IS_NULL);
        if (doesNotSupportNotifying(bluetoothGattCharacteristic)) {
            return false;
        }
        boolean z = true;
        Iterator<BluetoothDevice> it = getConnectedDevices().iterator();
        while (it.hasNext()) {
            if (!notifyCharacteristicChanged(copyOf(bArr), it.next(), bluetoothGattCharacteristic)) {
                z = false;
            }
        }
        return z;
    }

    private boolean notifyCharacteristicChanged(final byte[] bArr, final BluetoothDevice bluetoothDevice, final BluetoothGattCharacteristic bluetoothGattCharacteristic) {
        Objects.requireNonNull(bArr, CHARACTERISTIC_VALUE_IS_NULL);
        Objects.requireNonNull(bluetoothDevice, DEVICE_IS_NULL);
        Objects.requireNonNull(bluetoothGattCharacteristic, CHARACTERISTIC_IS_NULL);
        Objects.requireNonNull(bluetoothGattCharacteristic.getValue(), CHARACTERISTIC_VALUE_IS_NULL);
        boolean z = false;
        if (doesNotSupportNotifying(bluetoothGattCharacteristic)) {
            return false;
        }
        byte[] value = bluetoothGattCharacteristic.getDescriptor(CCC_DESCRIPTOR_UUID).getValue();
        if (supportsIndicate(bluetoothGattCharacteristic) && Arrays.equals(value, BluetoothGattDescriptor.ENABLE_INDICATION_VALUE)) {
            z = true;
        }
        final boolean z2 = z;
        return enqueue(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheralManager.5
            @Override // java.lang.Runnable
            public void run() {
                BluetoothPeripheralManager.this.currentNotifyValue = bArr;
                BluetoothPeripheralManager.this.currentNotifyCharacteristic = bluetoothGattCharacteristic;
                bluetoothGattCharacteristic.setValue(bArr);
                if (BluetoothPeripheralManager.this.bluetoothGattServer.notifyCharacteristicChanged(bluetoothDevice, bluetoothGattCharacteristic, z2)) {
                    return;
                }
                Logger.e(BluetoothPeripheralManager.TAG, "notifying characteristic changed failed for <%s>", bluetoothGattCharacteristic.getUuid());
                BluetoothPeripheralManager.this.completedCommand();
            }
        });
    }

    public void cancelConnection(BluetoothCentral bluetoothCentral) {
        Objects.requireNonNull(bluetoothCentral, CENTRAL_IS_NULL);
        cancelConnection(this.bluetoothAdapter.getRemoteDevice(bluetoothCentral.getAddress()));
    }

    private void cancelConnection(BluetoothDevice bluetoothDevice) {
        Objects.requireNonNull(bluetoothDevice, DEVICE_IS_NULL);
        Logger.i(TAG, "cancelConnection with '%s' (%s)", bluetoothDevice.getName(), bluetoothDevice.getAddress());
        this.bluetoothGattServer.cancelConnection(bluetoothDevice);
    }

    private List<BluetoothDevice> getConnectedDevices() {
        return this.bluetoothManager.getConnectedDevices(7);
    }

    public Set<BluetoothCentral> getConnectedCentrals() {
        return Collections.unmodifiableSet(new HashSet(this.connectedCentralsMap.values()));
    }

    private boolean enqueue(Runnable runnable) {
        boolean zAdd = this.commandQueue.add(runnable);
        if (zAdd) {
            nextCommand();
        } else {
            Logger.e(TAG, "could not enqueue command");
        }
        return zAdd;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void completedCommand() {
        this.commandQueue.poll();
        this.commandQueueBusy = false;
        nextCommand();
    }

    private void nextCommand() {
        synchronized (this) {
            if (this.commandQueueBusy) {
                return;
            }
            final Runnable runnablePeek = this.commandQueue.peek();
            if (runnablePeek == null) {
                return;
            }
            this.commandQueueBusy = true;
            this.mainHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheralManager.6
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        runnablePeek.run();
                    } catch (Exception e) {
                        Logger.e(BluetoothPeripheralManager.TAG, "command exception");
                        Logger.e(BluetoothPeripheralManager.TAG, e.toString());
                        BluetoothPeripheralManager.this.completedCommand();
                    }
                }
            });
        }
    }

    public BluetoothCentral getCentral(String str) {
        Objects.requireNonNull(str, ADDRESS_IS_NULL);
        return this.connectedCentralsMap.get(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public BluetoothCentral getCentral(BluetoothDevice bluetoothDevice) {
        Objects.requireNonNull(bluetoothDevice, DEVICE_IS_NULL);
        BluetoothCentral bluetoothCentral = this.connectedCentralsMap.get(bluetoothDevice.getAddress());
        return bluetoothCentral == null ? new BluetoothCentral(bluetoothDevice.getAddress(), bluetoothDevice.getName()) : bluetoothCentral;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void removeCentral(BluetoothDevice bluetoothDevice) {
        Objects.requireNonNull(bluetoothDevice, DEVICE_IS_NULL);
        this.connectedCentralsMap.remove(bluetoothDevice.getAddress());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void handleAdapterState(int i) {
        switch (i) {
            case 10:
                Logger.d(TAG, "bluetooth turned off");
                cancelAllConnectionsWhenBluetoothOff();
                break;
            case 11:
                Logger.d(TAG, "bluetooth turning on");
                break;
            case 12:
                Logger.d(TAG, "bluetooth turned on");
                break;
            case 13:
                Logger.d(TAG, "bluetooth turning off");
                break;
        }
    }

    private void cancelAllConnectionsWhenBluetoothOff() {
        Iterator<BluetoothCentral> it = getConnectedCentrals().iterator();
        while (it.hasNext()) {
            this.bluetoothGattServerCallback.onConnectionStateChange(this.bluetoothAdapter.getRemoteDevice(it.next().getAddress()), 0, 0);
        }
        onAdvertisingStopped();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public byte[] chopValue(byte[] bArr, int i) {
        byte[] bArr2 = new byte[0];
        return (bArr != null && i <= bArr.length) ? Arrays.copyOfRange(bArr, i, bArr.length) : bArr2;
    }

    byte[] copyOf(byte[] bArr) {
        return bArr == null ? new byte[0] : Arrays.copyOf(bArr, bArr.length);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean supportsNotify(BluetoothGattCharacteristic bluetoothGattCharacteristic) {
        return (bluetoothGattCharacteristic.getProperties() & 16) > 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean supportsIndicate(BluetoothGattCharacteristic bluetoothGattCharacteristic) {
        return (bluetoothGattCharacteristic.getProperties() & 32) > 0;
    }

    private boolean doesNotSupportNotifying(BluetoothGattCharacteristic bluetoothGattCharacteristic) {
        return (supportsIndicate(bluetoothGattCharacteristic) || supportsNotify(bluetoothGattCharacteristic)) ? false : true;
    }
}
