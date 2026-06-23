package com.uhf.uhfdemo;

import android.content.DialogInterface;
import android.content.Intent;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.View;
import android.widget.Button;
import androidx.appcompat.app.AlertDialog;
import androidx.appcompat.app.AppCompatActivity;
import com.tencent.mmkv.MMKV;
import com.uhf.base.UHFManager;
import com.uhf.base.UHFModuleType;
import com.uhf.util.MLog;
import realid.rfidlib.CommonUtil;

/* JADX INFO: loaded from: classes.dex */
public class SelectActivity extends AppCompatActivity {
    private Button gxModule;
    private MMKV mkv;
    private Button rmModule;
    private Button slrModule;
    private Button umModule;

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.activity_select);
        this.mkv = MMKV.defaultMMKV();
        this.umModule = (Button) findViewById(R.id.umModule);
        this.slrModule = (Button) findViewById(R.id.slrModule);
        this.rmModule = (Button) findViewById(R.id.rmModule);
        this.gxModule = (Button) findViewById(R.id.gxModule);
        String strDecodeString = this.mkv.decodeString(CommonUtil.CURRENT_UHF_MODULE, "");
        MLog.e("moduleType = " + strDecodeString);
        String strDecodeString2 = this.mkv.decodeString("baud", "");
        if (TextUtils.isEmpty(strDecodeString)) {
            this.umModule.setVisibility(0);
            this.slrModule.setVisibility(0);
            this.rmModule.setVisibility(0);
            this.gxModule.setVisibility(0);
            if (MyApp.isChangeBaud && TextUtils.isEmpty(strDecodeString2)) {
                onSelectBaudEvent();
                return;
            }
            return;
        }
        MyApp.getMyApp().setUhfMangerImpl(UHFManager.getUHFImplSigleInstance(UHFModuleType.valueOf(strDecodeString)));
        startActivity(new Intent(this, (Class<?>) MainActivity.class));
        finish();
    }

    public void onClick(View view) {
        UHFModuleType uHFModuleType = UHFModuleType.UM_MODULE;
        switch (view.getId()) {
            case R.id.gxModule /* 2131296451 */:
                uHFModuleType = UHFModuleType.GX_MODULE;
                break;
            case R.id.rmModule /* 2131296511 */:
                uHFModuleType = UHFModuleType.RM_MODULE;
                break;
            case R.id.slrModule /* 2131296560 */:
                uHFModuleType = UHFModuleType.SLR_MODULE;
                break;
            case R.id.umModule /* 2131296626 */:
                uHFModuleType = UHFModuleType.UM_MODULE;
                break;
        }
        this.mkv.encode(CommonUtil.CURRENT_UHF_MODULE, uHFModuleType.name());
        MyApp.getMyApp().setUhfMangerImpl(UHFManager.getUHFImplSigleInstance(uHFModuleType));
        startActivity(new Intent(this, (Class<?>) MainActivity.class));
        finish();
    }

    public void onSelectBaudEvent() {
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        builder.setTitle(getResources().getString(R.string.select_baud));
        builder.setSingleChoiceItems(getResources().getStringArray(R.array.baud), 0, new DialogInterface.OnClickListener() { // from class: com.uhf.uhfdemo.SelectActivity.1
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                SelectActivity.this.mkv.encode("baud", i == 1 ? "921600" : "115200");
            }
        });
        builder.setPositiveButton(getResources().getString(R.string.dialog_confirm), new DialogInterface.OnClickListener() { // from class: com.uhf.uhfdemo.SelectActivity.2
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                dialogInterface.dismiss();
            }
        });
        builder.show();
    }
}
