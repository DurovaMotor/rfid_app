package com.uhf.setting;

import android.os.Bundle;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.Spinner;
import com.uhf.event.BaseFragment;
import com.uhf.uhfdemo.MyApp;
import com.uhf.uhfdemo.R;
import com.uhf.util.MUtil;

/* JADX INFO: loaded from: classes.dex */
public class TagFilterFragment extends BaseFragment implements View.OnClickListener {
    private CheckBox cBSetFilterSave;
    private EditText etSetAds;
    private EditText etSetData;
    private EditText etSetLen;
    private Spinner spSetFilterMb;

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        return layoutInflater.inflate(R.layout.fragment_tag_filter, viewGroup, false);
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
        this.spSetFilterMb = (Spinner) view.findViewById(R.id.spinner_MB);
        this.etSetAds = (EditText) view.findViewById(R.id.Et_set_ads);
        this.etSetLen = (EditText) view.findViewById(R.id.Et_Set_len);
        this.etSetData = (EditText) view.findViewById(R.id.Et_Set_data);
        this.cBSetFilterSave = (CheckBox) view.findViewById(R.id.CB_Save);
        view.findViewById(R.id.Bt_SetFilter).setOnClickListener(this);
        view.findViewById(R.id.Bt_Clear).setOnClickListener(this);
        this.etSetAds.setText("32");
        this.etSetLen.setText("96");
        this.etSetData.setText("1234567890ABCDEF12345678");
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        int id = view.getId();
        if (id == R.id.Bt_Clear) {
            clearFilter();
        } else {
            if (id != R.id.Bt_SetFilter) {
                return;
            }
            filter();
        }
    }

    private void filter() {
        if (ifNotNull()) {
            if (MyApp.getMyApp().getUhfMangerImpl().filterSet(MyApp.UHF[this.spSetFilterMb.getSelectedItemPosition()], Integer.valueOf(this.etSetAds.getText().toString()).intValue(), Integer.valueOf(this.etSetLen.getText().toString()).intValue(), this.etSetData.getText().toString(), this.cBSetFilterSave.isChecked() ? 1 : 0)) {
                MyApp.getMyApp().getUhfMangerImpl().powerSet(25);
                MyApp.getMyApp().getUhfMangerImpl().frequencyModeSet(3);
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
            MyApp.getMyApp().getUhfMangerImpl().frequencyModeSet(4);
            return;
        }
        MUtil.show(R.string.clean_failed);
    }

    private boolean ifNotNull() {
        return (TextUtils.isEmpty(this.etSetAds.getText()) || TextUtils.isEmpty(this.etSetLen.getText()) || TextUtils.isEmpty(this.etSetData.getText())) ? false : true;
    }
}
