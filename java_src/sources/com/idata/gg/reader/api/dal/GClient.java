package com.idata.gg.reader.api.dal;

import com.idata.android.usbserial.client.AndroidUsbSerialClient;
import com.idata.gg.reader.api.dal.communication.AndroidPdaSerialClient;
import com.idata.gg.reader.api.dal.communication.AndroidSerialClient;
import com.idata.gg.reader.api.dal.communication.AndroidSerialCusClient;
import com.idata.gg.reader.api.dal.communication.AndroidUsbHidClient;
import com.idata.gg.reader.api.dal.communication.BleBluetoothClient;
import com.idata.gg.reader.api.dal.communication.BluetoothClient;
import com.idata.gg.reader.api.dal.communication.CWSerialClient;
import com.idata.gg.reader.api.dal.communication.CommunicationInterface;
import com.idata.gg.reader.api.dal.communication.HandlerAntIdLog;
import com.idata.gg.reader.api.dal.communication.HandlerDisconnected;
import com.idata.gg.reader.api.dal.communication.HandlerMessageReceived;
import com.idata.gg.reader.api.dal.communication.TcpClient;
import com.idata.gg.reader.api.protocol.gx.EnumG;
import com.idata.gg.reader.api.protocol.gx.LogAppAllGpiState;
import com.idata.gg.reader.api.protocol.gx.LogAppGpiOver;
import com.idata.gg.reader.api.protocol.gx.LogAppGpiStart;
import com.idata.gg.reader.api.protocol.gx.LogBase6DInfo;
import com.idata.gg.reader.api.protocol.gx.LogBase6DOver;
import com.idata.gg.reader.api.protocol.gx.LogBase6bInfo;
import com.idata.gg.reader.api.protocol.gx.LogBase6bOver;
import com.idata.gg.reader.api.protocol.gx.LogBaseAccessInfo;
import com.idata.gg.reader.api.protocol.gx.LogBaseEpcInfo;
import com.idata.gg.reader.api.protocol.gx.LogBaseEpcOver;
import com.idata.gg.reader.api.protocol.gx.LogBaseGJbInfo;
import com.idata.gg.reader.api.protocol.gx.LogBaseGJbOver;
import com.idata.gg.reader.api.protocol.gx.LogBaseGbInfo;
import com.idata.gg.reader.api.protocol.gx.LogBaseGbOver;
import com.idata.gg.reader.api.protocol.gx.LogBaseGbSafeParam;
import com.idata.gg.reader.api.protocol.gx.LogBaseTLInfo;
import com.idata.gg.reader.api.protocol.gx.LogBaseTLOver;
import com.idata.gg.reader.api.protocol.gx.Message;
import com.idata.gg.reader.api.protocol.gx.MsgAppGetCacheTagData;
import com.idata.gg.reader.api.protocol.gx.MsgAppHeartbeat;
import com.idata.gg.reader.api.protocol.gx.MsgTestWorkModeInit;
import com.idata.gg.reader.api.utils.GLog;
import com.idata.gg.reader.api.utils.HexUtils;
import com.idata.peripheral.ble.BleDevice;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public class GClient {
    private static final int MSG_TIME_OUT = 3000;
    public HandlerCacheDataOver cacheDataOver;
    private CommunicationInterface ci;
    public HandlerDebugLog debugLog;
    private String initParam;
    private String name;
    public HandlerTagAccessLog onAccessLog;
    public HandlerAllGpiState onAllGpiState;
    public HandlerAntIdLog onAntIdLog;
    public HandlerTcpDisconnected onDisconnected;
    public HandlerGpiOver onGpiOver;
    public HandlerGpiStart onGpiStart;
    public HandlerHeartbeatLog onHeartbeatLog;
    public HandlerTag6DLog onTag6DLog;
    public HandlerTag6DOver onTag6DOver;
    public HandlerTag6bLog onTag6bLog;
    public HandlerTag6bOver onTag6bOver;
    public HandlerTagEpcLog onTagEpcLog;
    public HandlerTagEpcOver onTagEpcOver;
    public HandlerTagGJbLog onTagGJbLog;
    public HandlerTagGJbOver onTagGJbOver;
    public HandlerTagGJbRn11Log onTagGJbRn11Log;
    public HandlerTagGbLog onTagGbLog;
    public HandlerTagGbOver onTagGbOver;
    public HandlerTagGbSafeParam onTagGbSafeParam;
    public HandlerTagTLOver onTagTLOver;
    public HandlerTagTLLog onTagTLog;
    private String serialNumber;
    private HashMap<Integer, ClientManualResetEvent> dicMre = new HashMap<>();
    private boolean isPrint = true;

    public String getName() {
        return this.name;
    }

    public void setName(String str) {
        this.name = str;
    }

    public String getSerialNumber() {
        return this.serialNumber;
    }

    public void setSerialNumber(String str) {
        this.serialNumber = str;
    }

    public String getInitParam() {
        return this.initParam;
    }

    public void setInitParam(String str) {
        this.initParam = str;
    }

    public int getConnectType() {
        CommunicationInterface communicationInterface = this.ci;
        if (communicationInterface == null) {
            return 255;
        }
        return communicationInterface.getConnectType();
    }

    public void setSendHeartBeat(boolean z) {
        CommunicationInterface communicationInterface = this.ci;
        if (communicationInterface != null) {
            communicationInterface._isSendHeartbeat = z;
        }
    }

    public void setPrint(boolean z) {
        this.isPrint = z;
    }

    protected void triggerTagEpcLogEvent(LogBaseEpcInfo logBaseEpcInfo) {
        try {
            if (this.onTagEpcLog != null) {
                synchronized (this.onTagEpcLog) {
                    if (this.serialNumber != null) {
                        logBaseEpcInfo.setReaderSerialNumber(this.serialNumber);
                    }
                    this.onTagEpcLog.log(this.name, logBaseEpcInfo);
                }
            }
        } catch (Exception unused) {
        }
    }

    protected void triggerTagEpcOverEvent(LogBaseEpcOver logBaseEpcOver) {
        try {
            if (this.onTagEpcOver != null) {
                synchronized (this.onTagEpcOver) {
                    if (this.serialNumber != null) {
                        logBaseEpcOver.setReaderSerialNumber(this.serialNumber);
                    }
                    this.onTagEpcOver.log(this.name, logBaseEpcOver);
                    if (this.debugLog != null) {
                        this.debugLog.receiveDebugLog("6c-[" + logBaseEpcOver.getRtMsg() + "]");
                    }
                }
            }
        } catch (Exception unused) {
        }
    }

    protected void triggerTag6bLogEvent(LogBase6bInfo logBase6bInfo) {
        try {
            if (this.onTag6bLog != null) {
                synchronized (this.onTag6bLog) {
                    if (this.serialNumber != null) {
                        logBase6bInfo.setReaderSerialNumber(this.serialNumber);
                    }
                    this.onTag6bLog.log(this.name, logBase6bInfo);
                }
            }
        } catch (Exception unused) {
        }
    }

    protected void triggerTag6bOverEvent(LogBase6bOver logBase6bOver) {
        try {
            if (this.onTag6bOver != null) {
                synchronized (this.onTag6bOver) {
                    if (this.serialNumber != null) {
                        logBase6bOver.setReaderSerialNumber(this.serialNumber);
                    }
                    this.onTag6bOver.log(this.name, logBase6bOver);
                    if (this.debugLog != null) {
                        this.debugLog.receiveDebugLog("6b-[" + logBase6bOver.getRtMsg() + "]");
                    }
                }
            }
        } catch (Exception unused) {
        }
    }

    protected void triggerTagGbLogEvent(LogBaseGbInfo logBaseGbInfo) {
        try {
            if (this.onTagGbLog != null) {
                synchronized (this.onTagGbLog) {
                    if (this.serialNumber != null) {
                        logBaseGbInfo.setReaderSerialNumber(this.serialNumber);
                    }
                    this.onTagGbLog.log(this.name, logBaseGbInfo);
                }
            }
        } catch (Exception unused) {
        }
    }

    protected void triggerTagGbOverEvent(LogBaseGbOver logBaseGbOver) {
        try {
            if (this.onTagGbOver != null) {
                synchronized (this.onTagGbOver) {
                    if (this.serialNumber != null) {
                        logBaseGbOver.setReaderSerialNumber(this.serialNumber);
                    }
                    this.onTagGbOver.log(this.name, logBaseGbOver);
                    if (this.debugLog != null) {
                        this.debugLog.receiveDebugLog("Gb-[" + logBaseGbOver.getRtMsg() + "]");
                    }
                }
            }
        } catch (Exception unused) {
        }
    }

    protected void triggerTagTLLogEvent(LogBaseTLInfo logBaseTLInfo) {
        try {
            if (this.onTagTLog != null) {
                synchronized (this.onTagTLog) {
                    if (this.serialNumber != null) {
                        logBaseTLInfo.setReaderSerialNumber(this.serialNumber);
                    }
                    this.onTagTLog.log(this.name, logBaseTLInfo);
                }
            }
        } catch (Exception unused) {
        }
    }

    protected void triggerTagTLOverEvent(LogBaseTLOver logBaseTLOver) {
        try {
            if (this.onTagTLOver != null) {
                synchronized (this.onTagTLOver) {
                    if (this.serialNumber != null) {
                        logBaseTLOver.setReaderSerialNumber(this.serialNumber);
                    }
                    this.onTagTLOver.log(this.name, logBaseTLOver);
                    if (this.debugLog != null) {
                        this.debugLog.receiveDebugLog("TL-[" + logBaseTLOver.getRtMsg() + "]");
                    }
                }
            }
        } catch (Exception unused) {
        }
    }

    protected void triggerTag6DLogEvent(LogBase6DInfo logBase6DInfo) {
        try {
            if (this.onTag6DLog != null) {
                synchronized (this.onTag6DLog) {
                    if (this.serialNumber != null) {
                        logBase6DInfo.setReaderSerialNumber(this.serialNumber);
                    }
                    this.onTag6DLog.log(this.name, logBase6DInfo);
                }
            }
        } catch (Exception unused) {
        }
    }

    protected void triggerTag6DOverEvent(LogBase6DOver logBase6DOver) {
        try {
            if (this.onTag6DOver != null) {
                synchronized (this.onTag6DOver) {
                    if (this.serialNumber != null) {
                        logBase6DOver.setReaderSerialNumber(this.serialNumber);
                    }
                    this.onTag6DOver.log(this.name, logBase6DOver);
                    if (this.debugLog != null) {
                        this.debugLog.receiveDebugLog("6D-[" + logBase6DOver.getRtMsg() + "]");
                    }
                }
            }
        } catch (Exception unused) {
        }
    }

    protected void triggerTagAntIdEvent(int i) {
        try {
            if (this.onAntIdLog != null) {
                synchronized (this.onAntIdLog) {
                    this.onAntIdLog.log(this.name, i);
                }
            }
        } catch (Exception unused) {
        }
    }

    protected void triggerTagGJbLogEvent(LogBaseGJbInfo logBaseGJbInfo) {
        try {
            if (this.onTagGJbLog != null) {
                synchronized (this.onTagGJbLog) {
                    if (this.serialNumber != null) {
                        logBaseGJbInfo.setReaderSerialNumber(this.serialNumber);
                    }
                    this.onTagGJbLog.log(this.name, logBaseGJbInfo);
                }
            }
        } catch (Exception unused) {
        }
    }

    protected void triggerTagGJbOverEvent(LogBaseGJbOver logBaseGJbOver) {
        try {
            if (this.onTagGJbOver != null) {
                synchronized (this.onTagGJbOver) {
                    if (this.serialNumber != null) {
                        logBaseGJbOver.setReaderSerialNumber(this.serialNumber);
                    }
                    this.onTagGJbOver.log(this.name, logBaseGJbOver);
                    if (this.debugLog != null) {
                        this.debugLog.receiveDebugLog("GJb-[" + logBaseGJbOver.getRtMsg() + "]");
                    }
                }
            }
        } catch (Exception unused) {
        }
    }

    protected void triggerTagGJbRn11LogEvent(byte[] bArr) {
        try {
            if (this.onTagGJbRn11Log != null) {
                synchronized (this.onTagGJbRn11Log) {
                    this.onTagGJbRn11Log.log(this.name, bArr);
                }
            }
        } catch (Exception unused) {
        }
    }

    protected void triggerTagGbSafeParamEvent(LogBaseGbSafeParam logBaseGbSafeParam) {
        try {
            if (this.onTagGbSafeParam != null) {
                synchronized (this.onTagGbSafeParam) {
                    this.onTagGbSafeParam.log(this.name, logBaseGbSafeParam);
                }
            }
        } catch (Exception unused) {
        }
    }

    protected void triggerTagAccessLogEvent(LogBaseAccessInfo logBaseAccessInfo) {
        try {
            if (this.onAccessLog != null) {
                synchronized (this.onAccessLog) {
                    this.onAccessLog.log(this.name, logBaseAccessInfo);
                }
            }
        } catch (Exception unused) {
        }
    }

    protected void triggerGpiStart(LogAppGpiStart logAppGpiStart) {
        try {
            if (this.onGpiStart != null) {
                synchronized (this.onGpiStart) {
                    if (this.serialNumber != null) {
                        logAppGpiStart.setReaderSerialNumber(this.serialNumber);
                    }
                    this.onGpiStart.log(this.name, logAppGpiStart);
                    if (this.debugLog != null) {
                        this.debugLog.receiveDebugLog("start Gpi-[port=" + logAppGpiStart.getGpiPort() + ",level=" + logAppGpiStart.getGpiPortLevel() + "]");
                    }
                }
            }
        } catch (Exception unused) {
        }
    }

    protected void triggerGpiOver(LogAppGpiOver logAppGpiOver) {
        try {
            if (this.onGpiOver != null) {
                synchronized (this.onGpiOver) {
                    if (this.serialNumber != null) {
                        logAppGpiOver.setReaderSerialNumber(this.serialNumber);
                    }
                    this.onGpiOver.log(this.name, logAppGpiOver);
                    if (this.debugLog != null) {
                        this.debugLog.receiveDebugLog("over Gpi-[port=" + logAppGpiOver.getGpiPort() + ",level=" + logAppGpiOver.getGpiPortLevel() + "]");
                    }
                }
            }
        } catch (Exception unused) {
        }
    }

    protected void triggerAllGpiState(LogAppAllGpiState logAppAllGpiState) {
        try {
            if (this.onAllGpiState != null) {
                synchronized (this.onAllGpiState) {
                    if (this.serialNumber != null) {
                        logAppAllGpiState.setReaderSerialNumber(this.serialNumber);
                    }
                    this.onAllGpiState.log(this.name, logAppAllGpiState);
                }
            }
        } catch (Exception unused) {
        }
    }

    protected void triggerCacheDataOver(MsgAppGetCacheTagData msgAppGetCacheTagData) {
        try {
            if (this.cacheDataOver != null) {
                synchronized (this.cacheDataOver) {
                    this.cacheDataOver.log(this.name, msgAppGetCacheTagData);
                }
            }
        } catch (Exception unused) {
        }
    }

    protected void triggerDisconnected() {
        try {
            if (this.onDisconnected != null) {
                synchronized (this.onDisconnected) {
                    this.onDisconnected.log(this.name);
                }
            }
        } catch (Exception unused) {
        }
    }

    public boolean open(String str, CommunicationInterface communicationInterface, int i) {
        if (communicationInterface == null) {
            return false;
        }
        this.ci = communicationInterface;
        communicationInterface.onMessageReceived = new HandlerMessageReceived() { // from class: com.idata.gg.reader.api.dal.GClient.1
            @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
            public void received(Message message) {
                GClient.this.processMessage(message);
            }

            @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
            public void crcLog(String str2) {
                if (GClient.this.debugLog != null) {
                    GClient.this.debugLog.crcErrorLog(str2);
                }
            }
        };
        this.ci.onDisconnected = new HandlerDisconnected() { // from class: com.idata.gg.reader.api.dal.GClient.2
            @Override // com.idata.gg.reader.api.dal.communication.HandlerDisconnected
            public void log() {
                GClient.this.triggerDisconnected();
            }
        };
        if (!this.ci.isConnected()) {
            return false;
        }
        this.name = str;
        this.ci.setConnectType(3);
        return true;
    }

    public boolean openAndroidSerial(String str, int i) {
        try {
            AndroidSerialClient androidSerialClient = new AndroidSerialClient();
            this.ci = androidSerialClient;
            androidSerialClient.onMessageReceived = new HandlerMessageReceived() { // from class: com.idata.gg.reader.api.dal.GClient.3
                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void received(Message message) {
                    GClient.this.processMessage(message);
                }

                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void crcLog(String str2) {
                    if (GClient.this.debugLog != null) {
                        GClient.this.debugLog.crcErrorLog(str2);
                    }
                }
            };
            if (this.ci.open(str)) {
                this.name = str;
                this.ci.setConnectType(0);
                return true;
            }
        } catch (Exception unused) {
        }
        return false;
    }

    public boolean openCusAndroidSerial(String str, int i, int i2) {
        try {
            AndroidSerialCusClient androidSerialCusClient = new AndroidSerialCusClient(i, i2);
            this.ci = androidSerialCusClient;
            androidSerialCusClient.onMessageReceived = new HandlerMessageReceived() { // from class: com.idata.gg.reader.api.dal.GClient.4
                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void received(Message message) {
                    GClient.this.processMessage(message);
                }

                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void crcLog(String str2) {
                    if (GClient.this.debugLog != null) {
                        GClient.this.debugLog.crcErrorLog(str2);
                    }
                }
            };
            if (this.ci.open(str)) {
                this.name = str;
                this.ci.setConnectType(0);
                return true;
            }
        } catch (Exception unused) {
        }
        return false;
    }

    public boolean openCusAndroidRs485(String str, int i, int i2) {
        try {
            String[] strArrSplit = str.split(":");
            if (strArrSplit != null && strArrSplit.length == 3) {
                AndroidSerialCusClient androidSerialCusClient = new AndroidSerialCusClient(i, i2);
                this.ci = androidSerialCusClient;
                androidSerialCusClient.onMessageReceived = new HandlerMessageReceived() { // from class: com.idata.gg.reader.api.dal.GClient.5
                    @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                    public void received(Message message) {
                        GClient.this.processMessage(message);
                    }

                    @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                    public void crcLog(String str2) {
                        if (GClient.this.debugLog != null) {
                            GClient.this.debugLog.crcErrorLog(str2);
                        }
                    }
                };
                if (this.ci.open(strArrSplit[0] + ":" + strArrSplit[1])) {
                    this.name = str;
                    this.ci.setConnectType(1);
                    this.ci.setRs485(true);
                    this.ci.setRs485Address(Integer.parseInt(strArrSplit[2]));
                    return true;
                }
            }
        } catch (Exception unused) {
        }
        return false;
    }

    public boolean openAndroidRs485(String str, int i) {
        try {
            String[] strArrSplit = str.split(":");
            if (strArrSplit != null && strArrSplit.length == 3) {
                AndroidSerialClient androidSerialClient = new AndroidSerialClient();
                this.ci = androidSerialClient;
                androidSerialClient.onMessageReceived = new HandlerMessageReceived() { // from class: com.idata.gg.reader.api.dal.GClient.6
                    @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                    public void received(Message message) {
                        GClient.this.processMessage(message);
                    }

                    @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                    public void crcLog(String str2) {
                        if (GClient.this.debugLog != null) {
                            GClient.this.debugLog.crcErrorLog(str2);
                        }
                    }
                };
                if (this.ci.open(strArrSplit[0] + ":" + strArrSplit[1])) {
                    this.name = str;
                    this.ci.setConnectType(1);
                    this.ci.setRs485(true);
                    this.ci.setRs485Address(Integer.parseInt(strArrSplit[2]));
                    return true;
                }
            }
        } catch (Exception unused) {
        }
        return false;
    }

    public boolean openHdSerial(String str, int i) {
        try {
            AndroidPdaSerialClient androidPdaSerialClient = new AndroidPdaSerialClient();
            this.ci = androidPdaSerialClient;
            androidPdaSerialClient.onMessageReceived = new HandlerMessageReceived() { // from class: com.idata.gg.reader.api.dal.GClient.7
                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void received(Message message) {
                    GClient.this.processMessage(message);
                }

                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void crcLog(String str2) {
                    if (GClient.this.debugLog != null) {
                        GClient.this.debugLog.crcErrorLog(str2);
                    }
                }
            };
            if (this.ci.open(str)) {
                this.name = str;
                this.ci.setConnectType(0);
                return true;
            }
        } catch (Exception unused) {
        }
        return false;
    }

    public void hdPowerOn() {
        CommunicationInterface communicationInterface = this.ci;
        if (communicationInterface == null || !(communicationInterface instanceof AndroidPdaSerialClient)) {
            return;
        }
        communicationInterface.hdPowerOn();
    }

    public void hdPowerOff() {
        CommunicationInterface communicationInterface = this.ci;
        if (communicationInterface == null || !(communicationInterface instanceof AndroidPdaSerialClient)) {
            return;
        }
        communicationInterface.hdPowerOff();
    }

    public boolean openTcp(String str, int i) {
        try {
            TcpClient tcpClient = new TcpClient();
            this.ci = tcpClient;
            tcpClient.onMessageReceived = new HandlerMessageReceived() { // from class: com.idata.gg.reader.api.dal.GClient.8
                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void received(Message message) {
                    GClient.this.processMessage(message);
                }

                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void crcLog(String str2) {
                    if (GClient.this.debugLog != null) {
                        GClient.this.debugLog.crcErrorLog(str2);
                    }
                }
            };
            this.ci.onDisconnected = new HandlerDisconnected() { // from class: com.idata.gg.reader.api.dal.GClient.9
                @Override // com.idata.gg.reader.api.dal.communication.HandlerDisconnected
                public void log() {
                    GClient.this.triggerDisconnected();
                }
            };
            if (!this.ci.open(str)) {
                return false;
            }
            this.name = str;
            this.ci.setConnectType(2);
            return true;
        } catch (Exception unused) {
            return false;
        }
    }

    public boolean openAndroidUsbSerial(AndroidUsbSerialClient androidUsbSerialClient) {
        try {
            this.ci = androidUsbSerialClient;
            androidUsbSerialClient.onMessageReceived = new HandlerMessageReceived() { // from class: com.idata.gg.reader.api.dal.GClient.10
                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void received(Message message) {
                    GClient.this.processMessage(message);
                }

                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void crcLog(String str) {
                    if (GClient.this.debugLog != null) {
                        GClient.this.debugLog.crcErrorLog(str);
                    }
                }
            };
            this.name = androidUsbSerialClient.getUsbName();
            this.ci.setConnectType(4);
            this.ci.open("");
            return true;
        } catch (Exception unused) {
            return false;
        }
    }

    public boolean openAndroidUsbRs485(AndroidUsbSerialClient androidUsbSerialClient, int i) {
        try {
            this.ci = androidUsbSerialClient;
            androidUsbSerialClient.onMessageReceived = new HandlerMessageReceived() { // from class: com.idata.gg.reader.api.dal.GClient.11
                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void received(Message message) {
                    GClient.this.processMessage(message);
                }

                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void crcLog(String str) {
                    if (GClient.this.debugLog != null) {
                        GClient.this.debugLog.crcErrorLog(str);
                    }
                }
            };
            this.name = androidUsbSerialClient.getUsbName();
            this.ci.setRs485(true);
            this.ci.setRs485Address(i);
            this.ci.setConnectType(1);
            this.ci.open("");
            return true;
        } catch (Exception unused) {
            return false;
        }
    }

    public boolean openBluetooth(String str, int i, int i2, BluetoothClient bluetoothClient) {
        try {
            this.ci = bluetoothClient;
            bluetoothClient.onMessageReceived = new HandlerMessageReceived() { // from class: com.idata.gg.reader.api.dal.GClient.12
                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void received(Message message) {
                    GClient.this.processMessage(message);
                }

                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void crcLog(String str2) {
                    if (GClient.this.debugLog != null) {
                        GClient.this.debugLog.crcErrorLog(str2);
                    }
                }
            };
            this.ci.onDisconnected = new HandlerDisconnected() { // from class: com.idata.gg.reader.api.dal.GClient.13
                @Override // com.idata.gg.reader.api.dal.communication.HandlerDisconnected
                public void log() {
                    GClient.this.triggerDisconnected();
                }
            };
            if (!this.ci.open(str, i2)) {
                return false;
            }
            this.name = str;
            return true;
        } catch (Exception unused) {
            return false;
        }
    }

    public boolean openCwSerial(String str, int i, CWSerialClient cWSerialClient) {
        try {
            this.ci = cWSerialClient;
            cWSerialClient.onMessageReceived = new HandlerMessageReceived() { // from class: com.idata.gg.reader.api.dal.GClient.14
                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void received(Message message) {
                    GClient.this.processMessage(message);
                }

                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void crcLog(String str2) {
                    if (GClient.this.debugLog != null) {
                        GClient.this.debugLog.crcErrorLog(str2);
                    }
                }
            };
            if (this.ci.open(str)) {
                this.name = str;
                this.ci.setConnectType(0);
                return true;
            }
        } catch (Exception unused) {
        }
        return false;
    }

    public boolean openBleBluetooth(String str, int i, BleBluetoothClient bleBluetoothClient) {
        try {
            this.ci = bleBluetoothClient;
            bleBluetoothClient.onMessageReceived = new HandlerMessageReceived() { // from class: com.idata.gg.reader.api.dal.GClient.15
                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void received(Message message) {
                    GClient.this.processMessage(message);
                }

                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void crcLog(String str2) {
                    if (GClient.this.debugLog != null) {
                        GClient.this.debugLog.crcErrorLog(str2);
                    }
                }
            };
            this.ci.onDisconnected = new HandlerDisconnected() { // from class: com.idata.gg.reader.api.dal.GClient.16
                @Override // com.idata.gg.reader.api.dal.communication.HandlerDisconnected
                public void log() {
                    GClient.this.triggerDisconnected();
                }
            };
            if (!this.ci.open(str, i)) {
                return false;
            }
            this.name = str;
            return true;
        } catch (Exception unused) {
            return false;
        }
    }

    public void openBleDevice(BleDevice bleDevice) {
        this.ci = bleDevice;
        bleDevice.onMessageReceived = new HandlerMessageReceived() { // from class: com.idata.gg.reader.api.dal.GClient.17
            @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
            public void received(Message message) {
                GClient.this.processMessage(message);
            }

            @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
            public void crcLog(String str) {
                if (GClient.this.debugLog != null) {
                    GClient.this.debugLog.crcErrorLog(str);
                }
            }
        };
        this.ci.open();
        if (bleDevice.getmPeripheral() != null) {
            this.name = bleDevice.getmPeripheral().getName();
        }
    }

    public boolean openAndroidUsbHid(AndroidUsbHidClient androidUsbHidClient) {
        try {
            this.ci = androidUsbHidClient;
            androidUsbHidClient.onMessageReceived = new HandlerMessageReceived() { // from class: com.idata.gg.reader.api.dal.GClient.18
                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void received(Message message) {
                    GClient.this.processMessage(message);
                }

                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void crcLog(String str) {
                    if (GClient.this.debugLog != null) {
                        GClient.this.debugLog.crcErrorLog(str);
                    }
                }
            };
            this.name = androidUsbHidClient.getUsbName();
            this.ci.setConnectType(4);
            this.ci.open("");
            return true;
        } catch (Exception unused) {
            return false;
        }
    }

    public boolean createAndroidSerial(String str, String str2, int i) {
        try {
            AndroidSerialClient androidSerialClient = new AndroidSerialClient();
            this.ci = androidSerialClient;
            androidSerialClient.onMessageReceived = new HandlerMessageReceived() { // from class: com.idata.gg.reader.api.dal.GClient.19
                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void received(Message message) {
                    GClient.this.processMessage(message);
                }

                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void crcLog(String str3) {
                    if (GClient.this.debugLog != null) {
                        GClient.this.debugLog.crcErrorLog(str3);
                    }
                }
            };
            if (this.ci.open(str2)) {
                this.name = str2;
                this.ci.setConnectType(0);
                sendUnsynMsg(new MsgTestWorkModeInit(str, 0));
                this.initParam = str;
                return true;
            }
        } catch (Exception unused) {
        }
        return false;
    }

    public boolean createAndroidRs485(String str, String str2, int i) {
        try {
            String[] strArrSplit = str2.split(":");
            if (strArrSplit != null && strArrSplit.length == 3) {
                AndroidSerialClient androidSerialClient = new AndroidSerialClient();
                this.ci = androidSerialClient;
                androidSerialClient.onMessageReceived = new HandlerMessageReceived() { // from class: com.idata.gg.reader.api.dal.GClient.20
                    @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                    public void received(Message message) {
                        GClient.this.processMessage(message);
                    }

                    @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                    public void crcLog(String str3) {
                        if (GClient.this.debugLog != null) {
                            GClient.this.debugLog.crcErrorLog(str3);
                        }
                    }
                };
                if (this.ci.open(strArrSplit[0] + ":" + strArrSplit[1])) {
                    this.name = str2;
                    this.ci.setConnectType(1);
                    this.ci.setRs485(true);
                    this.ci.setRs485Address(Integer.parseInt(strArrSplit[2]));
                    sendUnsynMsg(new MsgTestWorkModeInit(str, 0));
                    this.initParam = str;
                    return true;
                }
            }
        } catch (Exception unused) {
        }
        return false;
    }

    public boolean createTcp(String str, String str2, int i) {
        try {
            TcpClient tcpClient = new TcpClient();
            this.ci = tcpClient;
            tcpClient.onMessageReceived = new HandlerMessageReceived() { // from class: com.idata.gg.reader.api.dal.GClient.21
                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void received(Message message) {
                    GClient.this.processMessage(message);
                }

                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void crcLog(String str3) {
                    if (GClient.this.debugLog != null) {
                        GClient.this.debugLog.crcErrorLog(str3);
                    }
                }
            };
            this.ci.onDisconnected = new HandlerDisconnected() { // from class: com.idata.gg.reader.api.dal.GClient.22
                @Override // com.idata.gg.reader.api.dal.communication.HandlerDisconnected
                public void log() {
                    GClient.this.triggerDisconnected();
                }
            };
            if (this.ci.open(str2)) {
                this.name = str2;
                this.ci.setConnectType(2);
                sendUnsynMsg(new MsgTestWorkModeInit(str, 0));
                this.initParam = str;
                return true;
            }
        } catch (Exception unused) {
        }
        return false;
    }

    public boolean createAndroidUsbSerial(String str, AndroidUsbSerialClient androidUsbSerialClient) {
        try {
            this.ci = androidUsbSerialClient;
            this.initParam = str;
            androidUsbSerialClient.onMessageReceived = new HandlerMessageReceived() { // from class: com.idata.gg.reader.api.dal.GClient.23
                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void received(Message message) {
                    GClient.this.processMessage(message);
                }

                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void crcLog(String str2) {
                    if (GClient.this.debugLog != null) {
                        GClient.this.debugLog.crcErrorLog(str2);
                    }
                }
            };
            this.name = androidUsbSerialClient.getUsbName();
            this.ci.setConnectType(4);
            this.ci.open(str);
            return true;
        } catch (Exception unused) {
            return false;
        }
    }

    public boolean createAndroidUsbRs485(String str, AndroidUsbSerialClient androidUsbSerialClient, int i) {
        try {
            this.ci = androidUsbSerialClient;
            this.initParam = str;
            androidUsbSerialClient.onMessageReceived = new HandlerMessageReceived() { // from class: com.idata.gg.reader.api.dal.GClient.24
                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void received(Message message) {
                    GClient.this.processMessage(message);
                }

                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void crcLog(String str2) {
                    if (GClient.this.debugLog != null) {
                        GClient.this.debugLog.crcErrorLog(str2);
                    }
                }
            };
            this.name = androidUsbSerialClient.getUsbName();
            this.ci.setRs485(true);
            this.ci.setRs485Address(i);
            this.ci.setConnectType(1);
            this.ci.open(str);
            return true;
        } catch (Exception unused) {
            return false;
        }
    }

    public boolean createBluetooth(String str, String str2, int i, int i2, BluetoothClient bluetoothClient) {
        try {
            this.ci = bluetoothClient;
            bluetoothClient.onMessageReceived = new HandlerMessageReceived() { // from class: com.idata.gg.reader.api.dal.GClient.25
                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void received(Message message) {
                    GClient.this.processMessage(message);
                }

                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void crcLog(String str3) {
                    if (GClient.this.debugLog != null) {
                        GClient.this.debugLog.crcErrorLog(str3);
                    }
                }
            };
            this.ci.onDisconnected = new HandlerDisconnected() { // from class: com.idata.gg.reader.api.dal.GClient.26
                @Override // com.idata.gg.reader.api.dal.communication.HandlerDisconnected
                public void log() {
                    GClient.this.triggerDisconnected();
                }
            };
            if (this.ci.open(str2, i2)) {
                this.name = str2;
                sendUnsynMsg(new MsgTestWorkModeInit(str, 0));
                this.initParam = str;
                return true;
            }
        } catch (Exception unused) {
        }
        return false;
    }

    public boolean createCwSerial(String str, String str2, int i, CWSerialClient cWSerialClient) {
        try {
            this.ci = cWSerialClient;
            cWSerialClient.onMessageReceived = new HandlerMessageReceived() { // from class: com.idata.gg.reader.api.dal.GClient.27
                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void received(Message message) {
                    GClient.this.processMessage(message);
                }

                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void crcLog(String str3) {
                    if (GClient.this.debugLog != null) {
                        GClient.this.debugLog.crcErrorLog(str3);
                    }
                }
            };
            if (this.ci.open(str2)) {
                this.name = str2;
                this.ci.setConnectType(0);
                sendUnsynMsg(new MsgTestWorkModeInit(str, 0));
                this.initParam = str;
                return true;
            }
        } catch (Exception unused) {
        }
        return false;
    }

    public boolean createBleBluetooth(String str, String str2, int i, BleBluetoothClient bleBluetoothClient) {
        try {
            this.ci = bleBluetoothClient;
            bleBluetoothClient.onMessageReceived = new HandlerMessageReceived() { // from class: com.idata.gg.reader.api.dal.GClient.28
                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void received(Message message) {
                    GClient.this.processMessage(message);
                }

                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void crcLog(String str3) {
                    if (GClient.this.debugLog != null) {
                        GClient.this.debugLog.crcErrorLog(str3);
                    }
                }
            };
            this.ci.onDisconnected = new HandlerDisconnected() { // from class: com.idata.gg.reader.api.dal.GClient.29
                @Override // com.idata.gg.reader.api.dal.communication.HandlerDisconnected
                public void log() {
                    GClient.this.triggerDisconnected();
                }
            };
            if (this.ci.open(str2, i)) {
                this.name = str2;
                sendUnsynMsg(new MsgTestWorkModeInit(str, 0));
                this.initParam = str;
                return true;
            }
        } catch (Exception unused) {
        }
        return false;
    }

    public void createBleDevice(String str, BleDevice bleDevice) {
        this.ci = bleDevice;
        this.initParam = str;
        bleDevice.onMessageReceived = new HandlerMessageReceived() { // from class: com.idata.gg.reader.api.dal.GClient.30
            @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
            public void received(Message message) {
                GClient.this.processMessage(message);
            }

            @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
            public void crcLog(String str2) {
                if (GClient.this.debugLog != null) {
                    GClient.this.debugLog.crcErrorLog(str2);
                }
            }
        };
        this.ci.open(str);
        if (bleDevice.getmPeripheral() != null) {
            this.name = bleDevice.getmPeripheral().getName();
        }
    }

    public boolean createAndroidUsbHid(String str, AndroidUsbHidClient androidUsbHidClient) {
        try {
            this.ci = androidUsbHidClient;
            this.initParam = str;
            androidUsbHidClient.onMessageReceived = new HandlerMessageReceived() { // from class: com.idata.gg.reader.api.dal.GClient.31
                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void received(Message message) {
                    GClient.this.processMessage(message);
                }

                @Override // com.idata.gg.reader.api.dal.communication.HandlerMessageReceived
                public void crcLog(String str2) {
                    if (GClient.this.debugLog != null) {
                        GClient.this.debugLog.crcErrorLog(str2);
                    }
                }
            };
            this.name = androidUsbHidClient.getUsbName();
            this.ci.setConnectType(4);
            this.ci.open(str);
            return true;
        } catch (Exception unused) {
            return false;
        }
    }

    public boolean close() {
        try {
            if (this.ci == null) {
                return false;
            }
            this.ci.close();
            this.ci.onMessageReceived = null;
            this.ci.onDisconnected = null;
            this.ci = null;
            return true;
        } catch (Exception unused) {
            return false;
        }
    }

    public void sendSynMsg(Message message, int i) {
        if (this.ci == null || message == null) {
            return;
        }
        if (getConnectType() == 1) {
            message.msgType.mt_13 = "1";
        }
        int i2 = message.msgType.toInt();
        if (this.dicMre == null) {
            this.dicMre = new HashMap<>();
        }
        if (!this.dicMre.containsKey(Integer.valueOf(i2))) {
            ClientManualResetEvent clientManualResetEvent = new ClientManualResetEvent(false);
            clientManualResetEvent.data = null;
            this.dicMre.put(Integer.valueOf(i2), clientManualResetEvent);
        } else {
            this.dicMre.get(Integer.valueOf(i2)).data = null;
            this.dicMre.get(Integer.valueOf(i2)).evt.reset();
        }
        try {
            this.ci.send(message);
            if (this.isPrint && this.debugLog != null) {
                this.debugLog.sendDebugLog("send-[" + message.getClass().getSimpleName() + "]-[" + HexUtils.bytes2HexString(message.msgData) + "]");
            }
            this.dicMre.get(Integer.valueOf(i2)).evt.waitOne(i);
            if (this.dicMre.get(Integer.valueOf(i2)).data != null) {
                message.msgData = this.dicMre.get(Integer.valueOf(i2)).data.msgData;
                message.ackUnpack(this.dicMre.get(Integer.valueOf(i2)).data.cData);
                if (!this.isPrint || this.debugLog == null) {
                    return;
                }
                this.debugLog.receiveDebugLog("receive-[" + message.getClass().getSimpleName() + "]-[" + HexUtils.bytes2HexString(message.msgData) + "]");
            }
        } catch (Exception unused) {
        }
    }

    public void sendSynMsg(Message message) {
        sendSynMsg(message, 3000);
    }

    public void sendSynMsgRetry(Message message, int i, int i2) {
        for (int i3 = 0; i3 < i2; i3++) {
            sendSynMsg(message, i);
            if (message.getRtCode() == 0) {
                return;
            }
        }
    }

    public void sendUnsynMsg(Message message) {
        HandlerDebugLog handlerDebugLog;
        CommunicationInterface communicationInterface = this.ci;
        if (communicationInterface == null || message == null) {
            return;
        }
        communicationInterface.send(message);
        if (!this.isPrint || (handlerDebugLog = this.debugLog) == null) {
            return;
        }
        handlerDebugLog.sendDebugLog("send-[" + message.getClass().getSimpleName() + "]-[" + HexUtils.bytes2HexString(message.msgData) + "]");
    }

    public void sendUnsynMsg(byte[] bArr) {
        HandlerDebugLog handlerDebugLog;
        CommunicationInterface communicationInterface = this.ci;
        if (communicationInterface == null || bArr == null) {
            return;
        }
        communicationInterface.send(bArr);
        if (!this.isPrint || (handlerDebugLog = this.debugLog) == null) {
            return;
        }
        handlerDebugLog.sendDebugLog("send-[custom]-[" + HexUtils.bytes2HexString(bArr) + "]");
    }

    public void sendUnsynMsgRetry(Message message, int i) {
        for (int i2 = 0; i2 < i; i2++) {
            sendUnsynMsg(message);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void processMessage(Message message) {
        ClientManualResetEvent clientManualResetEvent;
        if (message == null) {
            return;
        }
        try {
            if (message.msgType.mt_12.equals("0")) {
                int i = message.msgType.toInt();
                if (!this.dicMre.containsKey(Integer.valueOf(i)) || (clientManualResetEvent = this.dicMre.get(Integer.valueOf(i))) == null) {
                    return;
                }
                clientManualResetEvent.data = message;
                clientManualResetEvent.evt.set();
                return;
            }
            if (message.msgType.mt_8_11.equals(EnumG.MSG_TYPE_BIT_BASE)) {
                if (message.msgType.msgId == 0) {
                    LogBaseEpcInfo logBaseEpcInfo = new LogBaseEpcInfo();
                    logBaseEpcInfo.ackUnpack(message.cData);
                    triggerTagEpcLogEvent(logBaseEpcInfo);
                    return;
                }
                if (32 == message.msgType.msgId) {
                    LogBase6bInfo logBase6bInfo = new LogBase6bInfo();
                    logBase6bInfo.ackUnpack(message.cData);
                    triggerTag6bLogEvent(logBase6bInfo);
                    return;
                }
                if (48 == message.msgType.msgId) {
                    LogBaseGbInfo logBaseGbInfo = new LogBaseGbInfo();
                    logBaseGbInfo.ackUnpack(message.cData);
                    triggerTagGbLogEvent(logBaseGbInfo);
                    return;
                }
                if (64 == message.msgType.msgId) {
                    LogBaseGJbInfo logBaseGJbInfo = new LogBaseGJbInfo();
                    logBaseGJbInfo.ackUnpack(message.cData);
                    triggerTagGJbLogEvent(logBaseGJbInfo);
                    return;
                }
                if (1 == message.msgType.msgId) {
                    LogBaseEpcOver logBaseEpcOver = new LogBaseEpcOver();
                    logBaseEpcOver.ackUnpack(message.cData);
                    triggerTagEpcOverEvent(logBaseEpcOver);
                    return;
                }
                if (33 == message.msgType.msgId) {
                    LogBase6bOver logBase6bOver = new LogBase6bOver();
                    logBase6bOver.ackUnpack(message.cData);
                    triggerTag6bOverEvent(logBase6bOver);
                    return;
                }
                if (49 == message.msgType.msgId) {
                    LogBaseGbOver logBaseGbOver = new LogBaseGbOver();
                    logBaseGbOver.ackUnpack(message.cData);
                    triggerTagGbOverEvent(logBaseGbOver);
                    return;
                }
                if (65 == message.msgType.msgId) {
                    LogBaseGJbOver logBaseGJbOver = new LogBaseGJbOver();
                    logBaseGJbOver.ackUnpack(message.cData);
                    triggerTagGJbOverEvent(logBaseGJbOver);
                    return;
                }
                if (50 == message.msgType.msgId) {
                    LogBaseGbSafeParam logBaseGbSafeParam = new LogBaseGbSafeParam();
                    logBaseGbSafeParam.ackUnpack(message.cData);
                    triggerTagGbSafeParamEvent(logBaseGbSafeParam);
                    return;
                }
                if (67 == message.msgType.msgId) {
                    triggerTagGJbRn11LogEvent(message.cData);
                    return;
                }
                if (80 == message.msgType.msgId) {
                    LogBaseTLInfo logBaseTLInfo = new LogBaseTLInfo();
                    logBaseTLInfo.ackUnpack(message.cData);
                    triggerTagTLLogEvent(logBaseTLInfo);
                    return;
                }
                if (81 == message.msgType.msgId) {
                    LogBaseTLOver logBaseTLOver = new LogBaseTLOver();
                    logBaseTLOver.ackUnpack(message.cData);
                    triggerTagTLOverEvent(logBaseTLOver);
                    return;
                }
                if (85 == message.msgType.msgId) {
                    LogBase6DInfo logBase6DInfo = new LogBase6DInfo();
                    logBase6DInfo.ackUnpack(message.cData);
                    triggerTag6DLogEvent(logBase6DInfo);
                    return;
                } else if (86 == message.msgType.msgId) {
                    LogBase6DOver logBase6DOver = new LogBase6DOver();
                    logBase6DOver.ackUnpack(message.cData);
                    triggerTag6DOverEvent(logBase6DOver);
                    return;
                } else if (2 == message.msgType.msgId) {
                    triggerTagAntIdEvent(message.cData[0]);
                    return;
                } else {
                    if (-128 == message.msgType.msgId) {
                        LogBaseAccessInfo logBaseAccessInfo = new LogBaseAccessInfo();
                        logBaseAccessInfo.ackUnpack(message.cData);
                        triggerTagAccessLogEvent(logBaseAccessInfo);
                        return;
                    }
                    return;
                }
            }
            if (message.msgType.mt_8_11.equals(EnumG.MSG_TYPE_BIT_APP)) {
                if (18 == message.msgType.msgId) {
                    if (this.isPrint) {
                        GLog.d("[heartbeat]");
                    }
                    MsgAppHeartbeat msgAppHeartbeat = new MsgAppHeartbeat();
                    msgAppHeartbeat.msgType = message.msgType;
                    msgAppHeartbeat.ackUnpack(message.cData);
                    sendUnsynMsg(msgAppHeartbeat);
                    if (this.onHeartbeatLog != null) {
                        this.onHeartbeatLog.log(this.name);
                    }
                }
                if (message.msgType.msgId == 0) {
                    LogAppGpiStart logAppGpiStart = new LogAppGpiStart();
                    logAppGpiStart.ackUnpack(message.cData);
                    triggerGpiStart(logAppGpiStart);
                    return;
                }
                if (1 == message.msgType.msgId) {
                    LogAppGpiOver logAppGpiOver = new LogAppGpiOver();
                    logAppGpiOver.ackUnpack(message.cData);
                    triggerGpiOver(logAppGpiOver);
                    return;
                } else if (2 == message.msgType.msgId) {
                    LogAppAllGpiState logAppAllGpiState = new LogAppAllGpiState();
                    logAppAllGpiState.ackUnpack(message.cData);
                    triggerAllGpiState(logAppAllGpiState);
                    return;
                } else {
                    if (27 == message.msgType.msgId) {
                        MsgAppGetCacheTagData msgAppGetCacheTagData = new MsgAppGetCacheTagData();
                        msgAppGetCacheTagData.ackUnpack(message.cData);
                        triggerCacheDataOver(msgAppGetCacheTagData);
                        return;
                    }
                    return;
                }
            }
            if (message.msgType.mt_8_11.equals(EnumG.MSG_TYPE_BIT_TEST) && 2 == message.msgType.msgId) {
                sendUnsynMsg(new MsgTestWorkModeInit(this.initParam, 0));
            }
        } catch (Exception unused) {
        }
    }
}
