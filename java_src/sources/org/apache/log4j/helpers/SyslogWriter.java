package org.apache.log4j.helpers;

import java.io.IOException;
import java.io.Writer;
import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;

/* JADX INFO: loaded from: classes.dex */
public class SyslogWriter extends Writer {
    static String syslogHost;
    final int SYSLOG_PORT = 514;
    private InetAddress address;
    private DatagramSocket ds;
    private final int port;

    @Override // java.io.Writer, java.io.Closeable, java.lang.AutoCloseable
    public void close() {
    }

    @Override // java.io.Writer, java.io.Flushable
    public void flush() {
    }

    /* JADX WARN: Removed duplicated region for block: B:9:0x0023 A[PHI: r8
  0x0023: PHI (r8v8 java.lang.String) = (r8v2 java.lang.String), (r8v0 java.lang.String), (r8v0 java.lang.String) binds: [B:20:0x0068, B:11:0x003f, B:7:0x0020] A[DONT_GENERATE, DONT_INLINE]] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public SyslogWriter(java.lang.String r8) {
        /*
            r7 = this;
            java.lang.String r0 = ". All logging will FAIL."
            r7.<init>()
            r1 = 514(0x202, float:7.2E-43)
            r7.SYSLOG_PORT = r1
            org.apache.log4j.helpers.SyslogWriter.syslogHost = r8
            if (r8 == 0) goto Lb7
            java.lang.String r2 = "["
            int r3 = r8.indexOf(r2)
            r4 = -1
            if (r3 != r4) goto L25
            r3 = 58
            int r5 = r8.indexOf(r3)
            int r3 = r8.lastIndexOf(r3)
            if (r5 != r3) goto L23
            goto L25
        L23:
            r2 = r4
            goto L6e
        L25:
            java.net.URL r3 = new java.net.URL     // Catch: java.net.MalformedURLException -> L67
            java.lang.StringBuffer r5 = new java.lang.StringBuffer     // Catch: java.net.MalformedURLException -> L67
            r5.<init>()     // Catch: java.net.MalformedURLException -> L67
            java.lang.String r6 = "http://"
            r5.append(r6)     // Catch: java.net.MalformedURLException -> L67
            r5.append(r8)     // Catch: java.net.MalformedURLException -> L67
            java.lang.String r5 = r5.toString()     // Catch: java.net.MalformedURLException -> L67
            r3.<init>(r5)     // Catch: java.net.MalformedURLException -> L67
            java.lang.String r5 = r3.getHost()     // Catch: java.net.MalformedURLException -> L67
            if (r5 == 0) goto L23
            java.lang.String r8 = r3.getHost()     // Catch: java.net.MalformedURLException -> L67
            boolean r2 = r8.startsWith(r2)     // Catch: java.net.MalformedURLException -> L67
            if (r2 == 0) goto L62
            int r2 = r8.length()     // Catch: java.net.MalformedURLException -> L67
            r5 = 1
            int r2 = r2 - r5
            char r2 = r8.charAt(r2)     // Catch: java.net.MalformedURLException -> L67
            r6 = 93
            if (r2 != r6) goto L62
            int r2 = r8.length()     // Catch: java.net.MalformedURLException -> L67
            int r2 = r2 - r5
            java.lang.String r8 = r8.substring(r5, r2)     // Catch: java.net.MalformedURLException -> L67
        L62:
            int r2 = r3.getPort()     // Catch: java.net.MalformedURLException -> L67
            goto L6e
        L67:
            r2 = move-exception
            java.lang.String r3 = "Malformed URL: will attempt to interpret as InetAddress."
            org.apache.log4j.helpers.LogLog.error(r3, r2)
            goto L23
        L6e:
            if (r2 != r4) goto L71
            goto L72
        L71:
            r1 = r2
        L72:
            r7.port = r1
            java.net.InetAddress r1 = java.net.InetAddress.getByName(r8)     // Catch: java.net.UnknownHostException -> L7b
            r7.address = r1     // Catch: java.net.UnknownHostException -> L7b
            goto L93
        L7b:
            r1 = move-exception
            java.lang.StringBuffer r2 = new java.lang.StringBuffer
            r2.<init>()
            java.lang.String r3 = "Could not find "
            r2.append(r3)
            r2.append(r8)
            r2.append(r0)
            java.lang.String r2 = r2.toString()
            org.apache.log4j.helpers.LogLog.error(r2, r1)
        L93:
            java.net.DatagramSocket r1 = new java.net.DatagramSocket     // Catch: java.net.SocketException -> L9b
            r1.<init>()     // Catch: java.net.SocketException -> L9b
            r7.ds = r1     // Catch: java.net.SocketException -> L9b
            goto Lb6
        L9b:
            r1 = move-exception
            r1.printStackTrace()
            java.lang.StringBuffer r2 = new java.lang.StringBuffer
            r2.<init>()
            java.lang.String r3 = "Could not instantiate DatagramSocket to "
            r2.append(r3)
            r2.append(r8)
            r2.append(r0)
            java.lang.String r8 = r2.toString()
            org.apache.log4j.helpers.LogLog.error(r8, r1)
        Lb6:
            return
        Lb7:
            java.lang.NullPointerException r8 = new java.lang.NullPointerException
            java.lang.String r0 = "syslogHost"
            r8.<init>(r0)
            throw r8
        */
        throw new UnsupportedOperationException("Method not decompiled: org.apache.log4j.helpers.SyslogWriter.<init>(java.lang.String):void");
    }

    @Override // java.io.Writer
    public void write(char[] cArr, int i, int i2) throws IOException {
        write(new String(cArr, i, i2));
    }

    @Override // java.io.Writer
    public void write(String str) throws IOException {
        byte[] bytes = str.getBytes();
        DatagramPacket datagramPacket = new DatagramPacket(bytes, bytes.length, this.address, this.port);
        DatagramSocket datagramSocket = this.ds;
        if (datagramSocket == null || this.address == null) {
            return;
        }
        datagramSocket.send(datagramPacket);
    }
}
