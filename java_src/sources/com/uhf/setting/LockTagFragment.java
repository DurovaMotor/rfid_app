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
public class LockTagFragment extends BaseFragment implements View.OnClickListener, BackResult, AdapterView.OnItemSelectedListener {
    private Button BtRead;
    private EditText EtAcPwdLock;
    private EditText EtAcPwdLockGB;
    private EditText EtFilterAdsLock;
    private EditText EtFilterDataGB;
    private EditText EtFilterDataLock;
    private EditText EtFilterLenLock;
    private Button bt_lock_6b;
    private EditText et_lock_address_6b;
    private EditText et_lock_match_tid_6b;
    private View gb_lock;
    private View iso_lock;
    private View lock_6b;
    private LockDataAdapter mListAdapter;
    private ListView mListView;
    private Spinner spFilterGB;
    private Spinner spFilterMbLock;
    private Spinner spLock;
    private Spinner spLockActionGB;
    private Spinner spLockGB;
    private Spinner spLockObjectGB;
    private Map<String, Integer> dataMap = new HashMap();
    private Map<String, Integer> realDataMap = new HashMap();
    private List<String> realKeyList = new ArrayList();

    @Override // com.uhf.event.OnKeyDownListener
    public void onKeyDown(int i, KeyEvent keyEvent) {
    }

    @Override // android.widget.AdapterView.OnItemSelectedListener
    public void onNothingSelected(AdapterView<?> adapterView) {
    }

    @Override // com.uhf.event.BackResult
    public void postInventoryRate(long j) {
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        return layoutInflater.inflate(R.layout.fragment_lock_tag_2, viewGroup, false);
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
        initView(view);
    }

