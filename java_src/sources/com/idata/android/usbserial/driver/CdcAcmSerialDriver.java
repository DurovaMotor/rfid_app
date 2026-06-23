package com.idata.android.usbserial.driver;

import android.hardware.usb.UsbDevice;
import android.hardware.usb.UsbEndpoint;
import android.hardware.usb.UsbInterface;
import android.util.Log;
import androidx.core.internal.view.SupportMenu;
import com.idata.android.usbserial.driver.UsbSerialPort;
import com.idata.android.usbserial.util.HexDump;
import com.idata.android.usbserial.util.UsbUtils;
import java.io.IOException;
import java.util.ArrayList;
import java.util.EnumSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.apache.log4j.Level;

/* JADX INFO: loaded from: classes.dex */
public class CdcAcmSerialDriver implements UsbSerialDriver {
    public static final int USB_SUBCLASS_ACM = 2;
    private final UsbDevice mDevice;
    private final String TAG = CdcAcmSerialDriver.class.getSimpleName();
    private final List<UsbSerialPort> mPorts = new ArrayList();

    public CdcAcmSerialDriver(UsbDevice usbDevice) {
        this.mDevice = usbDevice;
        int iCountPorts = countPorts(usbDevice);
        for (int i = 0; i < iCountPorts; i++) {
            this.mPorts.add(new CdcAcmSerialPort(this.mDevice, i));
        }
        if (this.mPorts.size() == 0) {
            this.mPorts.add(new CdcAcmSerialPort(this.mDevice, -1));
        }
    }

    public static boolean probe(UsbDevice usbDevice) {
        return countPorts(usbDevice) > 0;
    }

    private static int countPorts(UsbDevice usbDevice) {
        int i = 0;
        int i2 = 0;
        for (int i3 = 0; i3 < usbDevice.getInterfaceCount(); i3++) {
            if (usbDevice.getInterface(i3).getInterfaceClass() == 2 && usbDevice.getInterface(i3).getInterfaceSubclass() == 2) {
                i++;
            }
            if (usbDevice.getInterface(i3).getInterfaceClass() == 10) {
                i2++;
            }
        }
        return Math.min(i, i2);
    }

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

    public class CdcAcmSerialPort extends CommonUsbSerialPort {
        private static final int GET_LINE_CODING = 33;
        private static final int SEND_BREAK = 35;
        private static final int SET_CONTROL_LINE_STATE = 34;
        private static final int SET_LINE_CODING = 32;
        private static final int USB_RECIP_INTERFACE = 1;
        private static final int USB_RT_ACM = 33;
        private UsbEndpoint mControlEndpoint;
        private int mControlIndex;
        private UsbInterface mControlInterface;
        private UsbInterface mDataInterface;
        private boolean mDtr;
        private boolean mRts;

        public CdcAcmSerialPort(UsbDevice usbDevice, int i) {
            super(usbDevice, i);
            this.mRts = false;
            this.mDtr = false;
        }

        @Override // com.idata.android.usbserial.driver.UsbSerialPort
        public UsbSerialDriver getDriver() {
            return CdcAcmSerialDriver.this;
        }

        @Override // com.idata.android.usbserial.driver.CommonUsbSerialPort
        protected void openInt() throws IOException {
            Log.d(CdcAcmSerialDriver.this.TAG, "interfaces:");
            for (int i = 0; i < this.mDevice.getInterfaceCount(); i++) {
                Log.d(CdcAcmSerialDriver.this.TAG, this.mDevice.getInterface(i).toString());
            }
            if (this.mPortNumber == -1) {
                Log.d(CdcAcmSerialDriver.this.TAG, "device might be castrated ACM device, trying single interface logic");
                openSingleInterface();
            } else {
                Log.d(CdcAcmSerialDriver.this.TAG, "trying default interface logic");
                openInterface();
            }
        }

        private void openSingleInterface() throws IOException {
            this.mControlIndex = 0;
            this.mControlInterface = this.mDevice.getInterface(0);
            this.mDataInterface = this.mDevice.getInterface(0);
            if (!this.mConnection.claimInterface(this.mControlInterface, true)) {
                throw new IOException("Could not claim shared control/data interface");
            }
            for (int i = 0; i < this.mControlInterface.getEndpointCount(); i++) {
                UsbEndpoint endpoint = this.mControlInterface.getEndpoint(i);
                if (endpoint.getDirection() == 128 && endpoint.getType() == 3) {
                    this.mControlEndpoint = endpoint;
                } else if (endpoint.getDirection() == 128 && endpoint.getType() == 2) {
                    this.mReadEndpoint = endpoint;
                } else if (endpoint.getDirection() == 0 && endpoint.getType() == 2) {
                    this.mWriteEndpoint = endpoint;
                }
            }
            if (this.mControlEndpoint == null) {
                throw new IOException("No control endpoint");
            }
        }

