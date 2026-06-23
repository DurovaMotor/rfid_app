package com.uhf.uhfdemo;

import android.os.Bundle;
import android.os.SystemClock;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import com.uhf.event.BackResult;
import com.uhf.event.BaseFragment;
import com.uhf.event.GetRFIDThread;
import com.uhf.util.InventoryAdapter;
import com.uhf.util.MLog;
import com.uhf.util.MUtil;
import com.uhf.util.ThreadUtil;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public class InventoryFragment extends BaseFragment implements View.OnClickListener, BackResult {
    private long lastTime;
    private Button mClearBtn;
    private InventoryAdapter mInventoryAdapter;
    private Button mInventoryBtn;
    private ListView mListView;
    private TextView mReadNumbersText;
    private TextView mTagNumbersText;
    private TextView mUseTimesText;
    private long pauseTime;
    private String readNumber;
    private long startTime;
    private String tagNumber;
    private String takeTime;
    private long usTim;
    private Map<String, Integer> realDataMap = new HashMap();
    private List<String> typeList = new ArrayList();
    private List<String> tidList = new ArrayList();
    private List<String> epcList = new ArrayList();
    private Map<String, Integer> dataMap = new HashMap();
    private boolean ifSoundThreadAlive = true;
    private boolean ifHaveTag = false;
    private long postDataTime = 0;

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        return layoutInflater.inflate(R.layout.fragment_inventory, viewGroup, false);
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
        initView(view);
        initData();
    }

    private void initView(View view) {
        this.mInventoryBtn = (Button) view.findViewById(R.id.btn_inventory_all);
        this.mClearBtn = (Button) view.findViewById(R.id.btn_clear_all);
        this.mListView = (ListView) view.findViewById(R.id.tag_info_listview);
        this.mTagNumbersText = (TextView) view.findViewById(R.id.tagNumbers_all);
        this.mReadNumbersText = (TextView) view.findViewById(R.id.readNumbers_all);
        this.mUseTimesText = (TextView) view.findViewById(R.id.useTimes_all);
        this.mInventoryBtn.setOnClickListener(this);
        this.mClearBtn.setOnClickListener(this);
    }

    private void initData() {
        this.tagNumber = getString(R.string.tag_number) + ":";
        this.readNumber = getString(R.string.read_number) + ":";
        this.takeTime = getString(R.string.user_time) + ":";
        InventoryAdapter inventoryAdapter = new InventoryAdapter(getActivity(), this.realDataMap, this.typeList, this.tidList, this.epcList);
        this.mInventoryAdapter = inventoryAdapter;
        this.mListView.setAdapter((ListAdapter) inventoryAdapter);
        this.mInventoryBtn.setText(GetRFIDThread.getInstance().isIfPostMsg() ? R.string.stop_rfid : R.string.read_rfid);
        GetRFIDThread.getInstance().setBackResult(this);
        clearData();
    }

    private void startOrStopReadRFID() {
        boolean z = !GetRFIDThread.getInstance().isIfPostMsg();
        if (z) {
            MyApp.getMyApp().getUhfMangerImpl().inventoryISO6BAnd6CTag(false, 0, 0);
            this.startTime = System.currentTimeMillis() - this.pauseTime;
            this.ifSoundThreadAlive = true;
            playSound();
        } else {
            this.ifHaveTag = false;
            this.ifSoundThreadAlive = false;
            MyApp.getMyApp().getUhfMangerImpl().stopInventory();
        }
        GetRFIDThread.getInstance().setIfPostMsg(z);
        this.mInventoryBtn.setText(z ? R.string.stop_rfid : R.string.read_rfid);
    }

    private void clearData() {
        this.dataMap.clear();
        this.realDataMap.clear();
        this.tidList.clear();
        this.epcList.clear();
        this.typeList.clear();
        this.pauseTime = 0L;
        this.usTim = 0L;
        this.mUseTimesText.setText(this.takeTime);
        this.mTagNumbersText.setText(this.tagNumber);
        this.mReadNumbersText.setText(this.readNumber);
        this.mInventoryAdapter.notifyDataSetChanged();
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        switch (view.getId()) {
            case R.id.btn_clear_all /* 2131296376 */:
                if (GetRFIDThread.getInstance().isIfPostMsg()) {
                    MUtil.show(R.string.notice_clean_data);
                } else {
                    clearData();
                }
                break;
            case R.id.btn_inventory_all /* 2131296377 */:
                startOrStopReadRFID();
                break;
        }
    }

    @Override // com.uhf.event.BackResult
    public void postResult(String[] strArr) {
        this.postDataTime = SystemClock.elapsedRealtime();
        this.ifHaveTag = true;
        String str = strArr[0];
        String str2 = strArr[1];
        String str3 = strArr[2];
        Integer num = this.dataMap.get(str2);
        if (num == null) {
            this.dataMap.put(str2, 1);
            updateUI(str, str2, str3, 1);
        } else {
            this.dataMap.put(str2, Integer.valueOf(num.intValue() + 1));
            updateUI(str, str2, str3, num.intValue() + 1);
        }
    }

    @Override // com.uhf.event.BackResult
    public void postInventoryRate(final long j) {
        if (getActivity() == null) {
            return;
        }
        getActivity().runOnUiThread(new Runnable() { // from class: com.uhf.uhfdemo.InventoryFragment.1
            @Override // java.lang.Runnable
            public void run() {
                InventoryFragment.this.mReadNumbersText.setText(j + InventoryFragment.this.readNumber);
            }
        });
    }

    @Override // com.uhf.event.OnKeyDownListener
    public void onKeyDown(int i, KeyEvent keyEvent) {
        MLog.e("keyCode =" + i);
        if (i == 138 || i == 134 || i == 191 || i == 183 || i == 190) {
            startOrStopReadRFID();
        }
    }

    private void updateUI(final String str, final String str2, final String str3, final int i) {
        ((FragmentActivity) Objects.requireNonNull(getActivity())).runOnUiThread(new Runnable() { // from class: com.uhf.uhfdemo.InventoryFragment.2
            @Override // java.lang.Runnable
            public void run() {
                if (i > 1) {
                    InventoryFragment.this.realDataMap.put(str2, Integer.valueOf(i));
                } else {
                    InventoryFragment.this.realDataMap.put(str2, 1);
                    InventoryFragment.this.tidList.add(str2);
                    InventoryFragment.this.typeList.add(str);
                    InventoryFragment.this.epcList.add(str3);
                }
                long jCurrentTimeMillis = System.currentTimeMillis();
                InventoryFragment inventoryFragment = InventoryFragment.this;
                inventoryFragment.pauseTime = inventoryFragment.usTim = jCurrentTimeMillis - inventoryFragment.startTime;
                InventoryFragment.this.mUseTimesText.setText(InventoryFragment.this.takeTime + InventoryFragment.this.usTim);
                InventoryFragment.this.mTagNumbersText.setText(InventoryFragment.this.tagNumber + InventoryFragment.this.realDataMap.size());
                InventoryFragment.this.mInventoryAdapter.notifyDataSetChanged();
            }
        });
    }

    private void playSound() {
        ThreadUtil.getInstance().getExService().execute(new Runnable() { // from class: com.uhf.uhfdemo.InventoryFragment.3
            @Override // java.lang.Runnable
            public void run() {
                while (MyApp.ifOpenSound && InventoryFragment.this.ifSoundThreadAlive) {
                    if (InventoryFragment.this.ifHaveTag) {
                        InventoryFragment.this.lastTime = SystemClock.elapsedRealtime();
                        if (InventoryFragment.this.lastTime != 0 && InventoryFragment.this.lastTime - InventoryFragment.this.postDataTime > 600) {
                            InventoryFragment.this.ifHaveTag = false;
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

    @Override // androidx.fragment.app.Fragment
    public void onHiddenChanged(boolean z) {
        super.onHiddenChanged(z);
        if (z) {
            return;
        }
        GetRFIDThread.getInstance().setBackResult(this);
    }
}
