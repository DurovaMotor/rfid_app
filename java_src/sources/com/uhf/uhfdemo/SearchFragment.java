package com.uhf.uhfdemo;

import android.os.Bundle;
import android.text.TextUtils;
import android.util.Log;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.ProgressBar;
import android.widget.Spinner;
import android.widget.TextView;
import androidx.core.view.InputDeviceCompat;
import androidx.fragment.app.FragmentActivity;
import com.uhf.base.UHFManager;
import com.uhf.base.UHFModuleType;
import com.uhf.event.BackResult;
import com.uhf.event.BaseFragment;
import com.uhf.event.GetRFIDThread;
import com.uhf.event.OnLowPower;
import com.uhf.util.MUtil;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public class SearchFragment extends BaseFragment implements View.OnClickListener, BackResult, OnLowPower {
    private Button Bt_Clear;
    private Button Bt_SetFilter;
    private String TAG;
    private CheckBox cBSetFilterSave;
    private String content;
    private long currentMinute;
    private TextView currentTag;
    private EditText etSetAds;
    private EditText etSetData;
    private EditText etSetLen;
    private long oldMinute;
    private Button searchFilterTag;
    private TextView showRssi;
    private ProgressBar singnalStrength;
    private Spinner spSetFilterMb;
    int slrMoudle = -1;
    private short maxValue = -29;
    private short minValue = -70;

    @Override // com.uhf.event.BackResult
    public void postInventoryRate(long j) {
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewInflate = layoutInflater.inflate(R.layout.fragment_search, viewGroup, false);
        this.TAG = "SearchFragment";
        return viewInflate;
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
        initView(view);
    }

    public void initView(View view) {
        this.spSetFilterMb = (Spinner) view.findViewById(R.id.spinner_MB);
        this.etSetAds = (EditText) view.findViewById(R.id.Et_set_ads);
        this.etSetLen = (EditText) view.findViewById(R.id.Et_Set_len);
        this.etSetData = (EditText) view.findViewById(R.id.Et_Set_data);
        this.cBSetFilterSave = (CheckBox) view.findViewById(R.id.CB_Save);
        if (UHFModuleType.SLR_MODULE == UHFManager.getType()) {
            this.cBSetFilterSave.setVisibility(8);
        }
        this.Bt_SetFilter = (Button) view.findViewById(R.id.Bt_SetFilter);
        this.Bt_Clear = (Button) view.findViewById(R.id.Bt_Clear);
        this.Bt_SetFilter.setOnClickListener(this);
        this.Bt_Clear.setOnClickListener(this);
        this.etSetAds.setText("32");
        this.etSetLen.setText("96");
        this.etSetData.setText("1234567890ABCDEF12345678");
        this.currentTag = (TextView) view.findViewById(R.id.currentTag);
        this.showRssi = (TextView) view.findViewById(R.id.showRssi);
        this.singnalStrength = (ProgressBar) view.findViewById(R.id.singnalStrength);
        Button button = (Button) view.findViewById(R.id.searchFilterTag);
        this.searchFilterTag = button;
        button.setOnClickListener(this);
        this.content = getText(R.string.current_Tag).toString();
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        GetRFIDThread.getInstance().setBackResult(this);
        GetRFIDThread.getInstance().setSearchTag(true);
        this.slrMoudle = MyApp.getMyApp().getUhfMangerImpl().slrInventoryModelGet();
        Log.e(this.TAG, "startOrStopRFID: " + this.slrMoudle);
    }

    @Override // androidx.fragment.app.Fragment
    public void onPause() {
        super.onPause();
        GetRFIDThread.getInstance().setSearchTag(false);
        if (this.slrMoudle != MyApp.getMyApp().getUhfMangerImpl().slrInventoryModelGet()) {
            MyApp.getMyApp().getUhfMangerImpl().slrInventoryModeSet(this.slrMoudle);
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        int id = view.getId();
        if (id == R.id.Bt_Clear) {
            clearFilter();
        } else if (id == R.id.Bt_SetFilter) {
            filter();
        } else {
            if (id != R.id.searchFilterTag) {
                return;
            }
            startOrStopRFID();
        }
    }

    private void filter() {
        if (ifNotNull()) {
            if (MyApp.getMyApp().getUhfMangerImpl().filterSet(MyApp.UHF[this.spSetFilterMb.getSelectedItemPosition()], Integer.valueOf(this.etSetAds.getText().toString()).intValue(), Integer.valueOf(this.etSetLen.getText().toString()).intValue(), this.etSetData.getText().toString(), this.cBSetFilterSave.isChecked() ? 1 : 0)) {
                MyApp.getMyApp().getUhfMangerImpl().sessionModeSet(0);
                MyApp.getMyApp().getUhfMangerImpl().powerSet(25);
                MyApp.getMyApp().getUhfMangerImpl().frequenceRange_Set(0, 4, new int[]{915250, 915750, 916250, 916750}, 0);
                MUtil.show(R.string.fiter_success);
                return;
            }
            MUtil.show(R.string.fiter_failed);
            return;
        }
        MUtil.show(R.string.data_notnull);
    }

    private void clearFilter() {
        if (MyApp.getMyApp().getUhfMangerImpl().filterSet(MyApp.UHF[this.spSetFilterMb.getSelectedItemPosition()], 0, 0, this.etSetData.getText().toString(), this.cBSetFilterSave.isChecked() ? 1 : 0)) {
            MUtil.show(R.string.clean_success);
            MyApp.getMyApp().getUhfMangerImpl().powerSet(30);
            MyApp.getMyApp().getUhfMangerImpl().frequencyModeSet(3);
            return;
        }
        MUtil.show(R.string.clean_failed);
    }

    private boolean ifNotNull() {
        return (TextUtils.isEmpty(this.etSetAds.getText()) || TextUtils.isEmpty(this.etSetLen.getText()) || TextUtils.isEmpty(this.etSetData.getText())) ? false : true;
    }

    public void startOrStopRFID() {
        boolean z = !GetRFIDThread.getInstance().isIfPostMsg();
        if (z && MyApp.isLowPower) {
            MUtil.show(getString(R.string.low_power));
            return;
        }
        if (z) {
            MyApp.getMyApp().getUhfMangerImpl().slrInventoryModeSet(4);
            MyApp.getMyApp().getUhfMangerImpl().startInventoryTag();
            this.Bt_SetFilter.setEnabled(false);
            this.Bt_Clear.setEnabled(false);
        } else {
            this.Bt_SetFilter.setEnabled(true);
            this.Bt_Clear.setEnabled(true);
            MyApp.getMyApp().getUhfMangerImpl().stopInventory();
        }
        GetRFIDThread.getInstance().setIfPostMsg(z);
        this.searchFilterTag.setText(z ? R.string.stop_rfid : R.string.read_rfid);
    }

    @Override // com.uhf.event.OnKeyDownListener
    public void onKeyDown(int i, KeyEvent keyEvent) {
        Log.e("idata", "onKeyDown");
        if (i == 138 || i == 134 || i == 191 || i == 183) {
            startOrStopRFID();
        }
    }

    @Override // com.uhf.event.BackResult
    public void postResult(String[] strArr) {
        if (strArr != null) {
            String str = strArr[1];
            final int[] iArrConvertRssiToPrgress = convertRssiToPrgress(strArr[2]);
            Log.e(this.TAG, "postResult: " + strArr[2]);
            final String str2 = this.content + str;
            ((FragmentActivity) Objects.requireNonNull(getActivity())).runOnUiThread(new Runnable() { // from class: com.uhf.uhfdemo.SearchFragment.1
                @Override // java.lang.Runnable
                public void run() {
                    SearchFragment.this.currentTag.setText(str2);
                    SearchFragment.this.singnalStrength.setProgress(iArrConvertRssiToPrgress[0]);
                    SearchFragment.this.showRssi.setText(SearchFragment.this.getString(R.string.current_rssi) + iArrConvertRssiToPrgress[1]);
                    SearchFragment.this.playSound(iArrConvertRssiToPrgress[0]);
                    Log.e(SearchFragment.this.TAG, "postResult :  playSound " + iArrConvertRssiToPrgress[0]);
                }
            });
            return;
        }
        if (this.singnalStrength.getProgress() != 0) {
            ((FragmentActivity) Objects.requireNonNull(getActivity())).runOnUiThread(new Runnable() { // from class: com.uhf.uhfdemo.SearchFragment.2
                @Override // java.lang.Runnable
                public void run() {
                    SearchFragment.this.currentTag.setText((CharSequence) null);
                    SearchFragment.this.showRssi.setText((CharSequence) null);
                    SearchFragment.this.singnalStrength.setProgress(0);
                }
            });
        }
    }

    private int[] convertRssiToPrgress(String str) {
        int i;
        int[] iArr = new int[2];
        if (UHFModuleType.UM_MODULE == UHFManager.getType()) {
            int i2 = ((((Integer.parseInt(str.substring(0, 2), 16) + InputDeviceCompat.SOURCE_ANY) + 1) * 256) + (Integer.parseInt(str.substring(2, 4), 16) + InputDeviceCompat.SOURCE_ANY)) / 10;
            int i3 = this.maxValue;
            if (i2 < i3 && i2 > (i3 = this.minValue)) {
                i3 = i2;
            }
            if (MyApp.ifUM510) {
                i = this.minValue - 11;
            } else {
                i = this.minValue - 1;
            }
            int i4 = i3 - i;
            iArr[0] = i4;
            iArr[1] = i2;
            Log.e("tag", "rssi = " + i4);
        } else if (UHFModuleType.SLR_MODULE == UHFManager.getType()) {
            int i5 = Integer.parseInt(str);
            iArr[0] = Math.abs(i5 + 70);
            iArr[1] = i5;
        }
        return iArr;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void playSound(int i) {
        if (MyApp.ifOpenSound) {
            if (i > 30) {
                MyApp.getMyApp().playSound();
                this.oldMinute = System.currentTimeMillis();
                return;
            }
            if (i > 20) {
                long jCurrentTimeMillis = System.currentTimeMillis();
                this.currentMinute = jCurrentTimeMillis;
                if (jCurrentTimeMillis - this.oldMinute > 300) {
                    MyApp.getMyApp().playSound();
                    this.oldMinute = this.currentMinute;
                    return;
                }
                return;
            }
            if (i > 10) {
                long jCurrentTimeMillis2 = System.currentTimeMillis();
                this.currentMinute = jCurrentTimeMillis2;
                if (jCurrentTimeMillis2 - this.oldMinute > 600) {
                    MyApp.getMyApp().playSound();
                    this.oldMinute = this.currentMinute;
                    return;
                }
                return;
            }
            if (i > 0) {
                long jCurrentTimeMillis3 = System.currentTimeMillis();
                this.currentMinute = jCurrentTimeMillis3;
                if (jCurrentTimeMillis3 - this.oldMinute > 900) {
                    MyApp.getMyApp().playSound();
                    this.oldMinute = this.currentMinute;
                }
            }
        }
    }

    @Override // com.uhf.event.OnLowPower
    public void chargeChange(boolean z) {
        if (z && GetRFIDThread.getInstance().isIfPostMsg()) {
            startOrStopRFID();
            ((FragmentActivity) Objects.requireNonNull(getActivity())).runOnUiThread(new Runnable() { // from class: com.uhf.uhfdemo.SearchFragment.3
                @Override // java.lang.Runnable
                public void run() {
                    MUtil.show(SearchFragment.this.getString(R.string.low_power));
                }
            });
        }
    }
}