        private void openInterface() throws IOException {
            this.mControlInterface = null;
            this.mDataInterface = null;
            int interfaceIdFromDescriptors = getInterfaceIdFromDescriptors();
            Log.d(CdcAcmSerialDriver.this.TAG, "interface count=" + this.mDevice.getInterfaceCount() + ", IAD=" + interfaceIdFromDescriptors);
            if (interfaceIdFromDescriptors >= 0) {
                for (int i = 0; i < this.mDevice.getInterfaceCount(); i++) {
                    UsbInterface usbInterface = this.mDevice.getInterface(i);
                    if (usbInterface.getId() == interfaceIdFromDescriptors || usbInterface.getId() == interfaceIdFromDescriptors + 1) {
                        if (usbInterface.getInterfaceClass() == 2 && usbInterface.getInterfaceSubclass() == 2) {
                            this.mControlIndex = usbInterface.getId();
                            this.mControlInterface = usbInterface;
                        }
                        if (usbInterface.getInterfaceClass() == 10) {
                            this.mDataInterface = usbInterface;
                        }
                    }
                }
            }
            if (this.mControlInterface == null || this.mDataInterface == null) {
                Log.d(CdcAcmSerialDriver.this.TAG, "no IAD fallback");
                int i2 = 0;
                int i3 = 0;
                for (int i4 = 0; i4 < this.mDevice.getInterfaceCount(); i4++) {
                    UsbInterface usbInterface2 = this.mDevice.getInterface(i4);
                    if (usbInterface2.getInterfaceClass() == 2 && usbInterface2.getInterfaceSubclass() == 2) {
                        if (i2 == this.mPortNumber) {
                            this.mControlIndex = usbInterface2.getId();
                            this.mControlInterface = usbInterface2;
                        }
                        i2++;
                    }
                    if (usbInterface2.getInterfaceClass() == 10) {
                        if (i3 == this.mPortNumber) {
                            this.mDataInterface = usbInterface2;
                        }
                        i3++;
                    }
                }
            }
            if (this.mControlInterface != null) {
                Log.d(CdcAcmSerialDriver.this.TAG, "Control interface id " + this.mControlInterface.getId());
                if (!this.mConnection.claimInterface(this.mControlInterface, true)) {
                    throw new IOException("Could not claim control interface");
                }
                UsbEndpoint endpoint = this.mControlInterface.getEndpoint(0);
                this.mControlEndpoint = endpoint;
                if (endpoint.getDirection() != 128 || this.mControlEndpoint.getType() != 3) {
                    throw new IOException("Invalid control endpoint");
                }
                if (this.mDataInterface != null) {
                    Log.d(CdcAcmSerialDriver.this.TAG, "data interface id " + this.mDataInterface.getId());
                    if (!this.mConnection.claimInterface(this.mDataInterface, true)) {
                        throw new IOException("Could not claim data interface");
                    }
                    for (int i5 = 0; i5 < this.mDataInterface.getEndpointCount(); i5++) {
                        UsbEndpoint endpoint2 = this.mDataInterface.getEndpoint(i5);
                        if (endpoint2.getDirection() == 128 && endpoint2.getType() == 2) {
                            this.mReadEndpoint = endpoint2;
                        }
                        if (endpoint2.getDirection() == 0 && endpoint2.getType() == 2) {
                            this.mWriteEndpoint = endpoint2;
                        }
                    }
                    return;
                }
                throw new IOException("No data interface");
            }
            throw new IOException("No control interface");
        }

        private int getInterfaceIdFromDescriptors() {
            ArrayList<byte[]> descriptors = UsbUtils.getDescriptors(this.mConnection);
            Log.d(CdcAcmSerialDriver.this.TAG, "USB descriptor:");
            Iterator<byte[]> it = descriptors.iterator();
            while (it.hasNext()) {
                Log.d(CdcAcmSerialDriver.this.TAG, HexDump.toHexString(it.next()));
            }
            if (descriptors.size() > 0 && descriptors.get(0).length == 18 && descriptors.get(0)[1] == 1 && descriptors.get(0)[4] == -17 && descriptors.get(0)[5] == 2 && descriptors.get(0)[6] == 1) {
                int i = -1;
                for (int i2 = 1; i2 < descriptors.size(); i2++) {
                    if (descriptors.get(i2).length == 8 && descriptors.get(i2)[1] == 11 && descriptors.get(i2)[4] == 2 && descriptors.get(i2)[5] == 2 && (i = i + 1) == this.mPortNumber && descriptors.get(i2)[3] == 2) {
                        return descriptors.get(i2)[2];
                    }
                }
            }
            return -1;
        }

