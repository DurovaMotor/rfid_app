package com.idata.gg.reader.api.utils;

import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class FrequencyUtils {
    public static List<String> indexGetFre(int i) {
        switch (i) {
            case 0:
                return createFrequency(920.625d, 924.375d, 0.25d);
            case 1:
                return createFrequency(840.625d, 844.375d, 0.25d);
            case 2:
                ArrayList arrayList = new ArrayList();
                arrayList.addAll(createFrequency(840.625d, 844.375d, 0.25d));
                arrayList.addAll(createFrequency(920.625d, 924.375d, 0.25d));
                return arrayList;
            case 3:
                return createFrequency(902.75d, 927.25d, 0.5d);
            case 4:
                return createFrequency(865.7d, 868.1d, 0.6d);
            case 5:
                return createFrequency(916.8d, 920.4d, 1.2d);
            case 6:
                return createFrequency(922.25d, 927.75d, 0.5d);
            case 7:
                return createFrequency(923.125d, 925.125d, 0.25d);
            case 8:
                return createFrequency(866.6d, 867.4d, 0.2d);
            case 9:
                return createFrequency(802.75d, 998.75d, 1.0d);
            default:
                return null;
        }
    }

    public static List<String> indexGetChildFre(int i) {
        switch (i) {
            case 0:
                ArrayList arrayList = new ArrayList();
                arrayList.add("920.625-922.375");
                arrayList.add("922.625-924.375");
                return arrayList;
            case 1:
                ArrayList arrayList2 = new ArrayList();
                arrayList2.add("840.625-844.375");
                return arrayList2;
            case 2:
                ArrayList arrayList3 = new ArrayList();
                arrayList3.add("840.625-924.375");
                return arrayList3;
            case 3:
                ArrayList arrayList4 = new ArrayList();
                arrayList4.add("902.750-910.250");
                arrayList4.add("911.750-918.250");
                arrayList4.add("919.750-927.250");
                return arrayList4;
            case 4:
                ArrayList arrayList5 = new ArrayList();
                arrayList5.add("866.300-868.000");
                return arrayList5;
            case 5:
                ArrayList arrayList6 = new ArrayList();
                arrayList6.add("916.800-920.400");
                return arrayList6;
            case 6:
                ArrayList arrayList7 = new ArrayList();
                arrayList7.add("922.250-927.750");
                return arrayList7;
            case 7:
                ArrayList arrayList8 = new ArrayList();
                arrayList8.add("923.125-925.125");
                return arrayList8;
            case 8:
                ArrayList arrayList9 = new ArrayList();
                arrayList9.add("866.600-867.400");
                return arrayList9;
            case 9:
                ArrayList arrayList10 = new ArrayList();
                arrayList10.add("802.750-811.750");
                arrayList10.add("812.750-821.750");
                arrayList10.add("822.750-831.750");
                arrayList10.add("832.750-841.750");
                arrayList10.add("842.750-851.750");
                arrayList10.add("852.750-861.750");
                arrayList10.add("862.750-871.750");
                arrayList10.add("872.750-881.750");
                arrayList10.add("882.750-891.750");
                arrayList10.add("892.750-901.750");
                arrayList10.add("902.750-911.750");
                arrayList10.add("912.750-921.750");
                arrayList10.add("922.750-931.750");
                arrayList10.add("932.750-941.750");
                arrayList10.add("942.750-951.750");
                arrayList10.add("952.750-961.750");
                arrayList10.add("962.750-971.750");
                arrayList10.add("972.750-981.750");
                arrayList10.add("982.750-991.750");
                arrayList10.add("992.750-998.750");
                return arrayList10;
            default:
                return null;
        }
    }

    public static List<String> createFrequency(double d, double d2, double d3) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(formatStr(d));
        double d4 = d;
        while (d < d2) {
            d4 += d3;
            arrayList.add(formatStr(d4));
            d += d3;
        }
        return arrayList;
    }

    public static String formatStr(double d) {
        return String.format("%.3f", Double.valueOf(d));
    }
}
