package com.idata.peripheral.ble;

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.bluetooth.BluetoothManager;
import android.bluetooth.le.BluetoothLeScanner;
import android.bluetooth.le.ScanCallback;
import android.bluetooth.le.ScanFilter;
import android.bluetooth.le.ScanResult;
import android.bluetooth.le.ScanSettings;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.ParcelUuid;
import com.idata.peripheral.ble.BluetoothPeripheral;
import com.idata.peripheral.ble.BluetoothPeripheralCallback;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: loaded from: classes.dex */
public class BluetoothCentralManager {
    private static final String CANNOT_CONNECT_TO_PERIPHERAL_BECAUSE_BLUETOOTH_IS_OFF = "cannot connect to peripheral because Bluetooth is off";
    private static final int MAX_CONNECTION_RETRIES = 1;
    private static final String NO_PERIPHERAL_ADDRESS_PROVIDED = "no peripheral address provided";
    private static final String NO_VALID_PERIPHERAL_CALLBACK_SPECIFIED = "no valid peripheral callback specified";
    private static final String NO_VALID_PERIPHERAL_PROVIDED = "no valid peripheral provided";
    private static final int SCAN_RESTART_DELAY = 1000;
    private static final long SCAN_TIMEOUT = 180000;
    private Runnable autoConnectRunnable;
    private BluetoothLeScanner autoConnectScanner;
    private final BluetoothAdapter bluetoothAdapter;
    private final BluetoothCentralManagerCallback bluetoothCentralManagerCallback;
    private BluetoothLeScanner bluetoothScanner;
    private final Handler callBackHandler;
    private final Context context;
    private ScanCallback currentCallback;
    private List<ScanFilter> currentFilters;
    private Runnable disconnectRunnable;
    private Runnable timeoutRunnable;
    private static final String TAG = BluetoothCentralManager.class.getSimpleName();
    private static final Transport DEFAULT_TRANSPORT = Transport.LE;
    private final Map<String, BluetoothPeripheral> connectedPeripherals = new ConcurrentHashMap();
    private final Map<String, BluetoothPeripheral> unconnectedPeripherals = new ConcurrentHashMap();
    private final Map<String, BluetoothPeripheral> scannedPeripherals = new ConcurrentHashMap();
    private final List<String> reconnectPeripheralAddresses = new ArrayList();
    private final Map<String, BluetoothPeripheralCallback> reconnectCallbacks = new ConcurrentHashMap();
    private String[] scanPeripheralNames = new String[0];
    private final Handler mainHandler = new Handler(Looper.getMainLooper());
    private final Object connectLock = new Object();
    private final Map<String, Integer> connectionRetries = new ConcurrentHashMap();
    private boolean expectingBluetoothOffDisconnects = false;
    private final Map<String, String> pinCodes = new ConcurrentHashMap();
    private Transport transport = DEFAULT_TRANSPORT;
    private final ScanCallback scanByNameCallback = new ScanCallback() { // from class: com.idata.peripheral.ble.BluetoothCentralManager.1
        @Override // android.bluetooth.le.ScanCallback
        public void onScanResult(int i, ScanResult scanResult) {
            synchronized (this) {
                String name = scanResult.getDevice().getName();
                if (name == null) {
                    return;
                }
                for (String str : BluetoothCentralManager.this.scanPeripheralNames) {
                    if (name.contains(str)) {
                        BluetoothCentralManager.this.sendScanResult(scanResult);
                        return;
                    }
                }
            }
        }

        @Override // android.bluetooth.le.ScanCallback
        public void onScanFailed(int i) {
            BluetoothCentralManager.this.stopScan();
            BluetoothCentralManager.this.sendScanFailed(ScanFailure.fromValue(i));
        }
    };
    private final ScanCallback defaultScanCallback = new ScanCallback() { // from class: com.idata.peripheral.ble.BluetoothCentralManager.2
        @Override // android.bluetooth.le.ScanCallback
        public void onScanResult(int i, ScanResult scanResult) {
            synchronized (this) {
                BluetoothCentralManager.this.sendScanResult(scanResult);
            }
        }

        @Override // android.bluetooth.le.ScanCallback
        public void onScanFailed(int i) {
            BluetoothCentralManager.this.stopScan();
            BluetoothCentralManager.this.sendScanFailed(ScanFailure.fromValue(i));
        }
    };
    private final ScanCallback autoConnectScanCallback = new ScanCallback() { // from class: com.idata.peripheral.ble.BluetoothCentralManager.5
        @Override // android.bluetooth.le.ScanCallback
        public void onScanResult(int i, ScanResult scanResult) {
            synchronized (this) {
                if (BluetoothCentralManager.this.isAutoScanning()) {
                    Logger.d(BluetoothCentralManager.TAG, "peripheral with address '%s' found", scanResult.getDevice().getAddress());
                    BluetoothCentralManager.this.stopAutoconnectScan();
                    String address = scanResult.getDevice().getAddress();
                    BluetoothPeripheral bluetoothPeripheral = (BluetoothPeripheral) BluetoothCentralManager.this.unconnectedPeripherals.get(address);
                    BluetoothPeripheralCallback bluetoothPeripheralCallback = (BluetoothPeripheralCallback) BluetoothCentralManager.this.reconnectCallbacks.get(address);
                    BluetoothCentralManager.this.reconnectPeripheralAddresses.remove(address);
                    BluetoothCentralManager.this.reconnectCallbacks.remove(address);
                    BluetoothCentralManager.this.removePeripheralFromCaches(address);
                    if (bluetoothPeripheral != null && bluetoothPeripheralCallback != null) {
                        BluetoothCentralManager.this.connectPeripheral(bluetoothPeripheral, bluetoothPeripheralCallback);
                    }
                    if (BluetoothCentralManager.this.reconnectPeripheralAddresses.size() > 0) {
                        BluetoothCentralManager.this.scanForAutoConnectPeripherals();
                    }
                }
            }
        }

        @Override // android.bluetooth.le.ScanCallback
        public void onScanFailed(int i) {
            final ScanFailure scanFailureFromValue = ScanFailure.fromValue(i);
            Logger.e(BluetoothCentralManager.TAG, "autoConnect scan failed with error code %d (%s)", Integer.valueOf(i), scanFailureFromValue);
            BluetoothCentralManager.this.stopAutoconnectScan();
            BluetoothCentralManager.this.callBackHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothCentralManager.5.1
                @Override // java.lang.Runnable
                public void run() {
                    BluetoothCentralManager.this.bluetoothCentralManagerCallback.onScanFailed(scanFailureFromValue);
                }
            });
        }
    };
    protected final BluetoothPeripheral.InternalCallback internalCallback = new BluetoothPeripheral.InternalCallback() { // from class: com.idata.peripheral.ble.BluetoothCentralManager.6
        @Override // com.idata.peripheral.ble.BluetoothPeripheral.InternalCallback
        public void connecting(final BluetoothPeripheral bluetoothPeripheral) {
            BluetoothCentralManager.this.callBackHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothCentralManager.6.1
                @Override // java.lang.Runnable
                public void run() {
                    BluetoothCentralManager.this.bluetoothCentralManagerCallback.onConnectingPeripheral(bluetoothPeripheral);
                }
            });
        }

        @Override // com.idata.peripheral.ble.BluetoothPeripheral.InternalCallback
        public void connected(final BluetoothPeripheral bluetoothPeripheral) {
            String address = bluetoothPeripheral.getAddress();
            BluetoothCentralManager.this.removePeripheralFromCaches(address);
            BluetoothCentralManager.this.connectedPeripherals.put(address, bluetoothPeripheral);
            BluetoothCentralManager.this.callBackHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothCentralManager.6.2
                @Override // java.lang.Runnable
                public void run() {
                    BluetoothCentralManager.this.bluetoothCentralManagerCallback.onConnectedPeripheral(bluetoothPeripheral);
                }
            });
        }

        @Override // com.idata.peripheral.ble.BluetoothPeripheral.InternalCallback
        public void connectFailed(final BluetoothPeripheral bluetoothPeripheral, final HciStatus hciStatus) {
            String address = bluetoothPeripheral.getAddress();
            Integer num = (Integer) BluetoothCentralManager.this.connectionRetries.get(address);
            int iIntValue = num != null ? num.intValue() : 0;
            BluetoothCentralManager.this.removePeripheralFromCaches(address);
            if (iIntValue >= 1 || hciStatus == HciStatus.CONNECTION_FAILED_ESTABLISHMENT) {
                Logger.i(BluetoothCentralManager.TAG, "connection to '%s' (%s) failed", bluetoothPeripheral.getName(), address);
                BluetoothCentralManager.this.callBackHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothCentralManager.6.3
                    @Override // java.lang.Runnable
                    public void run() {
                        BluetoothCentralManager.this.bluetoothCentralManagerCallback.onConnectionFailed(bluetoothPeripheral, hciStatus);
                    }
                });
            } else {
                Logger.i(BluetoothCentralManager.TAG, "retrying connection to '%s' (%s)", bluetoothPeripheral.getName(), address);
                BluetoothCentralManager.this.connectionRetries.put(address, Integer.valueOf(iIntValue + 1));
                BluetoothCentralManager.this.unconnectedPeripherals.put(address, bluetoothPeripheral);
                bluetoothPeripheral.connect();
            }
        }

        @Override // com.idata.peripheral.ble.BluetoothPeripheral.InternalCallback
        public void disconnecting(final BluetoothPeripheral bluetoothPeripheral) {
            BluetoothCentralManager.this.callBackHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothCentralManager.6.4
                @Override // java.lang.Runnable
                public void run() {
                    BluetoothCentralManager.this.bluetoothCentralManagerCallback.onDisconnectingPeripheral(bluetoothPeripheral);
                }
            });
        }

        @Override // com.idata.peripheral.ble.BluetoothPeripheral.InternalCallback
        public void disconnected(final BluetoothPeripheral bluetoothPeripheral, final HciStatus hciStatus) {
            if (BluetoothCentralManager.this.expectingBluetoothOffDisconnects) {
                BluetoothCentralManager.this.cancelDisconnectionTimer();
                BluetoothCentralManager.this.expectingBluetoothOffDisconnects = false;
            }
            BluetoothCentralManager.this.removePeripheralFromCaches(bluetoothPeripheral.getAddress());
            BluetoothCentralManager.this.callBackHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothCentralManager.6.5
                @Override // java.lang.Runnable
                public void run() {
                    BluetoothCentralManager.this.bluetoothCentralManagerCallback.onDisconnectedPeripheral(bluetoothPeripheral, hciStatus);
                }
            });
        }

        @Override // com.idata.peripheral.ble.BluetoothPeripheral.InternalCallback
        public String getPincode(BluetoothPeripheral bluetoothPeripheral) {
            return (String) BluetoothCentralManager.this.pinCodes.get(bluetoothPeripheral.getAddress());
        }
    };
    protected final BroadcastReceiver adapterStateReceiver = new BroadcastReceiver() { // from class: com.idata.peripheral.ble.BluetoothCentralManager.12
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            String action = intent.getAction();
            if (action != null && action.equals("android.bluetooth.adapter.action.STATE_CHANGED")) {
                final int intExtra = intent.getIntExtra("android.bluetooth.adapter.extra.STATE", Integer.MIN_VALUE);
                BluetoothCentralManager.this.callBackHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothCentralManager.12.1
                    @Override // java.lang.Runnable
                    public void run() {
                        BluetoothCentralManager.this.bluetoothCentralManagerCallback.onBluetoothAdapterStateChanged(intExtra);
                    }
                });
                BluetoothCentralManager.this.handleAdapterState(intExtra);
            }
        }
    };
    private final ScanSettings autoConnectScanSettings = getScanSettings(ScanMode.LOW_POWER);
    private ScanSettings scanSettings = getScanSettings(ScanMode.LOW_LATENCY);

    /* JADX INFO: Access modifiers changed from: private */
    public void sendScanResult(final ScanResult scanResult) {
        this.callBackHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothCentralManager.3
            @Override // java.lang.Runnable
            public void run() {
                if (BluetoothCentralManager.this.isScanning()) {
                    BluetoothPeripheral peripheral = BluetoothCentralManager.this.getPeripheral(scanResult.getDevice().getAddress());
                    peripheral.setDevice(scanResult.getDevice());
                    BluetoothCentralManager.this.bluetoothCentralManagerCallback.onDiscoveredPeripheral(peripheral, scanResult);
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sendScanFailed(final ScanFailure scanFailure) {
        this.currentCallback = null;
        this.currentFilters = null;
        this.callBackHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothCentralManager.4
            @Override // java.lang.Runnable
            public void run() {
                Logger.e(BluetoothCentralManager.TAG, "scan failed with error code %d (%s)", Integer.valueOf(scanFailure.value), scanFailure);
                BluetoothCentralManager.this.bluetoothCentralManagerCallback.onScanFailed(scanFailure);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void removePeripheralFromCaches(String str) {
        this.connectedPeripherals.remove(str);
        this.unconnectedPeripherals.remove(str);
        this.scannedPeripherals.remove(str);
        this.connectionRetries.remove(str);
    }

    public BluetoothCentralManager(Context context, BluetoothCentralManagerCallback bluetoothCentralManagerCallback, Handler handler) {
        this.context = (Context) Objects.requireNonNull(context, "no valid context provided");
        this.bluetoothCentralManagerCallback = (BluetoothCentralManagerCallback) Objects.requireNonNull(bluetoothCentralManagerCallback, "no valid bluetoothCallback provided");
        this.callBackHandler = (Handler) Objects.requireNonNull(handler, "no valid handler provided");
        this.bluetoothAdapter = (BluetoothAdapter) Objects.requireNonNull(((BluetoothManager) Objects.requireNonNull((BluetoothManager) context.getSystemService("bluetooth"), "cannot get BluetoothManager")).getAdapter(), "no bluetooth adapter found");
        context.registerReceiver(this.adapterStateReceiver, new IntentFilter("android.bluetooth.adapter.action.STATE_CHANGED"));
    }

    public void close() {
        this.scannedPeripherals.clear();
        this.unconnectedPeripherals.clear();
        this.connectedPeripherals.clear();
        this.reconnectCallbacks.clear();
        this.reconnectPeripheralAddresses.clear();
        this.connectionRetries.clear();
        this.pinCodes.clear();
        this.context.unregisterReceiver(this.adapterStateReceiver);
    }

    public void enableLogging() {
        Logger.enabled = true;
    }

    public void disableLogging() {
        Logger.enabled = false;
    }

    private ScanSettings getScanSettings(ScanMode scanMode) {
        Objects.requireNonNull(scanMode, "scanMode is null");
        if (Build.VERSION.SDK_INT >= 23) {
            return new ScanSettings.Builder().setScanMode(scanMode.value).setCallbackType(1).setMatchMode(1).setNumOfMatches(1).setReportDelay(0L).build();
        }
        return new ScanSettings.Builder().setScanMode(scanMode.value).setReportDelay(0L).build();
    }

    public void setScanMode(ScanMode scanMode) {
        Objects.requireNonNull(scanMode);
        this.scanSettings = getScanSettings(scanMode);
    }

    public Transport getTransport() {
        return this.transport;
    }

    public void setTransport(Transport transport) {
        this.transport = (Transport) Objects.requireNonNull(transport, "not a valid transport");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startScan(List<ScanFilter> list, ScanSettings scanSettings, ScanCallback scanCallback) {
        if (bleNotReady()) {
            return;
        }
        if (isScanning()) {
            Logger.e(TAG, "other scan still active, stopping scan");
            stopScan();
        }
        if (this.bluetoothScanner == null) {
            this.bluetoothScanner = this.bluetoothAdapter.getBluetoothLeScanner();
        }
        if (this.bluetoothScanner != null) {
            setScanTimer();
            this.currentCallback = scanCallback;
            this.currentFilters = list;
            this.bluetoothScanner.startScan(list, scanSettings, scanCallback);
            Logger.i(TAG, "scan started");
            return;
        }
        Logger.e(TAG, "starting scan failed");
    }

    public void scanForPeripheralsWithServices(UUID[] uuidArr) {
        Objects.requireNonNull(uuidArr, "no service UUIDs supplied");
        if (uuidArr.length == 0) {
            throw new IllegalArgumentException("at least one service UUID  must be supplied");
        }
        ArrayList arrayList = new ArrayList();
        for (UUID uuid : uuidArr) {
            arrayList.add(new ScanFilter.Builder().setServiceUuid(new ParcelUuid(uuid)).build());
        }
        startScan(arrayList, this.scanSettings, this.defaultScanCallback);
    }

    public void scanForPeripheralsWithNames(String[] strArr) {
        Objects.requireNonNull(strArr, "no peripheral names supplied");
        if (strArr.length == 0) {
            throw new IllegalArgumentException("at least one peripheral name must be supplied");
        }
        this.scanPeripheralNames = strArr;
        startScan(Collections.emptyList(), this.scanSettings, this.scanByNameCallback);
    }

    public void scanForPeripheralsWithAddresses(String[] strArr) {
        Objects.requireNonNull(strArr, "no peripheral addresses supplied");
        if (strArr.length == 0) {
            throw new IllegalArgumentException("at least one peripheral address must be supplied");
        }
        ArrayList arrayList = new ArrayList();
        for (String str : strArr) {
            if (BluetoothAdapter.checkBluetoothAddress(str)) {
                arrayList.add(new ScanFilter.Builder().setDeviceAddress(str).build());
            } else {
                Logger.e(TAG, "%s is not a valid address. Make sure all alphabetic characters are uppercase.", str);
            }
        }
        startScan(arrayList, this.scanSettings, this.defaultScanCallback);
    }

    public void scanForPeripheralsUsingFilters(List<ScanFilter> list) {
        Objects.requireNonNull(list, "no filters supplied");
        if (list.isEmpty()) {
            throw new IllegalArgumentException("at least one scan filter must be supplied");
        }
        startScan(list, this.scanSettings, this.defaultScanCallback);
    }

    public void scanForPeripherals() {
        startScan(Collections.emptyList(), this.scanSettings, this.defaultScanCallback);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void scanForAutoConnectPeripherals() {
        if (bleNotReady()) {
            return;
        }
        if (this.autoConnectScanner != null) {
            stopAutoconnectScan();
        }
        BluetoothLeScanner bluetoothLeScanner = this.bluetoothAdapter.getBluetoothLeScanner();
        this.autoConnectScanner = bluetoothLeScanner;
        if (bluetoothLeScanner != null) {
            ArrayList arrayList = new ArrayList();
            Iterator<String> it = this.reconnectPeripheralAddresses.iterator();
            while (it.hasNext()) {
                arrayList.add(new ScanFilter.Builder().setDeviceAddress(it.next()).build());
            }
            this.autoConnectScanner.startScan(arrayList, this.autoConnectScanSettings, this.autoConnectScanCallback);
            Logger.d(TAG, "started scanning to autoconnect peripherals (" + this.reconnectPeripheralAddresses.size() + ")");
            setAutoConnectTimer();
            return;
        }
        Logger.e(TAG, "starting autoconnect scan failed");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void stopAutoconnectScan() {
        cancelAutoConnectTimer();
        BluetoothLeScanner bluetoothLeScanner = this.autoConnectScanner;
        if (bluetoothLeScanner != null) {
            bluetoothLeScanner.stopScan(this.autoConnectScanCallback);
            this.autoConnectScanner = null;
            Logger.i(TAG, "autoscan stopped");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isAutoScanning() {
        return this.autoConnectScanner != null;
    }

    public void stopScan() {
        cancelTimeoutTimer();
        if (isScanning()) {
            BluetoothLeScanner bluetoothLeScanner = this.bluetoothScanner;
            if (bluetoothLeScanner != null) {
                bluetoothLeScanner.stopScan(this.currentCallback);
                Logger.i(TAG, "scan stopped");
            }
        } else {
            Logger.i(TAG, "no scan to stop because no scan is running");
        }
        this.currentCallback = null;
        this.currentFilters = null;
        this.bluetoothScanner = null;
        this.scannedPeripherals.clear();
    }

    public boolean isScanning() {
        return (this.bluetoothScanner == null || this.currentCallback == null) ? false : true;
    }

    public void connectPeripheral(BluetoothPeripheral bluetoothPeripheral, BluetoothPeripheralCallback bluetoothPeripheralCallback) {
        synchronized (this.connectLock) {
            Objects.requireNonNull(bluetoothPeripheral, NO_VALID_PERIPHERAL_PROVIDED);
            Objects.requireNonNull(bluetoothPeripheralCallback, NO_VALID_PERIPHERAL_CALLBACK_SPECIFIED);
            if (this.connectedPeripherals.containsKey(bluetoothPeripheral.getAddress())) {
                Logger.w(TAG, "already connected to %s'", bluetoothPeripheral.getAddress());
                return;
            }
            if (this.unconnectedPeripherals.containsKey(bluetoothPeripheral.getAddress())) {
                Logger.w(TAG, "already connecting to %s'", bluetoothPeripheral.getAddress());
                return;
            }
            if (!this.bluetoothAdapter.isEnabled()) {
                Logger.e(TAG, CANNOT_CONNECT_TO_PERIPHERAL_BECAUSE_BLUETOOTH_IS_OFF);
                return;
            }
            if (bluetoothPeripheral.isUncached()) {
                Logger.w(TAG, "peripheral with address '%s' is not in the Bluetooth cache, hence connection may fail", bluetoothPeripheral.getAddress());
            }
            bluetoothPeripheral.setPeripheralCallback(bluetoothPeripheralCallback);
            this.scannedPeripherals.remove(bluetoothPeripheral.getAddress());
            this.unconnectedPeripherals.put(bluetoothPeripheral.getAddress(), bluetoothPeripheral);
            bluetoothPeripheral.connect();
        }
    }

    public void createBond(BluetoothPeripheral bluetoothPeripheral, BluetoothPeripheralCallback bluetoothPeripheralCallback) {
        synchronized (this.connectLock) {
            Objects.requireNonNull(bluetoothPeripheral, NO_VALID_PERIPHERAL_PROVIDED);
            Objects.requireNonNull(bluetoothPeripheralCallback, NO_VALID_PERIPHERAL_CALLBACK_SPECIFIED);
            if (this.connectedPeripherals.containsKey(bluetoothPeripheral.getAddress())) {
                Logger.w(TAG, "already connected to %s'", bluetoothPeripheral.getAddress());
                return;
            }
            if (this.unconnectedPeripherals.containsKey(bluetoothPeripheral.getAddress())) {
                Logger.w(TAG, "already connecting to %s'", bluetoothPeripheral.getAddress());
                return;
            }
            if (!this.bluetoothAdapter.isEnabled()) {
                Logger.e(TAG, CANNOT_CONNECT_TO_PERIPHERAL_BECAUSE_BLUETOOTH_IS_OFF);
                return;
            }
            if (bluetoothPeripheral.isUncached()) {
                Logger.w(TAG, "peripheral with address '%s' is not in the Bluetooth cache, hence connection may fail", bluetoothPeripheral.getAddress());
            }
            bluetoothPeripheral.setPeripheralCallback(bluetoothPeripheralCallback);
            bluetoothPeripheral.createBond();
        }
    }

    public void autoConnectPeripheral(BluetoothPeripheral bluetoothPeripheral, BluetoothPeripheralCallback bluetoothPeripheralCallback) {
        synchronized (this.connectLock) {
            Objects.requireNonNull(bluetoothPeripheral, NO_VALID_PERIPHERAL_PROVIDED);
            Objects.requireNonNull(bluetoothPeripheralCallback, NO_VALID_PERIPHERAL_CALLBACK_SPECIFIED);
            if (this.connectedPeripherals.containsKey(bluetoothPeripheral.getAddress())) {
                Logger.w(TAG, "already connected to %s'", bluetoothPeripheral.getAddress());
                return;
            }
            if (this.unconnectedPeripherals.get(bluetoothPeripheral.getAddress()) != null) {
                Logger.w(TAG, "already issued autoconnect for '%s' ", bluetoothPeripheral.getAddress());
                return;
            }
            if (!this.bluetoothAdapter.isEnabled()) {
                Logger.e(TAG, CANNOT_CONNECT_TO_PERIPHERAL_BECAUSE_BLUETOOTH_IS_OFF);
                return;
            }
            if (bluetoothPeripheral.isUncached()) {
                Logger.d(TAG, "peripheral with address '%s' not in Bluetooth cache, autoconnecting by scanning", bluetoothPeripheral.getAddress());
                this.scannedPeripherals.remove(bluetoothPeripheral.getAddress());
                this.unconnectedPeripherals.put(bluetoothPeripheral.getAddress(), bluetoothPeripheral);
                autoConnectPeripheralByScan(bluetoothPeripheral.getAddress(), bluetoothPeripheralCallback);
                return;
            }
            if (bluetoothPeripheral.getType() == PeripheralType.CLASSIC) {
                Logger.e(TAG, "peripheral does not support Bluetooth LE");
                return;
            }
            bluetoothPeripheral.setPeripheralCallback(bluetoothPeripheralCallback);
            this.scannedPeripherals.remove(bluetoothPeripheral.getAddress());
            this.unconnectedPeripherals.put(bluetoothPeripheral.getAddress(), bluetoothPeripheral);
            bluetoothPeripheral.autoConnect();
        }
    }

    private void autoConnectPeripheralByScan(String str, BluetoothPeripheralCallback bluetoothPeripheralCallback) {
        if (this.reconnectPeripheralAddresses.contains(str)) {
            Logger.w(TAG, "peripheral already on list for reconnection");
            return;
        }
        this.reconnectPeripheralAddresses.add(str);
        this.reconnectCallbacks.put(str, bluetoothPeripheralCallback);
        scanForAutoConnectPeripherals();
    }

    public void cancelConnection(final BluetoothPeripheral bluetoothPeripheral) {
        Objects.requireNonNull(bluetoothPeripheral, NO_VALID_PERIPHERAL_PROVIDED);
        String address = bluetoothPeripheral.getAddress();
        if (this.reconnectPeripheralAddresses.contains(address)) {
            this.reconnectPeripheralAddresses.remove(address);
            this.reconnectCallbacks.remove(address);
            this.unconnectedPeripherals.remove(address);
            stopAutoconnectScan();
            Logger.d(TAG, "cancelling autoconnect for %s", address);
            this.callBackHandler.post(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothCentralManager.7
                @Override // java.lang.Runnable
                public void run() {
                    BluetoothCentralManager.this.bluetoothCentralManagerCallback.onDisconnectedPeripheral(bluetoothPeripheral, HciStatus.SUCCESS);
                }
            });
            if (this.reconnectPeripheralAddresses.size() > 0) {
                scanForAutoConnectPeripherals();
                return;
            }
            return;
        }
        if (this.unconnectedPeripherals.containsKey(address) || this.connectedPeripherals.containsKey(address)) {
            bluetoothPeripheral.cancelConnection();
        } else {
            Logger.e(TAG, "cannot cancel connection to unknown peripheral %s", address);
        }
    }

    public void autoConnectPeripheralsBatch(Map<BluetoothPeripheral, BluetoothPeripheralCallback> map) {
        Objects.requireNonNull(map, "no valid batch provided");
        if (!this.bluetoothAdapter.isEnabled()) {
            Logger.e(TAG, CANNOT_CONNECT_TO_PERIPHERAL_BECAUSE_BLUETOOTH_IS_OFF);
            return;
        }
        HashMap map2 = new HashMap();
        for (BluetoothPeripheral bluetoothPeripheral : map.keySet()) {
            if (bluetoothPeripheral.isUncached()) {
                map2.put(bluetoothPeripheral, map.get(bluetoothPeripheral));
            } else {
                autoConnectPeripheral(bluetoothPeripheral, map.get(bluetoothPeripheral));
            }
        }
        if (map2.isEmpty()) {
            return;
        }
        for (BluetoothPeripheral bluetoothPeripheral2 : map2.keySet()) {
            String address = bluetoothPeripheral2.getAddress();
            this.reconnectPeripheralAddresses.add(address);
            this.reconnectCallbacks.put(address, (BluetoothPeripheralCallback) map2.get(bluetoothPeripheral2));
            this.unconnectedPeripherals.put(address, bluetoothPeripheral2);
        }
        scanForAutoConnectPeripherals();
    }

    public BluetoothPeripheral getPeripheral(String str) {
        Objects.requireNonNull(str, NO_PERIPHERAL_ADDRESS_PROVIDED);
        if (!BluetoothAdapter.checkBluetoothAddress(str)) {
            throw new IllegalArgumentException(String.format("%s is not a valid bluetooth address. Make sure all alphabetic characters are uppercase.", str));
        }
        if (this.connectedPeripherals.containsKey(str)) {
            return (BluetoothPeripheral) Objects.requireNonNull(this.connectedPeripherals.get(str));
        }
        if (this.unconnectedPeripherals.containsKey(str)) {
            return (BluetoothPeripheral) Objects.requireNonNull(this.unconnectedPeripherals.get(str));
        }
        if (this.scannedPeripherals.containsKey(str)) {
            return (BluetoothPeripheral) Objects.requireNonNull(this.scannedPeripherals.get(str));
        }
        BluetoothPeripheral bluetoothPeripheral = new BluetoothPeripheral(this.context, this.bluetoothAdapter.getRemoteDevice(str), this.internalCallback, new BluetoothPeripheralCallback.NULL(), this.callBackHandler, this.transport);
        this.scannedPeripherals.put(str, bluetoothPeripheral);
        return bluetoothPeripheral;
    }

    public List<BluetoothPeripheral> getConnectedPeripherals() {
        return new ArrayList(this.connectedPeripherals.values());
    }

    private boolean bleNotReady() {
        if (isBleSupported() && isBluetoothEnabled()) {
            return !permissionsGranted();
        }
        return true;
    }

    private boolean isBleSupported() {
        if (this.context.getPackageManager().hasSystemFeature("android.hardware.bluetooth_le")) {
            return true;
        }
        Logger.e(TAG, "BLE not supported");
        return false;
    }

    public boolean isBluetoothEnabled() {
        if (this.bluetoothAdapter.isEnabled()) {
            return true;
        }
        Logger.e(TAG, "Bluetooth disabled");
        return false;
    }

    private boolean permissionsGranted() {
        int i = this.context.getApplicationInfo().targetSdkVersion;
        if (Build.VERSION.SDK_INT >= 31 && i >= 31) {
            if (this.context.checkSelfPermission("android.permission.BLUETOOTH_SCAN") != 0) {
                throw new SecurityException("app does not have BLUETOOTH_SCAN permission, cannot start scan");
            }
            if (this.context.checkSelfPermission("android.permission.BLUETOOTH_CONNECT") == 0) {
                return true;
            }
            throw new SecurityException("app does not have BLUETOOTH_CONNECT permission, cannot connect");
        }
        if (Build.VERSION.SDK_INT >= 29 && i >= 29) {
            if (this.context.checkSelfPermission("android.permission.ACCESS_FINE_LOCATION") == 0) {
                return true;
            }
            throw new SecurityException("app does not have ACCESS_FINE_LOCATION permission, cannot start scan");
        }
        if (Build.VERSION.SDK_INT < 23 || this.context.checkSelfPermission("android.permission.ACCESS_COARSE_LOCATION") == 0) {
            return true;
        }
        throw new SecurityException("app does not have ACCESS_COARSE_LOCATION permission, cannot start scan");
    }

    private void setScanTimer() {
        cancelTimeoutTimer();
        Runnable runnable = new Runnable() { // from class: com.idata.peripheral.ble.BluetoothCentralManager.8
            @Override // java.lang.Runnable
            public void run() {
                Logger.d(BluetoothCentralManager.TAG, "scanning timeout, restarting scan");
                final ScanCallback scanCallback = BluetoothCentralManager.this.currentCallback;
                final List list = BluetoothCentralManager.this.currentFilters;
                BluetoothCentralManager.this.stopScan();
                BluetoothCentralManager.this.callBackHandler.postDelayed(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothCentralManager.8.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (scanCallback != null) {
                            BluetoothCentralManager.this.startScan(list, BluetoothCentralManager.this.scanSettings, scanCallback);
                        }
                    }
                }, 1000L);
            }
        };
        this.timeoutRunnable = runnable;
        this.mainHandler.postDelayed(runnable, SCAN_TIMEOUT);
    }

    private void cancelTimeoutTimer() {
        Runnable runnable = this.timeoutRunnable;
        if (runnable != null) {
            this.mainHandler.removeCallbacks(runnable);
            this.timeoutRunnable = null;
        }
    }

    private void setAutoConnectTimer() {
        cancelAutoConnectTimer();
        Runnable runnable = new Runnable() { // from class: com.idata.peripheral.ble.BluetoothCentralManager.9
            @Override // java.lang.Runnable
            public void run() {
                Logger.d(BluetoothCentralManager.TAG, "autoconnect scan timeout, restarting scan");
                if (BluetoothCentralManager.this.autoConnectScanner != null) {
                    BluetoothCentralManager.this.autoConnectScanner.stopScan(BluetoothCentralManager.this.autoConnectScanCallback);
                    BluetoothCentralManager.this.autoConnectScanner = null;
                }
                BluetoothCentralManager.this.mainHandler.postDelayed(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothCentralManager.9.1
                    @Override // java.lang.Runnable
                    public void run() {
                        BluetoothCentralManager.this.scanForAutoConnectPeripherals();
                    }
                }, 1000L);
            }
        };
        this.autoConnectRunnable = runnable;
        this.mainHandler.postDelayed(runnable, SCAN_TIMEOUT);
    }

    private void cancelAutoConnectTimer() {
        Runnable runnable = this.autoConnectRunnable;
        if (runnable != null) {
            this.mainHandler.removeCallbacks(runnable);
            this.autoConnectRunnable = null;
        }
    }

    public boolean setPinCodeForPeripheral(String str, String str2) {
        Objects.requireNonNull(str, NO_PERIPHERAL_ADDRESS_PROVIDED);
        Objects.requireNonNull(str2, "no pin provided");
        if (!BluetoothAdapter.checkBluetoothAddress(str)) {
            Logger.e(TAG, "%s is not a valid address. Make sure all alphabetic characters are uppercase.", str);
            return false;
        }
        if (str2.length() != 6) {
            Logger.e(TAG, "%s is not 6 digits long", str2);
            return false;
        }
        this.pinCodes.put(str, str2);
        return true;
    }

    public boolean removeBond(String str) {
        Objects.requireNonNull(str, NO_PERIPHERAL_ADDRESS_PROVIDED);
        Set<BluetoothDevice> bondedDevices = this.bluetoothAdapter.getBondedDevices();
        if (bondedDevices.size() > 0) {
            BluetoothDevice bluetoothDevice = null;
            for (BluetoothDevice bluetoothDevice2 : bondedDevices) {
                if (bluetoothDevice2.getAddress().equals(str)) {
                    bluetoothDevice = bluetoothDevice2;
                }
            }
            if (bluetoothDevice != null) {
                try {
                    boolean zBooleanValue = ((Boolean) bluetoothDevice.getClass().getMethod("removeBond", (Class[]) null).invoke(bluetoothDevice, (Object[]) null)).booleanValue();
                    if (zBooleanValue) {
                        Logger.i(TAG, "Succesfully removed bond for '%s'", bluetoothDevice.getName());
                    }
                    return zBooleanValue;
                } catch (Exception e) {
                    Logger.i(TAG, "could not remove bond");
                    e.printStackTrace();
                    return false;
                }
            }
        }
        return true;
    }

    public void startPairingPopupHack() {
        if (Build.MANUFACTURER.equalsIgnoreCase("samsung") || bleNotReady()) {
            return;
        }
        this.bluetoothAdapter.startDiscovery();
        this.callBackHandler.postDelayed(new Runnable() { // from class: com.idata.peripheral.ble.BluetoothCentralManager.10
            @Override // java.lang.Runnable
            public void run() {
                Logger.d(BluetoothCentralManager.TAG, "popup hack completed");
                BluetoothCentralManager.this.bluetoothAdapter.cancelDiscovery();
            }
        }, 1000L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void cancelAllConnectionsWhenBluetoothOff() {
        Logger.d(TAG, "disconnect all peripherals because bluetooth is off");
        Iterator<BluetoothPeripheral> it = this.connectedPeripherals.values().iterator();
        while (it.hasNext()) {
            it.next().disconnectWhenBluetoothOff();
        }
        this.connectedPeripherals.clear();
        Iterator<BluetoothPeripheral> it2 = this.unconnectedPeripherals.values().iterator();
        while (it2.hasNext()) {
            it2.next().disconnectWhenBluetoothOff();
        }
        this.unconnectedPeripherals.clear();
        this.reconnectPeripheralAddresses.clear();
        this.reconnectCallbacks.clear();
    }

    private void startDisconnectionTimer() {
        cancelDisconnectionTimer();
        Runnable runnable = new Runnable() { // from class: com.idata.peripheral.ble.BluetoothCentralManager.11
            @Override // java.lang.Runnable
            public void run() {
                Logger.e(BluetoothCentralManager.TAG, "bluetooth turned off but no automatic disconnects happening, so doing it ourselves");
                BluetoothCentralManager.this.cancelAllConnectionsWhenBluetoothOff();
                BluetoothCentralManager.this.disconnectRunnable = null;
            }
        };
        this.disconnectRunnable = runnable;
        this.mainHandler.postDelayed(runnable, 1000L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void cancelDisconnectionTimer() {
        Runnable runnable = this.disconnectRunnable;
        if (runnable != null) {
            this.mainHandler.removeCallbacks(runnable);
            this.disconnectRunnable = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void handleAdapterState(int i) {
        switch (i) {
            case 10:
                if (this.connectedPeripherals.size() > 0 || this.unconnectedPeripherals.size() > 0) {
                    this.expectingBluetoothOffDisconnects = true;
                    startDisconnectionTimer();
                }
                Logger.d(TAG, "bluetooth turned off");
                break;
            case 11:
                this.expectingBluetoothOffDisconnects = false;
                Logger.d(TAG, "bluetooth turning on");
                break;
            case 12:
                Logger.d(TAG, "bluetooth turned on");
                BluetoothLeScanner bluetoothLeScanner = this.bluetoothAdapter.getBluetoothLeScanner();
                this.bluetoothScanner = bluetoothLeScanner;
                bluetoothLeScanner.stopScan(this.defaultScanCallback);
                this.expectingBluetoothOffDisconnects = false;
                break;
            case 13:
                if (isScanning()) {
                    try {
                        stopScan();
                        break;
                    } catch (Exception unused) {
                    }
                }
                if (isAutoScanning()) {
                    try {
                        stopAutoconnectScan();
                        break;
                    } catch (Exception unused2) {
                    }
                }
                this.expectingBluetoothOffDisconnects = true;
                cancelTimeoutTimer();
                cancelAutoConnectTimer();
                this.currentCallback = null;
                this.currentFilters = null;
                this.autoConnectScanner = null;
                this.bluetoothScanner = null;
                Logger.d(TAG, "bluetooth turning off");
                break;
        }
    }
}
