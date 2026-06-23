package org.apache.log4j.helpers;

import java.io.File;

/* JADX INFO: loaded from: classes.dex */
public abstract class FileWatchdog extends Thread {
    public static final long DEFAULT_DELAY = 60000;
    File file;
    protected String filename;
    protected long delay = DEFAULT_DELAY;
    long lastModif = 0;
    boolean warnedAlready = false;
    boolean interrupted = false;

    protected abstract void doOnChange();

    protected FileWatchdog(String str) {
        this.filename = str;
        this.file = new File(str);
        setDaemon(true);
        checkAndConfigure();
    }

    public void setDelay(long j) {
        this.delay = j;
    }

    protected void checkAndConfigure() {
        try {
            if (this.file.exists()) {
                long jLastModified = this.file.lastModified();
                if (jLastModified > this.lastModif) {
                    this.lastModif = jLastModified;
                    doOnChange();
                    this.warnedAlready = false;
                    return;
                }
                return;
            }
            if (this.warnedAlready) {
                return;
            }
            StringBuffer stringBuffer = new StringBuffer();
            stringBuffer.append("[");
            stringBuffer.append(this.filename);
            stringBuffer.append("] does not exist.");
            LogLog.debug(stringBuffer.toString());
            this.warnedAlready = true;
        } catch (SecurityException unused) {
            StringBuffer stringBuffer2 = new StringBuffer();
            stringBuffer2.append("Was not allowed to read check file existance, file:[");
            stringBuffer2.append(this.filename);
            stringBuffer2.append("].");
            LogLog.warn(stringBuffer2.toString());
            this.interrupted = true;
        }
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public void run() {
        while (!this.interrupted) {
            try {
                Thread.currentThread();
                Thread.sleep(this.delay);
            } catch (InterruptedException unused) {
            }
            checkAndConfigure();
        }
    }
}
