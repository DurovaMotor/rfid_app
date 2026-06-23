package org.apache.log4j.net;

import java.io.IOException;
import java.io.PrintWriter;
import java.net.ServerSocket;
import java.net.Socket;
import java.util.Enumeration;
import java.util.Vector;
import org.apache.log4j.AppenderSkeleton;
import org.apache.log4j.Layout;
import org.apache.log4j.helpers.LogLog;
import org.apache.log4j.spi.LoggingEvent;

/* JADX INFO: loaded from: classes.dex */
public class TelnetAppender extends AppenderSkeleton {
    private int port = 23;
    private SocketHandler sh;

    @Override // org.apache.log4j.AppenderSkeleton, org.apache.log4j.Appender
    public boolean requiresLayout() {
        return true;
    }

    @Override // org.apache.log4j.AppenderSkeleton, org.apache.log4j.spi.OptionHandler
    public void activateOptions() {
        try {
            SocketHandler socketHandler = new SocketHandler(this.port);
            this.sh = socketHandler;
            socketHandler.start();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public int getPort() {
        return this.port;
    }

    public void setPort(int i) {
        this.port = i;
    }

    @Override // org.apache.log4j.AppenderSkeleton, org.apache.log4j.Appender
    public void close() {
        this.sh.finalize();
    }

    @Override // org.apache.log4j.AppenderSkeleton
    protected void append(LoggingEvent loggingEvent) {
        String[] throwableStrRep;
        this.sh.send(this.layout.format(loggingEvent));
        if (!this.layout.ignoresThrowable() || (throwableStrRep = loggingEvent.getThrowableStrRep()) == null) {
            return;
        }
        for (String str : throwableStrRep) {
            this.sh.send(str);
            this.sh.send(Layout.LINE_SEP);
        }
    }

    protected class SocketHandler extends Thread {
        private ServerSocket serverSocket;
        private boolean done = false;
        private Vector writers = new Vector();
        private Vector connections = new Vector();
        private int MAX_CONNECTIONS = 20;

        public void finalize() {
            Enumeration enumerationElements = this.connections.elements();
            while (enumerationElements.hasMoreElements()) {
                try {
                    ((Socket) enumerationElements.nextElement()).close();
                } catch (Exception unused) {
                }
            }
            try {
                this.serverSocket.close();
            } catch (Exception unused2) {
            }
            this.done = true;
        }

        public void send(String str) {
            Enumeration enumerationElements = this.connections.elements();
            Enumeration enumerationElements2 = this.writers.elements();
            while (enumerationElements2.hasMoreElements()) {
                Socket socket = (Socket) enumerationElements.nextElement();
                PrintWriter printWriter = (PrintWriter) enumerationElements2.nextElement();
                printWriter.print(str);
                if (printWriter.checkError()) {
                    this.connections.remove(socket);
                    this.writers.remove(printWriter);
                }
            }
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            while (!this.done) {
                try {
                    Socket socketAccept = this.serverSocket.accept();
                    PrintWriter printWriter = new PrintWriter(socketAccept.getOutputStream());
                    if (this.connections.size() < this.MAX_CONNECTIONS) {
                        this.connections.addElement(socketAccept);
                        this.writers.addElement(printWriter);
                        StringBuffer stringBuffer = new StringBuffer();
                        stringBuffer.append("TelnetAppender v1.0 (");
                        stringBuffer.append(this.connections.size());
                        stringBuffer.append(" active connections)\r\n\r\n");
                        printWriter.print(stringBuffer.toString());
                        printWriter.flush();
                    } else {
                        printWriter.print("Too many connections.\r\n");
                        printWriter.flush();
                        socketAccept.close();
                    }
                } catch (Exception e) {
                    LogLog.error("Encountered error while in SocketHandler loop.", e);
                }
            }
        }

        public SocketHandler(int i) throws IOException {
            this.serverSocket = new ServerSocket(i);
        }
    }
}
