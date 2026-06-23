package com.uhf.setting;

import android.os.Bundle;
import android.os.SystemClock;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.LinearLayout;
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
import com.uhf.util.MyListView;
import com.uhf.util.ThreadUtil;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public class ReadOrWriteTagFragment extends BaseFragment implements View.OnClickListener, BackResult, AdapterView.OnItemClickListener {
    private Button BtRead;
    private CheckBox CBFilterWr;
    private CheckBox CBFilterWrGB;
    private EditText EtAddressGB;
    private EditText EtAdsTagWr;
    private EditText EtDataGB;
    private EditText EtDataTagWr;
    private EditText EtFilterAdsTagWr;
    private EditText EtFilterDataTagWr;
    private EditText EtFilterlenTagWr;
    private EditText EtLenGB;
    private EditText EtLenTagWr;
    private EditText EtPassWordGB;
    private EditText EtPwdTagWr;
    private EditText EtSelectData;
    private EditText Et_Set_len_6B;
    private EditText Et_set_ads_6B;
    private View bottoms;
    private Button bt_read_6b;
    private Button bt_write_6b;
    private EditText et_match_tid;
    private EditText et_read_data_6b;
    private EditText et_write_data_6b;
    private EditText et_write_match_tid_6b;
    private EditText et_write_start_6b;
    private View gbReadWrite;
    private View layout_6b;
    private LockDataAdapter mListAdapter;
    private MyListView mListView;
    private Button openLED;
    private Spinner spFilterMbWr;
    private Spinner spGBArea;
    private Spinner spMbWr;
    private Spinner spinner_6b;
    private View tops;
    private String[] spirw = {"RFU", "EPC", "TID", "USR"};
    Boolean threadAlive = true;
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
        return layoutInflater.inflate(R.layout.fragment_write_tag, viewGroup, false);
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
        initView(view);
    }

    private void initView(View view) {
        this.tops = view.findViewById(R.id.wTop);
        this.bottoms = view.findViewById(R.id.wBottom);
        this.spFilterMbWr = (Spinner) this.tops.findViewById(R.id.spinner_MB);
        this.EtFilterAdsTagWr = (EditText) this.tops.findViewById(R.id.Et_set_ads);
        this.EtFilterlenTagWr = (EditText) this.tops.findViewById(R.id.Et_Set_len);
        this.EtFilterDataTagWr = (EditText) this.tops.findViewById(R.id.Et_Set_data);
        this.spFilterMbWr.setSelection(0);
        this.CBFilterWr = (CheckBox) view.findViewById(R.id.CB_FlWr);
        this.EtFilterAdsTagWr.setText("32");
        this.EtFilterlenTagWr.setText("96");
        this.EtFilterDataTagWr.setText("1234567890ABCDEF12345678");
        ((LinearLayout) this.bottoms.findViewById(R.id.acs_pswd)).setVisibility(0);
        this.spMbWr = (Spinner) this.bottoms.findViewById(R.id.spinner_MB);
        ArrayAdapter arrayAdapter = new ArrayAdapter(getActivity(), android.R.layout.simple_spinner_item, this.spirw);
        arrayAdapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
        this.spMbWr.setAdapter((SpinnerAdapter) arrayAdapter);
        this.spMbWr.setSelection(1);
        this.EtAdsTagWr = (EditText) this.bottoms.findViewById(R.id.Et_set_ads);
        this.EtLenTagWr = (EditText) this.bottoms.findViewById(R.id.Et_Set_len);
        this.EtPwdTagWr = (EditText) this.bottoms.findViewById(R.id.Et_AcPwdRead);
        this.EtDataTagWr = (EditText) this.bottoms.findViewById(R.id.Et_Set_data);
        view.findViewById(R.id.Bt_Wr).setOnClickListener(this);
        view.findViewById(R.id.Bt_Rd).setOnClickListener(this);
        this.EtPwdTagWr.setText("00000000");
        this.EtAdsTagWr.setText("2");
        this.EtLenTagWr.setText("6");
        this.EtDataTagWr.setText("1234567890ABCDEF12345678");
        Button button = (Button) view.findViewById(R.id.bt_led);
        this.openLED = button;
        button.setOnClickListener(this);
        this.BtRead = (Button) view.findViewById(R.id.read_RFID);
        view.findViewById(R.id.read_RFID).setOnClickListener(this);
        view.findViewById(R.id.clear_Data).setOnClickListener(this);
        this.mListView = (MyListView) view.findViewById(R.id.specific_Msg);
        LockDataAdapter lockDataAdapter = new LockDataAdapter(getActivity(), this.realKeyList);
        this.mListAdapter = lockDataAdapter;
        this.mListView.setAdapter((ListAdapter) lockDataAdapter);
        this.mListView.setOnItemClickListener(this);
        if (!MyApp.ifLockTagRead) {
            view.findViewById(R.id.read_epc).setVisibility(8);
        } else {
            view.findViewById(R.id.read_epc).setVisibility(0);
        }
        GetRFIDThread.getInstance().setBackResult(this);
        this.dataMap.clear();
        this.realDataMap.clear();
        this.realKeyList.clear();
        this.layout_6b = view.findViewById(R.id.layout_6b);
        if (UHFModuleType.GX_MODULE == UHFManager.getType() && MyApp.protocolType == 3) {
            this.layout_6b.setVisibility(0);
            this.tops.setVisibility(8);
            this.bottoms.setVisibility(8);
            this.CBFilterWr.setVisibility(8);
            view.findViewById(R.id.Bt_Rd).setVisibility(8);
            view.findViewById(R.id.Bt_Wr).setVisibility(8);
            this.openLED.setVisibility(8);
        } else {
            this.layout_6b.setVisibility(8);
            this.tops.setVisibility(0);
            this.bottoms.setVisibility(0);
            this.CBFilterWr.setVisibility(0);
            view.findViewById(R.id.Bt_Rd).setVisibility(0);
            view.findViewById(R.id.Bt_Wr).setVisibility(0);
            this.openLED.setVisibility(0);
        }
        this.Et_set_ads_6B = (EditText) this.layout_6b.findViewById(R.id.Et_set_ads_6B);
        this.Et_Set_len_6B = (EditText) this.layout_6b.findViewById(R.id.Et_Set_len_6B);
        this.et_match_tid = (EditText) this.layout_6b.findViewById(R.id.et_match_tid);
        this.et_write_start_6b = (EditText) this.layout_6b.findViewById(R.id.et_write_start_6b);
        this.et_write_match_tid_6b = (EditText) this.layout_6b.findViewById(R.id.et_write_match_tid_6b);
        this.et_write_data_6b = (EditText) this.layout_6b.findViewById(R.id.et_write_data_6b);
        this.et_read_data_6b = (EditText) this.layout_6b.findViewById(R.id.et_read_data_6b);
        this.spinner_6b = (Spinner) this.layout_6b.findViewById(R.id.spinner_6b);
        this.bt_read_6b = (Button) this.layout_6b.findViewById(R.id.bt_read_6b);
        this.bt_write_6b = (Button) this.layout_6b.findViewById(R.id.bt_write_6b);
        this.bt_read_6b.setOnClickListener(this);
        this.bt_write_6b.setOnClickListener(this);
        initViewGB();
    }

    private void initViewGB() {
        if (MyApp.protocolType == 2) {
            ArrayAdapter arrayAdapter = new ArrayAdapter(getActivity(), android.R.layout.simple_spinner_item, getResources().getStringArray(R.array.gb_select_area));
            arrayAdapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
            this.spFilterMbWr.setAdapter((SpinnerAdapter) arrayAdapter);
            ArrayAdapter arrayAdapter2 = new ArrayAdapter(getActivity(), android.R.layout.simple_spinner_item, getResources().getStringArray(R.array.gb_area));
            arrayAdapter2.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
            this.spMbWr.setAdapter((SpinnerAdapter) arrayAdapter2);
            this.spMbWr.setSelection(1);
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        String gBTag;
        boolean zWriteGBTag;
        String gBTag2;
        boolean zWriteGBTag2;
        String string;
        int id = view.getId();
        if (id == R.id.bt_led) {
            if (GetRFIDThread.getInstance().getLockPostTag()) {
                MUtil.show(R.string.notice_clean_data);
                return;
            }
            if (this.openLED.getTag().equals("true")) {
                this.threadAlive = true;
                this.openLED.setTag("false");
                this.openLED.setText(R.string.close_led);
                ThreadUtil.getInstance().getExService().execute(new Runnable() { // from class: com.uhf.setting.ReadOrWriteTagFragment.1
                    @Override // java.lang.Runnable
                    public void run() {
                        while (ReadOrWriteTagFragment.this.threadAlive.booleanValue()) {
                            MyApp.getMyApp().getUhfMangerImpl().readTag("00000000", 0, 0, 0, "0", 0, 4, 1);
                            SystemClock.sleep(200L);
                        }
                    }
                });
                return;
            }
            this.threadAlive = false;
            this.openLED.setTag("true");
            this.openLED.setText(R.string.open_led);
        }
        if (id == R.id.clear_Data) {
            if (GetRFIDThread.getInstance().getLockPostTag()) {
                MUtil.show(R.string.notice_clean_data);
                return;
            } else {
                clearData();
                return;
            }
        }
        if (id == R.id.read_RFID) {
            startOrStopRFID();
            return;
        }
        switch (id) {
            case R.id.bt_read_6b /* 2131296372 */:
                int selectedItemPosition = this.spinner_6b.getSelectedItemPosition();
                if (TextUtils.isEmpty(this.Et_set_ads_6B.getText()) || TextUtils.isEmpty(this.Et_Set_len_6B.getText())) {
                    MUtil.show(getString(R.string.read_failed));
                } else {
                    String tag6B = MyApp.getMyApp().getUhfMangerImpl().readTag6B(selectedItemPosition == 0 ? 0 : 2, Integer.parseInt(this.Et_set_ads_6B.getText().toString()), Integer.parseInt(this.Et_Set_len_6B.getText().toString()), !TextUtils.isEmpty(this.et_match_tid.getText()) ? this.et_match_tid.getText().toString() : null);
                    if (TextUtils.isEmpty(tag6B)) {
                        MUtil.show(getString(R.string.read_failed));
                    } else {
                        this.et_read_data_6b.setText(tag6B);
                        MUtil.show(getString(R.string.read_success));
                    }
                }
                break;
            case R.id.bt_read_gb /* 2131296373 */:
                if (!ifNotNullGB()) {
                    MUtil.show(R.string.data_notnull);
                } else {
                    boolean zIsChecked = this.CBFilterWrGB.isChecked();
                    String string2 = this.EtSelectData.getText().toString();
                    int selectedItemPosition2 = this.spGBArea.getSelectedItemPosition();
                    int i = Integer.parseInt(this.EtAddressGB.getText().toString());
                    int i2 = Integer.parseInt(this.EtLenGB.getText().toString());
                    String string3 = this.EtPassWordGB.getText().toString();
                    if (zIsChecked) {
                        gBTag = MyApp.getMyApp().getUhfMangerImpl().readGBTag(string3, 0, 0, 0, string2, selectedItemPosition2, i, i2);
                    } else {
                        gBTag = MyApp.getMyApp().getUhfMangerImpl().readGBTag(string3, 0, 0, 0, "0", selectedItemPosition2, i, i2);
                    }
                    MUtil.show(gBTag == null ? getString(R.string.read_failed) : getString(R.string.read_success));
                    if (!TextUtils.isEmpty(gBTag)) {
                        this.EtDataGB.setText(gBTag);
                    }
                }
                break;
            case R.id.bt_write_6b /* 2131296374 */:
                if (TextUtils.isEmpty(this.et_write_start_6b.getText()) || TextUtils.isEmpty(this.et_write_match_tid_6b.getText()) || TextUtils.isEmpty(this.et_write_data_6b.getText())) {
                    MUtil.show(getString(R.string.write_failed));
                } else {
                    MUtil.show(MyApp.getMyApp().getUhfMangerImpl().writeTag6B(Integer.parseInt(this.et_write_start_6b.getText().toString()), this.et_write_match_tid_6b.getText().toString(), this.et_write_data_6b.getText().toString()) ? getString(R.string.write_success) : getString(R.string.write_failed));
                }
                break;
            case R.id.bt_write_gb /* 2131296375 */:
                if (!ifNotNullGB()) {
                    MUtil.show(R.string.data_notnull);
                } else {
                    boolean zIsChecked2 = this.CBFilterWrGB.isChecked();
                    String string4 = this.EtSelectData.getText().toString();
                    int selectedItemPosition3 = this.spGBArea.getSelectedItemPosition();
                    int i3 = Integer.parseInt(this.EtAddressGB.getText().toString());
                    int i4 = Integer.parseInt(this.EtLenGB.getText().toString());
                    String string5 = this.EtPassWordGB.getText().toString();
                    String string6 = this.EtDataGB.getText().toString();
                    if (zIsChecked2) {
                        zWriteGBTag = MyApp.getMyApp().getUhfMangerImpl().writeGBTag(string5, 0, 0, 0, string4, selectedItemPosition3, i3, i4, string6);
                    } else {
                        zWriteGBTag = MyApp.getMyApp().getUhfMangerImpl().writeGBTag(string5, 0, 0, 0, "0", selectedItemPosition3, i3, i4, string6);
                    }
                    MUtil.show(!zWriteGBTag ? getString(R.string.write_failed) : getString(R.string.write_success));
                }
                break;
            default:
                if (GetRFIDThread.getInstance().getLockPostTag()) {
                    MUtil.show(R.string.notice_clean_data);
                } else if (!ifNotNull()) {
                    MUtil.show(R.string.data_notnull);
                } else {
                    boolean z = view.getId() == R.id.Bt_Wr;
                    boolean zIsChecked3 = this.CBFilterWr.isChecked();
                    int selectedItemPosition4 = this.spFilterMbWr.getSelectedItemPosition() + 1;
                    String string7 = this.EtPwdTagWr.getText().toString();
                    int iIntValue = Integer.valueOf(this.EtFilterAdsTagWr.getText().toString()).intValue();
                    int iIntValue2 = Integer.valueOf(this.EtFilterlenTagWr.getText().toString()).intValue();
                    String string8 = this.EtFilterDataTagWr.getText().toString();
                    int selectedItemPosition5 = this.spMbWr.getSelectedItemPosition();
                    int iIntValue3 = Integer.valueOf(this.EtAdsTagWr.getText().toString()).intValue();
                    int iIntValue4 = Integer.valueOf(this.EtLenTagWr.getText().toString()).intValue();
                    String string9 = this.EtDataTagWr.getText().toString();
                    if (zIsChecked3) {
                        if (z) {
                            if (MyApp.protocolType == 1) {
                                zWriteGBTag2 = MyApp.getMyApp().getUhfMangerImpl().writeTag(string7, selectedItemPosition4, iIntValue, iIntValue2, string8, selectedItemPosition5, iIntValue3, iIntValue4, string9);
                            } else {
                                zWriteGBTag2 = MyApp.getMyApp().getUhfMangerImpl().writeGBTag(string7, selectedItemPosition4, iIntValue, iIntValue2, string8, selectedItemPosition5, iIntValue3, iIntValue4, string9);
                            }
                            gBTag2 = null;
                        } else {
                            if (MyApp.protocolType == 1) {
                                gBTag2 = MyApp.getMyApp().getUhfMangerImpl().readTag(string7, selectedItemPosition4, iIntValue, iIntValue2, string8, selectedItemPosition5, iIntValue3, iIntValue4);
                            } else {
                                gBTag2 = MyApp.getMyApp().getUhfMangerImpl().readGBTag(string7, selectedItemPosition4, iIntValue, iIntValue2, string8, selectedItemPosition5, iIntValue3, iIntValue4);
                            }
                            zWriteGBTag2 = false;
                        }
                    } else if (z) {
                        if (MyApp.protocolType != 1) {
                            zWriteGBTag2 = MyApp.getMyApp().getUhfMangerImpl().writeGBTag(string7, 0, 0, 0, "0", selectedItemPosition5, iIntValue3, iIntValue4, string9);
                        } else if (1 == selectedItemPosition5) {
                            zWriteGBTag2 = MyApp.getMyApp().getUhfMangerImpl().writeDataToEpc(string7, iIntValue3, iIntValue4, string9);
                        } else {
                            zWriteGBTag2 = MyApp.getMyApp().getUhfMangerImpl().writeTag(string7, 0, 0, 0, "0", selectedItemPosition5, iIntValue3, iIntValue4, string9);
                        }
                        gBTag2 = null;
                    } else {
                        if (MyApp.protocolType == 1) {
                            gBTag2 = MyApp.getMyApp().getUhfMangerImpl().readTag(string7, 0, 0, 0, "0", selectedItemPosition5, iIntValue3, iIntValue4);
                        } else {
                            gBTag2 = MyApp.getMyApp().getUhfMangerImpl().readGBTag(string7, 0, 0, 0, "0", selectedItemPosition5, iIntValue3, iIntValue4);
                        }
                        zWriteGBTag2 = false;
                    }
                    String string10 = getString(R.string.read_success);
                    if (z) {
                        string = zWriteGBTag2 ? getString(R.string.write_success) : getString(R.string.write_failed);
                    } else {
                        string = gBTag2 == null ? getString(R.string.read_failed) : string10;
                    }
                    MUtil.show(string);
                    if (string.equals(string10)) {
                        this.EtDataTagWr.setText(gBTag2);
                    }
                }
                break;
        }
    }

    private boolean ifNotNull() {
        return (TextUtils.isEmpty(this.EtFilterAdsTagWr.getText()) || TextUtils.isEmpty(this.EtFilterlenTagWr.getText()) || TextUtils.isEmpty(this.EtFilterDataTagWr.getText()) || TextUtils.isEmpty(this.EtAdsTagWr.getText()) || TextUtils.isEmpty(this.EtLenTagWr.getText()) || TextUtils.isEmpty(this.EtDataTagWr.getText()) || TextUtils.isEmpty(this.EtPwdTagWr.getText())) ? false : true;
    }

    private boolean ifNotNullGB() {
        return (TextUtils.isEmpty(this.EtSelectData.getText()) || TextUtils.isEmpty(this.EtAddressGB.getText()) || TextUtils.isEmpty(this.EtLenGB.getText()) || TextUtils.isEmpty(this.EtPassWordGB.getText()) || TextUtils.isEmpty(this.EtDataGB.getText())) ? false : true;
    }

    @Override // android.widget.AdapterView.OnItemClickListener
    public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
        String string = this.mListView.getItemAtPosition(i).toString();
        MLog.e("Data = " + string);
        this.EtDataTagWr.setText(string);
    }

    private void startOrStopRFID() {
        MyApp.currentInvtDataType = 0;
        boolean z = !GetRFIDThread.getInstance().getLockPostTag();
        if (z) {
            if (UHFModuleType.SLR_MODULE == UHFManager.getType() && MyApp.if5100Module) {
                MyApp.getMyApp().getUhfMangerImpl().slrInventoryModeSet(0);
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
        ((FragmentActivity) Objects.requireNonNull(getActivity())).runOnUiThread(new Runnable() { // from class: com.uhf.setting.ReadOrWriteTagFragment.2
            @Override // java.lang.Runnable
            public void run() {
                if (i == 1) {
                    ReadOrWriteTagFragment.this.realKeyList.add(str);
                    ReadOrWriteTagFragment.this.mListAdapter.notifyDataSetChanged();
                }
            }
        });
    }

    public void setListViewHeightBasedOnChildren(ListView listView) {
        ListAdapter adapter = listView.getAdapter();
        if (adapter == null) {
            return;
        }
        int measuredHeight = 0;
        for (int i = 0; i < adapter.getCount(); i++) {
            View view = adapter.getView(i, null, listView);
            view.measure(0, 0);
            measuredHeight += view.getMeasuredHeight();
        }
        ViewGroup.LayoutParams layoutParams = listView.getLayoutParams();
        layoutParams.height = measuredHeight + (listView.getDividerHeight() * (adapter.getCount() - 1));
        layoutParams.height += 5;
        listView.setLayoutParams(layoutParams);
    }

    public String convertHexToString(String str) {
        StringBuilder sb = new StringBuilder();
        if (str == null) {
            return null;
        }
        int i = 0;
        while (i < str.length() - 1) {
            int i2 = i + 2;
            sb.append((char) Integer.parseInt(str.substring(i, i2), 16));
            i = i2;
        }
        return sb.toString();
    }

    public String convertStringToHexString(String str) {
        char[] charArray = str.toCharArray();
        StringBuffer stringBuffer = new StringBuffer();
        for (char c : charArray) {
            stringBuffer.append(Integer.toHexString(c));
        }
        return stringBuffer.toString();
    }

    @Override // androidx.fragment.app.Fragment
    public void onHiddenChanged(boolean z) {
        super.onHiddenChanged(z);
        if (z) {
            return;
        }
        GetRFIDThread.getInstance().setBackResult(this);
    }
}
