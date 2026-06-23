package com.idata.android.usbserial.driver;

import android.hardware.usb.UsbDevice;
import android.util.Pair;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.LinkedHashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class ProbeTable {
    private final Map<Pair<Integer, Integer>, Class<? extends UsbSerialDriver>> mVidPidProbeTable = new LinkedHashMap();
    private final Map<Method, Class<? extends UsbSerialDriver>> mMethodProbeTable = new LinkedHashMap();

    public ProbeTable addProduct(int i, int i2, Class<? extends UsbSerialDriver> cls) {
        this.mVidPidProbeTable.put(Pair.create(Integer.valueOf(i), Integer.valueOf(i2)), cls);
        return this;
    }

    void addDriver(Class<? extends UsbSerialDriver> cls) {
        try {
            try {
                for (Map.Entry entry : ((Map) cls.getMethod("getSupportedDevices", new Class[0]).invoke(null, new Object[0])).entrySet()) {
                    int iIntValue = ((Integer) entry.getKey()).intValue();
                    for (int i : (int[]) entry.getValue()) {
                        addProduct(iIntValue, i, cls);
                    }
                }
                try {
                    this.mMethodProbeTable.put(cls.getMethod("probe", UsbDevice.class), cls);
                } catch (NoSuchMethodException | SecurityException unused) {
                }
            } catch (IllegalAccessException | IllegalArgumentException | InvocationTargetException e) {
                throw new RuntimeException(e);
            }
        } catch (NoSuchMethodException | SecurityException e2) {
            throw new RuntimeException(e2);
        }
    }

    public Class<? extends UsbSerialDriver> findDriver(UsbDevice usbDevice) {
        Class<? extends UsbSerialDriver> cls = this.mVidPidProbeTable.get(Pair.create(Integer.valueOf(usbDevice.getVendorId()), Integer.valueOf(usbDevice.getProductId())));
        if (cls != null) {
            return cls;
        }
        for (Map.Entry<Method, Class<? extends UsbSerialDriver>> entry : this.mMethodProbeTable.entrySet()) {
            try {
                if (((Boolean) entry.getKey().invoke(null, usbDevice)).booleanValue()) {
                    return entry.getValue();
                }
            } catch (IllegalAccessException | IllegalArgumentException | InvocationTargetException e) {
                throw new RuntimeException(e);
            }
        }
        return null;
    }
}
