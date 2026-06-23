package com.idata.gg.reader.api.dal.communication;

import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.hardware.usb.UsbDevice;
import android.hardware.usb.UsbDeviceConnection;
import android.hardware.usb.UsbEndpoint;
import android.hardware.usb.UsbInterface;
import android.hardware.usb.UsbManager;
import android.os.Build;
import android.os.Handler;
import com.idata.gg.reader.api.protocol.gx.Message;
import com.idata.gg.reader.api.protocol.gx.MsgAppGetBaseVersion;
import com.idata.gg.reader.api.protocol.gx.MsgTestWorkModeInit;
import com.idata.gg.reader.api.utils.GLog;
import com.idata.gg.reader.api.utils.ThreadPoolUtils;
import java.net.Socket;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class AndroidUsbHidClient extends CommunicationInterface {
    private static final String ACTION_USB_PERMISSION = "com.android.gx.USB_PERMISSION";
    public OnUsbHidDeviceListener deviceListener;
    private String initParam;
    private UsbDeviceConnection mConnection;
    private Context mContext;
    private Handler mHandler;
    private UsbEndpoint mInUsbEndpoint;
    private UsbEndpoint mOutUsbEndpoint;
    private UsbDevice mUsbDevice;
    private UsbInterface mUsbInterface;
    private UsbManager mUsbManager;
    private String mUsbName;
    public OnUsbHidStateListener stateListener;
    private int readTimeout = 1000;
    private int writeTimeout = 1000;
    private final BroadcastReceiver mUsbReceiver = new BroadcastReceiver() { // from class: com.idata.gg.reader.api.dal.communication.AndroidUsbHidClient.1
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (AndroidUsbHidClient.ACTION_USB_PERMISSION.equals(intent.getAction())) {
                context.unregisterReceiver(this);
                synchronized (this) {
                    UsbDevice usbDevice = (UsbDevice) intent.getParcelableExtra("device");
                    if (!intent.getBooleanExtra("permission", false)) {
                        AndroidUsbHidClient.this.onConnectFailed();
                    } else if (usbDevice != null) {
                        AndroidUsbHidClient.this.openDevice();
                    }
                }
            }
        }
    };
    private final BroadcastReceiver mUsbStateChange = new BroadcastReceiver() { // from class: com.idata.gg.reader.api.dal.communication.AndroidUsbHidClient.5
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            String action = intent.getAction();
            if ("android.hardware.usb.action.USB_DEVICE_ATTACHED".equals(action)) {
                if (AndroidUsbHidClient.this.stateListener != null) {
                    AndroidUsbHidClient.this.stateListener.onDeviceAttached();
                }
            } else {
                if (!"android.hardware.usb.action.USB_DEVICE_DETACHED".equals(action) || AndroidUsbHidClient.this.stateListener == null) {
                    return;
                }
                AndroidUsbHidClient.this.stateListener.onDeviceDetached();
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

    public static Map<String, AndroidUsbHidClient> enumerate(Context context, int i, int i2) {
        UsbManager usbManager = (UsbManager) context.getApplicationContext().getSystemService("usb");
        if (usbManager == null) {
            return new HashMap();
        }
        HashMap<String, UsbDevice> deviceList = usbManager.getDeviceList();
        HashMap map = new HashMap();
        for (String str : deviceList.keySet()) {
            UsbDevice usbDevice = deviceList.get(str);
            if (usbDevice != null && usbDevice.getVendorId() == i) {
                if (usbDevice.getProductId() == i2) {
                    for (int i3 = 0; i3 < usbDevice.getInterfaceCount(); i3++) {
                        UsbInterface usbInterface = usbDevice.getInterface(i3);
                        if (usbInterface.getInterfaceClass() == 3 && usbInterface.getInterfaceProtocol() == 0) {
                            map.put(str, new AndroidUsbHidClient(usbDevice, usbInterface, usbManager, context, str));
                        }
                    }
                }
            }
        }
        return map;
    }

    public static Map<String, AndroidUsbHidClient> enumerate(Context context) {
        UsbManager usbManager = (UsbManager) context.getApplicationContext().getSystemService("usb");
        if (usbManager == null) {
            return new HashMap();
        }
        HashMap<String, UsbDevice> deviceList = usbManager.getDeviceList();
        HashMap map = new HashMap();
        for (String str : deviceList.keySet()) {
            UsbDevice usbDevice = deviceList.get(str);
            if (usbDevice != null && usbDevice.getVendorId() == 1003 && usbDevice.getProductId() == 9249) {
                for (int i = 0; i < usbDevice.getInterfaceCount(); i++) {
                    UsbInterface usbInterface = usbDevice.getInterface(i);
                    if (usbInterface.getInterfaceClass() == 3 && usbInterface.getInterfaceProtocol() == 0) {
                        map.put(str, new AndroidUsbHidClient(usbDevice, usbInterface, usbManager, context, str));
                    }
                }
            }
        }
        return map;
    }

    public static Map<String, AndroidUsbHidClient> enumerateCdc(Context context, int i, int i2) {
        UsbManager usbManager = (UsbManager) context.getApplicationContext().getSystemService("usb");
        if (usbManager == null) {
            return null;
        }
        HashMap<String, UsbDevice> deviceList = usbManager.getDeviceList();
        HashMap map = new HashMap();
        for (String str : deviceList.keySet()) {
            UsbDevice usbDevice = deviceList.get(str);
            if (usbDevice != null && usbDevice.getVendorId() == i) {
                if (usbDevice.getProductId() == i2) {
                    for (int i3 = 0; i3 < usbDevice.getInterfaceCount(); i3++) {
                        UsbInterface usbInterface = usbDevice.getInterface(i3);
                        if (usbInterface.getInterfaceClass() == 10) {
                            map.put(str, new AndroidUsbHidClient(usbDevice, usbInterface, usbManager, context, str));
                        }
                    }
                }
            }
        }
        return map;
    }

    public static Map<String, AndroidUsbHidClient> enumerateCdc(Context context) {
        UsbManager usbManager = (UsbManager) context.getApplicationContext().getSystemService("usb");
        if (usbManager == null) {
            return null;
        }
        HashMap<String, UsbDevice> deviceList = usbManager.getDeviceList();
        HashMap map = new HashMap();
        for (String str : deviceList.keySet()) {
            UsbDevice usbDevice = deviceList.get(str);
            if (usbDevice != null) {
                for (int i = 0; i < usbDevice.getInterfaceCount(); i++) {
                    UsbInterface usbInterface = usbDevice.getInterface(i);
                    if (usbInterface.getInterfaceClass() == 10) {
                        map.put(str, new AndroidUsbHidClient(usbDevice, usbInterface, usbManager, context, str));
                    }
                }
            }
        }
        return map;
    }

    public static List<AndroidUsbHidClient> getUsbHidList(Context context) {
        Map<String, AndroidUsbHidClient> mapEnumerate = enumerate(context);
        if (mapEnumerate == null) {
            return new ArrayList();
        }
        return new ArrayList(mapEnumerate.values());
    }

    public static List<AndroidUsbHidClient> getUsbHidList(Context context, int i, int i2) {
        Map<String, AndroidUsbHidClient> mapEnumerate = enumerate(context, i, i2);
        if (mapEnumerate == null) {
            return new ArrayList();
        }
        return new ArrayList(mapEnumerate.values());
    }

    private AndroidUsbHidClient(UsbDevice usbDevice, UsbInterface usbInterface, UsbManager usbManager, Context context, String str) {
        this.mUsbDevice = usbDevice;
        this.mUsbInterface = usbInterface;
        this.mUsbManager = usbManager;
        this.mContext = context;
        this.mUsbName = str;
        for (int i = 0; i < this.mUsbInterface.getEndpointCount(); i++) {
            UsbEndpoint endpoint = this.mUsbInterface.getEndpoint(i);
            int direction = endpoint.getDirection();
            int type = endpoint.getType();
            if (this.mInUsbEndpoint == null && direction == 128 && type == 3) {
                this.mInUsbEndpoint = endpoint;
            }
            if (this.mOutUsbEndpoint == null && direction == 0 && type == 3) {
                this.mOutUsbEndpoint = endpoint;
            }
        }
    }

    public UsbDevice getUsbDevice() {
        return this.mUsbDevice;
    }

    public int getReadTimeout() {
        return this.readTimeout;
    }

    public void setReadTimeout(int i) {
        this.readTimeout = i;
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

    public void hasPermission() {
        PendingIntent broadcast;
        try {
            this.mHandler = new Handler(this.mContext.getMainLooper());
            if (!this.mUsbManager.hasPermission(this.mUsbDevice)) {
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
                this.mUsbManager.requestPermission(this.mUsbDevice, broadcast);
                return;
            }
            openDevice();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openDevice() {
        UsbDeviceConnection usbDeviceConnectionOpenDevice = this.mUsbManager.openDevice(this.mUsbDevice);
        this.mConnection = usbDeviceConnectionOpenDevice;
        if (usbDeviceConnectionOpenDevice == null) {
            onConnectFailed();
            return;
        }
        if (!usbDeviceConnectionOpenDevice.claimInterface(this.mUsbInterface, true)) {
            onConnectFailed();
            return;
        }
        if (Build.VERSION.SDK_INT >= 21) {
            this.mConnection.setInterface(this.mUsbInterface);
        }
        this.keepReceived = true;
        startReceive();
        startProcess();
        this.mHandler.post(new Runnable() { // from class: com.idata.gg.reader.api.dal.communication.AndroidUsbHidClient.2
            @Override // java.lang.Runnable
            public void run() {
                if (AndroidUsbHidClient.this.deviceListener != null) {
                    AndroidUsbHidClient.this.send(new MsgAppGetBaseVersion());
                    AndroidUsbHidClient.this.send(new MsgAppGetBaseVersion());
                    if (AndroidUsbHidClient.this.initParam != null) {
                        AndroidUsbHidClient androidUsbHidClient = AndroidUsbHidClient.this;
                        androidUsbHidClient.send(new MsgTestWorkModeInit(androidUsbHidClient.initParam, 0));
                    }
                    AndroidUsbHidClient.this.deviceListener.onDeviceConnected(AndroidUsbHidClient.this);
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onConnectFailed() {
        this.mHandler.post(new Runnable() { // from class: com.idata.gg.reader.api.dal.communication.AndroidUsbHidClient.3
            @Override // java.lang.Runnable
            public void run() {
                if (AndroidUsbHidClient.this.deviceListener != null) {
                    AndroidUsbHidClient.this.deviceListener.onDeviceConnectFailed(AndroidUsbHidClient.this);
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
        try {
            this.keepReceived = false;
            if (this.mConnection != null) {
                if (this.mUsbInterface != null) {
                    this.mConnection.releaseInterface(this.mUsbInterface);
                }
                this.mConnection.close();
                this.mConnection = null;
            }
            synchronized (this.lockRingBuffer) {
                this.lockRingBuffer.notifyAll();
                this.ringBuffer.Clear();
            }
        } catch (Exception unused) {
        }
    }

    @Override // com.idata.gg.reader.api.dal.communication.CommunicationInterface
    public void send(byte[] bArr) {
        synchronized (AndroidUsbHidClient.class) {
            try {
                int maxPacketSize = this.mOutUsbEndpoint.getMaxPacketSize();
                int length = bArr.length / maxPacketSize;
                if (bArr.length % maxPacketSize > 0) {
                    length++;
                }
                for (int i = 0; i < length; i++) {
                    int i2 = i * maxPacketSize;
                    byte[] bArrCopyOfRange = Arrays.copyOfRange(bArr, i2, maxPacketSize + i2);
                    this.mConnection.bulkTransfer(this.mOutUsbEndpoint, bArrCopyOfRange, bArrCopyOfRange.length, 0);
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    @Override // com.idata.gg.reader.api.dal.communication.CommunicationInterface
    public void send(Message message) {
        synchronized (AndroidUsbHidClient.class) {
            try {
                if (this.isRs485) {
                    message.msgType.mt_13 = "1";
                    message.rs485Address = getRs485Address();
                }
                message.pack();
                send(message.toBytes(this.isRs485));
            } catch (Exception e) {
                GLog.e("[AndroidUsbHidClient]send error:" + e.getMessage());
            }
        }
    }

    public void startReceive() {
        ThreadPoolUtils.run(new Runnable() { // from class: com.idata.gg.reader.api.dal.communication.AndroidUsbHidClient.4
            @Override // java.lang.Runnable
            public void run() {
                while (AndroidUsbHidClient.this.keepReceived) {
                    try {
                        int maxPacketSize = AndroidUsbHidClient.this.mInUsbEndpoint.getMaxPacketSize();
                        byte[] bArr = new byte[maxPacketSize];
                        int iBulkTransfer = AndroidUsbHidClient.this.mConnection.bulkTransfer(AndroidUsbHidClient.this.mInUsbEndpoint, bArr, maxPacketSize, AndroidUsbHidClient.this.readTimeout);
                        if (iBulkTransfer <= 0) {
                            Thread.sleep(10L);
                        } else {
                            synchronized (AndroidUsbHidClient.this.lockRingBuffer) {
                                while (AndroidUsbHidClient.this.ringBuffer.getDataCount() + iBulkTransfer > 1048576) {
                                    AndroidUsbHidClient.this.lockRingBuffer.wait(10000L);
                                }
                                AndroidUsbHidClient.this.ringBuffer.WriteBuffer(bArr, 0, iBulkTransfer);
                                AndroidUsbHidClient.this.lockRingBuffer.notify();
                            }
                        }
                    } catch (Exception unused) {
                        try {
                            Thread.sleep(3000L);
                        } catch (InterruptedException e) {
                            e.printStackTrace();
                        }
                    }
                }
            }
        });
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
