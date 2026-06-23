package com.idata.gg.reader.api.dal.communication;

import com.idata.gg.reader.api.protocol.gx.Message;

/* JADX INFO: loaded from: classes.dex */
public interface HandlerMessageReceived {
    void crcLog(String str);

    void received(Message message);
}
