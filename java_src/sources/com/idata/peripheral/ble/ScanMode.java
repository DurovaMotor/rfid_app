package com.idata.peripheral.ble;

/* JADX INFO: loaded from: classes.dex */
public enum ScanMode {
    OPPORTUNISTIC(-1),
    BALANCED(1),
    LOW_LATENCY(2),
    LOW_POWER(0);

    public final int value;

    ScanMode(int i) {
        this.value = i;
    }
}
