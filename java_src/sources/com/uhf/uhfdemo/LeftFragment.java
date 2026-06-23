package com.uhf.uhfdemo;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.Handler;
import android.os.PowerManager;
import android.os.SystemClock;
import android.util.Log;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.TextView;
import androidx.core.view.InputDeviceCompat;
import androidx.fragment.app.FragmentActivity;
import com.uhf.base.UHFManager;
import com.uhf.base.UHFModuleType;
import com.uhf.event.BackResult;
import com.uhf.event.BaseFragment;
import com.uhf.event.GetRFIDThread;
import com.uhf.event.OnKeyListener;
import com.uhf.event.OnLowPower;
import com.uhf.util.DataAdapter;
import com.uhf.util.DataConversionUtils;
import com.uhf.util.ExcelUtil;
import com.uhf.util.MLog;
import com.uhf.util.MUtil;
import com.uhf.util.ThreadUtil;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Timer;
import java.util.TimerTask;

/* JADX INFO: loaded from: classes.dex */
public class LeftFragment extends BaseFragment implements View.OnClickListener, BackResult, AdapterView.OnItemSelectedListener, OnKeyListener, OnLowPower {
    private Button btn_power;
    private TextView epcShow;
    private View epc_rfu_show_divd_Line;
    private View epc_tid_show_divd_Line;
    private View epc_usr_show_divd_Line;
    private EditText et_power;
    private TextView export;
    private LinearLayout invDataSet;
    private Spinner invtDataTypeSet;
    long keyTime;
    private long lastTime;
    private DataAdapter mListAdapter;
    private Timer mVolumeTimer;
    private Timer mVolumeTimer2;
    private long pauseTime;
    private String readNumber;
    private TextView readNumbers;
    private TextView read_RFID;
    private TextView rfuShow;
    private long startTime;
    Runnable stop_time_task;
    private String tagNumber;
    private TextView tagNumbers;
    private String takeTime;
    Runnable task;
    private TextView tempShow;
    private TextView tidShow;
    private long usTim;
    private TextView useTimes;
    private TextView usrShow;
    PowerManager.WakeLock wakeLock;
    private Handler handler = new Handler();
    boolean ifOpenFan = false;
    private Map<String, Integer> dataMap = new HashMap();
    private long postDataTime = 0;
    int Temp = 0;
    boolean isDown = true;
    private Map<String, Integer> realDataMap = new HashMap();
    private List<String> realKeyList = new ArrayList();
    private List<String> tidList = new ArrayList();
    private List<String> usrList = new ArrayList();
    private List<String> rfuList = new ArrayList();
    private List<String> rssiList = new ArrayList();
    private List<String> gtinList = new ArrayList();
    private boolean ifSoundThreadAlive = true;
    private boolean ifHaveTag = false;

    @Override // android.widget.AdapterView.OnItemSelectedListener
    public void onNothingSelected(AdapterView<?> adapterView) {
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        this.tagNumber = getString(R.string.tag_number) + ":";
        this.readNumber = getString(R.string.read_number) + ":";
        this.takeTime = getString(R.string.user_time) + ":";
        return layoutInflater.inflate(R.layout.fragment_left, viewGroup, false);
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
        initView(view);
    }

