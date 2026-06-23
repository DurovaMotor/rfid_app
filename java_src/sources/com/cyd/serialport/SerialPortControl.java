package com.cyd.serialport;

import java.io.FileDescriptor;

/* JADX INFO: loaded from: classes.dex */
public class SerialPortControl {
    public FileDescriptor mFd;

    public static native boolean ioControl(String str, int i);

    public static native boolean writeFile(String str, int i);

    public native boolean closeUart();

    public native FileDescriptor openUart(String str, int i, int i2, char c, int i3);

    static {
        try {
            System.loadLibrary("serialportJni");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static SerialPortControl getInstance() {
        return MySingleton.singleton;
    }

    private static class MySingleton {
        static final SerialPortControl singleton = new SerialPortControl();

        private MySingleton() {
        }
    }

    private SerialPortControl() {
    }

    public FileDescriptor getMFD(String str, int i, int i2, char c, int i3) {
        FileDescriptor fileDescriptorOpenUart = openUart(str, i, i2, c, i3);
        this.mFd = fileDescriptorOpenUart;
        return fileDescriptorOpenUart;
    }
}
