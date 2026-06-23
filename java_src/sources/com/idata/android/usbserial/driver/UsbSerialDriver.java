package com.idata.android.usbserial.driver;

import android.hardware.usb.UsbDevice;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public interface UsbSerialDriver {
    UsbDevice getDevice();

    String getDriverName();

    List<UsbSerialPort> getPorts();
}
