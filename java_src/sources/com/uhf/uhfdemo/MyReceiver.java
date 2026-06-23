package com.uhf.uhfdemo;

import android.app.AlertDialog;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.SystemClock;
import android.text.TextUtils;
import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public class MyReceiver extends BroadcastReceiver {
    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        final String stringExtra = intent.getStringExtra("path");
        Log.e("TAG", "onReceive: Receive Broadcast path = " + stringExtra);
        if (TextUtils.isEmpty(stringExtra) || !stringExtra.contains("rfidbin/")) {
            return;
        }
        String strSubstring = stringExtra.substring(stringExtra.indexOf("rfidbin/"));
        final String strSubstring2 = strSubstring.substring(strSubstring.indexOf("/") + 1);
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        builder.setMessage("正在升级固件中,请稍后...\n注：升级完成后请重新启动APP");
        builder.setCancelable(false);
        final AlertDialog alertDialogCreate = builder.create();
        alertDialogCreate.getWindow().setType(2038);
        alertDialogCreate.show();
        new Thread(new Runnable() { // from class: com.uhf.uhfdemo.MyReceiver.1
            @Override // java.lang.Runnable
            public void run() {
                MyApp.getMyApp().getUhfMangerImpl().powerOff();
                SystemClock.sleep(1000L);
                MyApp.getMyApp().getUhfMangerImpl().powerOn();
                SystemClock.sleep(2500L);
                Log.e("TAG", " ifSuccess" + MyApp.getMyApp().getUhfMangerImpl().updateFirmware(stringExtra, strSubstring2));
                SystemClock.sleep(1000L);
                MyApp.getMyApp().getUhfMangerImpl().powerOff();
                alertDialogCreate.cancel();
            }
        }).start();
    }
}
