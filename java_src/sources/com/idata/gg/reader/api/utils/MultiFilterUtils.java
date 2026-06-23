package com.idata.gg.reader.api.utils;

import android.util.Log;
import com.idata.gg.reader.api.dal.GClient;
import com.idata.gg.reader.api.protocol.gx.MsgBaseGetMultiMatchRule;
import com.idata.gg.reader.api.protocol.gx.MsgBaseSetMultiMatchRule;
import com.idata.gg.reader.api.protocol.gx.ParamEpcFilter;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class MultiFilterUtils {
    public static boolean set(GClient gClient, List<ParamEpcFilter> list) {
        for (long j = 0; j < list.size(); j++) {
            MsgBaseSetMultiMatchRule msgBaseSetMultiMatchRule = new MsgBaseSetMultiMatchRule();
            msgBaseSetMultiMatchRule.setPacketNumber(Long.valueOf(j));
            if (j == list.size() - 1) {
                msgBaseSetMultiMatchRule.setPacketNumber(4294967294L);
            }
            msgBaseSetMultiMatchRule.setFilter(list.get((int) j));
            gClient.sendSynMsg(msgBaseSetMultiMatchRule);
            if (msgBaseSetMultiMatchRule.getRtCode() != 0) {
                Log.e("SetMultiMatchRule[" + j + "]", msgBaseSetMultiMatchRule.getRtMsg());
                return false;
            }
        }
        return true;
    }

    public static List<ParamEpcFilter> get(GClient gClient) {
        ArrayList arrayList = new ArrayList();
        long jLongValue = 0;
        while (true) {
            if (jLongValue == 4294967294L) {
                break;
            }
            MsgBaseGetMultiMatchRule msgBaseGetMultiMatchRule = new MsgBaseGetMultiMatchRule();
            msgBaseGetMultiMatchRule.setPacketNumber(Long.valueOf(jLongValue));
            gClient.sendSynMsg(msgBaseGetMultiMatchRule);
            if (msgBaseGetMultiMatchRule.getRtCode() == 0) {
                jLongValue = msgBaseGetMultiMatchRule.getPacketNumber().longValue();
                if (msgBaseGetMultiMatchRule.getPacketNumber().longValue() != 4294967294L) {
                    arrayList.add(msgBaseGetMultiMatchRule.getFilter());
                }
            } else {
                Log.e("GetMultiMatchRule[" + jLongValue + "]", ((int) msgBaseGetMultiMatchRule.getRtCode()) + "");
                break;
            }
        }
        return arrayList;
    }

    public static boolean clean(GClient gClient) {
        MsgBaseSetMultiMatchRule msgBaseSetMultiMatchRule = new MsgBaseSetMultiMatchRule();
        msgBaseSetMultiMatchRule.setPacketNumber(4294967295L);
        msgBaseSetMultiMatchRule.setFilter(null);
        gClient.sendSynMsg(msgBaseSetMultiMatchRule);
        return msgBaseSetMultiMatchRule.getRtCode() == 0;
    }
}
