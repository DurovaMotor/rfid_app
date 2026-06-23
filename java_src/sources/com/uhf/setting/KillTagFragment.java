package com.uhf.setting;

import android.os.Bundle;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.EditText;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import androidx.fragment.app.FragmentActivity;
import com.uhf.base.UHFManager;
import com.uhf.base.UHFModuleType;
import com.uhf.event.BackResult;
import com.uhf.event.BaseFragment;
import com.uhf.event.GetRFIDThread;
import com.uhf.uhfdemo.MyApp;
import com.uhf.uhfdemo.R;
import com.uhf.util.LockDataAdapter;
import com.uhf.util.MLog;
import com.uhf.util.MUtil;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public class KillTagFragment extends BaseFragment implements View.OnClickListener, BackResult {
    private Button BtRead;
    private EditText EtAcPwdKill;
    private EditText EtFilterAdsKill;
    private EditText EtFilterDataKill;
    private EditText EtFilterLenKill;
    private LockDataAdapter mListAdapter;
    private ListView mListView;
    private Spinner spFilterMbKill;
    private View v;
    private Map<String, Integer> dataMap = new HashMap();
    private Map<String, Integer> realDataMap = new HashMap();
    private List<String> realKeyList = new ArrayList();

    @Override // com.uhf.event.OnKeyDownListener
    public void onKeyDown(int i, KeyEvent keyEvent) {
    }

    @Override // com.uhf.event.BackResult
    public void postInventoryRate(long j) {
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewInflate = layoutInflater.inflate(R.layout.fragment_kill_tag_2, viewGroup, false);
        this.v = viewInflate;
        return viewInflate;
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        this.dataMap.clear();
        this.realDataMap.clear();
        this.realKeyList.clear();
        this.spFilterMbKill = (Spinner) this.v.findViewById(R.id.spinner_MB);
        this.EtFilterAdsKill = (EditText) this.v.findViewById(R.id.Et_set_ads);
        this.EtFilterLenKill = (EditText) this.v.findViewById(R.id.Et_Set_len);
        this.EtFilterDataKill = (EditText) this.v.findViewById(R.id.Et_Set_data);
        this.EtAcPwdKill = (EditText) this.v.findViewById(R.id.Et_AcPwdKill);
        this.v.findViewById(R.id.Bt_Kill).setOnClickListener(this);
        this.EtFilterDataKill.setText("1234567890ABCDEF12345678");
        this.EtAcPwdKill.setText("00000000");
        this.EtFilterAdsKill.setText("32");
        this.EtFilterLenKill.setText("96");
        if (!MyApp.ifLockTagRead) {
            this.v.findViewById(R.id.read_epc).setVisibility(8);
        } else {
            this.v.findViewById(R.id.read_epc).setVisibility(0);
        }
        this.BtRead = (Button) this.v.findViewById(R.id.read_RFID);
        this.v.findViewById(R.id.read_RFID).setOnClickListener(this);
        this.v.findViewById(R.id.clear_Data).setOnClickListener(this);
        this.mListView = (ListView) this.v.findViewById(R.id.specific_Msg);
        this.BtRead.setText(GetRFIDThread.getInstance().getLockPostTag() ? R.string.stop_rfid : R.string.read);
        LockDataAdapter lockDataAdapter = new LockDataAdapter(getActivity(), this.realKeyList);
        this.mListAdapter = lockDataAdapter;
        this.mListView.setAdapter((ListAdapter) lockDataAdapter);
        GetRFIDThread.getInstance().setBackResult(this);
        this.mListView.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: com.uhf.setting.KillTagFragment.1
            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
                String string = KillTagFragment.this.mListView.getItemAtPosition(i).toString();
                MLog.e("Data = " + string);
                KillTagFragment.this.EtFilterDataKill.setText(string);
            }
        });
        if (MyApp.protocolType == 2) {
            ArrayAdapter arrayAdapter = new ArrayAdapter(getActivity(), android.R.layout.simple_spinner_item, getResources().getStringArray(R.array.gb_select_area));
            arrayAdapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
            this.spFilterMbKill.setAdapter((SpinnerAdapter) arrayAdapter);
        }
        if (MyApp.protocolType == 3) {
            this.spFilterMbKill.setEnabled(false);
            this.EtFilterAdsKill.setEnabled(false);
            this.EtFilterLenKill.setEnabled(false);
            this.EtFilterDataKill.setEnabled(false);
            this.EtAcPwdKill.setEnabled(false);
            this.v.findViewById(R.id.Bt_Kill).setEnabled(false);
            return;
        }
        this.spFilterMbKill.setEnabled(true);
        this.EtFilterAdsKill.setEnabled(true);
        this.EtFilterLenKill.setEnabled(true);
        this.EtFilterDataKill.setEnabled(true);
        this.EtAcPwdKill.setEnabled(true);
        this.v.findViewById(R.id.Bt_Kill).setEnabled(true);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        boolean zKillGBTag;
        int id = view.getId();
        if (id != R.id.Bt_Kill) {
            if (id != R.id.clear_Data) {
                if (id != R.id.read_RFID) {
                    return;
                }
                startOrStopRFID();
                return;
            } else if (GetRFIDThread.getInstance().getLockPostTag()) {
                MUtil.show(R.string.notice_clean_data);
                return;
            } else {
                clearData();
                return;
            }
        }
        if (GetRFIDThread.getInstance().getLockPostTag()) {
            MUtil.show(R.string.notice_clean_data);
            return;
        }
        if (ifNotNull()) {
            int iIntValue = Integer.valueOf(this.EtFilterAdsKill.getText().toString()).intValue();
            int iIntValue2 = Integer.valueOf(this.EtFilterLenKill.getText().toString()).intValue();
            int selectedItemPosition = this.spFilterMbKill.getSelectedItemPosition();
            if (MyApp.protocolType == 1) {
                zKillGBTag = MyApp.getMyApp().getUhfMangerImpl().killTag(this.EtAcPwdKill.getText().toString(), MyApp.UHF[selectedItemPosition], iIntValue, iIntValue2, this.EtFilterDataKill.getText().toString());
            } else {
                zKillGBTag = MyApp.getMyApp().getUhfMangerImpl().killGBTag(this.EtAcPwdKill.getText().toString(), 0, 0, 0, this.EtFilterDataKill.getText().toString());
            }
            MUtil.show(zKillGBTag ? R.string.kill_tag_success : R.string.kill_tag_failed);
            return;
        }
        MUtil.show(R.string.data_notnull);
    }

    private boolean ifNotNull() {
        return (TextUtils.isEmpty(this.EtFilterDataKill.getText()) || TextUtils.isEmpty(this.EtFilterAdsKill.getText()) || TextUtils.isEmpty(this.EtFilterLenKill.getText()) || TextUtils.isEmpty(this.EtAcPwdKill.getText())) ? false : true;
    }

    private void startOrStopRFID() {
        MyApp.currentInvtDataType = 0;
        boolean z = !GetRFIDThread.getInstance().getLockPostTag();
        if (z) {
            if (UHFModuleType.SLR_MODULE == UHFManager.getType()) {
                boolean z2 = MyApp.if5100Module;
            }
            Boolean.valueOf(MyApp.getMyApp().getUhfMangerImpl().startInventoryTag());
        } else {
            MyApp.getMyApp().getUhfMangerImpl().stopInventory();
        }
        GetRFIDThread.getInstance().setLockPostTag(z);
        this.BtRead.setText(z ? R.string.stop_rfid : R.string.read);
    }

    private void clearData() {
        this.dataMap.clear();
        this.realDataMap.clear();
        this.realKeyList.clear();
        this.mListAdapter.notifyDataSetChanged();
    }

    @Override // com.uhf.event.BackResult
    public void postResult(String[] strArr) {
        String str = strArr[0];
        String str2 = strArr[1];
        MLog.e("tid = " + str + " epc = " + str2);
        if (this.dataMap.get(str2) == null) {
            this.dataMap.put(str2, 1);
            updateUI(str2, 1);
        }
    }

    private void updateUI(final String str, final int i) {
        ((FragmentActivity) Objects.requireNonNull(getActivity())).runOnUiThread(new Runnable() { // from class: com.uhf.setting.KillTagFragment.2
            @Override // java.lang.Runnable
            public void run() {
                if (i == 1) {
                    KillTagFragment.this.realKeyList.add(str);
                    KillTagFragment.this.mListAdapter.notifyDataSetChanged();
                }
            }
        });
    }
}
