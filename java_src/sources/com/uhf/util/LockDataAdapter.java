package com.uhf.util;

import android.content.Context;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.TextView;
import com.uhf.uhfdemo.R;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class LockDataAdapter extends BaseAdapter {
    private Context con;
    private List<String> realKeyList;

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return i;
    }

    public LockDataAdapter(Context context, List<String> list) {
        this.con = context;
        this.realKeyList = list;
    }

    @Override // android.widget.Adapter
    public int getCount() {
        return this.realKeyList.size();
    }

    @Override // android.widget.Adapter
    public Object getItem(int i) {
        return this.realKeyList.get(i);
    }

    @Override // android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        ViewHolder viewHolder;
        if (view == null) {
            view = LayoutInflater.from(this.con).inflate(R.layout.item1, (ViewGroup) null);
            viewHolder = new ViewHolder();
            viewHolder.epc = (TextView) view.findViewById(R.id.epc);
            view.setTag(viewHolder);
        } else {
            viewHolder = (ViewHolder) view.getTag();
        }
        String str = this.realKeyList.get(i);
        Log.e("LockDataAdapter", "getView: " + str);
        viewHolder.epc.setText(str);
        return view;
    }

    private class ViewHolder {
        private TextView epc;

        private ViewHolder() {
        }
    }
}
