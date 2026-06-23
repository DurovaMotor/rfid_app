package com.idata.gg.reader.api.utils;

/* JADX INFO: loaded from: classes.dex */
public class HksPower {
    public static native void uhf_1io(int i);

    public static native void uhf_power(int i);

    static {
        System.loadLibrary("native-lib");
    }
}
