package com.idata.gg.reader.api.dal;

import androidx.vectordrawable.graphics.drawable.PathInterpolatorCompat;
import com.idata.gg.reader.api.dal.communication.TcpClient;
import com.idata.gg.reader.api.dal.communication.TcpServer;
import com.idata.gg.reader.api.protocol.gx.MsgAppGetReaderInfo;
import com.idata.gg.reader.api.protocol.gx.MsgTestWorkModeInit;
import com.idata.gg.reader.api.utils.StringUtils;
import com.idata.gg.reader.api.utils.ThreadPoolUtils;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class GServer {
    private int MSG_TIME_OUT = PathInterpolatorCompat.MAX_NUM_POINTS;
    private HashMap<String, GClient> hpClient = new HashMap<>();
    private String initParam;
    public HandlerGClientConnected onGClientConnected;
    private TcpServer ts;

    public boolean isListener() {
        TcpServer tcpServer = this.ts;
        if (tcpServer == null) {
            return false;
        }
        return tcpServer.keepListen.booleanValue();
    }

    public String getInitParam() {
        return this.initParam;
    }

    protected void triggerGClientConnectedEvent(GClient gClient, String str) {
        try {
            if (this.onGClientConnected != null) {
                synchronized (this.onGClientConnected) {
                    this.onGClientConnected.log(gClient, str);
                }
            }
        } catch (Exception unused) {
        }
    }

    public boolean open(int i) {
        if (this.ts != null) {
            return false;
        }
        TcpServer tcpServer = new TcpServer();
        this.ts = tcpServer;
        tcpServer.onRemoteConnected = new HandlerRemoteConnected() { // from class: com.idata.gg.reader.api.dal.GServer.1
            @Override // com.idata.gg.reader.api.dal.HandlerRemoteConnected
            public void log(TcpClient tcpClient) {
                GServer.this.processConnect(tcpClient);
            }
        };
        if (this.ts.open(i)) {
            return true;
        }
        close();
        return false;
    }

    public boolean open(int i, String str) {
        this.initParam = str;
        return open(i);
    }

    public void close() {
        TcpServer tcpServer = this.ts;
        if (tcpServer != null) {
            tcpServer.close();
            this.ts = null;
        }
    }

    public void closeClient(String str) {
        String[] strArrSplit;
        if (str == null || str == "" || (strArrSplit = str.split(":")) == null || strArrSplit.length != 2) {
            return;
        }
        synchronized (this.hpClient) {
            if (this.hpClient.containsKey(str)) {
                this.hpClient.get(str).close();
                this.hpClient.remove(str);
            }
        }
    }

    public void closeAllClient() {
        synchronized (this.hpClient) {
            Iterator<Map.Entry<String, GClient>> it = this.hpClient.entrySet().iterator();
            while (it.hasNext()) {
                it.next().getValue().close();
            }
            this.hpClient.clear();
        }
    }

    public void processConnect(final TcpClient tcpClient) {
        if (tcpClient == null) {
            return;
        }
        ThreadPoolUtils.run(new Runnable() { // from class: com.idata.gg.reader.api.dal.GServer.2
            @Override // java.lang.Runnable
            public void run() {
                GClient gClient = new GClient();
                String str = tcpClient.serverIp + ":" + tcpClient.serverPort;
                if (gClient.open(str, tcpClient, GServer.this.MSG_TIME_OUT)) {
                    gClient.setName(str);
                    MsgAppGetReaderInfo msgAppGetReaderInfo = new MsgAppGetReaderInfo();
                    gClient.sendSynMsg(msgAppGetReaderInfo);
                    if (msgAppGetReaderInfo.getRtCode() != 0) {
                        gClient.close();
                        return;
                    }
                    if (!StringUtils.isNullOfEmpty(msgAppGetReaderInfo.getReaderSerialNumber())) {
                        if (!StringUtils.isNullOfEmpty(GServer.this.initParam)) {
                            gClient.sendUnsynMsg(new MsgTestWorkModeInit(GServer.this.initParam, 0));
                            gClient.setInitParam(GServer.this.initParam);
                        }
                        gClient.setSerialNumber(msgAppGetReaderInfo.getReaderSerialNumber());
                        GServer.this.triggerGClientConnectedEvent(gClient, msgAppGetReaderInfo.getReaderSerialNumber());
                        GServer.this.hpClient.put(msgAppGetReaderInfo.getReaderSerialNumber(), gClient);
                        return;
                    }
                    gClient.close();
                    return;
                }
                gClient.close();
            }
        });
    }
}
