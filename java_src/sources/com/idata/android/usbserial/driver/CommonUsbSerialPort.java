package com.idata.android.usbserial.driver;

import android.hardware.usb.UsbDevice;
import android.hardware.usb.UsbDeviceConnection;
import android.hardware.usb.UsbEndpoint;
import android.hardware.usb.UsbRequest;
import android.util.Log;
import com.idata.android.usbserial.driver.UsbSerialPort;
import com.idata.android.usbserial.util.MonotonicClock;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.EnumSet;

/* JADX INFO: loaded from: classes.dex */
public abstract class CommonUsbSerialPort implements UsbSerialPort {
    public static boolean DEBUG = false;
    private static final int MAX_READ_SIZE = 16384;
    private static final String TAG = CommonUsbSerialPort.class.getSimpleName();
    protected final UsbDevice mDevice;
    protected final int mPortNumber;
    protected UsbEndpoint mReadEndpoint;
    protected UsbRequest mUsbRequest;
    protected byte[] mWriteBuffer;
    protected UsbEndpoint mWriteEndpoint;
    protected UsbDeviceConnection mConnection = null;
    protected final Object mWriteBufferLock = new Object();

    protected abstract void closeInt();

    @Override // com.idata.android.usbserial.driver.UsbSerialPort
    public abstract EnumSet<UsbSerialPort.ControlLine> getSupportedControlLines() throws IOException;

    protected abstract void openInt() throws IOException;

    @Override // com.idata.android.usbserial.driver.UsbSerialPort
    public abstract void setParameters(int i, int i2, int i3, int i4) throws IOException;

    public CommonUsbSerialPort(UsbDevice usbDevice, int i) {
        this.mDevice = usbDevice;
        this.mPortNumber = i;
    }

    public String toString() {
        return String.format("<%s device_name=%s device_id=%s port_number=%s>", getClass().getSimpleName(), this.mDevice.getDeviceName(), Integer.valueOf(this.mDevice.getDeviceId()), Integer.valueOf(this.mPortNumber));
    }

    @Override // com.idata.android.usbserial.driver.UsbSerialPort
    public UsbDevice getDevice() {
        return this.mDevice;
    }

    @Override // com.idata.android.usbserial.driver.UsbSerialPort
    public int getPortNumber() {
        return this.mPortNumber;
    }

    @Override // com.idata.android.usbserial.driver.UsbSerialPort
    public UsbEndpoint getWriteEndpoint() {
        return this.mWriteEndpoint;
    }

    @Override // com.idata.android.usbserial.driver.UsbSerialPort
    public UsbEndpoint getReadEndpoint() {
        return this.mReadEndpoint;
    }

    @Override // com.idata.android.usbserial.driver.UsbSerialPort
    public String getSerial() {
        return this.mConnection.getSerial();
    }

    public final void setWriteBufferSize(int i) {
        synchronized (this.mWriteBufferLock) {
            if (i <= 0) {
                if (this.mWriteEndpoint != null) {
                    i = this.mWriteEndpoint.getMaxPacketSize();
                } else {
                    this.mWriteBuffer = null;
                    return;
                }
            }
            if (this.mWriteBuffer == null || i != this.mWriteBuffer.length) {
                this.mWriteBuffer = new byte[i];
            }
        }
    }

    @Override // com.idata.android.usbserial.driver.UsbSerialPort
    public void open(UsbDeviceConnection usbDeviceConnection) throws Exception {
        if (this.mConnection != null) {
            throw new IOException("Already open");
        }
        if (usbDeviceConnection == null) {
            throw new IllegalArgumentException("Connection is null");
        }
        this.mConnection = usbDeviceConnection;
        try {
            openInt();
            if (this.mReadEndpoint == null || this.mWriteEndpoint == null) {
                throw new IOException("Could not get read & write endpoints");
            }
            UsbRequest usbRequest = new UsbRequest();
            this.mUsbRequest = usbRequest;
            usbRequest.initialize(this.mConnection, this.mReadEndpoint);
        } catch (Exception e) {
            try {
                close();
            } catch (Exception unused) {
            }
            throw e;
        }
    }

