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
public class DataAdapter extends BaseAdapter {
    private Context con;
    private List<String> gtinList;
    private int mode = 0;
    private Map<String, Integer> realDataMap;
    private List<String> realKeyList;
    private List<String> rfuList;
    private List<String> rssiList;
    private List<String> tidList;
    private List<String> usrList;

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return i;
    }

    public DataAdapter(Context context, Map<String, Integer> map, List<String> list, List<String> list2, List<String> list3, List<String> list4, List<String> list5, List<String> list6) {
        this.con = context;
        this.realDataMap = map;
        this.realKeyList = list;
        this.tidList = list2;
        this.usrList = list3;
        this.rfuList = list4;
        this.rssiList = list5;
        this.gtinList = list6;
    }

    public void setMode(int i) {
        this.mode = i;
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
            view = LayoutInflater.from(this.con).inflate(R.layout.item, (ViewGroup) null);
            viewHolder = new ViewHolder();
            viewHolder.epc = (TextView) view.findViewById(R.id.epc);
            viewHolder.tid = (TextView) view.findViewById(R.id.tid);
            viewHolder.usr = (TextView) view.findViewById(R.id.usr);
            viewHolder.rfu = (TextView) view.findViewById(R.id.rfu);
            viewHolder.rssi = (TextView) view.findViewById(R.id.rssi);
            viewHolder.gtin = (TextView) view.findViewById(R.id.gtin);
            viewHolder.epc_usr_divd_Line = view.findViewById(R.id.epc_usr_divd_Line);
            viewHolder.epc_rfu_divd_Line = view.findViewById(R.id.epc_rfu_divd_Line);
            viewHolder.epc_tid_divd_Line = view.findViewById(R.id.epc_tid_divd_Line);
            viewHolder.count = (TextView) view.findViewById(R.id.count);
            viewHolder.sn = (TextView) view.findViewById(R.id.sn);
            view.setTag(viewHolder);
        } else {
            viewHolder = (ViewHolder) view.getTag();
        }
        viewHolder.epc.setVisibility(this.mode == 1 ? 8 : 0);
        TextView textView = viewHolder.tid;
        int i2 = this.mode;
        textView.setVisibility((i2 == 0 || i2 == 3 || i2 == 6) ? 8 : 0);
        TextView textView2 = viewHolder.usr;
        int i3 = this.mode;
        textView2.setVisibility((i3 == 3 || i3 == 4) ? 0 : 8);
        TextView textView3 = viewHolder.rfu;
        int i4 = this.mode;
        textView3.setVisibility((i4 == 5 || i4 == 6) ? 0 : 8);
        View view2 = viewHolder.epc_tid_divd_Line;
        int i5 = this.mode;
        view2.setVisibility((i5 == 0 || i5 == 3 || i5 == 6) ? 8 : 0);
        View view3 = viewHolder.epc_usr_divd_Line;
        int i6 = this.mode;
        view3.setVisibility((i6 == 3 || i6 == 4) ? 0 : 8);
        View view4 = viewHolder.epc_rfu_divd_Line;
        int i7 = this.mode;
        view4.setVisibility((i7 == 5 || i7 == 6) ? 0 : 8);
        viewHolder.rssi.setVisibility(0);
        viewHolder.gtin.setVisibility(8);
        int i8 = this.mode;
        boolean z = i8 == 0 || i8 == 3 || i8 == 6;
        String str = this.realKeyList.get(i);
        String str2 = this.tidList.get(i);
        String str3 = this.usrList.get(i);
        String str4 = this.rfuList.get(i);
        String str5 = this.rssiList.get(i);
        String str6 = this.gtinList.get(i);
        String str7 = z ? str : str2;
        if (z) {
            str = str2;
        }
        String strValueOf = String.valueOf(this.realDataMap.get(z ? str7 : str));
        viewHolder.sn.setText((i + 1) + "");
        viewHolder.epc.setText(str7);
        viewHolder.tid.setText(str);
        viewHolder.usr.setText(str3);
        viewHolder.rfu.setText(str4);
        viewHolder.count.setText(strValueOf);
        viewHolder.rssi.setText(str5);
        viewHolder.gtin.setText(str6);
        return view;
    }

    private class ViewHolder {
        private TextView count;
        private TextView epc;
        private View epc_rfu_divd_Line;
        private View epc_tid_divd_Line;
        private View epc_usr_divd_Line;
        private TextView gtin;
        private TextView rfu;
        private TextView rssi;
        private TextView sn;
        private TextView tid;
        private TextView usr;

        private ViewHolder() {
        }
    }
}
