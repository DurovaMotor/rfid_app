package org.apache.log4j;

import org.apache.log4j.helpers.AppenderAttachableImpl;
import org.apache.log4j.helpers.BoundedFIFO;

/* JADX INFO: loaded from: classes.dex */
class Dispatcher extends Thread {
    private AppenderAttachableImpl aai;
    private BoundedFIFO bf;
    AsyncAppender container;
    private boolean interrupted = false;

    Dispatcher(BoundedFIFO boundedFIFO, AsyncAppender asyncAppender) {
        this.bf = boundedFIFO;
        this.container = asyncAppender;
        this.aai = asyncAppender.aai;
        setDaemon(true);
        setPriority(1);
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append("Dispatcher-");
        stringBuffer.append(getName());
        setName(stringBuffer.toString());
    }

    void close() {
        synchronized (this.bf) {
            this.interrupted = true;
            if (this.bf.length() == 0) {
                this.bf.notify();
            }
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:19:0x0032, code lost:
    
        r0 = r3.container.aai;
     */
    /* JADX WARN: Code restructure failed: missing block: B:20:0x0036, code lost:
    
        monitor-enter(r0);
     */
    /* JADX WARN: Code restructure failed: missing block: B:22:0x0039, code lost:
    
        if (r3.aai == null) goto L40;
     */
    /* JADX WARN: Code restructure failed: missing block: B:23:0x003b, code lost:
    
        if (r1 == null) goto L41;
     */
    /* JADX WARN: Code restructure failed: missing block: B:24:0x003d, code lost:
    
        r3.aai.appendLoopOnAppenders(r1);
     */
    @Override // java.lang.Thread, java.lang.Runnable
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void run() {
        /*
            r3 = this;
        L0:
            org.apache.log4j.helpers.BoundedFIFO r0 = r3.bf
            monitor-enter(r0)
            org.apache.log4j.helpers.BoundedFIFO r1 = r3.bf     // Catch: java.lang.Throwable -> L47
            int r1 = r1.length()     // Catch: java.lang.Throwable -> L47
            if (r1 != 0) goto L1e
            boolean r1 = r3.interrupted     // Catch: java.lang.Throwable -> L47
            if (r1 == 0) goto L11
            monitor-exit(r0)     // Catch: java.lang.Throwable -> L47
            goto L18
        L11:
            org.apache.log4j.helpers.BoundedFIFO r1 = r3.bf     // Catch: java.lang.InterruptedException -> L17 java.lang.Throwable -> L47
            r1.wait()     // Catch: java.lang.InterruptedException -> L17 java.lang.Throwable -> L47
            goto L1e
        L17:
            monitor-exit(r0)     // Catch: java.lang.Throwable -> L47
        L18:
            org.apache.log4j.helpers.AppenderAttachableImpl r0 = r3.aai
            r0.removeAllAppenders()
            return
        L1e:
            org.apache.log4j.helpers.BoundedFIFO r1 = r3.bf     // Catch: java.lang.Throwable -> L47
            org.apache.log4j.spi.LoggingEvent r1 = r1.get()     // Catch: java.lang.Throwable -> L47
            org.apache.log4j.helpers.BoundedFIFO r2 = r3.bf     // Catch: java.lang.Throwable -> L47
            boolean r2 = r2.wasFull()     // Catch: java.lang.Throwable -> L47
            if (r2 == 0) goto L31
            org.apache.log4j.helpers.BoundedFIFO r2 = r3.bf     // Catch: java.lang.Throwable -> L47
            r2.notify()     // Catch: java.lang.Throwable -> L47
        L31:
            monitor-exit(r0)     // Catch: java.lang.Throwable -> L47
            org.apache.log4j.AsyncAppender r0 = r3.container
            org.apache.log4j.helpers.AppenderAttachableImpl r0 = r0.aai
            monitor-enter(r0)
            org.apache.log4j.helpers.AppenderAttachableImpl r2 = r3.aai     // Catch: java.lang.Throwable -> L44
            if (r2 == 0) goto L42
            if (r1 == 0) goto L42
            org.apache.log4j.helpers.AppenderAttachableImpl r2 = r3.aai     // Catch: java.lang.Throwable -> L44
            r2.appendLoopOnAppenders(r1)     // Catch: java.lang.Throwable -> L44
        L42:
            monitor-exit(r0)     // Catch: java.lang.Throwable -> L44
            goto L0
        L44:
            r1 = move-exception
            monitor-exit(r0)
            throw r1
        L47:
            r1 = move-exception
            monitor-exit(r0)
            throw r1
        */
        throw new UnsupportedOperationException("Method not decompiled: org.apache.log4j.Dispatcher.run():void");
    }
}
