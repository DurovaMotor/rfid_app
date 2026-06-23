package com.uhf.uhfdemo;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.PowerManager;
import android.os.SystemClock;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.Log;
import android.view.KeyEvent;
import android.view.View;
import android.widget.ImageView;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.app.NotificationCompat;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;
import com.tencent.mmkv.MMKV;
import com.uhf.base.UHFManager;
import com.uhf.base.UHFModuleType;
import com.uhf.event.BaseFragment;
import com.uhf.event.GetRFIDThread;
import com.uhf.event.OnKeyDownListener;
import com.uhf.event.OnKeyListener;
import com.uhf.event.OnLowPower;
import com.uhf.util.MLog;
import com.uhf.util.MUtil;
import com.uhf.util.ThreadUtil;
import java.lang.ref.WeakReference;
import java.util.Timer;
import java.util.TimerTask;
import realid.rfidlib.EmshConstant;

/* JADX INFO: loaded from: classes.dex */
public class MainActivity extends AppCompatActivity {
    private Object currentFragment;
    private boolean ifPowerOn;
    private ImageView inventoryTag;
    private EmshStatusBroadcastReceiver mEmshStatusReceiver;
    private InventoryFragment mInventoryFragment;
    private LeftFragment mLeftFragment;
    private OnLowPower mOnLowPower;
    private RightFragment mRightFragment;
    private SearchFragment mSearchFragment;
    private FragmentManager manager;
    private MMKV mkv;
    public PowerCapacityBroadcastReceiver powerCapacity;
    private PowerStatusCheck powerStatusCheck;
    private Bundle savedInstanceState;
    private ImageView searchTag;
    private ImageView toLeft;
    private ImageView toRight;
    PowerManager.WakeLock wakeLock;
    private boolean ifCharge = false;
    private GetRFIDThread rfidThread = GetRFIDThread.getInstance();
    private Timer mTimer = null;
    private TimerTask mTimerTask = null;
    private boolean ifRequesetPermission = true;
    private int setPower = 33;
    private int currentPowerStatus = 0;
    private int currentPowerStatusT1U = 0;
    private final int requestPermissionCode = 10;
    private int[] pageId = {R.id.toLeft, R.id.toRight, R.id.searchTag, R.id.inventoryTag};
    private volatile long lastTime = 0;
    private String tag1 = "TAG1";
    private String tag2 = "TAG2";
    private String tag3 = "TAG3";
    private String tag4 = "TAG4";
    private int oldStatue = -1;

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        supportRequestWindowFeature(1);
        setContentView(R.layout.activity_main);
        this.savedInstanceState = bundle;
        if (Build.VERSION.SDK_INT > 22) {
            requestPermission();
        } else {
            init();
        }
    }

    private void init() {
        this.toLeft = (ImageView) findViewById(R.id.toLeft);
        this.toRight = (ImageView) findViewById(R.id.toRight);
        this.searchTag = (ImageView) findViewById(R.id.searchTag);
        this.inventoryTag = (ImageView) findViewById(R.id.inventoryTag);
        this.manager = getSupportFragmentManager();
        MUtil.showProgressDialog(getString(R.string.init_msg), this);
        this.rfidThread.start();
        ThreadUtil.getInstance().getExService().execute(new Runnable() { // from class: com.uhf.uhfdemo.MainActivity.1
            @Override // java.lang.Runnable
            public void run() {
                if (MyApp.getMyApp().getUhfMangerImpl().getDeviceInfo().isIfHaveTrigger()) {
                    MainActivity.this.ifPowerOn = MyApp.getMyApp().getUhfMangerImpl().powerOn();
                    MLog.e("powerOn = " + MainActivity.this.ifPowerOn);
                    MyApp.getMyApp().getUhfMangerImpl().changeConfig(true);
                    MainActivity.this.monitorEmsh();
                } else {
                    if (MyApp.isChangeBaud) {
                        if ("921600".equals(MMKV.defaultMMKV().decodeString("baud")) && UHFManager.getType() == UHFModuleType.SLR_MODULE) {
                            MyApp.getMyApp().getUhfMangerImpl().isHighUHFBaud(true);
                        } else if ("115200".equals(MMKV.defaultMMKV().decodeString("baud")) && UHFManager.getType() == UHFModuleType.SLR_MODULE) {
                            MyApp.getMyApp().getUhfMangerImpl().isHighUHFBaud(false);
                        }
                    }
                    MLog.e("powerOn = " + MyApp.getMyApp().getUhfMangerImpl().powerOn());
                }
                MainActivity.this.getModuleInfo();
                MainActivity.this.ua01DeviceToConfigure();
            }
        });
        setCurrentPage(0);
        registerPowerCapacity();
        acquireWakeLock();
    }

    private void requestPermissionR() {
        if (Build.VERSION.SDK_INT >= 30) {
            if (Environment.isExternalStorageManager()) {
                this.ifRequesetPermission = false;
                init();
                return;
            }
            Intent intent = new Intent("android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION");
            intent.setData(Uri.parse("package:" + getPackageName()));
            startActivityForResult(intent, 1024);
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (i == 1024 && Build.VERSION.SDK_INT >= 30) {
            if (Environment.isExternalStorageManager()) {
                this.ifRequesetPermission = false;
                init();
            } else {
                Log.d("权限判断--------》", "获取权限失败");
                Toast.makeText(this, "获取设备权限失败，请重新运行app并授权，否则将无法正常运行！", 0).show();
            }
        }
        if (i == 1025 && Settings.canDrawOverlays(this)) {
            this.ifRequesetPermission = false;
            init();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void ua01DeviceToConfigure() {
        int i = Settings.System.getInt(getContentResolver(), "idata_uhf_service_state", -1);
        MLog.e("val = " + i);
        if (i == 0) {
            registerPowerStatus();
        }
    }

    private void registerPowerStatus() {
        if (this.powerStatusCheck == null) {
            this.powerStatusCheck = new PowerStatusCheck(this);
            registerReceiver(this.powerStatusCheck, new IntentFilter("com.idata.uhf.power.supply"));
        }
    }

    private void unRegisterPowerStatus() {
        PowerStatusCheck powerStatusCheck = this.powerStatusCheck;
        if (powerStatusCheck != null) {
            unregisterReceiver(powerStatusCheck);
        }
    }

    static class PowerStatusCheck extends BroadcastReceiver {
        private WeakReference<MainActivity> mWeak;

        public PowerStatusCheck(MainActivity mainActivity) {
            this.mWeak = new WeakReference<>(mainActivity);
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, final Intent intent) {
            ThreadUtil.getInstance().getExService().execute(new Runnable() { // from class: com.uhf.uhfdemo.MainActivity.PowerStatusCheck.1
                @Override // java.lang.Runnable
                public void run() {
                    int intExtra = intent.getIntExtra("uhfPowerSupply", -1);
                    MLog.e("uhfPowerSupply = " + intExtra + " currentPowerStatus = " + ((MainActivity) PowerStatusCheck.this.mWeak.get()).currentPowerStatus);
                    if (intExtra >= -1 && intExtra != ((MainActivity) PowerStatusCheck.this.mWeak.get()).currentPowerStatus && GetRFIDThread.getInstance().isIfPostMsg()) {
                        GetRFIDThread.getInstance().setIfPostMsg(false);
                        MyApp.getMyApp().getUhfMangerImpl().stopInventory();
                        MyApp.getMyApp().getUhfMangerImpl().powerOff();
                        SystemClock.sleep(100L);
                        MyApp.getMyApp().getUhfMangerImpl().powerOn();
                        MyApp.getMyApp().getUhfMangerImpl().getRFIDProtocolStandard();
                        MyApp.getMyApp().getUhfMangerImpl().startInventoryTag();
                        MyApp.getMyApp().getUhfMangerImpl().readTagModeSet(MyApp.currentInvtDataType, 0, 0, 0);
                        GetRFIDThread.getInstance().setIfPostMsg(true);
                    }
                    ((MainActivity) PowerStatusCheck.this.mWeak.get()).currentPowerStatus = intExtra;
                    MLog.e("uhfPowerSupply = " + intExtra);
                }
            });
        }
    }

    private void registerPowerCapacity() {
        IntentFilter intentFilter = new IntentFilter();
        this.powerCapacity = new PowerCapacityBroadcastReceiver();
        intentFilter.addAction("android.intent.action.BATTERY_CHANGED");
        registerReceiver(this.powerCapacity, intentFilter);
    }

    private void unRegisterPowerCapacity() {
        PowerCapacityBroadcastReceiver powerCapacityBroadcastReceiver = this.powerCapacity;
        if (powerCapacityBroadcastReceiver != null) {
            unregisterReceiver(powerCapacityBroadcastReceiver);
            this.powerCapacity = null;
        }
    }

    public class PowerCapacityBroadcastReceiver extends BroadcastReceiver {
        public PowerCapacityBroadcastReceiver() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            int intExtra = intent.getIntExtra("level", 0);
            intent.getIntExtra("voltage", -1);
            int intExtra2 = intent.getIntExtra(NotificationCompat.CATEGORY_STATUS, 0);
            int intExtra3 = intent.getIntExtra("ext_power_state", -1);
            Log.d("TAG", "currentElectricQuantity " + intExtra + " status " + intExtra2 + " ext_power_state " + intExtra3);
            if (intExtra3 > -1 && MainActivity.this.currentPowerStatusT1U != intExtra3 && GetRFIDThread.getInstance().isIfPostMsg()) {
                GetRFIDThread.getInstance().setIfPostMsg(false);
                MyApp.getMyApp().getUhfMangerImpl().stopInventory();
                MyApp.getMyApp().getUhfMangerImpl().powerOff();
                SystemClock.sleep(100L);
                MyApp.getMyApp().getUhfMangerImpl().powerOn();
                MyApp.getMyApp().getUhfMangerImpl().getRFIDProtocolStandard();
                MyApp.getMyApp().getUhfMangerImpl().startInventoryTag();
                MyApp.getMyApp().getUhfMangerImpl().readTagModeSet(MyApp.currentInvtDataType, 0, 0, 0);
                GetRFIDThread.getInstance().setIfPostMsg(true);
            }
            MainActivity.this.currentPowerStatusT1U = intExtra3;
            if (intExtra < 5) {
                if (MyApp.isLowPower) {
                    return;
                }
                MyApp.isLowPower = true;
                if (MainActivity.this.currentFragment != null && (MainActivity.this.currentFragment instanceof OnLowPower)) {
                    MainActivity mainActivity = MainActivity.this;
                    mainActivity.mOnLowPower = (OnLowPower) mainActivity.currentFragment;
                }
                if (MainActivity.this.mOnLowPower != null) {
                    MainActivity.this.mOnLowPower.chargeChange(true);
                    return;
                }
                return;
            }
            if (MyApp.isLowPower) {
                MyApp.isLowPower = false;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void getModuleInfo() {
        SystemClock.sleep(2500L);
        if (UHFModuleType.UM_MODULE == UHFManager.getType()) {
            String strHardwareVerGet = MyApp.getMyApp().getUhfMangerImpl().hardwareVerGet();
            if (!TextUtils.isEmpty(strHardwareVerGet)) {
                char cCharAt = strHardwareVerGet.charAt(0);
                MyApp.ifSupportR2000Fun = cCharAt == '7' || cCharAt == '4' || cCharAt == '5' || cCharAt == '1';
                MLog.e("ifMode = " + MyApp.ifSupportR2000Fun + " ver =" + strHardwareVerGet);
                MyApp.ifUM510 = cCharAt == '5';
            }
            judgeModuleTypeAndRefreshUI(MyApp.ifSupportR2000Fun, false);
        } else if (UHFModuleType.SLR_MODULE == UHFManager.getType()) {
            String uHFModuleType = MyApp.getMyApp().getUhfMangerImpl().getUHFModuleType();
            MLog.e("type = " + uHFModuleType);
            if (!TextUtils.isEmpty(uHFModuleType)) {
                if (uHFModuleType.contains("SLR5100")) {
                    MyApp.if5100Module = true;
                    judgeModuleTypeAndRefreshUI(false, false);
                }
                if (uHFModuleType.contains("7100") || uHFModuleType.contains("3100") || uHFModuleType.contains("SIM5100") || uHFModuleType.contains("3700") || uHFModuleType.contains("3600")) {
                    MyApp.if7100Module = true;
                    judgeModuleTypeAndRefreshUI(true, false);
                    if (MyApp.saveSet) {
                        MyApp.getMyApp().getUhfMangerImpl().slrInventoryModeSet(MMKV.defaultMMKV().decodeInt("inventoryMode", 3));
                        MyApp.getMyApp().getUhfMangerImpl().powerSet(MMKV.defaultMMKV().decodeInt("power", 33));
                        MyApp.getMyApp().getUhfMangerImpl().frequencyModeSet(MMKV.defaultMMKV().decodeInt("frequencyModeSet", 3));
                        MyApp.getMyApp().getUhfMangerImpl().setGroupReadMode(MMKV.defaultMMKV().decodeInt("GroupReadMode", 1));
                    } else {
                        MyApp.getMyApp().getUhfMangerImpl().slrInventoryModeSet(3);
                    }
                }
            }
            MUtil.cancleDialog();
        } else if (UHFModuleType.RM_MODULE == UHFManager.getType()) {
            MyApp.getMyApp().getUhfMangerImpl().getRFIDProtocolStandard();
            MyApp.ifRMModule = true;
            judgeModuleTypeAndRefreshUI(false, false);
            MUtil.cancleDialog();
            Log.e("TAG", "getModuleInfo: " + MyApp.getMyApp().getUhfMangerImpl().powerGet());
        } else if (UHFModuleType.GX_MODULE == UHFManager.getType()) {
            MUtil.cancleDialog();
            judgeModuleTypeAndRefreshUI(false, true);
        }
        if (MyApp.powerChange) {
            MyApp.getMyApp().getUhfMangerImpl().powerSet(Math.max(MMKV.defaultMMKV().decodeInt("setPower", 33), 5));
            MyApp.powerSize = MMKV.defaultMMKV().decodeInt("setPower", 33);
        }
        if (MyApp.isZhuYanCustom) {
            int iDecodeInt = MMKV.defaultMMKV().decodeInt("inventoryMode", 4);
            MyApp.getMyApp().getUhfMangerImpl().slrInventoryModeSet(iDecodeInt);
            if (iDecodeInt == 4) {
                MyApp.getMyApp().getUhfMangerImpl().sessionModeSet(0);
            }
        }
    }

    private void judgeModuleTypeAndRefreshUI(final boolean z, final boolean z2) {
        runOnUiThread(new Runnable() { // from class: com.uhf.uhfdemo.MainActivity.2
            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.searchTag.setVisibility(z ? 0 : 8);
                MainActivity.this.inventoryTag.setVisibility(z2 ? 0 : 8);
                MUtil.cancleDialog();
                if (MainActivity.this.currentFragment == null || !(MainActivity.this.currentFragment instanceof BaseFragment)) {
                    return;
                }
                ((BaseFragment) MainActivity.this.currentFragment).refreshUI();
            }
        });
    }

    private void requestPermission() {
        if (Build.VERSION.SDK_INT >= 30) {
            requestPermissionR();
            return;
        }
        if (Build.VERSION.SDK_INT >= 23) {
            if (checkSelfPermission("android.permission.READ_EXTERNAL_STORAGE") != 0 || checkSelfPermission("android.permission.WRITE_EXTERNAL_STORAGE") != 0) {
                requestPermissions(new String[]{"android.permission.WRITE_EXTERNAL_STORAGE", "android.permission.READ_EXTERNAL_STORAGE"}, 10);
            } else {
                this.ifRequesetPermission = false;
                init();
            }
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, android.app.Activity
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        super.onRequestPermissionsResult(i, strArr, iArr);
        if (i == 10) {
            if (iArr[0] != 0) {
                recyleResoure();
            } else {
                this.ifRequesetPermission = false;
                init();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void monitorEmsh() {
        this.mEmshStatusReceiver = new EmshStatusBroadcastReceiver();
        registerReceiver(this.mEmshStatusReceiver, new IntentFilter(EmshConstant.Action.INTENT_EMSH_BROADCAST));
        this.mTimer = new Timer();
        TimerTask timerTask = new TimerTask() { // from class: com.uhf.uhfdemo.MainActivity.3
            @Override // java.util.TimerTask, java.lang.Runnable
            public void run() {
                Intent intent = new Intent(EmshConstant.Action.INTENT_EMSH_REQUEST);
                intent.putExtra(EmshConstant.IntentExtra.EXTRA_COMMAND, EmshConstant.Command.CMD_REFRESH_EMSH_STATUS);
                MainActivity.this.sendBroadcast(intent);
            }
        };
        this.mTimerTask = timerTask;
        this.mTimer.schedule(timerTask, 0L, 1000L);
    }

    private void setCurrentPage(int i) {
        FragmentTransaction fragmentTransactionBeginTransaction = this.manager.beginTransaction();
        if (i == 0) {
            LeftFragment leftFragment = this.mLeftFragment;
            if (leftFragment == null) {
                leftFragment = new LeftFragment();
            }
            this.mLeftFragment = leftFragment;
            this.currentFragment = leftFragment;
        } else if (i == 1) {
            RightFragment rightFragment = this.mRightFragment;
            if (rightFragment == null) {
                rightFragment = new RightFragment();
            }
            this.mRightFragment = rightFragment;
            this.currentFragment = rightFragment;
        } else if (i == 2) {
            SearchFragment searchFragment = this.mSearchFragment;
            if (searchFragment == null) {
                searchFragment = new SearchFragment();
            }
            this.mSearchFragment = searchFragment;
            this.currentFragment = searchFragment;
        } else if (i == 3) {
            InventoryFragment inventoryFragment = this.mInventoryFragment;
            if (inventoryFragment == null) {
                inventoryFragment = new InventoryFragment();
            }
            this.mInventoryFragment = inventoryFragment;
            this.currentFragment = inventoryFragment;
        }
        fragmentTransactionBeginTransaction.replace(R.id.showData, (Fragment) this.currentFragment);
        fragmentTransactionBeginTransaction.commit();
    }

    public void onClick(View view) {
        int i = 0;
        while (true) {
            int[] iArr = this.pageId;
            if (i >= iArr.length) {
                return;
            }
            if (iArr[i] == view.getId()) {
                if (GetRFIDThread.getInstance().isIfPostMsg() || GetRFIDThread.getInstance().getLockPostTag()) {
                    MUtil.show(R.string.notice_close_inventroy);
                    return;
                }
                setCurrentPage(i);
                this.toLeft.setImageResource(this.pageId[i] == R.id.toLeft ? R.drawable.main_click : R.drawable.main_noclick);
                this.toRight.setImageResource(this.pageId[i] == R.id.toRight ? R.drawable.set_click : R.drawable.set_noclick);
                this.searchTag.setImageResource(this.pageId[i] == R.id.searchTag ? R.drawable.search_clcik : R.drawable.search_noclcik);
                this.inventoryTag.setImageResource(this.pageId[i] == R.id.inventoryTag ? R.drawable.custom_click : R.drawable.custom_noclick);
                return;
            }
            i++;
        }
    }

    @Override // androidx.appcompat.app.AppCompatActivity, android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        MLog.e("keyCode" + i);
        Object obj = this.currentFragment;
        if (obj instanceof OnKeyDownListener) {
            ((OnKeyDownListener) obj).onKeyDown(i, keyEvent);
        }
        return super.onKeyDown(i, keyEvent);
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyUp(int i, KeyEvent keyEvent) {
        Object obj = this.currentFragment;
        if (obj instanceof OnKeyListener) {
            ((OnKeyListener) obj).onKeyUp(i, keyEvent);
        }
        return super.onKeyUp(i, keyEvent);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        switchTriggerMode(false);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        super.onPause();
        if (!this.ifRequesetPermission) {
            recyleResoure();
        }
        switchTriggerMode(true);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
    }

    private void switchTriggerMode(boolean z) {
        if (!z) {
            sendBroadcast(new Intent("android.intent.action.BARCODEUNLOCKSCANKEY"));
        } else {
            sendBroadcast(new Intent("android.intent.action.BARCODELOCKSCANKEY"));
        }
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public void onBackPressed() {
        long jCurrentThreadTimeMillis = SystemClock.currentThreadTimeMillis();
        if (this.lastTime != 0 && jCurrentThreadTimeMillis - this.lastTime < 500) {
            recyleResoure();
        } else {
            MUtil.show(R.string.exit_app);
        }
        this.lastTime = jCurrentThreadTimeMillis;
    }

    private void recyleResoure() {
        MyApp.getMyApp().getUhfMangerImpl().stopInventory();
        switchTriggerMode(true);
        EmshStatusBroadcastReceiver emshStatusBroadcastReceiver = this.mEmshStatusReceiver;
        if (emshStatusBroadcastReceiver != null) {
            unregisterReceiver(emshStatusBroadcastReceiver);
            this.mEmshStatusReceiver = null;
        }
        if (this.mTimer != null || this.mTimerTask != null) {
            this.mTimerTask.cancel();
            this.mTimer.cancel();
            this.mTimerTask = null;
            this.mTimer = null;
        }
        this.rfidThread.destoryThread();
        MLog.e("poweroff = " + MyApp.getMyApp().getUhfMangerImpl().powerOff());
        MyApp.getMyApp().getUhfMangerImpl().changeConfig(false);
        unRegisterPowerStatus();
        releaseWakeLock();
        unRegisterPowerCapacity();
        finishAffinity();
        System.exit(0);
    }

    private void initFragment(Bundle bundle) {
        FragmentManager supportFragmentManager = getSupportFragmentManager();
        this.manager = supportFragmentManager;
        FragmentTransaction fragmentTransactionBeginTransaction = supportFragmentManager.beginTransaction();
        if (bundle != null) {
            String string = bundle.getString("TAG", this.tag1);
            this.mLeftFragment = (LeftFragment) getSupportFragmentManager().getFragment(bundle, this.tag1);
            this.mRightFragment = (RightFragment) getSupportFragmentManager().getFragment(bundle, this.tag2);
            this.mSearchFragment = (SearchFragment) getSupportFragmentManager().getFragment(bundle, this.tag3);
            this.mInventoryFragment = (InventoryFragment) getSupportFragmentManager().getFragment(bundle, this.tag4);
            if (string.equals(this.tag1)) {
                this.currentFragment = this.mLeftFragment;
                fragmentTransactionBeginTransaction.hide(this.mRightFragment).hide(this.mSearchFragment).hide(this.mInventoryFragment);
            } else if (string.equals(this.tag2)) {
                this.currentFragment = this.mRightFragment;
                fragmentTransactionBeginTransaction.hide(this.mLeftFragment).hide(this.mSearchFragment).hide(this.mInventoryFragment);
            } else if (string.equals(this.tag3)) {
                this.currentFragment = this.mSearchFragment;
                fragmentTransactionBeginTransaction.hide(this.mLeftFragment).hide(this.mRightFragment).hide(this.mInventoryFragment);
            } else if (string.equals(this.tag4)) {
                this.currentFragment = this.mInventoryFragment;
                fragmentTransactionBeginTransaction.hide(this.mLeftFragment).hide(this.mRightFragment).hide(this.mSearchFragment);
            }
            fragmentTransactionBeginTransaction.show((Fragment) this.currentFragment).commit();
        } else {
            this.mLeftFragment = new LeftFragment();
            this.mRightFragment = new RightFragment();
            this.mSearchFragment = new SearchFragment();
            this.mInventoryFragment = new InventoryFragment();
            fragmentTransactionBeginTransaction.add(R.id.showData, this.mLeftFragment, this.tag1);
            fragmentTransactionBeginTransaction.add(R.id.showData, this.mRightFragment, this.tag2);
            fragmentTransactionBeginTransaction.add(R.id.showData, this.mSearchFragment, this.tag3);
            fragmentTransactionBeginTransaction.add(R.id.showData, this.mInventoryFragment, this.tag4);
            fragmentTransactionBeginTransaction.hide(this.mRightFragment);
            fragmentTransactionBeginTransaction.hide(this.mSearchFragment);
            fragmentTransactionBeginTransaction.hide(this.mInventoryFragment);
            fragmentTransactionBeginTransaction.commit();
        }
        this.currentFragment = this.mLeftFragment;
    }

    private void setCurrentPage2(int i) {
        String str;
        FragmentTransaction fragmentTransactionBeginTransaction = this.manager.beginTransaction();
        if (i == 0) {
            str = this.tag1;
        } else if (i == 1) {
            str = this.tag2;
        } else if (i == 2) {
            str = this.tag3;
        } else {
            str = i != 3 ? null : this.tag4;
        }
        fragmentTransactionBeginTransaction.hide((Fragment) this.currentFragment);
        if (str.equals(this.mLeftFragment.getTag())) {
            this.currentFragment = this.mLeftFragment;
        } else if (str.equals(this.mRightFragment.getTag())) {
            this.currentFragment = this.mRightFragment;
        } else if (str.equals(this.mSearchFragment.getTag())) {
            this.currentFragment = this.mSearchFragment;
        } else {
            this.currentFragment = this.mInventoryFragment;
        }
        fragmentTransactionBeginTransaction.show((Fragment) this.currentFragment);
        fragmentTransactionBeginTransaction.commit();
    }

    public void acquireWakeLock() {
        if (this.wakeLock == null) {
            PowerManager.WakeLock wakeLockNewWakeLock = ((PowerManager) getSystemService("power")).newWakeLock(6, getClass().getCanonicalName());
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

    public class EmshStatusBroadcastReceiver extends BroadcastReceiver {
        public EmshStatusBroadcastReceiver() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (EmshConstant.Action.INTENT_EMSH_BROADCAST.equalsIgnoreCase(intent.getAction())) {
                int intExtra = intent.getIntExtra("SessionStatus", 0);
                int intExtra2 = intent.getIntExtra("BatteryPowerMode", -1);
                if ((intExtra & 8) != 0) {
                    if (intExtra2 != MainActivity.this.oldStatue) {
                        MainActivity.this.oldStatue = intExtra2;
                        if (intExtra2 == 0) {
                            MLog.e("standby status 1 ifPowerOn = " + MainActivity.this.ifPowerOn);
                            return;
                        }
                        if (intExtra2 == 2) {
                            MLog.e("DSG_UHF status");
                            MUtil.show(R.string.poweron_success);
                            return;
                        }
                        if (intExtra2 == 3 || intExtra2 == 4) {
                            MainActivity.this.ifCharge = true;
                            MainActivity.this.ifPowerOn = false;
                            MLog.e("charging status");
                            MUtil.show(R.string.charing);
                            return;
                        }
                        if (intExtra2 != 5) {
                            return;
                        }
                        MainActivity.this.ifCharge = true;
                        MLog.e("charging full status");
                        MUtil.show(R.string.charing_full);
                        return;
                    }
                    MUtil.cancelWaringDialog();
                    return;
                }
                MainActivity.this.oldStatue = 17;
                MLog.e("unknown status");
                MUtil.warningDialog(MainActivity.this);
            }
        }
    }
}
