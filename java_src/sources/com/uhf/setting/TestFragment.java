package com.uhf.setting;

import android.os.Bundle;
import android.text.TextUtils;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.Spinner;
import com.uhf.event.BaseFragment;
import com.uhf.uhfdemo.MyApp;
import com.uhf.uhfdemo.R;
import com.uhf.util.MLog;
import com.uhf.util.MUtil;

/* JADX INFO: loaded from: classes.dex */
public class TestFragment extends BaseFragment implements View.OnClickListener {
    private Button Bt_Less_Power;
    private Button Bt_get_powerCompensation;
    private Button Bt_set_custom;
    private Button Bt_set_powerCompensation;
    private Button Bt_set_reset_time;
    private EditText Et_one_num;
    private EditText Et_reset_time;
    private EditText Et_set_finish;
    private EditText Et_set_finish_two;
    private EditText Et_set_one;
    private EditText Et_set_start;
    private EditText Et_set_start_two;
    private EditText Et_set_two;
    private EditText Et_two_num;
    private Spinner Sp_one;
    private Spinner Sp_three;
    private Spinner Sp_two;
    private EditText lossPower;
    private EditText lossPowerTime;
    private int sec1_end;
    private int sec1_start;
    private int sec1_value;
    private int sec2_end;
    private int sec2_start;
    private int sec2_value;

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        return layoutInflater.inflate(R.layout.fragment_test, viewGroup, false);
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
        MLog.e("onViewCreated");
        initView(view);
    }

    private void initView(View view) {
        this.lossPower = (EditText) view.findViewById(R.id.loss_power);
        this.lossPowerTime = (EditText) view.findViewById(R.id.loss_time);
        this.Bt_Less_Power = (Button) view.findViewById(R.id.Bt_Less_Power);
        this.Et_set_start = (EditText) view.findViewById(R.id.Et_Set_start);
        this.Et_set_finish = (EditText) view.findViewById(R.id.Et_Set_finish);
        this.Et_set_start_two = (EditText) view.findViewById(R.id.Et_Set_start_two);
        this.Et_set_finish_two = (EditText) view.findViewById(R.id.Et_Set_finish_two);
        this.Et_set_one = (EditText) view.findViewById(R.id.Et_set_one);
        this.Et_set_two = (EditText) view.findViewById(R.id.Et_Set_two);
        this.Bt_get_powerCompensation = (Button) view.findViewById(R.id.Bt_get_powerCompensation);
        this.Bt_set_powerCompensation = (Button) view.findViewById(R.id.Bt_set_powerCompensationr);
        this.Bt_set_custom = (Button) view.findViewById(R.id.Bt_set_custom);
        this.Et_one_num = (EditText) view.findViewById(R.id.Et_one_num);
        this.Et_two_num = (EditText) view.findViewById(R.id.Et_two_num);
        this.Sp_one = (Spinner) view.findViewById(R.id.Sp_one);
        this.Sp_two = (Spinner) view.findViewById(R.id.Sp_two);
        this.Sp_three = (Spinner) view.findViewById(R.id.Sp_three);
        this.Et_reset_time = (EditText) view.findViewById(R.id.Et_reset_time);
        this.Bt_set_reset_time = (Button) view.findViewById(R.id.Bt_set_reset_time);
        this.lossPowerTime.setText("10");
        this.Et_set_start_two.setText("0");
        this.Et_set_finish_two.setText("0");
        this.Et_set_two.setText("0");
        this.Bt_Less_Power.setOnClickListener(this);
        this.Bt_set_powerCompensation.setOnClickListener(this);
        this.Bt_get_powerCompensation.setOnClickListener(this);
        this.Bt_set_custom.setOnClickListener(this);
        this.Bt_set_reset_time.setOnClickListener(this);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        switch (view.getId()) {
            case R.id.Bt_Less_Power /* 2131296260 */:
                int lossPower = MyApp.getMyApp().getUhfMangerImpl().getLossPower(Integer.valueOf(this.lossPowerTime.getText().toString()).intValue());
                if (lossPower > 0) {
                    this.lossPower.setText(String.valueOf(lossPower));
                    setResult_New(1);
                } else {
                    setResult_New(0);
                }
                break;
            case R.id.Bt_get_powerCompensation /* 2131296265 */:
                Log.e("TAG", "onClick: ");
                int[] powerCompensationr = MyApp.getMyApp().getUhfMangerImpl().getPowerCompensationr();
                if (powerCompensationr == null) {
                    setResult(false);
                } else {
                    this.Et_set_start.setText(String.valueOf(powerCompensationr[0]));
                    this.Et_set_finish.setText(String.valueOf(powerCompensationr[1]));
                    this.Et_set_one.setText(String.valueOf(powerCompensationr[2]));
                    this.Et_set_start_two.setText(String.valueOf(powerCompensationr[3]));
                    this.Et_set_finish_two.setText(String.valueOf(powerCompensationr[4]));
                    this.Et_set_two.setText(String.valueOf(powerCompensationr[5]));
                    setResult(true);
                }
                break;
            case R.id.Bt_set_custom /* 2131296266 */:
                if (TextUtils.isEmpty(this.Et_one_num.getText()) || TextUtils.isEmpty(this.Et_two_num.getText())) {
                    MUtil.show(R.string.data_notnull);
                } else {
                    MyApp.getMyApp().getUhfMangerImpl().setCustomParameter(Integer.parseInt(this.Et_one_num.getText().toString()), this.Sp_one.getSelectedItemPosition(), Integer.parseInt(this.Et_two_num.getText().toString()), this.Sp_two.getSelectedItemPosition(), 0, this.Sp_three.getSelectedItemPosition());
                }
                break;
            case R.id.Bt_set_powerCompensationr /* 2131296268 */:
                if (!ifNotNull()) {
                    MUtil.show(R.string.data_notnull);
                } else {
                    this.sec1_start = Integer.valueOf(this.Et_set_start.getText().toString()).intValue();
                    this.sec1_end = Integer.valueOf(this.Et_set_finish.getText().toString()).intValue();
                    this.sec2_start = Integer.valueOf(this.Et_set_start_two.getText().toString()).intValue();
                    this.sec2_end = Integer.valueOf(this.Et_set_finish_two.getText().toString()).intValue();
                    this.sec1_value = Integer.valueOf(this.Et_set_one.getText().toString()).intValue();
                    this.sec2_value = Integer.valueOf(this.Et_set_two.getText().toString()).intValue();
                    setResult(MyApp.getMyApp().getUhfMangerImpl().setPowerCompensationr(this.sec1_start, this.sec1_end, this.sec1_value, this.sec2_start, this.sec2_end, this.sec2_value));
                }
                break;
            case R.id.Bt_set_reset_time /* 2131296269 */:
                if (TextUtils.isEmpty(this.Et_reset_time.getText())) {
                    MUtil.show(R.string.data_notnull);
                } else {
                    MyApp.getMyApp().getUhfMangerImpl().setRestartTime(Integer.parseInt(this.Et_reset_time.getText().toString()));
                }
                break;
        }
    }

    private void setResult_New(int i) {
        if (i == 1) {
            MUtil.show(R.string.success);
        } else {
            MUtil.show(R.string.failed);
        }
    }

    private boolean ifNotNull() {
        return (TextUtils.isEmpty(this.Et_set_start.getText()) || TextUtils.isEmpty(this.Et_set_finish.getText()) || TextUtils.isEmpty(this.Et_set_start_two.getText()) || TextUtils.isEmpty(this.Et_set_finish_two.getText()) || TextUtils.isEmpty(this.Et_set_one.getText()) || TextUtils.isEmpty(this.Et_set_two.getText())) ? false : true;
    }

    private void setResult(boolean z) {
        if (z) {
            MUtil.show(R.string.success);
        } else {
            MUtil.show(R.string.failed);
        }
    }
}
