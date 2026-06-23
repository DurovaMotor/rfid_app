package com.uhf.uhfdemo;

import android.os.Bundle;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.LinearLayout;
import android.widget.ListView;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;
import com.uhf.event.BaseFragment;
import com.uhf.event.GetRFIDThread;
import com.uhf.event.OnKeyDownListener;
import com.uhf.event.OnKeyListener;
import com.uhf.setting.AboutHelpFragment;
import com.uhf.setting.KillTagFragment;
import com.uhf.setting.LockTagFragment;
import com.uhf.setting.PoweFrequencyFragment;
import com.uhf.setting.ReadOrWriteTagFragment;
import com.uhf.setting.TestFragment;
import com.uhf.util.MUtil;

/* JADX INFO: loaded from: classes.dex */
public class RightFragment extends BaseFragment implements AdapterView.OnItemClickListener, OnKeyListener {
    private Object fragment = null;
    private AboutHelpFragment helpFragment;
    private KillTagFragment kTFragment;
    private LockTagFragment lTFragment;
    private FragmentManager manager;
    private PoweFrequencyFragment pSetFragment;
    private TestFragment testFragment;
    private ReadOrWriteTagFragment wTFragment;

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        return layoutInflater.inflate(R.layout.fragment_right, viewGroup, false);
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
        ListView listView = (ListView) view.findViewById(R.id.showTitle);
        if (MyApp.getMyApp().getUhfMangerImpl().ifJ06()) {
            LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) listView.getLayoutParams();
            layoutParams.width = 80;
            listView.setLayoutParams(layoutParams);
        }
        listView.setOnItemClickListener(this);
        listView.requestFocusFromTouch();
        listView.setSelection(0);
        this.manager = getChildFragmentManager();
        setCurrentPage(0);
    }

    private void setCurrentPage(int i) {
        FragmentTransaction fragmentTransactionBeginTransaction = this.manager.beginTransaction();
        if (i == 0) {
            if (this.pSetFragment == null) {
                this.pSetFragment = new PoweFrequencyFragment();
            }
            this.fragment = this.pSetFragment;
        } else if (i == 1) {
            if (this.wTFragment == null) {
                this.wTFragment = new ReadOrWriteTagFragment();
            }
            this.fragment = this.wTFragment;
        } else if (i == 2) {
            if (this.lTFragment == null) {
                this.lTFragment = new LockTagFragment();
            }
            this.fragment = this.lTFragment;
        } else if (i == 3) {
            if (this.kTFragment == null) {
                this.kTFragment = new KillTagFragment();
            }
            this.fragment = this.kTFragment;
        } else if (i == 4) {
            if (this.helpFragment == null) {
                this.helpFragment = new AboutHelpFragment();
            }
            this.fragment = this.helpFragment;
        } else if (i == 5) {
            if (this.testFragment == null) {
                this.testFragment = new TestFragment();
            }
            this.fragment = this.testFragment;
        }
        fragmentTransactionBeginTransaction.replace(R.id.setting_data, (Fragment) this.fragment);
        fragmentTransactionBeginTransaction.commit();
    }

    @Override // android.widget.AdapterView.OnItemClickListener
    public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
        if (GetRFIDThread.getInstance().getLockPostTag()) {
            MUtil.show(R.string.notice_clean_data);
        } else {
            setCurrentPage(i);
        }
    }

    @Override // com.uhf.event.OnKeyListener
    public void onKeyUp(int i, KeyEvent keyEvent) {
        Object obj = this.fragment;
        if (obj instanceof OnKeyDownListener) {
            ((OnKeyDownListener) obj).onKeyDown(i, keyEvent);
        }
    }

    @Override // com.uhf.event.OnKeyDownListener
    public void onKeyDown(int i, KeyEvent keyEvent) {
        Object obj = this.fragment;
        if (obj instanceof OnKeyListener) {
            ((OnKeyListener) obj).onKeyUp(i, keyEvent);
        }
    }
}
