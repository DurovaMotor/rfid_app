package com.idata.android.usbserial.client;

import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.hardware.usb.UsbDevice;
import android.hardware.usb.UsbDeviceConnection;
import android.hardware.usb.UsbManager;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import com.idata.android.usbserial.driver.ProbeTable;
import com.idata.android.usbserial.driver.UsbSerialDriver;
import com.idata.android.usbserial.driver.UsbSerialPort;
import com.idata.android.usbserial.driver.UsbSerialProber;
import com.idata.android.usbserial.util.SerialInputOutputManager;
import com.idata.gg.reader.api.dal.communication.CommunicationInterface;
import com.idata.gg.reader.api.dal.communication.OnUsbSerialStateListener;
import com.idata.gg.reader.api.protocol.gx.Message;
import com.idata.gg.reader.api.protocol.gx.MsgTestWorkModeInit;
import java.io.IOException;
import java.net.Socket;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class AndroidUsbSerialClient extends CommunicationInterface implements SerialInputOutputManager.Listener {
    private static final String ACTION_USB_PERMISSION = "com.android.gx.USB_PERMISSION";
    public OnUsbSerialDeviceListener deviceListener;
    private String initParam;
    private boolean isDtr;
    private Context mContext;
    private Handler mHandler;
    private SerialInputOutputManager mSerialIoManager;
    private UsbManager mUsbManager;
    private String mUsbName;
    public OnUsbSerialStateListener stateListener;
    private UsbSerialPort usbSerialPort;
    private int mBaudRate = 115200;
    private int writeTimeout = 2000;
    private final BroadcastReceiver mUsbReceiver = new BroadcastReceiver() { // from class: com.idata.android.usbserial.client.AndroidUsbSerialClient.1
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (AndroidUsbSerialClient.ACTION_USB_PERMISSION.equals(intent.getAction())) {
                context.unregisterReceiver(this);
                synchronized (this) {
                    UsbDevice usbDevice = (UsbDevice) intent.getParcelableExtra("device");
                    if (!intent.getBooleanExtra("permission", false) || usbDevice == null) {
                        AndroidUsbSerialClient.this.onConnectFailed();
                    } else {
                        AndroidUsbSerialClient.this.openDevice();
                    }
                }
            }
        }
    };
    private final BroadcastReceiver mUsbStateChange = new BroadcastReceiver() { // from class: com.idata.android.usbserial.client.AndroidUsbSerialClient.4
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            String action = intent.getAction();
            if ("android.hardware.usb.action.USB_DEVICE_ATTACHED".equals(action)) {
                if (AndroidUsbSerialClient.this.stateListener != null) {
                    AndroidUsbSerialClient.this.stateListener.onDeviceAttached();
                }
            } else {
                if (!"android.hardware.usb.action.USB_DEVICE_DETACHED".equals(action) || AndroidUsbSerialClient.this.stateListener == null) {
                    return;
                }
                AndroidUsbSerialClient.this.stateListener.onDeviceDetached();
            }
        }
    };

    @Override // com.idata.gg.reader.api.dal.communication.CommunicationInterface
    public void dispose() {
    }

    @Override // com.idata.android.usbserial.util.SerialInputOutputManager.Listener
    public void onRunError(Exception exc) {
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

    public boolean isDtr() {
        return this.isDtr;
    }

    public void setDtr(boolean z) {
        this.isDtr = z;
    }

    public UsbDevice getUsbDevice() {
        return this.usbSerialPort.getDriver().getDevice();
    }

    public int getBaudRate() {
        return this.mBaudRate;
    }

    public void setBaudRate(int i) {
        this.mBaudRate = i;
    }

    public int getWriteTimeout() {
        return this.writeTimeout;
    }

    public void setWriteTimeout(int i) {
        this.writeTimeout = i;
    }

    public String getUsbName() {
        return this.mUsbName;
    }

    public void setmUsbName(String str) {
        this.mUsbName = str;
    }

    public static Map<String, AndroidUsbSerialClient> getUsbDevicesMap(Context context) {
        UsbManager usbManager = (UsbManager) context.getApplicationContext().getSystemService("usb");
        if (usbManager == null) {
            return null;
        }
        List<UsbSerialDriver> listFindAllDrivers = UsbSerialProber.getDefaultProber().findAllDrivers(usbManager);
        HashMap map = new HashMap();
        for (UsbSerialDriver usbSerialDriver : listFindAllDrivers) {
            for (UsbSerialPort usbSerialPort : usbSerialDriver.getPorts()) {
                UsbDevice device = usbSerialPort.getDriver().getDevice();
                String str = usbSerialDriver.getDriverName() + "_vid_" + device.getVendorId() + "&pid_" + device.getProductId() + "_" + device.getDeviceId();
                map.put(str, new AndroidUsbSerialClient(usbSerialPort, context, usbManager, str));
            }
        }
        return map;
    }

    public static Map<String, AndroidUsbSerialClient> getUsbDevicesMap(Context context, int i, int i2) {
        UsbManager usbManager = (UsbManager) context.getApplicationContext().getSystemService("usb");
        if (usbManager == null) {
            return null;
        }
        List<UsbSerialDriver> listFindAllDrivers = UsbSerialProber.getDefaultProber().findAllDrivers(usbManager);
        HashMap map = new HashMap();
        for (UsbSerialDriver usbSerialDriver : listFindAllDrivers) {
            for (UsbSerialPort usbSerialPort : usbSerialDriver.getPorts()) {
                UsbDevice device = usbSerialPort.getDriver().getDevice();
                if (device.getVendorId() == i && device.getProductId() == i2) {
                    String str = usbSerialDriver.getDriverName() + "_vid_" + device.getVendorId() + "&pid_" + device.getProductId() + "_" + device.getDeviceId();
                    map.put(str, new AndroidUsbSerialClient(usbSerialPort, context, usbManager, str));
                }
            }
        }
        return map;
    }

    public static Map<String, AndroidUsbSerialClient> getOtherUsbDevicesMap(Context context, Map<Integer, Integer> map, Class<? extends UsbSerialDriver> cls) {
        UsbManager usbManager = (UsbManager) context.getApplicationContext().getSystemService("usb");
        if (usbManager == null) {
            return null;
        }
        ProbeTable probeTable = new ProbeTable();
        if (map != null) {
            for (Integer num : map.keySet()) {
                probeTable.addProduct(num.intValue(), map.get(num).intValue(), cls);
            }
        }
        List<UsbSerialDriver> listFindAllDrivers = new UsbSerialProber(probeTable).findAllDrivers(usbManager);
        HashMap map2 = new HashMap();
        for (UsbSerialDriver usbSerialDriver : listFindAllDrivers) {
            for (UsbSerialPort usbSerialPort : usbSerialDriver.getPorts()) {
                UsbDevice device = usbSerialPort.getDriver().getDevice();
                String str = usbSerialDriver.getDriverName() + "_vid_" + device.getVendorId() + "&pid_" + device.getProductId() + "_" + device.getDeviceId();
                map2.put(str, new AndroidUsbSerialClient(usbSerialPort, context, usbManager, str));
            }
        }
        return map2;
    }

    public static List<AndroidUsbSerialClient> getUsbDevicesList(Context context) {
        Map<String, AndroidUsbSerialClient> usbDevicesMap = getUsbDevicesMap(context);
        if (usbDevicesMap == null) {
            return null;
        }
        return new ArrayList(usbDevicesMap.values());
    }

    public static List<AndroidUsbSerialClient> getUsbDevicesList(Context context, int i, int i2) {
        Map<String, AndroidUsbSerialClient> usbDevicesMap = getUsbDevicesMap(context, i, i2);
        if (usbDevicesMap == null) {
            return null;
        }
        return new ArrayList(usbDevicesMap.values());
    }

    private AndroidUsbSerialClient(UsbSerialPort usbSerialPort, Context context, UsbManager usbManager, String str) {
        this.usbSerialPort = usbSerialPort;
        this.mContext = context;
        this.mUsbManager = usbManager;
        this.mUsbName = str;
    }

    private void hasPermission() {
        PendingIntent broadcast;
        this.mHandler = new Handler(Looper.getMainLooper());
        if (!this.mUsbManager.hasPermission(getUsbDevice())) {
            Intent intent = new Intent(ACTION_USB_PERMISSION);
            intent.setPackage(this.mContext.getPackageName());
            if (Build.VERSION.SDK_INT >= 31) {
                broadcast = PendingIntent.getBroadcast(this.mContext, 0, intent, 33554432);
            } else {
                broadcast = PendingIntent.getBroadcast(this.mContext, 0, intent, 0);
            }
            IntentFilter intentFilter = new IntentFilter(ACTION_USB_PERMISSION);
            if (Build.VERSION.SDK_INT >= 34) {
                this.mContext.registerReceiver(this.mUsbReceiver, intentFilter, 4);
            } else {
                this.mContext.registerReceiver(this.mUsbReceiver, intentFilter);
            }
            this.mUsbManager.requestPermission(getUsbDevice(), broadcast);
            return;
        }
        openDevice();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openDevice() {
        UsbDeviceConnection usbDeviceConnectionOpenDevice = this.mUsbManager.openDevice(getUsbDevice());
        if (usbDeviceConnectionOpenDevice == null) {
            onConnectFailed();
            return;
        }
        try {
            this.usbSerialPort.open(usbDeviceConnectionOpenDevice);
            this.usbSerialPort.setParameters(this.mBaudRate, 8, 1, 0);
            this.usbSerialPort.setDTR(this.isDtr);
            this.mSerialIoManager = new SerialInputOutputManager(this.usbSerialPort, this);
            this.keepReceived = true;
            this.mSerialIoManager.start();
            startProcess();
            this.mHandler.post(new Runnable() { // from class: com.idata.android.usbserial.client.AndroidUsbSerialClient.2
                @Override // java.lang.Runnable
                public void run() {
                    if (AndroidUsbSerialClient.this.deviceListener != null) {
                        if (AndroidUsbSerialClient.this.initParam != null) {
                            AndroidUsbSerialClient androidUsbSerialClient = AndroidUsbSerialClient.this;
                            androidUsbSerialClient.send(new MsgTestWorkModeInit(androidUsbSerialClient.initParam, 0));
                        }
                        AndroidUsbSerialClient.this.deviceListener.onDeviceConnected();
                    }
                }
            });
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onConnectFailed() {
        this.mHandler.post(new Runnable() { // from class: com.idata.android.usbserial.client.AndroidUsbSerialClient.3
            @Override // java.lang.Runnable
            public void run() {
                if (AndroidUsbSerialClient.this.deviceListener != null) {
                    AndroidUsbSerialClient.this.deviceListener.onDeviceConnectFailed();
                }
            }
        });
    }

    @Override // com.idata.gg.reader.api.dal.communication.CommunicationInterface
    public boolean open(String str) {
        if (!str.equals("")) {
            this.initParam = str;
        }
        hasPermission();
        return true;
    }

    @Override // com.idata.gg.reader.api.dal.communication.CommunicationInterface
    public void close() {
        this.keepReceived = false;
        if (this.usbSerialPort != null) {
            try {
                this.mSerialIoManager.stop();
                this.usbSerialPort.close();
            } catch (IOException e) {
                e.printStackTrace();
            }
            synchronized (this.lockRingBuffer) {
                this.lockRingBuffer.notify();
                this.ringBuffer.Clear();
            }
        }
    }

    @Override // com.idata.gg.reader.api.dal.communication.CommunicationInterface
    public void send(byte[] bArr) {
        byte[] bArr2;
        UsbSerialPort usbSerialPort = this.usbSerialPort;
        if (usbSerialPort != null) {
            int maxPacketSize = usbSerialPort.getWriteEndpoint().getMaxPacketSize();
            int length = bArr.length % maxPacketSize == 0 ? bArr.length / maxPacketSize : (bArr.length / maxPacketSize) + 1;
            for (int i = 0; i < length; i++) {
                if (i == length - 1) {
                    try {
                        bArr2 = new byte[bArr.length - (i * maxPacketSize)];
                    } catch (IOException e) {
                        throw new RuntimeException(e);
                    }
                } else {
                    bArr2 = new byte[maxPacketSize];
                }
                System.arraycopy(bArr, i * maxPacketSize, bArr2, 0, bArr2.length);
                this.usbSerialPort.write(bArr2, this.writeTimeout);
            }
        }
    }

    @Override // com.idata.gg.reader.api.dal.communication.CommunicationInterface
    public void send(Message message) {
        try {
            if (this.isRs485) {
                message.msgType.mt_13 = "1";
                message.rs485Address = getRs485Address();
            }
            message.pack();
            send(message.toBytes(this.isRs485));
        } catch (Exception unused) {
        }
    }

    @Override // com.idata.android.usbserial.util.SerialInputOutputManager.Listener
    public void onNewData(byte[] bArr) {
        try {
            synchronized (this.lockRingBuffer) {
                while (bArr.length + this.ringBuffer.getDataCount() > 1048576) {
                    this.lockRingBuffer.wait(10000L);
                }
                this.ringBuffer.WriteBuffer(bArr, 0, bArr.length);
                this.lockRingBuffer.notify();
            }
        } catch (Exception unused) {
        }
    }

    public void registerUsbState(Context context) {
        this.mUsbManager = (UsbManager) context.getSystemService("usb");
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("android.hardware.usb.action.USB_DEVICE_ATTACHED");
        intentFilter.addAction("android.hardware.usb.action.USB_DEVICE_DETACHED");
        context.registerReceiver(this.mUsbStateChange, intentFilter);
    }

    public void unregisterState(Context context) {
        context.unregisterReceiver(this.mUsbStateChange);
    }
}
