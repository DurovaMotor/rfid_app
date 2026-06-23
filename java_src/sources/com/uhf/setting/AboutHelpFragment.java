package com.uhf.setting;

import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.os.Bundle;
import android.os.Environment;
import android.os.SystemClock;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.TextView;
import androidx.appcompat.app.AlertDialog;
import androidx.fragment.app.FragmentActivity;
import com.tencent.mmkv.MMKV;
import com.uhf.base.UHFManager;
import com.uhf.base.UHFModuleType;
import com.uhf.event.BaseFragment;
import com.uhf.uhfdemo.BuildConfig;
import com.uhf.uhfdemo.MyApp;
import com.uhf.uhfdemo.R;
import com.uhf.uhfdemo.SelectActivity;
import com.uhf.util.MLog;
import com.uhf.util.MUtil;
import com.uhf.util.ThreadUtil;
import java.io.File;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import realid.rfidlib.CommonUtil;

/* JADX INFO: loaded from: classes.dex */
public class AboutHelpFragment extends BaseFragment implements View.OnClickListener {
    private AlertDialog adialog;
    private TextView baud_tv;
    private TextView be_seleted_ver;
    private String currentBinName;
    private Button fm_update;
    private TextView fm_ver;
    private TextView hw_ver;
    private String sdcardpath = Environment.getExternalStorageDirectory().getAbsolutePath();
    private TextView slrModuleType;
    private TextView sw_ver;
    boolean value;

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        return layoutInflater.inflate(R.layout.fragment_about_help, viewGroup, false);
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
        this.sw_ver = (TextView) view.findViewById(R.id.sw_ver);
        this.hw_ver = (TextView) view.findViewById(R.id.hw_ver);
        this.fm_ver = (TextView) view.findViewById(R.id.fm_ver);
        this.slrModuleType = (TextView) view.findViewById(R.id.slrModuleType);
        this.be_seleted_ver = (TextView) view.findViewById(R.id.be_seleted_ver);
        Button button = (Button) view.findViewById(R.id.fm_update);
        this.fm_update = button;
        button.setOnClickListener(this);
        view.findViewById(R.id.switch_module).setOnClickListener(this);
        if (UHFModuleType.SLR_MODULE == UHFManager.getType()) {
            this.be_seleted_ver.setVisibility(0);
            this.fm_update.setVisibility(0);
            this.slrModuleType.setVisibility(0);
        }
        view.findViewById(R.id.switch_baud).setOnClickListener(this);
        this.baud_tv = (TextView) view.findViewById(R.id.be_baud_ver);
        if (UHFModuleType.GX_MODULE == UHFManager.getType()) {
            this.be_seleted_ver.setVisibility(8);
            this.fm_update.setVisibility(8);
            view.findViewById(R.id.bin_file).setVisibility(8);
        }
        if (MyApp.isZhuYanCustom) {
            this.slrModuleType.setVisibility(8);
        }
        view.findViewById(R.id.bin_file).setOnClickListener(this);
        updateUI();
        if (MyApp.isChangeBaud) {
            return;
        }
        this.baud_tv.setVisibility(8);
        view.findViewById(R.id.switch_baud).setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateUI() {
        this.sw_ver.setText(getString(R.string.software_ver) + BuildConfig.VERSION_NAME);
        this.hw_ver.setText(getString(R.string.hardware_ver) + MyApp.getMyApp().getUhfMangerImpl().hardwareVerGet());
        this.fm_ver.setText(getString(R.string.firemware_ver) + MyApp.getMyApp().getUhfMangerImpl().firmwareVerGet());
        this.slrModuleType.setText(getString(R.string.slr_module_type) + MyApp.getMyApp().getUhfMangerImpl().getUHFModuleType());
        this.baud_tv.setText(getString(R.string.now_baud) + MMKV.defaultMMKV().decodeString("baud", "115200"));
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        switch (view.getId()) {
            case R.id.bin_file /* 2131296365 */:
                showDiaog();
                break;
            case R.id.fm_update /* 2131296429 */:
                MUtil.showProgressDialog(getString(R.string.firmware_update_wait), getActivity());
                ThreadUtil.getInstance().getExService().execute(new Runnable() { // from class: com.uhf.setting.AboutHelpFragment.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (!MyApp.ifRMModule) {
                            AboutHelpFragment.this.value = MyApp.getMyApp().getUhfMangerImpl().updateFirmware(AboutHelpFragment.this.sdcardpath + File.separator + AboutHelpFragment.this.currentBinName, AboutHelpFragment.this.currentBinName);
                        } else {
                            AboutHelpFragment.this.value = MyApp.getMyApp().getUhfMangerImpl().updateFirmwareRm(AboutHelpFragment.this.sdcardpath + File.separator + AboutHelpFragment.this.currentBinName, AboutHelpFragment.this.currentBinName);
                        }
                        ((FragmentActivity) Objects.requireNonNull(AboutHelpFragment.this.getActivity())).runOnUiThread(new Runnable() { // from class: com.uhf.setting.AboutHelpFragment.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                if (AboutHelpFragment.this.value) {
                                    SystemClock.sleep(1000L);
                                    MyApp.getMyApp().getUhfMangerImpl().getRFIDProtocolStandard();
                                    AboutHelpFragment.this.updateUI();
                                    AboutHelpFragment.this.hw_ver.setText(AboutHelpFragment.this.getString(R.string.hardware_ver) + MyApp.getMyApp().getUhfMangerImpl().hardwareVerGet());
                                    AboutHelpFragment.this.fm_ver.setText(AboutHelpFragment.this.getString(R.string.firemware_ver) + MyApp.getMyApp().getUhfMangerImpl().firmwareVerGet());
                                }
                                MUtil.cancleDialog();
                                MUtil.show(AboutHelpFragment.this.value ? R.string.firmware_update_success : R.string.firmware_update_failed);
                                AboutHelpFragment.this.fm_update.setEnabled(false);
                            }
                        });
                    }
                });
                break;
            case R.id.switch_baud /* 2131296585 */:
                onSelectBaudEvent();
                break;
            case R.id.switch_module /* 2131296586 */:
                MMKV.defaultMMKV().encode(CommonUtil.CURRENT_UHF_MODULE, "");
                UHFManager.clearConfigInfo();
                startActivity(new Intent(getActivity(), (Class<?>) SelectActivity.class));
                ((FragmentActivity) Objects.requireNonNull(getActivity())).finish();
                break;
        }
    }

    private List<String> getBinFileName() {
        ArrayList arrayList = new ArrayList();
        File file = new File(this.sdcardpath);
        MLog.e("sdcardpath = " + this.sdcardpath);
        File[] fileArrListFiles = file.listFiles();
        StringBuilder sb = new StringBuilder();
        sb.append(" size = ");
        sb.append(fileArrListFiles == null);
        MLog.e(sb.toString());
        if (fileArrListFiles != null) {
            for (File file2 : fileArrListFiles) {
                String name = file2.getName();
                MLog.e(" currentFile = " + name);
                if (name.endsWith(".bin") || name.endsWith(".mdfw") || name.endsWith(".MDFW")) {
                    arrayList.add(name);
                }
            }
        }
        return arrayList;
    }

    private void showDiaog() {
        AlertDialog alertDialog = this.adialog;
        if (alertDialog == null) {
            AlertDialog alertDialogCreate = new AlertDialog.Builder(getActivity()).create();
            this.adialog = alertDialogCreate;
            alertDialogCreate.setTitle(R.string.select_bin_file);
            List<String> binFileName = getBinFileName();
            ListView listView = new ListView(getActivity());
            listView.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: com.uhf.setting.AboutHelpFragment.2
                @Override // android.widget.AdapterView.OnItemClickListener
                public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
                    String string = ((TextView) view.findViewById(android.R.id.text1)).getText().toString();
                    AboutHelpFragment.this.be_seleted_ver.setText(AboutHelpFragment.this.getString(R.string.select_firemaware_ver) + string);
                    AboutHelpFragment.this.currentBinName = string;
                    AboutHelpFragment.this.cancleDialog();
                    AboutHelpFragment.this.fm_update.setEnabled(true);
                }
            });
            listView.setAdapter((ListAdapter) new ArrayAdapter(getContext(), android.R.layout.simple_list_item_1, binFileName));
            this.adialog.setView(listView);
            this.adialog.show();
            return;
        }
        alertDialog.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void cancleDialog() {
        AlertDialog alertDialog = this.adialog;
        if (alertDialog != null) {
            alertDialog.cancel();
            this.adialog = null;
        }
    }

    public void onSelectBaudEvent() {
        AlertDialog.Builder builder = new AlertDialog.Builder(getActivity());
        builder.setTitle(getResources().getString(R.string.select_baud));
        builder.setSingleChoiceItems(getResources().getStringArray(R.array.baud), -1, new DialogInterface.OnClickListener() { // from class: com.uhf.setting.AboutHelpFragment.3
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                MMKV.defaultMMKV().encode("baud", i == 1 ? "921600" : "115200");
                MyApp.getMyApp().getUhfMangerImpl().setBaud(i == 1 ? 921600 : 115200);
                MUtil.show(AboutHelpFragment.this.getString(R.string.hint_baud));
            }
        });
        builder.setPositiveButton(getResources().getString(R.string.dialog_confirm), new DialogInterface.OnClickListener() { // from class: com.uhf.setting.AboutHelpFragment.4
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                dialogInterface.dismiss();
            }
        });
        builder.show();
    }
}
