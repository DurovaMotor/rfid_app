package org.apache.log4j.varia;

import java.net.ServerSocket;
import java.net.Socket;
import org.apache.log4j.helpers.LogLog;

/* JADX INFO: compiled from: ExternallyRolledFileAppender.java */
/* JADX INFO: loaded from: classes.dex */
class HUP extends Thread {
    ExternallyRolledFileAppender er;
    int port;

    HUP(ExternallyRolledFileAppender externallyRolledFileAppender, int i) {
        this.er = externallyRolledFileAppender;
        this.port = i;
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public void run() {
        while (!isInterrupted()) {
            try {
                while (true) {
                    Socket socketAccept = new ServerSocket(this.port).accept();
                    StringBuffer stringBuffer = new StringBuffer();
                    stringBuffer.append("Connected to client at ");
                    stringBuffer.append(socketAccept.getInetAddress());
                    LogLog.debug(stringBuffer.toString());
                    new Thread(new HUPNode(socketAccept, this.er)).start();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
