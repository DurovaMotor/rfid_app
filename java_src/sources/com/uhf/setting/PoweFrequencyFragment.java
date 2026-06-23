package com.uhf.setting;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CheckedTextView;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.GridView;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.TextView;
import com.tencent.mmkv.MMKV;
import com.uhf.base.UHFManager;
import com.uhf.base.UHFModuleType;
import com.uhf.event.BaseFragment;
import com.uhf.uhfdemo.MyApp;
import com.uhf.uhfdemo.R;
import com.uhf.util.MLog;
import com.uhf.util.MUtil;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public class PoweFrequencyFragment extends BaseFragment implements View.OnClickListener {
    private EditText Et_num;
    private EditText Et_sleep_time;
    private EditText Et_tag_num;
    private EditText Et_times;
    private EditText Et_work_time;
    private AlertDialog ad;
    private Spinner area_frequency;
    private Spinner iDataCustomGroupReadMode;
    private boolean ifJ06;
    private Spinner invMode;
    private EditText inventory_time;
    private MMKV mkv;
    private Spinner powerGet;
    private Spinner powerReadGet;
    private Spinner powerWriteGet;
    private CheckBox poweroff_save;
    private Spinner protocolType;
    private CheckBox save_inv_mode;
    private Spinner sesionMode;
    private TextView showNeedList;
    private EditText showtemp;
    private EditText sleep_time;
    private Spinner sp_encode;
    private Spinner sp_fastid;
    private Spinner sp_target;
    private Spinner sp_tid_filter;
    private EditText stop_time;
    private LinearLayout temp;
    private int[] cn_920 = {922375, 921125, 924125, 920875, 921875, 921375, 923875, 922625, 923125, 924375, 922125, 923375, 920625, 921625, 923625, 922875};
    private int[] cn_840 = {842375, 841125, 844125, 840875, 841875, 841375, 843875, 842625, 843125, 844375, 842125, 843375, 840625, 841625, 843625, 842875};
    private int[] eu = {867500, 866300, 865700, 866900};
    private int[] us = {915750, 927250, 902750, 915250, 903250, 926750, 910750, 922750, 906750, 926250, 904250, 920250, 919250, 909250, 918750, 917750, 905250, 904750, 925250, 921750, 914750, 913750, 922250, 911250, 911750, 903750, 908750, 905750, 912250, 906250, 917250, 914250, 907250, 918250, 916250, 910250, 907750, 924750, 909750, 919750, 916750, 913250, 923750, 908250, 925750, 912750, 924250, 921250, 920750, 923250};
    private int[] cn_920_210 = {920125, 920375, 920625, 920875, 921125, 921375, 921625, 921875, 922125, 922375, 922625, 923375, 923625, 923875, 924125, 924375, 924625, 924875};
    private int[] us_210 = {902250, 902750, 903250, 903750, 904250, 904750, 905250, 905750, 906250, 906750, 907250, 907750, 908250, 908750, 909250, 909750, 910250, 910750, 911250, 911750, 912250, 912750, 913250, 913750, 914250, 914750, 915250, 915750, 916250, 916750, 917250, 917750, 918250, 918750, 919250, 919750, 920250, 920750, 921250, 921750, 922250, 922750, 923250, 923750, 924250, 924750, 925250, 925750, 926250, 926750, 927250};
    private HashSet<Integer> hSet = new HashSet<>();
    private int[] getFrqRange = null;

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        return layoutInflater.inflate(R.layout.common_setting, viewGroup, false);
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        Integer[] numArr;
        super.onViewCreated(view, bundle);
        initView(view);
        this.sp_fastid = (Spinner) view.findViewById(R.id.sp_fastid);
        this.sp_tid_filter = (Spinner) view.findViewById(R.id.sp_tid_filter);
        view.findViewById(R.id.get_fastid).setOnClickListener(this);
        view.findViewById(R.id.set_fastid).setOnClickListener(this);
        view.findViewById(R.id.set_tid_filter).setOnClickListener(this);
        this.showNeedList = (TextView) view.findViewById(R.id.showNeedList);
        this.powerGet = (Spinner) view.findViewById(R.id.powerGet);
        this.area_frequency = (Spinner) view.findViewById(R.id.area_frequency);
        this.sesionMode = (Spinner) view.findViewById(R.id.sesionMode);
        this.invMode = (Spinner) view.findViewById(R.id.invMode);
        this.save_inv_mode = (CheckBox) view.findViewById(R.id.save_inv_mode);
        ((CheckBox) view.findViewById(R.id.soundSwitch)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.uhf.setting.PoweFrequencyFragment.1
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                MyApp.ifOpenSound = z;
            }
        });
        ((CheckBox) view.findViewById(R.id.ASCIIorHex)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.uhf.setting.PoweFrequencyFragment.2
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                MyApp.ifASCII = z;
            }
        });
        ((CheckBox) view.findViewById(R.id.restricted_reading)).setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.uhf.setting.PoweFrequencyFragment.3
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                MyApp.isZhuYanCustomReading = z;
            }
        });
        this.stop_time = (EditText) view.findViewById(R.id.stop_time);
        view.findViewById(R.id.start_stop_time).setOnClickListener(this);
        view.findViewById(R.id.close_stop_time).setOnClickListener(this);
        view.findViewById(R.id.get_temp).setOnClickListener(this);
        view.findViewById(R.id.setPower).setOnClickListener(this);
        view.findViewById(R.id.getPower).setOnClickListener(this);
        view.findViewById(R.id.set_area_frequency).setOnClickListener(this);
        view.findViewById(R.id.get_area_frequency).setOnClickListener(this);
        LinearLayout linearLayout = (LinearLayout) view.findViewById(R.id.session_setting_title);
        Button button = (Button) view.findViewById(R.id.set_session_mode);
        button.setOnClickListener(this);
        Button button2 = (Button) view.findViewById(R.id.get_session_mode);
        button2.setOnClickListener(this);
        view.findViewById(R.id.set_frq_rang).setOnClickListener(this);
        view.findViewById(R.id.get_frq_rang).setOnClickListener(this);
        Button button3 = (Button) view.findViewById(R.id.set_inv_mode);
        button3.setOnClickListener(this);
        Button button4 = (Button) view.findViewById(R.id.get_inv_mode);
        button4.setOnClickListener(this);
        view.findViewById(R.id.getProtocol).setOnClickListener(this);
        view.findViewById(R.id.setProtocol).setOnClickListener(this);
        this.protocolType = (Spinner) view.findViewById(R.id.protocol);
        this.showtemp = (EditText) view.findViewById(R.id.showTemp);
        this.temp = (LinearLayout) view.findViewById(R.id.temp);
        this.inventory_time = (EditText) view.findViewById(R.id.inventory_time);
        this.sleep_time = (EditText) view.findViewById(R.id.sleep_time);
        this.poweroff_save = (CheckBox) view.findViewById(R.id.poweroff_save);
        view.findViewById(R.id.set_inventory_time).setOnClickListener(this);
        view.findViewById(R.id.get_inventory_time).setOnClickListener(this);
        this.sp_target = (Spinner) view.findViewById(R.id.target);
        this.sp_encode = (Spinner) view.findViewById(R.id.decode);
        view.findViewById(R.id.get_target_mode).setOnClickListener(this);
        view.findViewById(R.id.set_target_mode).setOnClickListener(this);
        view.findViewById(R.id.get_decode_mode).setOnClickListener(this);
        view.findViewById(R.id.set_decode_mode).setOnClickListener(this);
        this.iDataCustomGroupReadMode = (Spinner) view.findViewById(R.id.idata_group_read_mode);
        view.findViewById(R.id.set_idata_group_read_mode).setOnClickListener(this);
        view.findViewById(R.id.get_idata_group_read_mode).setOnClickListener(this);
        this.powerReadGet = (Spinner) view.findViewById(R.id.powerReadGet);
        this.powerWriteGet = (Spinner) view.findViewById(R.id.powerWriteGet);
        view.findViewById(R.id.setReadPower).setOnClickListener(this);
        view.findViewById(R.id.getReadPower).setOnClickListener(this);
        view.findViewById(R.id.setWritePower).setOnClickListener(this);
        view.findViewById(R.id.getWritePower).setOnClickListener(this);
        this.ifJ06 = MyApp.getMyApp().getUhfMangerImpl().ifJ06();
        if (!MyApp.ifSupportR2000Fun) {
            int iIntValue = Integer.valueOf(MyApp.getMyApp().getUhfMangerImpl().firmwareVerGet().substring(0, 1)).intValue();
            MLog.e("firmwareVersion = " + iIntValue);
            if (iIntValue < 2) {
                this.area_frequency.setAdapter((SpinnerAdapter) new ArrayAdapter((Context) Objects.requireNonNull(getActivity()), android.R.layout.simple_spinner_item, getResources().getStringArray(R.array.frequency_only_cn2_usa_l)));
            } else {
                this.area_frequency.setAdapter((SpinnerAdapter) new ArrayAdapter((Context) Objects.requireNonNull(getActivity()), android.R.layout.simple_spinner_item, getResources().getStringArray(R.array.frequency_only_cn2_usa)));
            }
            this.invMode.setAdapter((SpinnerAdapter) new ArrayAdapter(getActivity(), android.R.layout.simple_spinner_item, getResources().getStringArray(R.array.invMode_only_fast_auto)));
            button2.setVisibility(8);
            button.setVisibility(8);
            linearLayout.setVisibility(8);
        }
        if (UHFModuleType.SLR_MODULE == UHFManager.getType()) {
            view.findViewById(R.id.frq_param).setVisibility(0);
            ((View) this.invMode.getParent()).setVisibility(0);
            this.invMode.setAdapter((SpinnerAdapter) new ArrayAdapter((Context) Objects.requireNonNull(getActivity()), android.R.layout.simple_spinner_dropdown_item, getResources().getStringArray(R.array.r2000_invMode)));
            if (!MyApp.if5100Module) {
                button3.setVisibility(0);
                button4.setVisibility(0);
            } else {
                button3.setVisibility(8);
                button4.setVisibility(8);
            }
            this.save_inv_mode.setVisibility(8);
            if (MyApp.isZhuYanCustom && !MyApp.if5100Module) {
                this.save_inv_mode.setVisibility(0);
            }
        }
        if (UHFModuleType.RM_MODULE == UHFManager.getType()) {
            view.findViewById(R.id.frq_param).setVisibility(0);
            ((View) this.invMode.getParent()).setVisibility(0);
            view.findViewById(R.id.protocol_set_get).setVisibility(0);
            view.findViewById(R.id.protocolType).setVisibility(0);
            this.protocolType.setAdapter((SpinnerAdapter) new ArrayAdapter((Context) Objects.requireNonNull(getActivity()), android.R.layout.simple_spinner_dropdown_item, getResources().getStringArray(R.array.protocol_type)));
            this.invMode.setAdapter((SpinnerAdapter) new ArrayAdapter((Context) Objects.requireNonNull(getActivity()), android.R.layout.simple_spinner_dropdown_item, getResources().getStringArray(R.array.RM01_invMode)));
            this.save_inv_mode.setVisibility(8);
            button3.setVisibility(0);
            button4.setVisibility(0);
            view.findViewById(R.id.session_fun_layout).setVisibility(0);
        }
        if (UHFModuleType.SLR_MODULE == UHFManager.getType() && MyApp.if7100Module) {
            this.area_frequency.setAdapter((SpinnerAdapter) new ArrayAdapter((Context) Objects.requireNonNull(getActivity()), android.R.layout.simple_spinner_dropdown_item, getResources().getStringArray(R.array.frequency_7100)));
            view.findViewById(R.id.poweroff_save).setVisibility(8);
            button3.setVisibility(0);
            button4.setVisibility(0);
            ((View) this.invMode.getParent()).setVisibility(0);
            this.invMode.setAdapter((SpinnerAdapter) new ArrayAdapter((Context) Objects.requireNonNull(getActivity()), android.R.layout.simple_spinner_dropdown_item, getResources().getStringArray(R.array.e710_invMode)));
            view.findViewById(R.id.sleep_time_layout).setVisibility(8);
            view.findViewById(R.id.frq_param).setVisibility(0);
            view.findViewById(R.id.idata_group_read_mode_layout).setVisibility(0);
        }
        if (UHFModuleType.GX_MODULE == UHFManager.getType()) {
            view.findViewById(R.id.protocol_set_get).setVisibility(0);
            view.findViewById(R.id.protocolType).setVisibility(0);
            this.protocolType.setAdapter((SpinnerAdapter) new ArrayAdapter((Context) Objects.requireNonNull(getActivity()), android.R.layout.simple_spinner_dropdown_item, getResources().getStringArray(R.array.protocol_type_gx)));
            this.invMode.setAdapter((SpinnerAdapter) new ArrayAdapter((Context) Objects.requireNonNull(getActivity()), android.R.layout.simple_spinner_dropdown_item, getResources().getStringArray(R.array.invMode_gx)));
            view.findViewById(R.id.frq_param).setVisibility(8);
            this.temp.setVisibility(8);
        }
        int i = 26;
        int i2 = 31;
        int i3 = 5;
        if (MyApp.if5100Module) {
            view.findViewById(R.id.sleep_time_layout).setVisibility(8);
            view.findViewById(R.id.session_fun_layout).setVisibility(8);
            if (MyApp.powerChange) {
                numArr = new Integer[31];
                for (int i4 = 0; i4 <= 30; i4++) {
                    numArr[i4] = Integer.valueOf(i4);
                }
            } else {
                numArr = new Integer[26];
                while (i3 <= 30) {
                    numArr[i3 - 5] = Integer.valueOf(i3);
                    i3++;
                }
            }
        } else {
            if (!MyApp.powerChange) {
                if (this.ifJ06) {
                    i = 11;
                } else if (MyApp.ifSupportR2000Fun) {
                    i = 29;
                }
                view.findViewById(R.id.um7ExtraFun).setVisibility(this.ifJ06 ? 8 : 0);
                numArr = new Integer[i];
            } else {
                if (this.ifJ06) {
                    i2 = 11;
                } else if (MyApp.ifSupportR2000Fun) {
                    i2 = 34;
                }
                view.findViewById(R.id.um7ExtraFun).setVisibility(this.ifJ06 ? 8 : 0);
                numArr = new Integer[i2];
            }
            if (MyApp.ifRMModule) {
                numArr = new Integer[24];
                for (int i5 = 10; i5 <= 33; i5++) {
                    numArr[i5 - 10] = Integer.valueOf(i5);
                }
            } else if (MyApp.ifSupportR2000Fun) {
                if (MyApp.powerChange) {
                    for (int i6 = 0; i6 <= 33; i6++) {
                        numArr[i6] = Integer.valueOf(i6);
                    }
                } else {
                    while (i3 <= 33) {
                        numArr[i3 - 5] = Integer.valueOf(i3);
                        i3++;
                    }
                }
            } else if (this.ifJ06) {
                for (int i7 = 0; i7 <= 10; i7++) {
                    numArr[i7] = Integer.valueOf(i7);
                }
            } else {
                for (int i8 = 0; i8 <= 25; i8++) {
                    numArr[i8] = Integer.valueOf(i8);
                }
            }
        }
        ArrayAdapter arrayAdapter = new ArrayAdapter(getActivity(), android.R.layout.simple_spinner_item, numArr);
        arrayAdapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
        this.powerGet.setAdapter((SpinnerAdapter) arrayAdapter);
        this.powerWriteGet.setAdapter((SpinnerAdapter) arrayAdapter);
        this.powerReadGet.setAdapter((SpinnerAdapter) arrayAdapter);
        initPower();
        getAreaFrequency();
        if (MyApp.isZhuYanCustom) {
            view.findViewById(R.id.restricted_reading).setVisibility(0);
        }
    }

    private void initView(View view) {
        this.Et_times = (EditText) view.findViewById(R.id.ct_params).findViewById(R.id.Et_times);
        this.Et_num = (EditText) view.findViewById(R.id.ct_params).findViewById(R.id.Et_num);
        this.Et_work_time = (EditText) view.findViewById(R.id.ct_params).findViewById(R.id.Et_work_time);
        this.Et_sleep_time = (EditText) view.findViewById(R.id.ct_params).findViewById(R.id.Et_sleep_time);
        this.Et_tag_num = (EditText) view.findViewById(R.id.ct_params).findViewById(R.id.Et_tag_num);
        view.findViewById(R.id.ct_params).findViewById(R.id.Bt_set_params).setOnClickListener(this);
    }

    private boolean initPower() {
        int iPowerGet = MyApp.getMyApp().getUhfMangerImpl().powerGet();
        MLog.e(iPowerGet + "");
        if (iPowerGet < 0 || iPowerGet > 33) {
            return false;
        }
        if (MyApp.ifRMModule) {
            if (iPowerGet >= 10) {
                this.powerGet.setSelection(iPowerGet - 10);
                MLog.e("power = " + iPowerGet);
                return true;
            }
        } else {
            if (!MyApp.ifSupportR2000Fun) {
                if (this.ifJ06) {
                    this.powerGet.setSelection(iPowerGet);
                    return true;
                }
                if (iPowerGet > 25) {
                    iPowerGet = 25;
                }
                this.powerGet.setSelection(iPowerGet);
                return true;
            }
            if (iPowerGet >= 5) {
                this.powerGet.setSelection(iPowerGet - 5);
                MLog.e("power = " + iPowerGet);
                return true;
            }
        }
        return false;
    }

    private boolean initPower1() {
        int iPowerGet = MyApp.getMyApp().getUhfMangerImpl().powerGet();
        MLog.e(iPowerGet + "");
        if (iPowerGet < 0 || iPowerGet > 33) {
            return false;
        }
        if (MyApp.ifRMModule) {
            if (iPowerGet >= 10) {
                this.powerGet.setSelection(iPowerGet - 10);
                MLog.e("power = " + iPowerGet);
                return true;
            }
        } else if (MyApp.ifSupportR2000Fun) {
            if (MyApp.powerChange) {
                if (iPowerGet == 5) {
                    this.powerGet.setSelection(MMKV.defaultMMKV().decodeInt("setPower"));
                    return true;
                }
                if (iPowerGet > 5) {
                    this.powerGet.setSelection(iPowerGet);
                    return true;
                }
            } else if (iPowerGet >= 5) {
                if (iPowerGet == 33) {
                    this.powerGet.setSelection(MyApp.MaxPower - 5);
                } else {
                    this.powerGet.setSelection(iPowerGet - 8);
                }
                MLog.e("power = " + iPowerGet);
                return true;
            }
        } else {
            if (this.ifJ06) {
                this.powerGet.setSelection(iPowerGet);
                return true;
            }
            if (iPowerGet > 25) {
                iPowerGet = 25;
            }
            this.powerGet.setSelection(iPowerGet);
            return true;
        }
        return false;
    }

    private boolean getAreaFrequency() {
        int iFrequencyModeGetNotFixedFreq = MyApp.getMyApp().getUhfMangerImpl().frequencyModeGetNotFixedFreq();
        MLog.e("area_fq = " + iFrequencyModeGetNotFixedFreq);
        if (iFrequencyModeGetNotFixedFreq < 0) {
            return false;
        }
        if (MyApp.ifSupportR2000Fun && !MyApp.if7100Module && !MyApp.ifRMModule) {
            this.area_frequency.setSelection(iFrequencyModeGetNotFixedFreq);
        } else if (MyApp.if7100Module) {
            if (iFrequencyModeGetNotFixedFreq == 1) {
                this.area_frequency.setSelection(0);
            } else if (iFrequencyModeGetNotFixedFreq == 2) {
                this.area_frequency.setSelection(1);
            } else {
                if (iFrequencyModeGetNotFixedFreq != 3) {
                    return false;
                }
                this.area_frequency.setSelection(2);
            }
        } else if (MyApp.ifRMModule) {
            if (iFrequencyModeGetNotFixedFreq == 0) {
                this.area_frequency.setSelection(0);
            } else if (iFrequencyModeGetNotFixedFreq == 1) {
                this.area_frequency.setSelection(1);
            } else if (iFrequencyModeGetNotFixedFreq == 2) {
                this.area_frequency.setSelection(2);
            } else {
                if (iFrequencyModeGetNotFixedFreq != 3) {
                    return false;
                }
                this.area_frequency.setSelection(3);
            }
        } else if (iFrequencyModeGetNotFixedFreq == 1) {
            this.area_frequency.setSelection(0);
        } else if (iFrequencyModeGetNotFixedFreq == 3) {
            this.area_frequency.setSelection(1);
        } else {
            if (iFrequencyModeGetNotFixedFreq != 5) {
                return false;
            }
            this.area_frequency.setSelection(2);
        }
        return true;
    }

    private void setPower() {
        int iIntValue = ((Integer) this.powerGet.getSelectedItem()).intValue();
        MLog.e("value = " + iIntValue);
        boolean zPowerSet = MyApp.getMyApp().getUhfMangerImpl().powerSet(iIntValue);
        setResult(zPowerSet);
        if (zPowerSet && MyApp.saveSet) {
            MMKV.defaultMMKV().encode("power", iIntValue);
        }
    }

    private void setPower1() {
        boolean zPowerSet;
        int iIntValue = ((Integer) this.powerGet.getSelectedItem()).intValue();
        MLog.e("value = " + iIntValue);
        if (MyApp.powerChange) {
            if (iIntValue <= 5 && iIntValue >= 0) {
                MyApp.powerSize = iIntValue;
                MMKV.defaultMMKV().encode("setPower", MyApp.powerSize);
                iIntValue = 5;
            } else {
                MMKV.defaultMMKV().encode("setPower", iIntValue);
            }
        }
        if (iIntValue >= 30) {
            zPowerSet = MyApp.getMyApp().getUhfMangerImpl().powerSet(33);
            MyApp.MaxPower = iIntValue;
        } else {
            zPowerSet = MyApp.getMyApp().getUhfMangerImpl().powerSet(iIntValue + 3);
        }
        setResult(zPowerSet);
    }

    /* JADX WARN: Removed duplicated region for block: B:108:0x0216 A[PHI: r10
  0x0216: PHI (r10v84 int) = (r10v83 int), (r10v86 int) binds: [B:107:0x0214, B:101:0x0205] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Removed duplicated region for block: B:110:0x021a  */
    /* JADX WARN: Removed duplicated region for block: B:49:0x00f9  */
    @Override // android.view.View.OnClickListener
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void onClick(android.view.View r10) {
        /*
            Method dump skipped, instruction units count: 1412
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.uhf.setting.PoweFrequencyFragment.onClick(android.view.View):void");
    }

    private void setiDataCustomGroupReadMode() {
        int selectedItemPosition = this.iDataCustomGroupReadMode.getSelectedItemPosition();
        boolean groupReadMode = MyApp.getMyApp().getUhfMangerImpl().setGroupReadMode(selectedItemPosition);
        if (groupReadMode) {
            MMKV.defaultMMKV().encode("GroupReadMode", selectedItemPosition);
        }
        setResult(groupReadMode);
    }

    private void getiDataCustomGroupReadMode() {
        int groupReadMode = MyApp.getMyApp().getUhfMangerImpl().getGroupReadMode();
        if (groupReadMode > -1) {
            this.iDataCustomGroupReadMode.setSelection(groupReadMode);
            setResult(true);
        } else {
            setResult(false);
        }
    }

    private void setTarget() {
        setResult(MyApp.getMyApp().getUhfMangerImpl().setGen2Target(this.sp_target.getSelectedItemPosition()));
    }

    private void getTarget() {
        int gen2Target = MyApp.getMyApp().getUhfMangerImpl().getGen2Target();
        if (gen2Target > -1) {
            this.sp_target.setSelection(gen2Target);
        } else {
            setResult(false);
        }
    }

    private void getEncode() {
        int gen2Decode = MyApp.getMyApp().getUhfMangerImpl().getGen2Decode();
        if (gen2Decode > -1) {
            this.sp_encode.setSelection(gen2Decode);
        } else {
            setResult(false);
        }
    }

    private void setEncode() {
        setResult(MyApp.getMyApp().getUhfMangerImpl().setGen2Decode(this.sp_encode.getSelectedItemPosition()));
    }

    private void setWritePower() {
        int iIntValue = ((Integer) this.powerWriteGet.getSelectedItem()).intValue();
        MLog.e("value = " + iIntValue);
        int[] readWritePower = MyApp.getMyApp().getUhfMangerImpl().getReadWritePower();
        if (readWritePower == null) {
            setResult(false);
        } else {
            setResult(MyApp.getMyApp().getUhfMangerImpl().setReadWritePower(readWritePower[0], iIntValue));
        }
    }

    private void setReadPower() {
        int iIntValue = ((Integer) this.powerReadGet.getSelectedItem()).intValue();
        MLog.e("value = " + iIntValue);
        int[] readWritePower = MyApp.getMyApp().getUhfMangerImpl().getReadWritePower();
        if (readWritePower == null) {
            setResult(false);
        } else {
            setResult(MyApp.getMyApp().getUhfMangerImpl().setReadWritePower(iIntValue, readWritePower[1]));
        }
    }

    private boolean getReadPower() {
        int i;
        int[] readWritePower = MyApp.getMyApp().getUhfMangerImpl().getReadWritePower();
        if (readWritePower == null || (i = readWritePower[0]) < 0 || i > 33) {
            return false;
        }
        if (MyApp.ifRMModule) {
            if (i >= 10) {
                this.powerReadGet.setSelection(i - 10);
                MLog.e("power = " + i);
                return true;
            }
        } else {
            if (!MyApp.ifSupportR2000Fun) {
                if (this.ifJ06) {
                    this.powerReadGet.setSelection(i);
                    return true;
                }
                if (i > 25) {
                    i = 25;
                }
                this.powerReadGet.setSelection(i);
                return true;
            }
            if (i >= 5) {
                this.powerReadGet.setSelection(i - 5);
                MLog.e("power = " + i);
                return true;
            }
        }
        return false;
    }

    private boolean getWritePower() {
        int i;
        int[] readWritePower = MyApp.getMyApp().getUhfMangerImpl().getReadWritePower();
        if (readWritePower == null || (i = readWritePower[1]) < 0 || i > 33) {
            return false;
        }
        if (MyApp.ifRMModule) {
            if (i >= 10) {
                this.powerWriteGet.setSelection(i - 10);
                MLog.e("power = " + i);
                return true;
            }
        } else {
            if (!MyApp.ifSupportR2000Fun) {
                if (this.ifJ06) {
                    this.powerWriteGet.setSelection(i);
                    return true;
                }
                if (i > 25) {
                    i = 25;
                }
                this.powerWriteGet.setSelection(i);
                return true;
            }
            if (i >= 5) {
                this.powerWriteGet.setSelection(i - 5);
                MLog.e("power = " + i);
                return true;
            }
        }
        return false;
    }

    private void selectFrq() {
        this.getFrqRange = null;
        final int iFrequencyModeGetNotFixedFreq = MyApp.getMyApp().getUhfMangerImpl().frequencyModeGetNotFixedFreq();
        if (!MyApp.ifSupportR2000Fun) {
            this.getFrqRange = iFrequencyModeGetNotFixedFreq == 1 ? this.cn_920_210 : this.us_210;
        } else if (iFrequencyModeGetNotFixedFreq == 0) {
            this.getFrqRange = this.cn_840;
        } else if (iFrequencyModeGetNotFixedFreq == 1) {
            this.getFrqRange = this.cn_920;
        } else if (iFrequencyModeGetNotFixedFreq == 2) {
            this.getFrqRange = this.eu;
        } else if (iFrequencyModeGetNotFixedFreq == 3) {
            this.getFrqRange = this.us;
        }
        if (this.getFrqRange == null) {
            return;
        }
        this.hSet.clear();
        AlertDialog alertDialogCreate = new AlertDialog.Builder(getContext()).create();
        this.ad = alertDialogCreate;
        alertDialogCreate.setTitle(R.string.selected_fq_rang);
        GridView gridView = new GridView(getContext());
        gridView.setChoiceMode(2);
        gridView.setNumColumns(3);
        Integer[] numArr = new Integer[this.getFrqRange.length];
        int i = 0;
        while (true) {
            int[] iArr = this.getFrqRange;
            if (i < iArr.length) {
                numArr[i] = Integer.valueOf(iArr[i]);
                i++;
            } else {
                ArrayAdapter arrayAdapter = new ArrayAdapter(getContext(), android.R.layout.simple_list_item_single_choice, numArr);
                gridView.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: com.uhf.setting.PoweFrequencyFragment.4
                    @Override // android.widget.AdapterView.OnItemClickListener
                    public void onItemClick(AdapterView<?> adapterView, View view, int i2, long j) {
                        if (((CheckedTextView) view.findViewById(android.R.id.text1)).isChecked()) {
                            PoweFrequencyFragment.this.hSet.add(Integer.valueOf(i2));
                        } else {
                            PoweFrequencyFragment.this.hSet.remove(Integer.valueOf(i2));
                        }
                    }
                });
                gridView.setAdapter((ListAdapter) arrayAdapter);
                this.ad.setView(gridView);
                this.ad.setButton(-1, getString(R.string.determine), new DialogInterface.OnClickListener() { // from class: com.uhf.setting.PoweFrequencyFragment.5
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i2) {
                        int size = PoweFrequencyFragment.this.hSet.size();
                        int[] iArr2 = new int[size];
                        Iterator it = PoweFrequencyFragment.this.hSet.iterator();
                        int i3 = 0;
                        while (it.hasNext()) {
                            iArr2[i3] = PoweFrequencyFragment.this.getFrqRange[((Integer) it.next()).intValue()];
                            i3++;
                        }
                        PoweFrequencyFragment.this.setResult_New(MyApp.getMyApp().getUhfMangerImpl().frequenceRange_Set(0, size, iArr2, iFrequencyModeGetNotFixedFreq));
                    }
                });
                this.ad.setButton(-2, getString(R.string.cancel), new DialogInterface.OnClickListener() { // from class: com.uhf.setting.PoweFrequencyFragment.6
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i2) {
                        PoweFrequencyFragment.this.ad.dismiss();
                    }
                });
                this.ad.create();
                this.ad.show();
                return;
            }
        }
    }

    private void setResult(boolean z) {
        if (z) {
            MUtil.show(R.string.success);
        } else {
            MUtil.show(R.string.failed);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setResult_New(int i) {
        if (i == 1) {
            MUtil.show(R.string.success);
        } else {
            MUtil.show(R.string.failed);
        }
    }
}