        private int sendAcmControlMessage(int i, int i2, byte[] bArr) throws IOException {
            int iControlTransfer = this.mConnection.controlTransfer(33, i, i2, this.mControlIndex, bArr, bArr != null ? bArr.length : 0, Level.TRACE_INT);
            if (iControlTransfer >= 0) {
                return iControlTransfer;
            }
            throw new IOException("controlTransfer failed");
        }

        @Override // com.idata.android.usbserial.driver.CommonUsbSerialPort
        protected void closeInt() {
            try {
                this.mConnection.releaseInterface(this.mControlInterface);
                this.mConnection.releaseInterface(this.mDataInterface);
            } catch (Exception unused) {
            }
        }

        @Override // com.idata.android.usbserial.driver.CommonUsbSerialPort, com.idata.android.usbserial.driver.UsbSerialPort
        public void setParameters(int i, int i2, int i3, int i4) throws IOException {
            byte b2;
            byte b3;
            if (i <= 0) {
                throw new IllegalArgumentException("Invalid baud rate: " + i);
            }
            if (i2 < 5 || i2 > 8) {
                throw new IllegalArgumentException("Invalid data bits: " + i2);
            }
            if (i3 == 1) {
                b2 = 0;
            } else if (i3 == 2) {
                b2 = 2;
            } else {
                if (i3 != 3) {
                    throw new IllegalArgumentException("Invalid stop bits: " + i3);
                }
                b2 = 1;
            }
            if (i4 == 0) {
                b3 = 0;
            } else if (i4 == 1) {
                b3 = 1;
            } else if (i4 == 2) {
                b3 = 2;
            } else if (i4 == 3) {
                b3 = 3;
            } else {
                if (i4 != 4) {
                    throw new IllegalArgumentException("Invalid parity: " + i4);
                }
                b3 = 4;
            }
            sendAcmControlMessage(32, 0, new byte[]{(byte) (i & 255), (byte) ((i >> 8) & 255), (byte) ((i >> 16) & 255), (byte) ((i >> 24) & 255), b2, b3, (byte) i2});
        }

        @Override // com.idata.android.usbserial.driver.CommonUsbSerialPort, com.idata.android.usbserial.driver.UsbSerialPort
        public boolean getDTR() throws IOException {
            return this.mDtr;
        }

        @Override // com.idata.android.usbserial.driver.CommonUsbSerialPort, com.idata.android.usbserial.driver.UsbSerialPort
        public void setDTR(boolean z) throws IOException {
            this.mDtr = z;
            setDtrRts();
        }

        @Override // com.idata.android.usbserial.driver.CommonUsbSerialPort, com.idata.android.usbserial.driver.UsbSerialPort
        public boolean getRTS() throws IOException {
            return this.mRts;
        }

        @Override // com.idata.android.usbserial.driver.CommonUsbSerialPort, com.idata.android.usbserial.driver.UsbSerialPort
        public void setRTS(boolean z) throws IOException {
            this.mRts = z;
            setDtrRts();
        }

        private void setDtrRts() throws IOException {
            sendAcmControlMessage(34, (this.mRts ? 2 : 0) | (this.mDtr ? 1 : 0), null);
        }

        @Override // com.idata.android.usbserial.driver.CommonUsbSerialPort, com.idata.android.usbserial.driver.UsbSerialPort
        public EnumSet<UsbSerialPort.ControlLine> getControlLines() throws IOException {
            EnumSet<UsbSerialPort.ControlLine> enumSetNoneOf = EnumSet.noneOf(UsbSerialPort.ControlLine.class);
            if (this.mRts) {
                enumSetNoneOf.add(UsbSerialPort.ControlLine.RTS);
            }
            if (this.mDtr) {
                enumSetNoneOf.add(UsbSerialPort.ControlLine.DTR);
            }
            return enumSetNoneOf;
        }

        @Override // com.idata.android.usbserial.driver.CommonUsbSerialPort, com.idata.android.usbserial.driver.UsbSerialPort
        public EnumSet<UsbSerialPort.ControlLine> getSupportedControlLines() throws IOException {
            return EnumSet.of(UsbSerialPort.ControlLine.RTS, UsbSerialPort.ControlLine.DTR);
        }

        @Override // com.idata.android.usbserial.driver.CommonUsbSerialPort, com.idata.android.usbserial.driver.UsbSerialPort
        public void setBreak(boolean z) throws IOException {
            sendAcmControlMessage(35, z ? SupportMenu.USER_MASK : 0, null);
        }
    }

    public static Map<Integer, int[]> getSupportedDevices() {
        return new LinkedHashMap();
    }
}