    private void initView(View view) {
        View viewFindViewById = view.findViewById(R.id.lockTop);
        this.iso_lock = view.findViewById(R.id.iso_lock);
        this.gb_lock = view.findViewById(R.id.gb_lock);
        this.dataMap.clear();
        this.realDataMap.clear();
        this.realKeyList.clear();
        this.spLock = (Spinner) view.findViewById(R.id.sp_Lock);
        this.spFilterMbLock = (Spinner) viewFindViewById.findViewById(R.id.spinner_MB);
        this.EtFilterAdsLock = (EditText) viewFindViewById.findViewById(R.id.Et_set_ads);
        this.EtFilterLenLock = (EditText) viewFindViewById.findViewById(R.id.Et_Set_len);
        this.EtFilterDataLock = (EditText) viewFindViewById.findViewById(R.id.Et_Set_data);
        this.EtAcPwdLock = (EditText) view.findViewById(R.id.Et_AcPwdLock);
        view.findViewById(R.id.Bt_Lock).setOnClickListener(this);
        view.findViewById(R.id.Bt_unLock).setOnClickListener(this);
        this.EtAcPwdLock.setText("00000000");
        this.EtFilterAdsLock.setText("32");
        this.EtFilterLenLock.setText("96");
        this.EtFilterDataLock.setText("1234567890ABCDEF12345678");
        this.spLockGB = (Spinner) this.gb_lock.findViewById(R.id.sp_area);
        this.spFilterGB = (Spinner) this.gb_lock.findViewById(R.id.sp_select_area);
        this.spLockObjectGB = (Spinner) this.gb_lock.findViewById(R.id.sp_lock_object);
        this.spLockActionGB = (Spinner) this.gb_lock.findViewById(R.id.sp_lock_action);
        this.EtAcPwdLockGB = (EditText) this.gb_lock.findViewById(R.id.et_pwd);
        this.EtFilterDataGB = (EditText) this.gb_lock.findViewById(R.id.et_select_data);
        this.gb_lock.findViewById(R.id.bt_lock_gb).setOnClickListener(this);
        this.spLockObjectGB.setOnItemSelectedListener(this);
        this.EtAcPwdLockGB.setText("00000000");
        this.EtFilterDataGB.setText("1234567890ABCDEF12345678");
        this.spLockGB.setSelection(1);
        View viewFindViewById2 = view.findViewById(R.id.layout_lock_6b);
        this.lock_6b = viewFindViewById2;
        this.bt_lock_6b = (Button) viewFindViewById2.findViewById(R.id.bt_lock_6b);
        this.et_lock_address_6b = (EditText) this.lock_6b.findViewById(R.id.et_lock_address_6b);
        this.et_lock_match_tid_6b = (EditText) this.lock_6b.findViewById(R.id.et_lock_match_tid_6b);
        this.bt_lock_6b.setOnClickListener(this);
        if (MyApp.protocolType == 1) {
            this.iso_lock.setVisibility(0);
            this.gb_lock.setVisibility(8);
            this.lock_6b.setVisibility(8);
        } else if (MyApp.protocolType == 2) {
            this.iso_lock.setVisibility(8);
            this.gb_lock.setVisibility(0);
            this.lock_6b.setVisibility(8);
        } else if (MyApp.protocolType == 3) {
            this.iso_lock.setVisibility(8);
            this.gb_lock.setVisibility(8);
            this.lock_6b.setVisibility(0);
        }
        this.BtRead = (Button) view.findViewById(R.id.read_RFID);
        view.findViewById(R.id.read_RFID).setOnClickListener(this);
        view.findViewById(R.id.clear_Data).setOnClickListener(this);
        if (!MyApp.ifLockTagRead) {
            view.findViewById(R.id.read_epc).setVisibility(8);
        } else {
            view.findViewById(R.id.read_epc).setVisibility(0);
        }
        this.mListView = (ListView) view.findViewById(R.id.specific_Msg);
        this.BtRead.setText(GetRFIDThread.getInstance().getLockPostTag() ? R.string.stop_rfid : R.string.read);
        LockDataAdapter lockDataAdapter = new LockDataAdapter(getActivity(), this.realKeyList);
        this.mListAdapter = lockDataAdapter;
        this.mListView.setAdapter((ListAdapter) lockDataAdapter);
        GetRFIDThread.getInstance().setBackResult(this);
        this.mListView.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: com.uhf.setting.LockTagFragment.1
            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(AdapterView<?> adapterView, View view2, int i, long j) {
                String string = LockTagFragment.this.mListView.getItemAtPosition(i).toString();
                MLog.e("Data = " + string);
                LockTagFragment.this.EtFilterDataLock.setText(string);
            }
        });
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        switch (view.getId()) {
            case R.id.Bt_Lock /* 2131296261 */:
                if (GetRFIDThread.getInstance().getLockPostTag()) {
                    MUtil.show(R.string.notice_clean_data);
                } else {
                    lock(true);
                }
                break;
            case R.id.Bt_unLock /* 2131296270 */:
                if (GetRFIDThread.getInstance().getLockPostTag()) {
                    MUtil.show(R.string.notice_clean_data);
                } else {
                    lock(false);
                }
                break;
            case R.id.bt_lock_6b /* 2131296370 */:
                lock6b();
                break;
            case R.id.bt_lock_gb /* 2131296371 */:
                lockOrUnlockGB();
                break;
            case R.id.clear_Data /* 2131296385 */:
                if (GetRFIDThread.getInstance().getLockPostTag()) {
                    MUtil.show(R.string.notice_clean_data);
                } else {
                    clearData();
                }
                break;
            case R.id.read_RFID /* 2131296504 */:
                startOrStopRFID();
                break;
        }
    }

    private void lock6b() {
        if (TextUtils.isEmpty(this.et_lock_address_6b.getText()) || TextUtils.isEmpty(this.et_lock_match_tid_6b.getText())) {
            MUtil.show(getString(R.string.lock_failed));
        } else {
            MUtil.show(MyApp.getMyApp().getUhfMangerImpl().lockTag6B(Integer.parseInt(this.et_lock_address_6b.getText().toString()), this.et_lock_match_tid_6b.getText().toString()) ? getString(R.string.lock_success) : getString(R.string.lock_failed));
        }
    }

    private void lock(boolean z) {
        boolean zUnlockMen;
        if (ifNotNull()) {
            int iIntValue = Integer.valueOf(this.EtFilterAdsLock.getText().toString()).intValue();
            int iIntValue2 = Integer.valueOf(this.EtFilterLenLock.getText().toString()).intValue();
            int selectedItemPosition = this.spLock.getSelectedItemPosition() + 2;
            int selectedItemPosition2 = this.spFilterMbLock.getSelectedItemPosition();
            if (z) {
                zUnlockMen = MyApp.getMyApp().getUhfMangerImpl().lockMen(this.EtAcPwdLock.getText().toString(), MyApp.UHF[selectedItemPosition2], iIntValue, iIntValue2, this.EtFilterDataLock.getText().toString(), selectedItemPosition, 0);
            } else {
                zUnlockMen = MyApp.getMyApp().getUhfMangerImpl().unlockMen(this.EtAcPwdLock.getText().toString(), MyApp.UHF[selectedItemPosition2], iIntValue, iIntValue2, this.EtFilterDataLock.getText().toString(), selectedItemPosition, 0);
            }
            MUtil.show(zUnlockMen ? z ? R.string.lock_success : R.string.unlock_success : z ? R.string.lock_failed : R.string.unlock_failed);
            return;
        }
        MUtil.show(R.string.data_notnull);
    }

    private void lockOrUnlockGB() {
        if (ifNotNullGB()) {
            String string = this.EtFilterDataGB.getText().toString();
            String string2 = this.EtAcPwdLockGB.getText().toString();
            int selectedItemPosition = this.spLockGB.getSelectedItemPosition();
            int selectedItemPosition2 = this.spLockObjectGB.getSelectedItemPosition();
            int selectedItemPosition3 = this.spLockActionGB.getSelectedItemPosition();
            if (selectedItemPosition2 == 1) {
                selectedItemPosition3++;
            }
            MUtil.show(MyApp.getMyApp().getUhfMangerImpl().lockGBTag(string2, 0, 0, 0, string, selectedItemPosition, selectedItemPosition2, selectedItemPosition3) ? R.string.lock_success : R.string.lock_failed);
            return;
        }
        MUtil.show(R.string.data_notnull);
    }

    private boolean ifNotNull() {
        return (TextUtils.isEmpty(this.EtFilterAdsLock.getText()) || TextUtils.isEmpty(this.EtFilterLenLock.getText()) || TextUtils.isEmpty(this.EtFilterDataLock.getText()) || TextUtils.isEmpty(this.EtAcPwdLock.getText())) ? false : true;
    }

    private boolean ifNotNullGB() {
        return (TextUtils.isEmpty(this.EtAcPwdLockGB.getText()) || TextUtils.isEmpty(this.EtFilterDataGB.getText())) ? false : true;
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
        ((FragmentActivity) Objects.requireNonNull(getActivity())).runOnUiThread(new Runnable() { // from class: com.uhf.setting.LockTagFragment.2
            @Override // java.lang.Runnable
            public void run() {
                if (i == 1) {
                    LockTagFragment.this.realKeyList.add(str);
                    LockTagFragment.this.mListAdapter.notifyDataSetChanged();
                }
            }
        });
    }

    @Override // android.widget.AdapterView.OnItemSelectedListener
    public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
        if (i == 0) {
            ArrayAdapter arrayAdapter = new ArrayAdapter(getActivity(), android.R.layout.simple_spinner_item, getResources().getStringArray(R.array.gb_lock_action));
            arrayAdapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
            this.spLockActionGB.setAdapter((SpinnerAdapter) arrayAdapter);
        } else if (i == 1) {
            ArrayAdapter arrayAdapter2 = new ArrayAdapter(getActivity(), android.R.layout.simple_spinner_item, getResources().getStringArray(R.array.gb_safe_mode));
            arrayAdapter2.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
            this.spLockActionGB.setAdapter((SpinnerAdapter) arrayAdapter2);
        }
    }
}
