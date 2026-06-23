package com.uhf.util;

import android.text.TextUtils;
import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public class MLog {
    private static String TAG = "MLog";
    public static boolean ifShown = true;

    public static void setTAG(String str) {
        TAG = str;
    }

    public static void setTAG(Object obj) {
        if (obj != null) {
            TAG = obj.getClass().getSimpleName();
        }
    }

    public static String getTAG() {
        return TAG;
    }

    public static void e(String str) {
        if (ifShown) {
            e(TAG, str);
        }
    }

    public static void e(String str, String str2) {
        StackTraceElement targetStackTraceElement = getTargetStackTraceElement();
        if (TextUtils.isEmpty(str)) {
            TAG = targetStackTraceElement.getMethodName();
        }
        Log.e(TAG, "(" + targetStackTraceElement.getFileName() + ":" + targetStackTraceElement.getLineNumber() + ") : " + str2);
    }

    public static void d(String str) {
        if (ifShown) {
            StackTraceElement targetStackTraceElement = getTargetStackTraceElement();
            Log.d(TAG, "(" + targetStackTraceElement.getFileName() + ":" + targetStackTraceElement.getLineNumber() + ") : " + str);
        }
    }

    private static StackTraceElement getTargetStackTraceElement() {
        StackTraceElement[] stackTrace = Thread.currentThread().getStackTrace();
        int length = stackTrace.length;
        int i = 0;
        boolean z = false;
        while (i < length) {
            StackTraceElement stackTraceElement = stackTrace[i];
            boolean zEquals = stackTraceElement.getClassName().equals(MLog.class.getName());
            if (z && !zEquals) {
                return stackTraceElement;
            }
            i++;
            z = zEquals;
        }
        return null;
    }
}
