package com.uhf.bean;

/* JADX INFO: loaded from: classes.dex */
public class DeviceInfo {
    private String deviceCode;
    private boolean ifHaveTrigger;
    private boolean isM128Device;
    private boolean isT1UDevice;
    private String powerManagerName;
    private byte[] powerOffCMD;
    private byte[] powerOnCMD;
    private String serialPortName;

    public static DeviceInfo getInstance() {
        return MySingleton.singleton;
    }

    private static class MySingleton {
        static final DeviceInfo singleton = new DeviceInfo();

        private MySingleton() {
        }
    }

    private DeviceInfo() {
    }

    public boolean isT1UDevice() {
        return this.isT1UDevice;
    }

    public void setIsT1UDevice(boolean z) {
        this.isT1UDevice = z;
    }

    public boolean isM128Device() {
        return this.isM128Device;
    }

    public void setIsM128Device(boolean z) {
        this.isM128Device = z;
    }

    public boolean isIfHaveTrigger() {
        return this.ifHaveTrigger;
    }

    public void setIfHaveTrigger(boolean z) {
        this.ifHaveTrigger = z;
    }

    public String getDeviceCode() {
        return this.deviceCode;
    }

    public void setDeviceCode(String str) {
        this.deviceCode = str;
    }

    public byte[] getPowerOnCMD() {
        return this.powerOnCMD;
    }

    public void setPowerOnCMD(byte[] bArr) {
        this.powerOnCMD = bArr;
    }

    public byte[] getPowerOffCMD() {
        return this.powerOffCMD;
    }

    public void setPowerOffCMD(byte[] bArr) {
        this.powerOffCMD = bArr;
    }

    public String getSerialPortName() {
        return this.serialPortName;
    }

    public void setSerialPortName(String str) {
        this.serialPortName = str;
    }

    public String getPowerManagerName() {
        return this.powerManagerName;
    }

    public void setPowerManagerName(String str) {
        this.powerManagerName = str;
    }
}
