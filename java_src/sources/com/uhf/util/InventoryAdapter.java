package com.uhf.util;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.TextView;
import com.uhf.uhfdemo.R;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class InventoryAdapter extends BaseAdapter {
    private Context con;
    private List<String> epcList;
    private Map<String, Integer> realDataMap;
    private List<String> tidList;
    private List<String> typeList;

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return i;
    }

    public InventoryAdapter(Context context, Map<String, Integer> map, List<String> list, List<String> list2, List<String> list3) {
        this.con = context;
        this.typeList = list;
        this.tidList = list2;
        this.epcList = list3;
        this.realDataMap = map;
    }

    @Override // android.widget.Adapter
    public int getCount() {
        return this.typeList.size();
    }

    @Override // android.widget.Adapter
    public Object getItem(int i) {
        return this.tidList.get(i);
    }

    @Override // android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        ViewHolder viewHolder;
        if (view == null) {
            view = LayoutInflater.from(this.con).inflate(R.layout.inventory_6b_6c_item, (ViewGroup) null);
            viewHolder = new ViewHolder();
            viewHolder.epc = (TextView) view.findViewById(R.id.epc);
            viewHolder.tid = (TextView) view.findViewById(R.id.tid);
            viewHolder.type = (TextView) view.findViewById(R.id.type);
            viewHolder.count = (TextView) view.findViewById(R.id.count);
            viewHolder.sn = (TextView) view.findViewById(R.id.sn);
            view.setTag(viewHolder);
        } else {
            viewHolder = (ViewHolder) view.getTag();
        }
        String str = this.epcList.get(i);
        String str2 = this.tidList.get(i);
        String str3 = this.typeList.get(i);
        viewHolder.sn.setText((i + 1) + "");
        viewHolder.epc.setText(str);
        viewHolder.tid.setText(str2);
        viewHolder.count.setText(String.valueOf(this.realDataMap.get(str2)));
        viewHolder.type.setText(str3);
        return view;
    }

    private class ViewHolder {
        private TextView count;
        private TextView epc;
        private TextView sn;
        private TextView tid;
        private TextView type;

        private ViewHolder() {
        }
    }
}
