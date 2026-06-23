package com.uhf.util;

import android.app.ProgressDialog;
import android.content.Context;
import android.widget.Toast;
import androidx.appcompat.app.AlertDialog;
import com.uhf.api.cls.R2000Command;
import com.uhf.uhfdemo.MyApp;
import com.uhf.uhfdemo.R;

/* JADX INFO: loaded from: classes.dex */
public final class MUtil {
    private static AlertDialog atdialog;
    private static ProgressDialog dialog;

    public static void show(String str) {
        Toast.makeText(MyApp.getMyApp(), str, 0).show();
    }

    public static void show(int i) {
        Toast.makeText(MyApp.getMyApp(), i, 0).show();
    }

    public static void showProgressDialog(String str, Context context) {
        if (dialog == null) {
            ProgressDialog progressDialog = new ProgressDialog(context);
            dialog = progressDialog;
            progressDialog.setTitle(str);
            dialog.setCancelable(false);
            dialog.setCanceledOnTouchOutside(false);
            dialog.show();
        }
    }

    public static void cancleDialog() {
        ProgressDialog progressDialog = dialog;
        if (progressDialog != null) {
            progressDialog.cancel();
            dialog = null;
        }
    }

    public static void warningDialog(Context context) {
        if (atdialog == null) {
            AlertDialog alertDialogCreate = new AlertDialog.Builder(context).create();
            atdialog = alertDialogCreate;
            alertDialogCreate.setTitle(R.string.poweon_failed);
            atdialog.setMessage(context.getString(R.string.notice_power_failed));
            atdialog.setCancelable(false);
            atdialog.show();
        }
    }

    public static void cancelWaringDialog() {
        AlertDialog alertDialog = atdialog;
        if (alertDialog != null) {
            alertDialog.cancel();
            atdialog = null;
        }
    }

    public static String byteToHex(byte[] bArr) {
        StringBuilder sb = new StringBuilder("");
        for (byte b2 : bArr) {
            String hexString = Integer.toHexString(b2 & R2000Command.headerCode);
            if (hexString.length() == 1) {
                hexString = "0" + hexString;
            }
            sb.append(hexString);
        }
        return sb.toString().trim();
    }

    public static byte[] hexToByte(String str) {
        int length = str.length() / 2;
        byte[] bArr = new byte[length];
        for (int i = 0; i < length; i++) {
            int i2 = i * 2;
            int i3 = i2 + 1;
            bArr[i] = Byte.valueOf((byte) Integer.decode("0x" + str.substring(i2, i3) + str.substring(i3, i3 + 1)).intValue()).byteValue();
        }
        return bArr;
    }
}
