package com.idata.android.usbserial.driver;

import android.hardware.usb.UsbDevice;
import android.hardware.usb.UsbEndpoint;
import android.hardware.usb.UsbInterface;
import android.util.Log;
import com.idata.android.usbserial.driver.UsbSerialPort;
import java.io.IOException;
import java.util.ArrayList;
import java.util.EnumSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class ChromeCcdSerialDriver implements UsbSerialDriver {
    private final UsbDevice mDevice;
    private final String TAG = ChromeCcdSerialDriver.class.getSimpleName();
    private final List<UsbSerialPort> mPorts = new ArrayList();

    @Override // com.idata.android.usbserial.driver.UsbSerialDriver
    public UsbDevice getDevice() {
        return this.mDevice;
    }

    @Override // com.idata.android.usbserial.driver.UsbSerialDriver
    public List<UsbSerialPort> getPorts() {
        return this.mPorts;
    }

    @Override // com.idata.android.usbserial.driver.UsbSerialDriver
    public String getDriverName() {
        return this.TAG;
    }

    public ChromeCcdSerialDriver(UsbDevice usbDevice) {
        this.mDevice = usbDevice;
        for (int i = 0; i < 3; i++) {
            this.mPorts.add(new ChromeCcdSerialPort(usbDevice, i));
        }
    }

    public class ChromeCcdSerialPort extends CommonUsbSerialPort {
        private UsbInterface mDataInterface;

        public ChromeCcdSerialPort(UsbDevice usbDevice, int i) {
            super(usbDevice, i);
        }

        @Override // com.idata.android.usbserial.driver.CommonUsbSerialPort
        protected void openInt() throws IOException {
            Log.d(ChromeCcdSerialDriver.this.TAG, "claiming interfaces, count=" + this.mDevice.getInterfaceCount());
            this.mDataInterface = this.mDevice.getInterface(this.mPortNumber);
            if (this.mConnection.claimInterface(this.mDataInterface, true)) {
                Log.d(ChromeCcdSerialDriver.this.TAG, "endpoint count=" + this.mDataInterface.getEndpointCount());
                for (int i = 0; i < this.mDataInterface.getEndpointCount(); i++) {
                    UsbEndpoint endpoint = this.mDataInterface.getEndpoint(i);
                    if (endpoint.getDirection() == 128 && endpoint.getType() == 2) {
                        this.mReadEndpoint = endpoint;
                    } else if (endpoint.getDirection() == 0 && endpoint.getType() == 2) {
                        this.mWriteEndpoint = endpoint;
                    }
                }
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

        @Override // com.idata.android.usbserial.driver.UsbSerialPort
        public UsbSerialDriver getDriver() {
            return ChromeCcdSerialDriver.this;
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
        linkedHashMap.put(Integer.valueOf(UsbId.VENDOR_GOOGLE), new int[]{UsbId.GOOGLE_CR50});
        return linkedHashMap;
    }
}
