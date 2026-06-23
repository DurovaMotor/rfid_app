package com.idata.peripheral.ble;

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.bluetooth.BluetoothGatt;
import android.bluetooth.BluetoothGattCallback;
import android.bluetooth.BluetoothGattCharacteristic;
import android.bluetooth.BluetoothGattDescriptor;
import android.bluetooth.BluetoothGattService;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Objects;
import java.util.Queue;
import java.util.Set;
import java.util.UUID;
import java.util.concurrent.ConcurrentLinkedQueue;

/* JADX INFO: loaded from: classes.dex */
public class BluetoothPeripheral {
    private static final long AVG_REQUEST_CONNECTION_PRIORITY_DURATION = 500;
    private static final int CONNECTION_TIMEOUT_IN_MS = 35000;
    private static final int DEFAULT_MTU = 23;
    private static final long DELAY_AFTER_BOND_LOST = 1000;
    private static final int DIRECT_CONNECTION_DELAY_IN_MS = 100;
    private static final int IDLE = 0;
    public static final int MAX_MTU = 517;
    private static final int MAX_TRIES = 2;
    private static final String NO_VALID_CHARACTERISTIC_PROVIDED = "no valid characteristic provided";
    private static final String NO_VALID_CHARACTERISTIC_UUID_PROVIDED = "no valid characteristic UUID provided";
    private static final String NO_VALID_DESCRIPTOR_PROVIDED = "no valid descriptor provided";
    private static final String NO_VALID_DEVICE_PROVIDED = "no valid device provided";
    private static final String NO_VALID_PERIPHERAL_CALLBACK_PROVIDED = "no valid peripheral callback provided";
    private static final String NO_VALID_PRIORITY_PROVIDED = "no valid priority provided";
    private static final String NO_VALID_SERVICE_UUID_PROVIDED = "no valid service UUID provided";
    private static final String NO_VALID_VALUE_PROVIDED = "no valid value provided";
    private static final String NO_VALID_WRITE_TYPE_PROVIDED = "no valid writeType provided";
    private static final int PAIRING_VARIANT_CONSENT = 3;
    private static final int PAIRING_VARIANT_DISPLAY_PASSKEY = 4;
    private static final int PAIRING_VARIANT_DISPLAY_PIN = 5;
    private static final int PAIRING_VARIANT_OOB_CONSENT = 6;
    private static final int PAIRING_VARIANT_PASSKEY = 1;
    private static final int PAIRING_VARIANT_PASSKEY_CONFIRMATION = 2;
    private static final int PAIRING_VARIANT_PIN = 0;
    private static final String PERIPHERAL_NOT_CONNECTED = "peripheral not connected";
    private static final int REQUEST_MTU_COMMAND = 1;
    private static final int SET_PHY_TYPE_COMMAND = 2;
    private static final int TIMEOUT_THRESHOLD_DEFAULT = 25000;
    private static final int TIMEOUT_THRESHOLD_SAMSUNG = 4500;
    private static final String VALUE_BYTE_ARRAY_IS_EMPTY = "value byte array is empty";
    private static final String VALUE_BYTE_ARRAY_IS_TOO_LONG = "value byte array is too long";
    private volatile BluetoothGatt bluetoothGatt;
    private final Handler callbackHandler;
    private long connectTimestamp;
    private final Context context;
    private BluetoothDevice device;
    private Runnable discoverServicesRunnable;
    private boolean isRetrying;
    private final InternalCallback listener;
    private int nrTries;
    protected BluetoothPeripheralCallback peripheralCallback;
    private Runnable timeoutRunnable;
    private final Transport transport;
    private static final String TAG = BluetoothPeripheral.class.getSimpleName();
    private static final UUID CCC_DESCRIPTOR_UUID = UUID.fromString("00002902-0000-1000-8000-00805f9b34fb");
    private final Queue<Runnable> commandQueue = new ConcurrentLinkedQueue();
    private String cachedName = "";
    private byte[] currentWriteBytes = new byte[0];
    private int currentCommand = 0;
    private final Set<BluetoothGattCharacteristic> notifyingCharacteristics = new HashSet();
    private final Handler mainHandler = new Handler(Looper.getMainLooper());
    private volatile boolean commandQueueBusy = false;
    private boolean bondLost = false;
    private boolean manuallyBonding = false;
    private volatile boolean peripheralInitiatedBonding = false;
    private boolean discoveryStarted = false;
    private volatile int state = 0;
    private int currentMtu = 23;
    private final BluetoothGattCallback bluetoothGattCallback = new BluetoothGattCallback() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.1
        @Override // android.bluetooth.BluetoothGattCallback
        public void onConnectionStateChange(BluetoothGatt bluetoothGatt, int i, int i2) {
            if (i2 != 1) {
                BluetoothPeripheral.this.cancelConnectionTimer();
            }
            int i3 = BluetoothPeripheral.this.state;
            BluetoothPeripheral.this.state = i2;
            HciStatus hciStatusFromValue = HciStatus.fromValue(i);
            if (hciStatusFromValue != HciStatus.SUCCESS) {
                BluetoothPeripheral.this.connectionStateChangeUnsuccessful(hciStatusFromValue, i3, i2);
                return;
            }
            if (i2 == 0) {
                BluetoothPeripheral.this.successfullyDisconnected(i3);
                return;
            }
            if (i2 == 1) {
                Logger.i(BluetoothPeripheral.TAG, "peripheral '%s' is connecting", BluetoothPeripheral.this.getAddress());
                BluetoothPeripheral.this.listener.connecting(BluetoothPeripheral.this);
            } else if (i2 == 2) {
                BluetoothPeripheral.this.successfullyConnected();
            } else if (i2 != 3) {
                Logger.e(BluetoothPeripheral.TAG, "unknown state received");
            } else {
                Logger.i(BluetoothPeripheral.TAG, "peripheral '%s' is disconnecting", BluetoothPeripheral.this.getAddress());
                BluetoothPeripheral.this.listener.disconnecting(BluetoothPeripheral.this);
            }
        }

