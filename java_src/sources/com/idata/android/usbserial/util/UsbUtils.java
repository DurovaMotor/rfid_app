package com.idata.android.usbserial.util;

import android.hardware.usb.UsbDeviceConnection;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class UsbUtils {
    public static ArrayList<byte[]> getDescriptors(UsbDeviceConnection usbDeviceConnection) {
        int length;
        ArrayList<byte[]> arrayList = new ArrayList<>();
        byte[] rawDescriptors = usbDeviceConnection.getRawDescriptors();
        if (rawDescriptors != null) {
            int i = 0;
            while (i < rawDescriptors.length && (length = rawDescriptors[i] & 255) != 0) {
                if (i + length > rawDescriptors.length) {
                    length = rawDescriptors.length - i;
                }
                byte[] bArr = new byte[length];
                System.arraycopy(rawDescriptors, i, bArr, 0, length);
                arrayList.add(bArr);
                i += length;
            }
        }
        return arrayList;
    }
}
