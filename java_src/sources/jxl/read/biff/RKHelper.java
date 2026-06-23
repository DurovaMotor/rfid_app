package jxl.read.biff;

/* JADX INFO: loaded from: classes.dex */
final class RKHelper {
    private RKHelper() {
    }

    public static double getDouble(int i) {
        if ((i & 2) != 0) {
            double d = i >> 2;
            return (i & 1) != 0 ? d / 100.0d : d;
        }
        double dLongBitsToDouble = Double.longBitsToDouble(((long) (i & (-4))) << 32);
        return (i & 1) != 0 ? dLongBitsToDouble / 100.0d : dLongBitsToDouble;
    }
}
