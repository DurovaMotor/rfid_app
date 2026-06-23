package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.dal.GClient;
import com.idata.gg.reader.api.utils.BitBuffer;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public class MsgTestAntAutoPointSearch extends Message {
    private long ant;

    public MsgTestAntAutoPointSearch() {
        try {
            this.msgType = new MsgType();
            this.msgType.mt_8_11 = EnumG.MSG_TYPE_BIT_TEST;
            this.msgType.msgId = (byte) 24;
            this.dataLen = 0;
        } catch (Exception unused) {
        }
    }

    public long getAnt() {
        return this.ant;
    }

    public void setAnt(long j) {
        this.ant = j;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void pack() {
        try {
            BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
            if (this.ant != 0) {
                bitBufferAllocateDynamic.putInt(1, 8);
                bitBufferAllocateDynamic.putLong(this.ant, 32);
                this.cData = bitBufferAllocateDynamic.asByteArray();
                this.dataLen = this.cData.length;
            }
        } catch (Exception unused) {
        }
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void ackUnpack() {
        HashMap<Byte, String> map = new HashMap<Byte, String>() { // from class: com.idata.gg.reader.api.protocol.gx.MsgTestAntAutoPointSearch.1
            {
                put((byte) 0, "Success.");
                put((byte) 1, "failure.");
            }
        };
        if (this.cData == null || this.cData.length <= 0) {
            return;
        }
        setRtCode(this.cData[0]);
        if (map.containsKey(Byte.valueOf(this.cData[0]))) {
            setRtMsg(map.get(Byte.valueOf(this.cData[0])));
        }
    }

    public static void main(String[] strArr) {
        GClient gClient = new GClient();
        MsgTestAntAutoPointSearch msgTestAntAutoPointSearch = new MsgTestAntAutoPointSearch();
        msgTestAntAutoPointSearch.setAnt(1L);
        gClient.sendSynMsg(msgTestAntAutoPointSearch);
    }
}