        @Override // android.bluetooth.BluetoothGattCallback
        public void onServicesDiscovered(BluetoothGatt bluetoothGatt, int i) {
            GattStatus gattStatusFromValue = GattStatus.fromValue(i);
            if (gattStatusFromValue != GattStatus.SUCCESS) {
                Logger.e(BluetoothPeripheral.TAG, "service discovery failed due to internal error '%s', disconnecting", gattStatusFromValue);
                BluetoothPeripheral.this.disconnect();
            } else {
                Logger.i(BluetoothPeripheral.TAG, "discovered %d services for '%s'", Integer.valueOf(bluetoothGatt.getServices().size()), BluetoothPeripheral.this.getName());
                BluetoothPeripheral.this.listener.connected(BluetoothPeripheral.this);
                BluetoothPeripheral.this.callbackHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.1.1
                    @Override // java.lang.Runnable
                    public void run() {
                        BluetoothPeripheral.this.peripheralCallback.onServicesDiscovered(BluetoothPeripheral.this);
                    }
                });
            }
        }

        @Override // android.bluetooth.BluetoothGattCallback
        public void onDescriptorWrite(BluetoothGatt bluetoothGatt, final BluetoothGattDescriptor bluetoothGattDescriptor, int i) {
            final GattStatus gattStatusFromValue = GattStatus.fromValue(i);
            final BluetoothGattCharacteristic characteristic = bluetoothGattDescriptor.getCharacteristic();
            if (gattStatusFromValue != GattStatus.SUCCESS) {
                Logger.e(BluetoothPeripheral.TAG, "failed to write <%s> to descriptor of characteristic <%s> for device: '%s', status '%s' ", BluetoothBytesParser.bytes2String(BluetoothPeripheral.this.currentWriteBytes), characteristic.getUuid(), BluetoothPeripheral.this.getAddress(), gattStatusFromValue);
                if (failureThatShouldTriggerBonding(gattStatusFromValue)) {
                    return;
                }
            }
            if (!bluetoothGattDescriptor.getUuid().equals(BluetoothPeripheral.CCC_DESCRIPTOR_UUID)) {
                BluetoothPeripheral.this.callbackHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.1.3
                    @Override // java.lang.Runnable
                    public void run() {
                        BluetoothPeripheral.this.peripheralCallback.onDescriptorWrite(BluetoothPeripheral.this, BluetoothPeripheral.this.currentWriteBytes, bluetoothGattDescriptor, gattStatusFromValue);
                    }
                });
            } else {
                if (gattStatusFromValue == GattStatus.SUCCESS) {
                    byte[] bArrNonnullOf = BluetoothPeripheral.this.nonnullOf(bluetoothGattDescriptor.getValue());
                    if (Arrays.equals(bArrNonnullOf, BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE) || Arrays.equals(bArrNonnullOf, BluetoothGattDescriptor.ENABLE_INDICATION_VALUE)) {
                        BluetoothPeripheral.this.notifyingCharacteristics.add(characteristic);
                    } else if (Arrays.equals(bArrNonnullOf, BluetoothGattDescriptor.DISABLE_NOTIFICATION_VALUE)) {
                        BluetoothPeripheral.this.notifyingCharacteristics.remove(characteristic);
                    }
                }
                BluetoothPeripheral.this.callbackHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.1.2
                    @Override // java.lang.Runnable
                    public void run() {
                        BluetoothPeripheral.this.peripheralCallback.onNotificationStateUpdate(BluetoothPeripheral.this, characteristic, gattStatusFromValue);
                    }
                });
            }
            BluetoothPeripheral.this.completedCommand();
        }

        @Override // android.bluetooth.BluetoothGattCallback
        public void onDescriptorRead(BluetoothGatt bluetoothGatt, final BluetoothGattDescriptor bluetoothGattDescriptor, int i) {
            final GattStatus gattStatusFromValue = GattStatus.fromValue(i);
            if (gattStatusFromValue != GattStatus.SUCCESS) {
                Logger.e(BluetoothPeripheral.TAG, "reading descriptor <%s> failed for device '%s, status '%s'", bluetoothGattDescriptor.getUuid(), BluetoothPeripheral.this.getAddress(), gattStatusFromValue);
                if (failureThatShouldTriggerBonding(gattStatusFromValue)) {
                    return;
                }
            }
            final byte[] bArrNonnullOf = BluetoothPeripheral.this.nonnullOf(bluetoothGattDescriptor.getValue());
            BluetoothPeripheral.this.callbackHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.1.4
                @Override // java.lang.Runnable
                public void run() {
                    BluetoothPeripheral.this.peripheralCallback.onDescriptorRead(BluetoothPeripheral.this, bArrNonnullOf, bluetoothGattDescriptor, gattStatusFromValue);
                }
            });
            BluetoothPeripheral.this.completedCommand();
        }

        @Override // android.bluetooth.BluetoothGattCallback
        public void onCharacteristicChanged(BluetoothGatt bluetoothGatt, BluetoothGattCharacteristic bluetoothGattCharacteristic) {
            BluetoothPeripheral.this.peripheralCallback.onCharacteristicUpdate(BluetoothPeripheral.this, BluetoothPeripheral.this.nonnullOf(bluetoothGattCharacteristic.getValue()), bluetoothGattCharacteristic, GattStatus.SUCCESS);
        }

        @Override // android.bluetooth.BluetoothGattCallback
        public void onCharacteristicRead(BluetoothGatt bluetoothGatt, BluetoothGattCharacteristic bluetoothGattCharacteristic, int i) {
            GattStatus gattStatusFromValue = GattStatus.fromValue(i);
            if (gattStatusFromValue != GattStatus.SUCCESS) {
                Logger.e(BluetoothPeripheral.TAG, "read failed for characteristic <%s>, status '%s'", bluetoothGattCharacteristic.getUuid(), gattStatusFromValue);
                if (failureThatShouldTriggerBonding(gattStatusFromValue)) {
                    return;
                }
            }
            BluetoothPeripheral.this.peripheralCallback.onCharacteristicUpdate(BluetoothPeripheral.this, BluetoothPeripheral.this.nonnullOf(bluetoothGattCharacteristic.getValue()), bluetoothGattCharacteristic, gattStatusFromValue);
            BluetoothPeripheral.this.completedCommand();
        }

        @Override // android.bluetooth.BluetoothGattCallback
        public void onCharacteristicWrite(BluetoothGatt bluetoothGatt, BluetoothGattCharacteristic bluetoothGattCharacteristic, int i) {
            GattStatus gattStatusFromValue = GattStatus.fromValue(i);
            if (gattStatusFromValue != GattStatus.SUCCESS) {
                Logger.e(BluetoothPeripheral.TAG, "writing <%s> to characteristic <%s> failed, status '%s'", BluetoothBytesParser.bytes2String(BluetoothPeripheral.this.currentWriteBytes), bluetoothGattCharacteristic.getUuid(), gattStatusFromValue);
                if (failureThatShouldTriggerBonding(gattStatusFromValue)) {
                    return;
                }
            }
            byte[] bArr = BluetoothPeripheral.this.currentWriteBytes;
            BluetoothPeripheral.this.currentWriteBytes = new byte[0];
            BluetoothPeripheral.this.peripheralCallback.onCharacteristicWrite(BluetoothPeripheral.this, bArr, bluetoothGattCharacteristic, gattStatusFromValue);
            BluetoothPeripheral.this.completedCommand();
        }

        private boolean failureThatShouldTriggerBonding(GattStatus gattStatus) {
            if ((gattStatus != GattStatus.AUTHORIZATION_FAILED && gattStatus != GattStatus.INSUFFICIENT_AUTHENTICATION && gattStatus != GattStatus.INSUFFICIENT_ENCRYPTION) || Build.VERSION.SDK_INT >= 26) {
                return false;
            }
            Logger.i(BluetoothPeripheral.TAG, "operation will be retried after bonding, bonding should be in progress");
            return true;
        }

        @Override // android.bluetooth.BluetoothGattCallback
        public void onReadRemoteRssi(BluetoothGatt bluetoothGatt, final int i, int i2) {
            final GattStatus gattStatusFromValue = GattStatus.fromValue(i2);
            if (gattStatusFromValue != GattStatus.SUCCESS) {
                Logger.e(BluetoothPeripheral.TAG, "reading RSSI failed, status '%s'", gattStatusFromValue);
            }
            BluetoothPeripheral.this.callbackHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.1.5
                @Override // java.lang.Runnable
                public void run() {
                    BluetoothPeripheral.this.peripheralCallback.onReadRemoteRssi(BluetoothPeripheral.this, i, gattStatusFromValue);
                }
            });
            BluetoothPeripheral.this.completedCommand();
        }

        @Override // android.bluetooth.BluetoothGattCallback
        public void onMtuChanged(BluetoothGatt bluetoothGatt, final int i, int i2) {
            final GattStatus gattStatusFromValue = GattStatus.fromValue(i2);
            if (gattStatusFromValue != GattStatus.SUCCESS) {
                Logger.e(BluetoothPeripheral.TAG, "change MTU failed, status '%s'", gattStatusFromValue);
            }
            BluetoothPeripheral.this.currentMtu = i;
            BluetoothPeripheral.this.callbackHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.1.6
                @Override // java.lang.Runnable
                public void run() {
                    BluetoothPeripheral.this.peripheralCallback.onMtuChanged(BluetoothPeripheral.this, i, gattStatusFromValue);
                }
            });
            if (BluetoothPeripheral.this.currentCommand == 1) {
                BluetoothPeripheral.this.currentCommand = 0;
                BluetoothPeripheral.this.completedCommand();
            }
        }

        @Override // android.bluetooth.BluetoothGattCallback
        public void onPhyRead(BluetoothGatt bluetoothGatt, final int i, final int i2, int i3) {
            final GattStatus gattStatusFromValue = GattStatus.fromValue(i3);
            if (gattStatusFromValue != GattStatus.SUCCESS) {
                Logger.e(BluetoothPeripheral.TAG, "read Phy failed, status '%s'", gattStatusFromValue);
            } else {
                Logger.i(BluetoothPeripheral.TAG, "updated Phy: tx = %s, rx = %s", PhyType.fromValue(i), PhyType.fromValue(i2));
            }
            BluetoothPeripheral.this.callbackHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.1.7
                @Override // java.lang.Runnable
                public void run() {
                    BluetoothPeripheral.this.peripheralCallback.onPhyUpdate(BluetoothPeripheral.this, PhyType.fromValue(i), PhyType.fromValue(i2), gattStatusFromValue);
                }
            });
            BluetoothPeripheral.this.completedCommand();
        }

        @Override // android.bluetooth.BluetoothGattCallback
        public void onPhyUpdate(BluetoothGatt bluetoothGatt, final int i, final int i2, int i3) {
            final GattStatus gattStatusFromValue = GattStatus.fromValue(i3);
            if (gattStatusFromValue != GattStatus.SUCCESS) {
                Logger.e(BluetoothPeripheral.TAG, "update Phy failed, status '%s'", gattStatusFromValue);
            } else {
                Logger.i(BluetoothPeripheral.TAG, "updated Phy: tx = %s, rx = %s", PhyType.fromValue(i), PhyType.fromValue(i2));
            }
            BluetoothPeripheral.this.callbackHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.1.8
                @Override // java.lang.Runnable
                public void run() {
                    BluetoothPeripheral.this.peripheralCallback.onPhyUpdate(BluetoothPeripheral.this, PhyType.fromValue(i), PhyType.fromValue(i2), gattStatusFromValue);
                }
            });
            if (BluetoothPeripheral.this.currentCommand == 2) {
                BluetoothPeripheral.this.currentCommand = 0;
                BluetoothPeripheral.this.completedCommand();
            }
        }

        public void onConnectionUpdated(BluetoothGatt bluetoothGatt, final int i, final int i2, final int i3, int i4) {
            final GattStatus gattStatusFromValue = GattStatus.fromValue(i4);
            if (gattStatusFromValue == GattStatus.SUCCESS) {
                Logger.d(BluetoothPeripheral.TAG, String.format(Locale.ENGLISH, "connection parameters: interval=%.1fms latency=%d timeout=%ds", Float.valueOf(i * 1.25f), Integer.valueOf(i2), Integer.valueOf(i3 / 100)));
            } else {
                Logger.e(BluetoothPeripheral.TAG, "connection parameters update failed with status '%s'", gattStatusFromValue);
            }
            BluetoothPeripheral.this.callbackHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.1.9
                @Override // java.lang.Runnable
                public void run() {
                    BluetoothPeripheral.this.peripheralCallback.onConnectionUpdated(BluetoothPeripheral.this, i, i2, i3, gattStatusFromValue);
                }
            });
        }

        @Override // android.bluetooth.BluetoothGattCallback
        public void onServiceChanged(BluetoothGatt bluetoothGatt) {
            Logger.d(BluetoothPeripheral.TAG, "onServiceChangedCalled");
            BluetoothPeripheral.this.commandQueue.clear();
            BluetoothPeripheral.this.commandQueueBusy = false;
            BluetoothPeripheral.this.delayedDiscoverServices(100L);
        }
    };
    private final BroadcastReceiver bondStateReceiver = new BroadcastReceiver() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.4
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            BluetoothDevice bluetoothDevice;
            String action = intent.getAction();
            if (action != null && (bluetoothDevice = (BluetoothDevice) intent.getParcelableExtra("android.bluetooth.device.extra.DEVICE")) != null && bluetoothDevice.getAddress().equalsIgnoreCase(BluetoothPeripheral.this.getAddress()) && action.equals("android.bluetooth.device.action.BOND_STATE_CHANGED")) {
                BluetoothPeripheral.this.handleBondStateChange(intent.getIntExtra("android.bluetooth.device.extra.BOND_STATE", Integer.MIN_VALUE), intent.getIntExtra("android.bluetooth.device.extra.PREVIOUS_BOND_STATE", Integer.MIN_VALUE));
            }
        }
    };
    private final BroadcastReceiver pairingRequestBroadcastReceiver = new BroadcastReceiver() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.11
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            String pincode;
            BluetoothDevice bluetoothDevice = (BluetoothDevice) intent.getParcelableExtra("android.bluetooth.device.extra.DEVICE");
            if (bluetoothDevice != null && bluetoothDevice.getAddress().equalsIgnoreCase(BluetoothPeripheral.this.getAddress())) {
                int intExtra = intent.getIntExtra("android.bluetooth.device.extra.PAIRING_VARIANT", Integer.MIN_VALUE);
                Logger.d(BluetoothPeripheral.TAG, "pairing request received: " + BluetoothPeripheral.this.pairingVariantToString(intExtra) + " (" + intExtra + ")");
                if (intExtra != 0 || (pincode = BluetoothPeripheral.this.listener.getPincode(BluetoothPeripheral.this)) == null) {
                    return;
                }
                Logger.d(BluetoothPeripheral.TAG, "setting PIN code for this peripheral using '%s'", pincode);
                bluetoothDevice.setPin(pincode.getBytes());
                abortBroadcast();
            }
        }
    };

    interface InternalCallback {
        void connectFailed(BluetoothPeripheral bluetoothPeripheral, HciStatus hciStatus);

        void connected(BluetoothPeripheral bluetoothPeripheral);

        void connecting(BluetoothPeripheral bluetoothPeripheral);

        void disconnected(BluetoothPeripheral bluetoothPeripheral, HciStatus hciStatus);

        void disconnecting(BluetoothPeripheral bluetoothPeripheral);

        String getPincode(BluetoothPeripheral bluetoothPeripheral);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String pairingVariantToString(int i) {
        switch (i) {
            case 0:
                return "PAIRING_VARIANT_PIN";
            case 1:
                return "PAIRING_VARIANT_PASSKEY";
            case 2:
                return "PAIRING_VARIANT_PASSKEY_CONFIRMATION";
            case 3:
                return "PAIRING_VARIANT_CONSENT";
            case 4:
                return "PAIRING_VARIANT_DISPLAY_PASSKEY";
            case 5:
                return "PAIRING_VARIANT_DISPLAY_PIN";
            case 6:
                return "PAIRING_VARIANT_OOB_CONSENT";
            default:
                return "UNKNOWN";
        }
    }

    byte[] nonnullOf(byte[] bArr) {
        return bArr == null ? new byte[0] : bArr;
    }

    static /* synthetic */ int access$2708(BluetoothPeripheral bluetoothPeripheral) {
        int i = bluetoothPeripheral.nrTries;
        bluetoothPeripheral.nrTries = i + 1;
        return i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void successfullyConnected() {
        BondState bondState = getBondState();
        Logger.i(TAG, "connected to '%s' (%s) in %.1fs", getName(), bondState, Float.valueOf((SystemClock.elapsedRealtime() - this.connectTimestamp) / 1000.0f));
        if (bondState == BondState.NONE || bondState == BondState.BONDED) {
            delayedDiscoverServices(getServiceDiscoveryDelay(bondState));
        } else if (bondState == BondState.BONDING) {
            Logger.i(TAG, "waiting for bonding to complete");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void delayedDiscoverServices(final long j) {
        Runnable runnable = new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.2
            @Override // java.lang.Runnable
            public void run() {
                Logger.d(BluetoothPeripheral.TAG, "discovering services of '%s' with delay of %d ms", BluetoothPeripheral.this.getName(), Long.valueOf(j));
                if (BluetoothPeripheral.this.bluetoothGatt == null || !BluetoothPeripheral.this.bluetoothGatt.discoverServices()) {
                    Logger.e(BluetoothPeripheral.TAG, "discoverServices failed to start");
                } else {
                    BluetoothPeripheral.this.discoveryStarted = true;
                }
                BluetoothPeripheral.this.discoverServicesRunnable = null;
            }
        };
        this.discoverServicesRunnable = runnable;
        this.mainHandler.postDelayed(runnable, j);
    }

    private long getServiceDiscoveryDelay(BondState bondState) {
        long j = Build.VERSION.SDK_INT <= 24 ? DELAY_AFTER_BOND_LOST : 0L;
        if (bondState == BondState.BONDED) {
            return j;
        }
        return 0L;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void successfullyDisconnected(int i) {
        if (i == 2 || i == 3) {
            Logger.i(TAG, "disconnected '%s' on request", getName());
        } else if (i == 1) {
            Logger.i(TAG, "cancelling connect attempt");
        }
        if (this.bondLost) {
            Logger.d(TAG, "disconnected because of bond lost");
            this.callbackHandler.postDelayed(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.3
                @Override // java.lang.Runnable
                public void run() {
                    if (BluetoothPeripheral.this.getServices().isEmpty()) {
                        BluetoothPeripheral.this.completeDisconnect(false, HciStatus.AUTHENTICATION_FAILURE);
                        BluetoothPeripheral.this.listener.connectFailed(BluetoothPeripheral.this, HciStatus.AUTHENTICATION_FAILURE);
                    } else {
                        BluetoothPeripheral.this.completeDisconnect(true, HciStatus.AUTHENTICATION_FAILURE);
                    }
                }
            }, DELAY_AFTER_BOND_LOST);
        } else {
            completeDisconnect(true, HciStatus.SUCCESS);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void connectionStateChangeUnsuccessful(HciStatus hciStatus, int i, int i2) {
        cancelPendingServiceDiscovery();
        boolean z = !getServices().isEmpty();
        if (i == 1) {
            boolean z2 = SystemClock.elapsedRealtime() - this.connectTimestamp > ((long) getTimoutThreshold());
            if (hciStatus == HciStatus.ERROR && z2) {
                hciStatus = HciStatus.CONNECTION_FAILED_ESTABLISHMENT;
            }
            Logger.i(TAG, "connection failed with status '%s'", hciStatus);
            completeDisconnect(false, hciStatus);
            this.listener.connectFailed(this, hciStatus);
            return;
        }
        if (i == 2 && i2 == 0 && !z) {
            Logger.i(TAG, "peripheral '%s' disconnected with status '%s' (%d) before completing service discovery", getName(), hciStatus, Integer.valueOf(hciStatus.value));
            completeDisconnect(false, hciStatus);
            this.listener.connectFailed(this, hciStatus);
        } else {
            if (i2 == 0) {
                Logger.i(TAG, "peripheral '%s' disconnected with status '%s' (%d)", getName(), hciStatus, Integer.valueOf(hciStatus.value));
            } else {
                Logger.i(TAG, "unexpected connection state change for '%s' status '%s' (%d)", getName(), hciStatus, Integer.valueOf(hciStatus.value));
            }
            completeDisconnect(true, hciStatus);
        }
    }

    private void cancelPendingServiceDiscovery() {
        Runnable runnable = this.discoverServicesRunnable;
        if (runnable != null) {
            this.mainHandler.removeCallbacks(runnable);
            this.discoverServicesRunnable = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void handleBondStateChange(int i, int i2) {
        switch (i) {
            case 10:
                if (i2 == 11) {
                    Logger.e(TAG, "bonding failed for '%s', disconnecting device", getName());
                    this.callbackHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.8
                        @Override // java.lang.Runnable
                        public void run() {
                            BluetoothPeripheral.this.peripheralCallback.onBondingFailed(BluetoothPeripheral.this);
                        }
                    });
                } else {
                    Logger.e(TAG, "bond lost for '%s'", getName());
                    this.bondLost = true;
                    cancelPendingServiceDiscovery();
                    this.callbackHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.9
                        @Override // java.lang.Runnable
                        public void run() {
                            BluetoothPeripheral.this.peripheralCallback.onBondLost(BluetoothPeripheral.this);
                        }
                    });
                }
                this.mainHandler.postDelayed(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.10
                    @Override // java.lang.Runnable
                    public void run() {
                        if (BluetoothPeripheral.this.getState() == ConnectionState.CONNECTED) {
                            BluetoothPeripheral.this.disconnect();
                        }
                    }
                }, 100L);
                break;
            case 11:
                Logger.d(TAG, "starting bonding with '%s' (%s)", getName(), getAddress());
                this.callbackHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.5
                    @Override // java.lang.Runnable
                    public void run() {
                        BluetoothPeripheral.this.peripheralCallback.onBondingStarted(BluetoothPeripheral.this);
                    }
                });
                break;
            case 12:
                Logger.d(TAG, "bonded with '%s' (%s)", getName(), getAddress());
                this.callbackHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.6
                    @Override // java.lang.Runnable
                    public void run() {
                        BluetoothPeripheral.this.peripheralCallback.onBondingSucceeded(BluetoothPeripheral.this);
                    }
                });
                if (this.bluetoothGatt == null) {
                    connect();
                } else {
                    if (getServices().isEmpty() && !this.discoveryStarted) {
                        delayedDiscoverServices(0L);
                    }
                    if (Build.VERSION.SDK_INT < 26 && this.commandQueueBusy && !this.manuallyBonding) {
                        this.mainHandler.postDelayed(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.7
                            @Override // java.lang.Runnable
                            public void run() {
                                Logger.d(BluetoothPeripheral.TAG, "retrying command after bonding");
                                BluetoothPeripheral.this.retryCommand();
                            }
                        }, 50L);
                    }
                    if (this.manuallyBonding) {
                        this.manuallyBonding = false;
                        completedCommand();
                    }
                    if (this.peripheralInitiatedBonding) {
                        this.peripheralInitiatedBonding = false;
                        nextCommand();
                    }
                }
                break;
        }
    }

    BluetoothPeripheral(Context context, BluetoothDevice bluetoothDevice, InternalCallback internalCallback, BluetoothPeripheralCallback bluetoothPeripheralCallback, Handler handler, Transport transport) {
        this.context = (Context) Objects.requireNonNull(context, "no valid context provided");
        this.device = (BluetoothDevice) Objects.requireNonNull(bluetoothDevice, NO_VALID_DEVICE_PROVIDED);
        this.listener = (InternalCallback) Objects.requireNonNull(internalCallback, "no valid listener provided");
        this.peripheralCallback = (BluetoothPeripheralCallback) Objects.requireNonNull(bluetoothPeripheralCallback, NO_VALID_PERIPHERAL_CALLBACK_PROVIDED);
        this.callbackHandler = (Handler) Objects.requireNonNull(handler, "no valid callback handler provided");
        this.transport = (Transport) Objects.requireNonNull(transport, "no valid transport provided");
    }

    void setPeripheralCallback(BluetoothPeripheralCallback bluetoothPeripheralCallback) {
        this.peripheralCallback = (BluetoothPeripheralCallback) Objects.requireNonNull(bluetoothPeripheralCallback, NO_VALID_PERIPHERAL_CALLBACK_PROVIDED);
    }

    void setDevice(BluetoothDevice bluetoothDevice) {
        this.device = (BluetoothDevice) Objects.requireNonNull(bluetoothDevice, NO_VALID_DEVICE_PROVIDED);
    }

    void connect() {
        if (this.state == 0) {
            Logger.i(TAG, "connect to '%s' (%s) using transport %s", getName(), getAddress(), this.transport.name());
            registerBondingBroadcastReceivers();
            this.discoveryStarted = false;
            this.connectTimestamp = SystemClock.elapsedRealtime();
            startConnectionTimer(this);
            this.bluetoothGattCallback.onConnectionStateChange(this.bluetoothGatt, HciStatus.SUCCESS.value, 1);
            this.bluetoothGatt = connectGattHelper(this.device, false, this.bluetoothGattCallback);
            return;
        }
        Logger.e(TAG, "peripheral '%s' not yet disconnected, will not connect", getName());
    }

    void autoConnect() {
        if (this.state == 0) {
            Logger.i(TAG, "autoConnect to '%s' (%s) using transport %s", getName(), getAddress(), this.transport.name());
            registerBondingBroadcastReceivers();
            this.discoveryStarted = false;
            this.connectTimestamp = SystemClock.elapsedRealtime();
            this.bluetoothGatt = connectGattHelper(this.device, true, this.bluetoothGattCallback);
            this.bluetoothGattCallback.onConnectionStateChange(this.bluetoothGatt, HciStatus.SUCCESS.value, 1);
            return;
        }
        Logger.e(TAG, "peripheral '%s' not yet disconnected, will not connect", getName());
    }

    private void registerBondingBroadcastReceivers() {
        this.context.registerReceiver(this.bondStateReceiver, new IntentFilter("android.bluetooth.device.action.BOND_STATE_CHANGED"));
        this.context.registerReceiver(this.pairingRequestBroadcastReceiver, new IntentFilter("android.bluetooth.device.action.PAIRING_REQUEST"));
    }

    public boolean createBond() {
        if (this.bluetoothGatt == null) {
            Logger.d(TAG, "connecting and creating bond with '%s'", getName());
            registerBondingBroadcastReceivers();
            return this.device.createBond();
        }
        return enqueue(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.12
            @Override // java.lang.Runnable
            public void run() {
                BluetoothPeripheral.this.manuallyBonding = true;
                if (!BluetoothPeripheral.this.device.createBond()) {
                    Logger.e(BluetoothPeripheral.TAG, "bonding failed for %s", BluetoothPeripheral.this.getAddress());
                    BluetoothPeripheral.this.completedCommand();
                } else {
                    Logger.d(BluetoothPeripheral.TAG, "manually bonding %s", BluetoothPeripheral.this.getAddress());
                    BluetoothPeripheral.access$2708(BluetoothPeripheral.this);
                }
            }
        });
    }

    public void cancelConnection() {
        if (this.bluetoothGatt == null) {
            Logger.w(TAG, "cannot cancel connection because no connection attempt is made yet");
            return;
        }
        if (this.state == 0 || this.state == 3) {
            return;
        }
        cancelConnectionTimer();
        if (this.state == 1) {
            disconnect();
            this.mainHandler.postDelayed(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.13
                @Override // java.lang.Runnable
                public void run() {
                    BluetoothPeripheral.this.bluetoothGattCallback.onConnectionStateChange(BluetoothPeripheral.this.bluetoothGatt, HciStatus.SUCCESS.value, 0);
                }
            }, 50L);
        } else {
            disconnect();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void disconnect() {
        if (this.state == 2 || this.state == 1) {
            this.bluetoothGattCallback.onConnectionStateChange(this.bluetoothGatt, HciStatus.SUCCESS.value, 3);
            this.mainHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.14
                @Override // java.lang.Runnable
                public void run() {
                    if (BluetoothPeripheral.this.state != 3 || BluetoothPeripheral.this.bluetoothGatt == null) {
                        return;
                    }
                    BluetoothPeripheral.this.bluetoothGatt.disconnect();
                    Logger.i(BluetoothPeripheral.TAG, "force disconnect '%s' (%s)", BluetoothPeripheral.this.getName(), BluetoothPeripheral.this.getAddress());
                }
            });
        } else {
            this.listener.disconnected(this, HciStatus.SUCCESS);
        }
    }

    void disconnectWhenBluetoothOff() {
        this.bluetoothGatt = null;
        completeDisconnect(true, HciStatus.SUCCESS);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void completeDisconnect(boolean z, HciStatus hciStatus) {
        if (this.bluetoothGatt != null) {
            this.bluetoothGatt.close();
            this.bluetoothGatt = null;
        }
        this.commandQueue.clear();
        this.commandQueueBusy = false;
        this.notifyingCharacteristics.clear();
        this.currentMtu = 23;
        this.currentCommand = 0;
        this.manuallyBonding = false;
        this.peripheralInitiatedBonding = false;
        this.discoveryStarted = false;
        try {
            this.context.unregisterReceiver(this.bondStateReceiver);
            this.context.unregisterReceiver(this.pairingRequestBroadcastReceiver);
        } catch (IllegalArgumentException unused) {
        }
        this.bondLost = false;
        if (z) {
            this.listener.disconnected(this, hciStatus);
        }
    }

    public String getAddress() {
        return this.device.getAddress();
    }

    public PeripheralType getType() {
        return PeripheralType.fromValue(this.device.getType());
    }

    public String getName() {
        String name = this.device.getName();
        if (name != null) {
            this.cachedName = name;
            return name;
        }
        return this.cachedName;
    }

    public BondState getBondState() {
        return BondState.fromValue(this.device.getBondState());
    }

    public List<BluetoothGattService> getServices() {
        if (this.bluetoothGatt != null) {
            return this.bluetoothGatt.getServices();
        }
        return Collections.emptyList();
    }

    public BluetoothGattService getService(UUID uuid) {
        Objects.requireNonNull(uuid, NO_VALID_SERVICE_UUID_PROVIDED);
        if (this.bluetoothGatt != null) {
            return this.bluetoothGatt.getService(uuid);
        }
        return null;
    }

    public BluetoothGattCharacteristic getCharacteristic(UUID uuid, UUID uuid2) {
        Objects.requireNonNull(uuid, NO_VALID_SERVICE_UUID_PROVIDED);
        Objects.requireNonNull(uuid2, NO_VALID_CHARACTERISTIC_UUID_PROVIDED);
        BluetoothGattService service = getService(uuid);
        if (service != null) {
            return service.getCharacteristic(uuid2);
        }
        return null;
    }

    public ConnectionState getState() {
        return ConnectionState.fromValue(this.state);
    }

    public int getCurrentMtu() {
        return this.currentMtu;
    }

    public int getMaximumWriteValueLength(WriteType writeType) {
        Objects.requireNonNull(writeType, "writetype is null");
        int i = AnonymousClass26.$SwitchMap$com$idata$peripheral$ble$WriteType[writeType.ordinal()];
        if (i == 1) {
            return 512;
        }
        if (i == 2) {
            return this.currentMtu - 15;
        }
        return this.currentMtu - 3;
    }

    /* JADX INFO: renamed from: com.idata.peripheral.ble.BluetoothPeripheral$26, reason: invalid class name */
    static /* synthetic */ class AnonymousClass26 {
        static final /* synthetic */ int[] $SwitchMap$com$idata$peripheral$ble$WriteType;

        static {
            int[] iArr = new int[WriteType.values().length];
            $SwitchMap$com$idata$peripheral$ble$WriteType = iArr;
            try {
                iArr[WriteType.WITH_RESPONSE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$idata$peripheral$ble$WriteType[WriteType.SIGNED.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    public Transport getTransport() {
        return this.transport;
    }

    public boolean isNotifying(BluetoothGattCharacteristic bluetoothGattCharacteristic) {
        Objects.requireNonNull(bluetoothGattCharacteristic, NO_VALID_CHARACTERISTIC_PROVIDED);
        return this.notifyingCharacteristics.contains(bluetoothGattCharacteristic);
    }

    public Set<BluetoothGattCharacteristic> getNotifyingCharacteristics() {
        return Collections.unmodifiableSet(this.notifyingCharacteristics);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isConnected() {
        return this.bluetoothGatt != null && this.state == 2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean notConnected() {
        return !isConnected();
    }

    public boolean isUncached() {
        return getType() == PeripheralType.UNKNOWN;
    }

    public boolean readCharacteristic(UUID uuid, UUID uuid2) {
        Objects.requireNonNull(uuid, NO_VALID_SERVICE_UUID_PROVIDED);
        Objects.requireNonNull(uuid2, NO_VALID_CHARACTERISTIC_UUID_PROVIDED);
        BluetoothGattCharacteristic characteristic = getCharacteristic(uuid, uuid2);
        if (characteristic != null) {
            return readCharacteristic(characteristic);
        }
        return false;
    }

    public boolean readCharacteristic(final BluetoothGattCharacteristic bluetoothGattCharacteristic) {
        Objects.requireNonNull(bluetoothGattCharacteristic, NO_VALID_CHARACTERISTIC_PROVIDED);
        if (notConnected()) {
            Logger.e(TAG, PERIPHERAL_NOT_CONNECTED);
            return false;
        }
        if (doesNotSupportReading(bluetoothGattCharacteristic)) {
            throw new IllegalArgumentException(String.format("characteristic <%s> does not have read property", bluetoothGattCharacteristic.getUuid()));
        }
        return enqueue(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.15
            @Override // java.lang.Runnable
            public void run() {
                if (BluetoothPeripheral.this.isConnected()) {
                    if (BluetoothPeripheral.this.bluetoothGatt.readCharacteristic(bluetoothGattCharacteristic)) {
                        Logger.d(BluetoothPeripheral.TAG, "reading characteristic <%s>", bluetoothGattCharacteristic.getUuid());
                        BluetoothPeripheral.access$2708(BluetoothPeripheral.this);
                        return;
                    } else {
                        Logger.e(BluetoothPeripheral.TAG, "readCharacteristic failed for characteristic: %s", bluetoothGattCharacteristic.getUuid());
                        BluetoothPeripheral.this.completedCommand();
                        return;
                    }
                }
                BluetoothPeripheral.this.completedCommand();
            }
        });
    }

    private boolean doesNotSupportReading(BluetoothGattCharacteristic bluetoothGattCharacteristic) {
        return (bluetoothGattCharacteristic.getProperties() & 2) == 0;
    }

    public boolean writeCharacteristic(UUID uuid, UUID uuid2, byte[] bArr, WriteType writeType) {
        Objects.requireNonNull(uuid, NO_VALID_SERVICE_UUID_PROVIDED);
        Objects.requireNonNull(uuid2, NO_VALID_CHARACTERISTIC_UUID_PROVIDED);
        Objects.requireNonNull(bArr, NO_VALID_VALUE_PROVIDED);
        Objects.requireNonNull(writeType, NO_VALID_WRITE_TYPE_PROVIDED);
        BluetoothGattCharacteristic characteristic = getCharacteristic(uuid, uuid2);
        if (characteristic != null) {
            return writeCharacteristic(characteristic, bArr, writeType);
        }
        return false;
    }

    public boolean writeCharacteristic(final BluetoothGattCharacteristic bluetoothGattCharacteristic, byte[] bArr, final WriteType writeType) {
        Objects.requireNonNull(bluetoothGattCharacteristic, NO_VALID_CHARACTERISTIC_PROVIDED);
        Objects.requireNonNull(bArr, NO_VALID_VALUE_PROVIDED);
        Objects.requireNonNull(writeType, NO_VALID_WRITE_TYPE_PROVIDED);
        if (notConnected()) {
            Logger.e(TAG, PERIPHERAL_NOT_CONNECTED);
            return false;
        }
        if (bArr.length == 0) {
            throw new IllegalArgumentException(VALUE_BYTE_ARRAY_IS_EMPTY);
        }
        if (bArr.length > getMaximumWriteValueLength(writeType)) {
            throw new IllegalArgumentException(VALUE_BYTE_ARRAY_IS_TOO_LONG);
        }
        if (doesNotSupportWriteType(bluetoothGattCharacteristic, writeType)) {
            throw new IllegalArgumentException(String.format("characteristic <%s> does not support writeType '%s'", bluetoothGattCharacteristic.getUuid(), writeType));
        }
        final byte[] bArrCopyOf = copyOf(bArr);
        return enqueue(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.16
            @Override // java.lang.Runnable
            public void run() {
                if (BluetoothPeripheral.this.isConnected()) {
                    BluetoothPeripheral.this.currentWriteBytes = bArrCopyOf;
                    bluetoothGattCharacteristic.setWriteType(writeType.writeType);
                    if (BluetoothPeripheral.this.willCauseLongWrite(bArrCopyOf, writeType)) {
                        Logger.w(BluetoothPeripheral.TAG, "value byte array is longer than allowed by MTU, write will fail if peripheral does not support long writes");
                    }
                    bluetoothGattCharacteristic.setValue(bArrCopyOf);
                    if (BluetoothPeripheral.this.bluetoothGatt.writeCharacteristic(bluetoothGattCharacteristic)) {
                        Logger.d(BluetoothPeripheral.TAG, "writing <%s> to characteristic <%s>", BluetoothBytesParser.bytes2String(bArrCopyOf), bluetoothGattCharacteristic.getUuid());
                        BluetoothPeripheral.access$2708(BluetoothPeripheral.this);
                        return;
                    } else {
                        Logger.e(BluetoothPeripheral.TAG, "writeCharacteristic failed for characteristic: %s", bluetoothGattCharacteristic.getUuid());
                        BluetoothPeripheral.this.completedCommand();
                        return;
                    }
                }
                BluetoothPeripheral.this.completedCommand();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean willCauseLongWrite(byte[] bArr, WriteType writeType) {
        return bArr.length > this.currentMtu + (-3) && writeType == WriteType.WITH_RESPONSE;
    }

    private boolean doesNotSupportWriteType(BluetoothGattCharacteristic bluetoothGattCharacteristic, WriteType writeType) {
        return (bluetoothGattCharacteristic.getProperties() & writeType.property) == 0;
    }

    public boolean readDescriptor(final BluetoothGattDescriptor bluetoothGattDescriptor) {
        Objects.requireNonNull(bluetoothGattDescriptor, NO_VALID_DESCRIPTOR_PROVIDED);
        if (notConnected()) {
            Logger.e(TAG, PERIPHERAL_NOT_CONNECTED);
            return false;
        }
        return enqueue(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.17
            @Override // java.lang.Runnable
            public void run() {
                if (BluetoothPeripheral.this.isConnected()) {
                    if (BluetoothPeripheral.this.bluetoothGatt.readDescriptor(bluetoothGattDescriptor)) {
                        Logger.d(BluetoothPeripheral.TAG, "reading descriptor <%s>", bluetoothGattDescriptor.getUuid());
                        BluetoothPeripheral.access$2708(BluetoothPeripheral.this);
                        return;
                    } else {
                        Logger.e(BluetoothPeripheral.TAG, "readDescriptor failed for characteristic: %s", bluetoothGattDescriptor.getUuid());
                        BluetoothPeripheral.this.completedCommand();
                        return;
                    }
                }
                BluetoothPeripheral.this.completedCommand();
            }
        });
    }

    public boolean writeDescriptor(final BluetoothGattDescriptor bluetoothGattDescriptor, byte[] bArr) {
        Objects.requireNonNull(bluetoothGattDescriptor, NO_VALID_DESCRIPTOR_PROVIDED);
        Objects.requireNonNull(bArr, NO_VALID_VALUE_PROVIDED);
        if (notConnected()) {
            Logger.e(TAG, PERIPHERAL_NOT_CONNECTED);
            return false;
        }
        if (bArr.length == 0) {
            throw new IllegalArgumentException(VALUE_BYTE_ARRAY_IS_EMPTY);
        }
        if (bArr.length > getMaximumWriteValueLength(WriteType.WITH_RESPONSE)) {
            throw new IllegalArgumentException(VALUE_BYTE_ARRAY_IS_TOO_LONG);
        }
        final byte[] bArrCopyOf = copyOf(bArr);
        return enqueue(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.18
            @Override // java.lang.Runnable
            public void run() {
                if (BluetoothPeripheral.this.isConnected()) {
                    BluetoothPeripheral.this.currentWriteBytes = bArrCopyOf;
                    bluetoothGattDescriptor.setValue(bArrCopyOf);
                    if (BluetoothPeripheral.this.bluetoothGatt.writeDescriptor(bluetoothGattDescriptor)) {
                        Logger.d(BluetoothPeripheral.TAG, "writing <%s> to descriptor <%s>", BluetoothBytesParser.bytes2String(bArrCopyOf), bluetoothGattDescriptor.getUuid());
                        BluetoothPeripheral.access$2708(BluetoothPeripheral.this);
                        return;
                    } else {
                        Logger.e(BluetoothPeripheral.TAG, "writeDescriptor failed for descriptor: %s", bluetoothGattDescriptor.getUuid());
                        BluetoothPeripheral.this.completedCommand();
                        return;
                    }
                }
                BluetoothPeripheral.this.completedCommand();
            }
        });
    }

    public boolean setNotify(UUID uuid, UUID uuid2, boolean z) {
        Objects.requireNonNull(uuid, NO_VALID_SERVICE_UUID_PROVIDED);
        Objects.requireNonNull(uuid2, NO_VALID_CHARACTERISTIC_UUID_PROVIDED);
        BluetoothGattCharacteristic characteristic = getCharacteristic(uuid, uuid2);
        if (characteristic != null) {
            return setNotify(characteristic, z);
        }
        return false;
    }

    public boolean setNotify(final BluetoothGattCharacteristic bluetoothGattCharacteristic, final boolean z) {
        byte[] bArr;
        Objects.requireNonNull(bluetoothGattCharacteristic, NO_VALID_CHARACTERISTIC_PROVIDED);
        if (notConnected()) {
            Logger.e(TAG, PERIPHERAL_NOT_CONNECTED);
            return false;
        }
        final BluetoothGattDescriptor descriptor = bluetoothGattCharacteristic.getDescriptor(CCC_DESCRIPTOR_UUID);
        if (descriptor == null) {
            throw new IllegalArgumentException(String.format("could not get CCC descriptor for characteristic %s", bluetoothGattCharacteristic.getUuid()));
        }
        int properties = bluetoothGattCharacteristic.getProperties();
        if ((properties & 16) > 0) {
            bArr = BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE;
        } else if ((properties & 32) > 0) {
            bArr = BluetoothGattDescriptor.ENABLE_INDICATION_VALUE;
        } else {
            throw new IllegalArgumentException(String.format("characteristic %s does not have notify or indicate property", bluetoothGattCharacteristic.getUuid()));
        }
        if (!z) {
            bArr = BluetoothGattDescriptor.DISABLE_NOTIFICATION_VALUE;
        }
        final byte[] bArr2 = bArr;
        return enqueue(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.19
            @Override // java.lang.Runnable
            public void run() {
                if (BluetoothPeripheral.this.notConnected()) {
                    BluetoothPeripheral.this.completedCommand();
                    return;
                }
                if (!BluetoothPeripheral.this.bluetoothGatt.setCharacteristicNotification(bluetoothGattCharacteristic, z)) {
                    Logger.e(BluetoothPeripheral.TAG, "setCharacteristicNotification failed for characteristic: %s", bluetoothGattCharacteristic.getUuid());
                    BluetoothPeripheral.this.completedCommand();
                    return;
                }
                BluetoothPeripheral.this.adjustWriteTypeIfNeeded(bluetoothGattCharacteristic);
                BluetoothPeripheral.this.currentWriteBytes = bArr2;
                descriptor.setValue(bArr2);
                if (!BluetoothPeripheral.this.bluetoothGatt.writeDescriptor(descriptor)) {
                    Logger.e(BluetoothPeripheral.TAG, "writeDescriptor failed for descriptor: %s", descriptor.getUuid());
                    BluetoothPeripheral.this.completedCommand();
                } else {
                    BluetoothPeripheral.access$2708(BluetoothPeripheral.this);
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void adjustWriteTypeIfNeeded(BluetoothGattCharacteristic bluetoothGattCharacteristic) {
        if (Build.VERSION.SDK_INT < 24) {
            bluetoothGattCharacteristic.setWriteType(2);
        }
    }

    public boolean readRemoteRssi() {
        if (notConnected()) {
            Logger.e(TAG, PERIPHERAL_NOT_CONNECTED);
            return false;
        }
        return enqueue(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.20
            @Override // java.lang.Runnable
            public void run() {
                if (BluetoothPeripheral.this.isConnected()) {
                    if (BluetoothPeripheral.this.bluetoothGatt.readRemoteRssi()) {
                        return;
                    }
                    Logger.e(BluetoothPeripheral.TAG, "readRemoteRssi failed");
                    BluetoothPeripheral.this.completedCommand();
                    return;
                }
                BluetoothPeripheral.this.completedCommand();
            }
        });
    }

    public boolean requestMtu(final int i) {
        if (i < 23 || i > 517) {
            throw new IllegalArgumentException("mtu must be between 23 and 517");
        }
        if (notConnected()) {
            Logger.e(TAG, PERIPHERAL_NOT_CONNECTED);
            return false;
        }
        return enqueue(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.21
            @Override // java.lang.Runnable
            public void run() {
                if (BluetoothPeripheral.this.isConnected()) {
                    if (BluetoothPeripheral.this.bluetoothGatt.requestMtu(i)) {
                        BluetoothPeripheral.this.currentCommand = 1;
                        Logger.i(BluetoothPeripheral.TAG, "requesting MTU of %d", Integer.valueOf(i));
                        return;
                    } else {
                        Logger.e(BluetoothPeripheral.TAG, "requestMtu failed");
                        BluetoothPeripheral.this.completedCommand();
                        return;
                    }
                }
                BluetoothPeripheral.this.completedCommand();
            }
        });
    }

    public boolean requestConnectionPriority(final ConnectionPriority connectionPriority) {
        Objects.requireNonNull(connectionPriority, NO_VALID_PRIORITY_PROVIDED);
        if (notConnected()) {
            Logger.e(TAG, PERIPHERAL_NOT_CONNECTED);
            return false;
        }
        return enqueue(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.22
            @Override // java.lang.Runnable
            public void run() {
                if (BluetoothPeripheral.this.isConnected()) {
                    if (BluetoothPeripheral.this.bluetoothGatt.requestConnectionPriority(connectionPriority.value)) {
                        Logger.d(BluetoothPeripheral.TAG, "requesting connection priority %s", connectionPriority);
                    } else {
                        Logger.e(BluetoothPeripheral.TAG, "could not request connection priority");
                    }
                }
                BluetoothPeripheral.this.callbackHandler.postDelayed(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.22.1
                    @Override // java.lang.Runnable
                    public void run() {
                        BluetoothPeripheral.this.completedCommand();
                    }
                }, BluetoothPeripheral.AVG_REQUEST_CONNECTION_PRIORITY_DURATION);
            }
        });
    }

    public boolean setPreferredPhy(final PhyType phyType, final PhyType phyType2, final PhyOptions phyOptions) {
        Objects.requireNonNull(phyType);
        Objects.requireNonNull(phyType2);
        Objects.requireNonNull(phyOptions);
        if (notConnected()) {
            Logger.e(TAG, PERIPHERAL_NOT_CONNECTED);
            return false;
        }
        if (Build.VERSION.SDK_INT < 26) {
            Logger.e(TAG, "setPreferredPhy requires Android 8.0 or newer");
            return false;
        }
        return enqueue(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.23
            @Override // java.lang.Runnable
            public void run() {
                if (!BluetoothPeripheral.this.isConnected()) {
                    BluetoothPeripheral.this.completedCommand();
                } else if (Build.VERSION.SDK_INT >= 26) {
                    BluetoothPeripheral.this.currentCommand = 2;
                    Logger.i(BluetoothPeripheral.TAG, "setting preferred Phy: tx = %s, rx = %s, options = %s", phyType, phyType2, phyOptions);
                    BluetoothPeripheral.this.bluetoothGatt.setPreferredPhy(phyType.mask, phyType2.mask, phyOptions.value);
                }
            }
        });
    }

    public boolean readPhy() {
        if (notConnected()) {
            Logger.e(TAG, PERIPHERAL_NOT_CONNECTED);
            return false;
        }
        if (Build.VERSION.SDK_INT < 26) {
            Logger.e(TAG, "setPreferredPhy requires Android 8.0 or newer");
            return false;
        }
        return enqueue(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.24
            @Override // java.lang.Runnable
            public void run() {
                if (!BluetoothPeripheral.this.isConnected()) {
                    BluetoothPeripheral.this.completedCommand();
                } else if (Build.VERSION.SDK_INT >= 26) {
                    BluetoothPeripheral.this.bluetoothGatt.readPhy();
                    Logger.d(BluetoothPeripheral.TAG, "reading Phy");
                }
            }
        });
    }

    public boolean clearServicesCache() {
        if (this.bluetoothGatt == null) {
            return false;
        }
        try {
            Method method = this.bluetoothGatt.getClass().getMethod("refresh", new Class[0]);
            if (method != null) {
                return ((Boolean) method.invoke(this.bluetoothGatt, new Object[0])).booleanValue();
            }
            return false;
        } catch (Exception unused) {
            Logger.e(TAG, "could not invoke refresh method");
            return false;
        }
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
        this.isRetrying = false;
        this.commandQueue.poll();
        this.commandQueueBusy = false;
        nextCommand();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void retryCommand() {
        this.commandQueueBusy = false;
        if (this.commandQueue.peek() != null) {
            if (this.nrTries >= 2) {
                Logger.d(TAG, "max number of tries reached, not retrying operation anymore");
                this.commandQueue.poll();
            } else {
                this.isRetrying = true;
            }
        }
        nextCommand();
    }

    private void nextCommand() {
        synchronized (this) {
            if (this.commandQueueBusy) {
                return;
            }
            Runnable runnablePeek = this.commandQueue.peek();
            if (runnablePeek == null) {
                return;
            }
            if (this.bluetoothGatt == null) {
                Logger.e(TAG, "gatt is 'null' for peripheral '%s', clearing command queue", getAddress());
                this.commandQueue.clear();
                this.commandQueueBusy = false;
            } else {
                if (getBondState() == BondState.BONDING) {
                    Logger.w(TAG, "bonding is in progress, waiting for bonding to complete");
                    this.peripheralInitiatedBonding = true;
                    return;
                }
                this.commandQueueBusy = true;
                if (!this.isRetrying) {
                    this.nrTries = 0;
                }
                try {
                    runnablePeek.run();
                } catch (Exception e) {
                    Logger.e(TAG, "command exception for device '%s'", getName());
                    Logger.e(TAG, e.toString());
                    completedCommand();
                }
            }
        }
    }

    private BluetoothGatt connectGattHelper(BluetoothDevice bluetoothDevice, boolean z, BluetoothGattCallback bluetoothGattCallback) {
        if (bluetoothDevice == null) {
            return null;
        }
        if (Build.VERSION.SDK_INT >= 24 || !z) {
            return connectGattCompat(bluetoothGattCallback, bluetoothDevice, z);
        }
        try {
            Object iBluetoothGatt = getIBluetoothGatt(getIBluetoothManager());
            if (iBluetoothGatt == null) {
                Logger.e(TAG, "could not get iBluetoothGatt object");
                return connectGattCompat(bluetoothGattCallback, bluetoothDevice, true);
            }
            BluetoothGatt bluetoothGattCreateBluetoothGatt = createBluetoothGatt(iBluetoothGatt, bluetoothDevice);
            if (bluetoothGattCreateBluetoothGatt == null) {
                Logger.e(TAG, "could not create BluetoothGatt object");
                return connectGattCompat(bluetoothGattCallback, bluetoothDevice, true);
            }
            if (!connectUsingReflection(bluetoothDevice, bluetoothGattCreateBluetoothGatt, bluetoothGattCallback, true)) {
                Logger.i(TAG, "connection using reflection failed, closing gatt");
                bluetoothGattCreateBluetoothGatt.close();
            }
            return bluetoothGattCreateBluetoothGatt;
        } catch (IllegalAccessException | IllegalArgumentException | InstantiationException | NoSuchFieldException | NoSuchMethodException | InvocationTargetException unused) {
            Logger.e(TAG, "error during reflection");
            return connectGattCompat(bluetoothGattCallback, bluetoothDevice, true);
        }
    }

    private BluetoothGatt connectGattCompat(BluetoothGattCallback bluetoothGattCallback, BluetoothDevice bluetoothDevice, boolean z) {
        if (Build.VERSION.SDK_INT >= 23) {
            return bluetoothDevice.connectGatt(this.context, z, bluetoothGattCallback, this.transport.value);
        }
        try {
        } catch (NoSuchMethodException e) {
            e.printStackTrace();
        }
        try {
            return (BluetoothGatt) bluetoothDevice.getClass().getMethod("connectGatt", Context.class, Boolean.TYPE, BluetoothGattCallback.class, Integer.TYPE).invoke(bluetoothDevice, this.context, Boolean.valueOf(z), bluetoothGattCallback, Integer.valueOf(this.transport.value));
        } catch (IllegalAccessException | InvocationTargetException e2) {
            e2.printStackTrace();
            return bluetoothDevice.connectGatt(this.context, z, bluetoothGattCallback);
        }
    }

    private boolean connectUsingReflection(BluetoothDevice bluetoothDevice, BluetoothGatt bluetoothGatt, BluetoothGattCallback bluetoothGattCallback, boolean z) throws IllegalAccessException, NoSuchFieldException, NoSuchMethodException, InvocationTargetException {
        setAutoConnectValue(bluetoothGatt, z);
        Method declaredMethod = bluetoothGatt.getClass().getDeclaredMethod("connect", Boolean.class, BluetoothGattCallback.class);
        declaredMethod.setAccessible(true);
        return ((Boolean) declaredMethod.invoke(bluetoothGatt, true, bluetoothGattCallback)).booleanValue();
    }

    private BluetoothGatt createBluetoothGatt(Object obj, BluetoothDevice bluetoothDevice) throws IllegalAccessException, InstantiationException, InvocationTargetException {
        Constructor<?> constructor = BluetoothGatt.class.getDeclaredConstructors()[0];
        constructor.setAccessible(true);
        return constructor.getParameterTypes().length == 4 ? (BluetoothGatt) constructor.newInstance(this.context, obj, bluetoothDevice, Integer.valueOf(this.transport.value)) : (BluetoothGatt) constructor.newInstance(this.context, obj, bluetoothDevice);
    }

    private Object getIBluetoothGatt(Object obj) throws IllegalAccessException, NoSuchMethodException, InvocationTargetException {
        if (obj == null) {
            return null;
        }
        return getMethodFromClass(obj.getClass(), "getBluetoothGatt").invoke(obj, new Object[0]);
    }

    private Object getIBluetoothManager() throws IllegalAccessException, NoSuchMethodException, InvocationTargetException {
        BluetoothAdapter defaultAdapter = BluetoothAdapter.getDefaultAdapter();
        if (defaultAdapter == null) {
            return null;
        }
        return getMethodFromClass(defaultAdapter.getClass(), "getBluetoothManager").invoke(defaultAdapter, new Object[0]);
    }

    private Method getMethodFromClass(Class<?> cls, String str) throws NoSuchMethodException {
        Method declaredMethod = cls.getDeclaredMethod(str, new Class[0]);
        declaredMethod.setAccessible(true);
        return declaredMethod;
    }

    private void setAutoConnectValue(BluetoothGatt bluetoothGatt, boolean z) throws IllegalAccessException, NoSuchFieldException {
        Field declaredField = bluetoothGatt.getClass().getDeclaredField("mAutoConnect");
        declaredField.setAccessible(true);
        declaredField.setBoolean(bluetoothGatt, z);
    }

    private void startConnectionTimer(final BluetoothPeripheral bluetoothPeripheral) {
        cancelConnectionTimer();
        Runnable runnable = new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.25
            @Override // java.lang.Runnable
            public void run() {
                Logger.e(BluetoothPeripheral.TAG, "connection timout, disconnecting '%s'", bluetoothPeripheral.getName());
                BluetoothPeripheral.this.disconnect();
                BluetoothPeripheral.this.mainHandler.postDelayed(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothPeripheral.25.1
                    @Override // java.lang.Runnable
                    public void run() {
                        BluetoothPeripheral.this.bluetoothGattCallback.onConnectionStateChange(BluetoothPeripheral.this.bluetoothGatt, HciStatus.CONNECTION_FAILED_ESTABLISHMENT.value, 0);
                    }
                }, 50L);
                BluetoothPeripheral.this.timeoutRunnable = null;
            }
        };
        this.timeoutRunnable = runnable;
        this.mainHandler.postDelayed(runnable, 35000L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void cancelConnectionTimer() {
        Runnable runnable = this.timeoutRunnable;
        if (runnable != null) {
            this.mainHandler.removeCallbacks(runnable);
            this.timeoutRunnable = null;
        }
    }

    private int getTimoutThreshold() {
        return Build.MANUFACTURER.equalsIgnoreCase("samsung") ? TIMEOUT_THRESHOLD_SAMSUNG : TIMEOUT_THRESHOLD_DEFAULT;
    }

    byte[] copyOf(byte[] bArr) {
        return bArr == null ? new byte[0] : Arrays.copyOf(bArr, bArr.length);
    }
}