    @Override // com.idata.android.usbserial.driver.UsbSerialPort, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        if (this.mConnection == null) {
            throw new IOException("Already closed");
        }
        try {
            this.mUsbRequest.cancel();
        } catch (Exception unused) {
        }
        this.mUsbRequest = null;
        try {
            closeInt();
        } catch (Exception unused2) {
        }
        try {
            this.mConnection.close();
        } catch (Exception unused3) {
        }
        this.mConnection = null;
    }

    protected void testConnection() throws IOException {
        UsbDeviceConnection usbDeviceConnection = this.mConnection;
        if (usbDeviceConnection == null || this.mUsbRequest == null) {
            throw new IOException("Connection closed");
        }
        if (usbDeviceConnection.controlTransfer(128, 0, 0, 0, new byte[2], 2, 200) < 0) {
            throw new IOException("USB get_status request failed");
        }
    }

    @Override // com.idata.android.usbserial.driver.UsbSerialPort
    public int read(byte[] bArr, int i) throws IOException {
        return read(bArr, i, true);
    }

    protected int read(byte[] bArr, int i, boolean z) throws IOException {
        int iPosition;
        if (this.mConnection == null || this.mUsbRequest == null) {
            throw new IOException("Connection closed");
        }
        if (bArr.length <= 0) {
            throw new IllegalArgumentException("Read buffer to small");
        }
        if (i != 0) {
            long jMillis = z ? MonotonicClock.millis() + ((long) i) : 0L;
            iPosition = this.mConnection.bulkTransfer(this.mReadEndpoint, bArr, Math.min(bArr.length, 16384), i);
            if (iPosition == -1 && z && MonotonicClock.millis() < jMillis) {
                testConnection();
            }
        } else {
            ByteBuffer byteBufferWrap = ByteBuffer.wrap(bArr);
            if (!this.mUsbRequest.queue(byteBufferWrap, bArr.length)) {
                throw new IOException("Queueing USB request failed");
            }
            if (this.mConnection.requestWait() == null) {
                throw new IOException("Waiting for USB request failed");
            }
            iPosition = byteBufferWrap.position();
            if (iPosition == 0) {
                testConnection();
            }
        }
        return Math.max(iPosition, 0);
    }

    @Override // com.idata.android.usbserial.driver.UsbSerialPort
    public void write(byte[] bArr, int i) throws IOException {
        int iMin;
        byte[] bArr2;
        int iMillis;
        int iBulkTransfer;
        long jMillis = i == 0 ? 0L : MonotonicClock.millis() + ((long) i);
        if (this.mConnection == null) {
            throw new IOException("Connection closed");
        }
        int i2 = 0;
        while (i2 < bArr.length) {
            synchronized (this.mWriteBufferLock) {
                if (this.mWriteBuffer == null) {
                    this.mWriteBuffer = new byte[this.mWriteEndpoint.getMaxPacketSize()];
                }
                iMin = Math.min(bArr.length - i2, this.mWriteBuffer.length);
                if (i2 == 0) {
                    bArr2 = bArr;
                } else {
                    System.arraycopy(bArr, i2, this.mWriteBuffer, 0, iMin);
                    bArr2 = this.mWriteBuffer;
                }
                if (i == 0 || i2 == 0) {
                    iMillis = i;
                } else {
                    iMillis = (int) (jMillis - MonotonicClock.millis());
                    if (iMillis == 0) {
                        iMillis = -1;
                    }
                }
                iBulkTransfer = iMillis < 0 ? -2 : this.mConnection.bulkTransfer(this.mWriteEndpoint, bArr2, iMin, iMillis);
            }
            if (DEBUG) {
                Log.d(TAG, "Wrote " + iBulkTransfer + "/" + iMin + " offset " + i2 + "/" + bArr.length + " timeout " + iMillis);
            }
            if (iBulkTransfer <= 0) {
                if (i != 0 && MonotonicClock.millis() >= jMillis) {
                    SerialTimeoutException serialTimeoutException = new SerialTimeoutException("Error writing " + iMin + " bytes at offset " + i2 + " of total " + bArr.length + ", rc=" + iBulkTransfer);
                    serialTimeoutException.bytesTransferred = i2;
                    throw serialTimeoutException;
                }
                throw new IOException("Error writing " + iMin + " bytes at offset " + i2 + " of total " + bArr.length);
            }
            i2 += iBulkTransfer;
        }
    }

    @Override // com.idata.android.usbserial.driver.UsbSerialPort
    public boolean isOpen() {
        return this.mConnection != null;
    }

    @Override // com.idata.android.usbserial.driver.UsbSerialPort
    public boolean getCD() throws IOException {
        throw new UnsupportedOperationException();
    }

    @Override // com.idata.android.usbserial.driver.UsbSerialPort
    public boolean getCTS() throws IOException {
        throw new UnsupportedOperationException();
    }

    @Override // com.idata.android.usbserial.driver.UsbSerialPort
    public boolean getDSR() throws IOException {
        throw new UnsupportedOperationException();
    }

    @Override // com.idata.android.usbserial.driver.UsbSerialPort
    public boolean getDTR() throws IOException {
        throw new UnsupportedOperationException();
    }

    @Override // com.idata.android.usbserial.driver.UsbSerialPort
    public void setDTR(boolean z) throws IOException {
        throw new UnsupportedOperationException();
    }

    @Override // com.idata.android.usbserial.driver.UsbSerialPort
    public boolean getRI() throws IOException {
        throw new UnsupportedOperationException();
    }

    @Override // com.idata.android.usbserial.driver.UsbSerialPort
    public boolean getRTS() throws IOException {
        throw new UnsupportedOperationException();
    }

    @Override // com.idata.android.usbserial.driver.UsbSerialPort
    public void setRTS(boolean z) throws IOException {
        throw new UnsupportedOperationException();
    }

    @Override // com.idata.android.usbserial.driver.UsbSerialPort
    public EnumSet<UsbSerialPort.ControlLine> getControlLines() throws IOException {
        throw new UnsupportedOperationException();
    }

    @Override // com.idata.android.usbserial.driver.UsbSerialPort
    public void purgeHwBuffers(boolean z, boolean z2) throws IOException {
        throw new UnsupportedOperationException();
    }

    @Override // com.idata.android.usbserial.driver.UsbSerialPort
    public void setBreak(boolean z) throws IOException {
        throw new UnsupportedOperationException();
    }
}
