package com.idata.android.usbserial.driver;

import android.hardware.usb.UsbDevice;
import android.hardware.usb.UsbEndpoint;
import android.hardware.usb.UsbInterface;
import android.util.Log;
import com.idata.android.usbserial.driver.UsbSerialPort;
import java.io.IOException;
import java.util.Collections;
import java.util.EnumSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.apache.log4j.Level;

/* JADX INFO: loaded from: classes.dex */
public class GsmModemSerialDriver implements UsbSerialDriver {
    private final String TAG = GsmModemSerialDriver.class.getSimpleName();
    private final UsbDevice mDevice;
    private final UsbSerialPort mPort;

    @Override // com.idata.android.usbserial.driver.UsbSerialDriver
    public UsbDevice getDevice() {
        return this.mDevice;
    }

    @Override // com.idata.android.usbserial.driver.UsbSerialDriver
    public List<UsbSerialPort> getPorts() {
        return Collections.singletonList(this.mPort);
    }

    @Override // com.idata.android.usbserial.driver.UsbSerialDriver
    public String getDriverName() {
        return this.TAG;
    }

    public GsmModemSerialDriver(UsbDevice usbDevice) {
        this.mDevice = usbDevice;
        this.mPort = new GsmModemSerialPort(usbDevice, 0);
    }

    public class GsmModemSerialPort extends CommonUsbSerialPort {
        private UsbInterface mDataInterface;

        public GsmModemSerialPort(UsbDevice usbDevice, int i) {
            super(usbDevice, i);
        }

        @Override // com.idata.android.usbserial.driver.CommonUsbSerialPort
        protected void openInt() throws IOException {
            Log.d(GsmModemSerialDriver.this.TAG, "claiming interfaces, count=" + this.mDevice.getInterfaceCount());
            this.mDataInterface = this.mDevice.getInterface(0);
            if (this.mConnection.claimInterface(this.mDataInterface, true)) {
                Log.d(GsmModemSerialDriver.this.TAG, "endpoint count=" + this.mDataInterface.getEndpointCount());
                for (int i = 0; i < this.mDataInterface.getEndpointCount(); i++) {
                    UsbEndpoint endpoint = this.mDataInterface.getEndpoint(i);
                    if (endpoint.getDirection() == 128 && endpoint.getType() == 2) {
                        this.mReadEndpoint = endpoint;
                    } else if (endpoint.getDirection() == 0 && endpoint.getType() == 2) {
                        this.mWriteEndpoint = endpoint;
                    }
                }
                initGsmModem();
                return;
            }
            throw new IOException("Could not claim shared control/data interface");
        }

        @Override // com.idata.android.usbserial.driver.CommonUsbSerialPort
        protected void closeInt() {
            try {
                this.mConnection.releaseInterface(this.mDataInterface);
            } catch (Exception unused) {
            }
        }

        private int initGsmModem() throws IOException {
            int iControlTransfer = this.mConnection.controlTransfer(33, 34, 1, 0, null, 0, Level.TRACE_INT);
            if (iControlTransfer >= 0) {
                return iControlTransfer;
            }
            throw new IOException("init failed");
        }

        @Override // com.idata.android.usbserial.driver.UsbSerialPort
        public UsbSerialDriver getDriver() {
            return GsmModemSerialDriver.this;
        }

        @Override // com.idata.android.usbserial.driver.CommonUsbSerialPort, com.idata.android.usbserial.driver.UsbSerialPort
        public void setParameters(int i, int i2, int i3, int i4) throws IOException {
            throw new UnsupportedOperationException();
        }

        @Override // com.idata.android.usbserial.driver.CommonUsbSerialPort, com.idata.android.usbserial.driver.UsbSerialPort
        public EnumSet<UsbSerialPort.ControlLine> getSupportedControlLines() throws IOException {
            return EnumSet.noneOf(UsbSerialPort.ControlLine.class);
        }
    }

    public static Map<Integer, int[]> getSupportedDevices() {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        linkedHashMap.put(Integer.valueOf(UsbId.VENDOR_UNISOC), new int[]{UsbId.FIBOCOM_L610, UsbId.FIBOCOM_L612});
        return linkedHashMap;
    }
}
