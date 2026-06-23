package com.idata.gg.reader.api.dal;

import com.idata.gg.reader.api.protocol.gx.Message;
import com.idata.gg.reader.api.utils.ManualResetEvent;

/* JADX INFO: loaded from: classes.dex */
public class ClientManualResetEvent {
    public Message data;
    public ManualResetEvent evt;

    public ClientManualResetEvent(boolean z) {
        this.evt = new ManualResetEvent(z);
    }
}
