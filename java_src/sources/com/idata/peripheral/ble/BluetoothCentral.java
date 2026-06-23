package com.idata.peripheral.ble;

import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public class BluetoothCentral {
    private final String address;
    private int currentMtu = 23;
    private final String name;

    BluetoothCentral(String str, String str2) {
        this.address = (String) Objects.requireNonNull(str, "address is null");
        this.name = str2;
    }

    public String getAddress() {
        return this.address;
    }

    public String getName() {
        String str = this.name;
        return str == null ? "" : str;
    }

    protected void setCurrentMtu(int i) {
        this.currentMtu = i;
    }

    public int getCurrentMtu() {
        return this.currentMtu;
    }

    public int getMaximumWriteValueLength(WriteType writeType) {
        Objects.requireNonNull(writeType, "writetype is null");
        int i = AnonymousClass1.$SwitchMap$com$idata$peripheral$ble$WriteType[writeType.ordinal()];
        if (i == 1) {
            return 512;
        }
        if (i == 2) {
            return this.currentMtu - 15;
        }
        return this.currentMtu - 3;
    }

    /* JADX INFO: renamed from: com.idata.peripheral.ble.BluetoothCentral$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$com$idata$peripheral$ble$WriteType;

        static {
            int[] iArr = new int[WriteType.values().length];
            $SwitchMap$com$idata$peripheral$ble$WriteType = iArr;
            try {
                iArr[WriteType.WITH_RESPONSE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$idata$peripheral$ble$WriteType[WriteType.SIGNED.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }
}