    private void initView(View view) {
        this.btn_power = (Button) view.findViewById(R.id.btn_power);
        this.et_power = (EditText) view.findViewById(R.id.et_power);
        this.btn_power.setOnClickListener(new View.OnClickListener() { // from class: com.uhf.uhfdemo.LeftFragment.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                MyApp.getMyApp().getUhfMangerImpl().powerTransmitted(Integer.parseInt(LeftFragment.this.et_power.getText().toString()));
            }
        });
        this.read_RFID = (TextView) view.findViewById(R.id.read_RFID);
        view.findViewById(R.id.clear_Data).setOnClickListener(this);
        ListView listView = (ListView) view.findViewById(R.id.specific_Msg);
        this.tagNumbers = (TextView) view.findViewById(R.id.tagNumbers);
        this.readNumbers = (TextView) view.findViewById(R.id.readNumbers);
        this.useTimes = (TextView) view.findViewById(R.id.useTimes);
        TextView textView = (TextView) view.findViewById(R.id.export);
        this.export = textView;
        textView.setOnClickListener(this);
        this.epcShow = (TextView) view.findViewById(R.id.epcShow);
        this.tidShow = (TextView) view.findViewById(R.id.tidShow);
        this.usrShow = (TextView) view.findViewById(R.id.usrShow);
        this.rfuShow = (TextView) view.findViewById(R.id.rfuShow);
        this.tempShow = (TextView) view.findViewById(R.id.temp);
        this.epc_tid_show_divd_Line = view.findViewById(R.id.epc_tid_show_divd_Line);
        this.epc_usr_show_divd_Line = view.findViewById(R.id.epc_usr_show_divd_Line);
        this.epc_rfu_show_divd_Line = view.findViewById(R.id.epc_rfu_show_divd_Line);
        this.invDataSet = (LinearLayout) view.findViewById(R.id.invDataSet);
        this.invtDataTypeSet = (Spinner) view.findViewById(R.id.invModSet);
        refreshUI();
        this.invtDataTypeSet.setOnItemSelectedListener(this);
        if (MyApp.currentInvtDataType > -1) {
            SystemClock.sleep(1000L);
            refreshTagDataTypeShow(MyApp.currentInvtDataType);
            this.invtDataTypeSet.setSelection(MyApp.currentInvtDataType);
        }
        this.read_RFID.setOnClickListener(this);
        this.read_RFID.setText(GetRFIDThread.getInstance().isIfPostMsg() ? R.string.stop_rfid : R.string.read_rfid);
        DataAdapter dataAdapter = new DataAdapter(getActivity(), this.realDataMap, this.realKeyList, this.tidList, this.usrList, this.rfuList, this.rssiList, this.gtinList);
        this.mListAdapter = dataAdapter;
        listView.setAdapter((ListAdapter) dataAdapter);
        GetRFIDThread.getInstance().setBackResult(this);
        if (MyApp.protocolType == 1) {
            this.epcShow.setText(getString(R.string.epc_code));
            return;
        }
        if (MyApp.protocolType == 2) {
            this.epcShow.setText(getString(R.string.code_area));
            return;
        }
        if (MyApp.protocolType == 3) {
            this.epcShow.setText(getString(R.string.tid_code));
            this.tidShow.setText(getString(R.string.usr_code));
        } else if (MyApp.protocolType == 4) {
            this.epcShow.setText(getString(R.string.code_area));
            this.tidShow.setText(getString(R.string.info_area));
        }
    }

    @Override // com.uhf.event.BaseFragment
    public void refreshUI() {
        super.refreshUI();
        if (MyApp.getMyApp().getUhfMangerImpl().ifJ06() || !MyApp.ifSupportR2000Fun || MyApp.if5100Module) {
            this.invDataSet.setVisibility(8);
            return;
        }
        if (MyApp.ifRMModule) {
            this.invDataSet.setVisibility(0);
            this.invtDataTypeSet.setAdapter((SpinnerAdapter) new ArrayAdapter((Context) Objects.requireNonNull(getActivity()), android.R.layout.simple_spinner_dropdown_item, getResources().getStringArray(R.array.readTagType_7100)));
            if (MyApp.protocolType == 2) {
                this.invDataSet.setVisibility(8);
                MyApp.currentInvtDataType = 0;
                return;
            }
            return;
        }
        if (UHFModuleType.SLR_MODULE == UHFManager.getType()) {
            this.invtDataTypeSet.setAdapter((SpinnerAdapter) new ArrayAdapter((Context) Objects.requireNonNull(getActivity()), android.R.layout.simple_spinner_dropdown_item, getResources().getStringArray(R.array.readTagType_7100)));
            return;
        }
        if (UHFModuleType.GX_MODULE == UHFManager.getType()) {
            this.invDataSet.setVisibility(0);
            if (MyApp.protocolType == 3) {
                this.invtDataTypeSet.setAdapter((SpinnerAdapter) new ArrayAdapter((Context) Objects.requireNonNull(getActivity()), android.R.layout.simple_spinner_dropdown_item, getResources().getStringArray(R.array.readTagType_gx_6b)));
                return;
            } else {
                if (MyApp.protocolType == 4) {
                    this.invtDataTypeSet.setAdapter((SpinnerAdapter) new ArrayAdapter((Context) Objects.requireNonNull(getActivity()), android.R.layout.simple_spinner_dropdown_item, getResources().getStringArray(R.array.readTagType_gx_gjb)));
                    return;
                }
                return;
            }
        }
        this.invDataSet.setVisibility(0);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) throws Throwable {
        int id = view.getId();
        if (id == R.id.clear_Data) {
            if (GetRFIDThread.getInstance().isIfPostMsg()) {
                MUtil.show(R.string.notice_clean_data);
                return;
            } else {
                clearData();
                return;
            }
        }
        if (id != R.id.export) {
            if (id != R.id.read_RFID) {
                return;
            }
            startOrStopRFID();
        } else if (GetRFIDThread.getInstance().isIfPostMsg()) {
            MUtil.show(R.string.notice_export_data);
        } else {
            exportData();
        }
    }

    private void clearData() {
        this.dataMap.clear();
        this.realDataMap.clear();
        this.realKeyList.clear();
        this.tidList.clear();
        this.usrList.clear();
        this.rfuList.clear();
        this.rssiList.clear();
        this.pauseTime = 0L;
        this.usTim = 0L;
        this.useTimes.setText(this.takeTime);
        this.tagNumbers.setText(this.tagNumber);
        this.readNumbers.setText(this.readNumber);
        this.mListAdapter.notifyDataSetChanged();
    }

    public void startOrStopRFID() {
        boolean z = !GetRFIDThread.getInstance().isIfPostMsg();
        if (z && MyApp.isLowPower) {
            MUtil.show(getString(R.string.low_power));
            return;
        }
        this.invtDataTypeSet.setEnabled(!z);
        if (z) {
            if (UHFModuleType.SLR_MODULE == UHFManager.getType() && MyApp.if5100Module) {
                MyApp.getMyApp().getUhfMangerImpl().slrInventoryModeSet(0);
            }
            MyApp.getMyApp().getUhfMangerImpl().startInventoryTag();
            this.startTime = System.currentTimeMillis() - this.pauseTime;
            this.ifSoundThreadAlive = true;
            playSound();
            if (MyApp.ifRMModule && UHFModuleType.RM_MODULE == UHFManager.getType()) {
                Handler handler = this.handler;
                Runnable runnable = new Runnable() { // from class: com.uhf.uhfdemo.LeftFragment.2
                    @Override // java.lang.Runnable
                    public void run() {
                        if (LeftFragment.this.Temp > 55) {
                            if (!LeftFragment.this.ifOpenFan) {
                                MyApp.getMyApp().getUhfMangerImpl().openFan();
                                LeftFragment.this.ifOpenFan = true;
                            }
                        } else if (LeftFragment.this.Temp < 55 && LeftFragment.this.ifOpenFan) {
                            MyApp.getMyApp().getUhfMangerImpl().closeFan();
                            LeftFragment.this.ifOpenFan = false;
                        }
                        LeftFragment.this.handler.postDelayed(this, 5000L);
                    }
                };
                this.task = runnable;
                handler.postDelayed(runnable, 5000L);
            }
            if (MyApp.ifAutoStopLabel && MyApp.stopLabelTime != -1) {
                Handler handler2 = this.handler;
                Runnable runnable2 = new Runnable() { // from class: com.uhf.uhfdemo.LeftFragment.3
                    @Override // java.lang.Runnable
                    public void run() {
                        LeftFragment.this.read_RFID.performClick();
                    }
                };
                this.stop_time_task = runnable2;
                handler2.postDelayed(runnable2, MyApp.stopLabelTime);
            }
            reducingPowerDissipation(true);
        } else {
            this.ifHaveTag = false;
            this.ifSoundThreadAlive = false;
            Boolean.valueOf(MyApp.getMyApp().getUhfMangerImpl().stopInventory());
            if (MyApp.ifRMModule && UHFModuleType.RM_MODULE == UHFManager.getType() && this.task != null) {
                if (this.ifOpenFan) {
                    MyApp.getMyApp().getUhfMangerImpl().closeFan();
                    this.ifOpenFan = false;
                }
                this.handler.removeCallbacks(this.task);
            }
            Runnable runnable3 = this.stop_time_task;
            if (runnable3 != null) {
                this.handler.removeCallbacks(runnable3);
            }
            reducingPowerDissipation(false);
        }
        GetRFIDThread.getInstance().setIfPostMsg(z);
        this.read_RFID.setText(z ? R.string.stop_rfid : R.string.read_rfid);
    }

    @Override // com.uhf.event.BackResult
    public void postResult(String[] strArr) {
        this.postDataTime = SystemClock.elapsedRealtime();
        this.ifHaveTag = true;
        String strSubstring = strArr[0];
        String strSubstring2 = strArr[0];
        String strSubstring3 = strArr[0];
        String strValueOf = strArr[2];
        if (MyApp.ifRMModule) {
            if (this.Temp != Integer.parseInt(strArr[3])) {
                this.Temp = Integer.parseInt(strArr[3]);
            }
            Log.e("TAG", "postResult: " + this.Temp);
        }
        if (MyApp.currentInvtDataType == 3) {
            strSubstring2 = strArr[0];
        } else if (MyApp.currentInvtDataType == 4) {
            strSubstring = strArr[0].substring(0, 24);
            strSubstring2 = strArr[0].substring(24);
        } else if (MyApp.currentInvtDataType == 5) {
            strSubstring = strArr[0].substring(0, 24);
            strSubstring3 = strArr[0].substring(24, strArr[0].length() - 2);
        } else if (MyApp.currentInvtDataType == 6) {
            strSubstring3 = strArr[0];
        }
        String strConvertHexToString = strArr[1];
        if (MyApp.ifASCII) {
            strSubstring = convertHexToString(strSubstring);
            strConvertHexToString = convertHexToString(strConvertHexToString);
            strSubstring2 = convertHexToString(strSubstring2);
            strSubstring3 = convertHexToString(strSubstring3);
        }
        if (UHFManager.getType() == UHFModuleType.UM_MODULE || UHFManager.getType() == UHFModuleType.RM_MODULE) {
            strValueOf = String.valueOf(((((Integer.parseInt(strValueOf.substring(0, 2), 16) + InputDeviceCompat.SOURCE_ANY) + 1) * 256) + (Integer.parseInt(strValueOf.substring(2, 4), 16) + InputDeviceCompat.SOURCE_ANY)) / 10);
        }
        String str = (MyApp.currentInvtDataType == 1 || MyApp.currentInvtDataType == 2 || MyApp.currentInvtDataType == 4 || MyApp.currentInvtDataType == 5) ? strSubstring : strConvertHexToString;
        Integer num = this.dataMap.get(str);
        if (num == null) {
            this.dataMap.put(str, 1);
            updateUI(strConvertHexToString, strSubstring, strSubstring2, strSubstring3, strValueOf, 1);
        } else {
            int iIntValue = num.intValue() + 1;
            this.dataMap.put(str, Integer.valueOf(iIntValue));
            updateUI(strConvertHexToString, strSubstring, strSubstring2, strSubstring3, strValueOf, iIntValue);
        }
    }

    @Override // com.uhf.event.BackResult
    public void postInventoryRate(final long j) {
        if (getActivity() == null) {
            return;
        }
        getActivity().runOnUiThread(new Runnable() { // from class: com.uhf.uhfdemo.LeftFragment.4
            @Override // java.lang.Runnable
            public void run() {
                LeftFragment.this.readNumbers.setText(j + LeftFragment.this.readNumber);
            }
        });
    }

    @Override // com.uhf.event.OnKeyDownListener
    public void onKeyDown(int i, KeyEvent keyEvent) {
        MLog.e("KeyDown keyCode =" + i);
        if (i == 138 || i == 134 || i == 191 || i == 183 || i == 190) {
            startOrStopRFID();
        } else if (i == 189 && this.isDown && MyApp.getMyApp().getiScanInterface() != null) {
            MyApp.getMyApp().getiScanInterface().scan_start();
            this.isDown = false;
        }
    }

    @Override // com.uhf.event.OnKeyListener
    public void onKeyUp(int i, KeyEvent keyEvent) {
        MLog.e("KeyUp keyCode =" + i);
        if (i != 189 || MyApp.getMyApp().getiScanInterface() == null) {
            return;
        }
        MyApp.getMyApp().getiScanInterface().scan_stop();
        this.isDown = true;
    }

    private void updateUI(final String str, final String str2, final String str3, final String str4, final String str5, final int i) {
        if (isAdded()) {
            ((FragmentActivity) Objects.requireNonNull(getActivity())).runOnUiThread(new Runnable() { // from class: com.uhf.uhfdemo.LeftFragment.5
                @Override // java.lang.Runnable
                public void run() {
                    String str6 = (MyApp.currentInvtDataType == 1 || MyApp.currentInvtDataType == 2 || MyApp.currentInvtDataType == 4 || MyApp.currentInvtDataType == 5) ? str2 : str;
                    if (i > 1) {
                        LeftFragment.this.realDataMap.put(str6, Integer.valueOf(i));
                        LeftFragment.this.rssiList.set(LeftFragment.this.realKeyList.indexOf(str6), str5);
                    } else {
                        LeftFragment.this.realDataMap.put(str6, 1);
                        LeftFragment.this.realKeyList.add(str6);
                        LeftFragment.this.tidList.add(MyApp.currentInvtDataType <= 0 ? str2 : str);
                        LeftFragment.this.usrList.add(str3);
                        LeftFragment.this.rfuList.add(str4);
                        LeftFragment.this.rssiList.add(str5);
                        if (MyApp.isShangHaiTaoPinCustom) {
                            LeftFragment.this.gtinList.add(DataConversionUtils.Decode(str));
                        } else {
                            LeftFragment.this.gtinList.add(null);
                        }
                        MLog.e("tid = " + str2 + " epc = " + str + " usr = " + str3 + " rfu = " + str4);
                    }
                    long jCurrentTimeMillis = System.currentTimeMillis();
                    LeftFragment leftFragment = LeftFragment.this;
                    leftFragment.pauseTime = leftFragment.usTim = jCurrentTimeMillis - leftFragment.startTime;
                    LeftFragment.this.useTimes.setText(LeftFragment.this.takeTime + LeftFragment.this.usTim);
                    LeftFragment.this.tagNumbers.setText(LeftFragment.this.tagNumber + LeftFragment.this.realDataMap.size());
                    LeftFragment.this.mListAdapter.notifyDataSetChanged();
                    System.currentTimeMillis();
                    long unused = LeftFragment.this.lastTime;
                }
            });
        }
    }

    private void setVolumeTimer() {
        this.mVolumeTimer = new Timer();
        this.mVolumeTimer.schedule(new TimerTask() { // from class: com.uhf.uhfdemo.LeftFragment.6
            @Override // java.util.TimerTask, java.lang.Runnable
            public void run() {
                MyApp.getMyApp().setVolume(0.2f);
                LeftFragment.this.mVolumeTimer.cancel();
            }
        }, 300000);
        this.mVolumeTimer2 = new Timer();
        this.mVolumeTimer2.schedule(new TimerTask() { // from class: com.uhf.uhfdemo.LeftFragment.7
            @Override // java.util.TimerTask, java.lang.Runnable
            public void run() {
                MyApp.getMyApp().setVolume(0.1f);
                LeftFragment.this.mVolumeTimer2.cancel();
            }
        }, 600000);
    }

    private void cancelVolumeTimer() {
        Timer timer = this.mVolumeTimer;
        if (timer != null) {
            timer.cancel();
            this.mVolumeTimer = null;
        }
        Timer timer2 = this.mVolumeTimer2;
        if (timer2 != null) {
            timer2.cancel();
            this.mVolumeTimer2 = null;
        }
        MyApp.getMyApp().setVolume(1.0f);
    }

    private void playSound() {
        ThreadUtil.getInstance().getExService().execute(new Runnable() { // from class: com.uhf.uhfdemo.LeftFragment.8
            @Override // java.lang.Runnable
            public void run() {
                while (MyApp.ifOpenSound && LeftFragment.this.ifSoundThreadAlive) {
                    if (LeftFragment.this.ifHaveTag) {
                        LeftFragment.this.lastTime = SystemClock.elapsedRealtime();
                        if (LeftFragment.this.lastTime != 0 && LeftFragment.this.lastTime - LeftFragment.this.postDataTime > 600) {
                            LeftFragment.this.ifHaveTag = false;
                        } else {
                            MyApp.getMyApp().playSound();
                            SystemClock.sleep(600L);
                        }
                    }
                }
            }
        });
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroy() {
        super.onDestroy();
        this.ifHaveTag = false;
        this.ifSoundThreadAlive = false;
    }

    private void refreshTagDataTypeShow(int i) {
        clearData();
        this.epcShow.setVisibility(i == 1 ? 8 : 0);
        this.tidShow.setVisibility((i == 0 || i == 3 || i == 6) ? 8 : 0);
        this.usrShow.setVisibility((i == 3 || i == 4) ? 0 : 8);
        this.rfuShow.setVisibility((i == 5 || i == 6) ? 0 : 8);
        this.epc_tid_show_divd_Line.setVisibility((i == 0 || i == 3 || i == 6) ? 8 : 0);
        this.epc_usr_show_divd_Line.setVisibility((i == 3 || i == 4) ? 0 : 8);
        this.epc_rfu_show_divd_Line.setVisibility((i == 5 || i == 6) ? 0 : 8);
    }

    @Override // android.widget.AdapterView.OnItemSelectedListener
    public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
        if (MyApp.ifFirst) {
            MyApp.ifFirst = false;
            return;
        }
        MyApp.currentInvtDataType = i;
        this.mListAdapter.setMode(i);
        refreshTagDataTypeShow(i);
        if (UHFModuleType.GX_MODULE != UHFManager.getType()) {
            switch (i) {
                case 0:
                    i = 0;
                    break;
                case 1:
                case 2:
                    i = 1;
                    break;
                case 3:
                    i = 2;
                    break;
                case 4:
                    i = 3;
                    break;
                case 5:
                    i = 4;
                    break;
                case 6:
                    i = 5;
                    break;
            }
            if (i == 2 || i == 3) {
                MLog.e("position= " + i + " readTagModeSet = " + MyApp.getMyApp().getUhfMangerImpl().readTagModeSet(i, 0, 24, 0));
                return;
            }
            if (i == 1) {
                MyApp.getMyApp().getUhfMangerImpl().readTagModeSet(i, 0, 6, 0);
                return;
            }
            if (i == 5) {
                MyApp.getMyApp().getUhfMangerImpl().readTagModeSet(i, 4, 1, 0);
                return;
            }
            MLog.e("position= " + i + " readTagModeSet = " + MyApp.getMyApp().getUhfMangerImpl().readTagModeSet(i, 0, 0, 0));
            return;
        }
        if (MyApp.protocolType == 3) {
            if (i == 0) {
                i = 0;
            } else if (i == 1) {
                i = 2;
            } else if (i == 2) {
                i = 1;
            }
            MyApp.getMyApp().getUhfMangerImpl().readTagModeSet(i, 0, 0, 0);
            return;
        }
        if (MyApp.protocolType == 4) {
            MyApp.getMyApp().getUhfMangerImpl().readTagModeSet(i, 0, 0, 0);
            this.mListAdapter.setMode(i == 0 ? 0 : 2);
            refreshTagDataTypeShow(i != 0 ? 2 : 0);
            return;
        }
        if (MyApp.protocolType == 1) {
            switch (i) {
                case 0:
                    i = 0;
                    break;
                case 1:
                case 2:
                    i = 1;
                    break;
                case 3:
                    i = 2;
                    break;
                case 4:
                    i = 3;
                    break;
                case 5:
                    i = 4;
                    break;
                case 6:
                    i = 5;
                    break;
            }
            if (i == 2 || i == 3) {
                MLog.e("position= " + i + " readTagModeSet = " + MyApp.getMyApp().getUhfMangerImpl().readTagModeSet(i, 0, 24, 0));
                return;
            }
            if (i == 1) {
                MyApp.getMyApp().getUhfMangerImpl().readTagModeSet(i, 0, 6, 0);
                return;
            }
            if (i == 5) {
                MyApp.getMyApp().getUhfMangerImpl().readTagModeSet(i, 4, 1, 0);
                return;
            }
            MLog.e("position= " + i + " readTagModeSet = " + MyApp.getMyApp().getUhfMangerImpl().readTagModeSet(i, 0, 0, 0));
        }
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

    private void exportData() throws Throwable {
        ArrayList arrayList = new ArrayList();
        String str = "UHFDemo_" + new SimpleDateFormat("yyyyMMdd_HH_mm_ss").format(new Date()) + ".xls";
        switch (MyApp.currentInvtDataType) {
            case 0:
                if (this.realKeyList.size() != 0) {
                    arrayList.add(this.realKeyList);
                    ExcelUtil.initExcel(str, getString(R.string.export), new String[]{getString(R.string.epc_code)});
                    ExcelUtil.writeObjListToExcel(arrayList, str, getContext());
                    break;
                }
                break;
            case 1:
                if (this.realKeyList.size() != 0) {
                    String[] strArr = {getString(R.string.tid_code)};
                    arrayList.add(this.realKeyList);
                    ExcelUtil.initExcel(str, getString(R.string.export), strArr);
                    ExcelUtil.writeObjListToExcel(arrayList, str, getContext());
                    break;
                }
                break;
            case 2:
                if (this.realKeyList.size() != 0 && this.tidList.size() != 0) {
                    String[] strArr2 = {getString(R.string.epc_code), getString(R.string.tid_code)};
                    arrayList.add(this.tidList);
                    arrayList.add(this.realKeyList);
                    ExcelUtil.initExcel(str, getString(R.string.export), strArr2);
                    ExcelUtil.writeObjListToExcel(arrayList, str, getContext());
                    break;
                }
                break;
            case 3:
                if (this.realKeyList.size() != 0 && this.usrList.size() != 0) {
                    String[] strArr3 = {getString(R.string.epc_code), getString(R.string.usr_code)};
                    arrayList.add(this.realKeyList);
                    arrayList.add(this.usrList);
                    ExcelUtil.initExcel(str, getString(R.string.export), strArr3);
                    ExcelUtil.writeObjListToExcel(arrayList, str, getContext());
                    break;
                }
                break;
            case 4:
                if (this.realKeyList.size() != 0 && this.usrList.size() != 0 && this.tidList.size() != 0) {
                    String[] strArr4 = {getString(R.string.epc_code), getString(R.string.tid_code), getString(R.string.usr_code)};
                    arrayList.add(this.tidList);
                    arrayList.add(this.realKeyList);
                    arrayList.add(this.usrList);
                    ExcelUtil.initExcel(str, getString(R.string.export), strArr4);
                    ExcelUtil.writeObjListToExcel(arrayList, str, getContext());
                    break;
                }
                break;
            case 5:
                if (this.realKeyList.size() != 0 && this.rfuList.size() != 0 && this.tidList.size() != 0) {
                    String[] strArr5 = {getString(R.string.epc_code), getString(R.string.tid_code), getString(R.string.rfu_code)};
                    arrayList.add(this.tidList);
                    arrayList.add(this.realKeyList);
                    arrayList.add(this.rfuList);
                    ExcelUtil.initExcel(str, getString(R.string.export), strArr5);
                    ExcelUtil.writeObjListToExcel(arrayList, str, getContext());
                    break;
                }
                break;
            case 6:
                if (this.realKeyList.size() != 0 && this.rfuList.size() != 0) {
                    String[] strArr6 = {getString(R.string.epc_code), getString(R.string.rfu_code)};
                    arrayList.add(this.realKeyList);
                    arrayList.add(this.rfuList);
                    ExcelUtil.initExcel(str, getString(R.string.export), strArr6);
                    ExcelUtil.writeObjListToExcel(arrayList, str, getContext());
                    break;
                }
                break;
        }
    }

    public void acquireWakeLock() {
        if (this.wakeLock == null) {
            PowerManager.WakeLock wakeLockNewWakeLock = ((PowerManager) ((FragmentActivity) Objects.requireNonNull(getActivity())).getSystemService("power")).newWakeLock(6, getClass().getCanonicalName());
            this.wakeLock = wakeLockNewWakeLock;
            wakeLockNewWakeLock.acquire();
        }
    }

    public void releaseWakeLock() {
        PowerManager.WakeLock wakeLock = this.wakeLock;
        if (wakeLock == null || !wakeLock.isHeld()) {
            return;
        }
        this.wakeLock.release();
        this.wakeLock = null;
    }

    private void reducingPowerDissipation(boolean z) {
        Intent intent = new Intent("android.intent.action.CONTINUCEUHF");
        intent.putExtra("ifStart", z);
        ((Context) Objects.requireNonNull(getContext())).sendBroadcast(intent);
    }

    @Override // com.uhf.event.OnLowPower
    public void chargeChange(boolean z) {
        if (z && GetRFIDThread.getInstance().isIfPostMsg()) {
            startOrStopRFID();
            ((FragmentActivity) Objects.requireNonNull(getActivity())).runOnUiThread(new Runnable() { // from class: com.uhf.uhfdemo.LeftFragment.9
                @Override // java.lang.Runnable
                public void run() {
                    MUtil.show(LeftFragment.this.getString(R.string.low_power));
                }
            });
        }
    }
}
