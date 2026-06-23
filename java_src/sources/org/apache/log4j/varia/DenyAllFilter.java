package org.apache.log4j.varia;

import org.apache.log4j.spi.Filter;
import org.apache.log4j.spi.LoggingEvent;

/* JADX INFO: loaded from: classes.dex */
public class DenyAllFilter extends Filter {
    @Override // org.apache.log4j.spi.Filter
    public int decide(LoggingEvent loggingEvent) {
        return -1;
    }

    public String[] getOptionStrings() {
        return null;
    }

    public void setOption(String str, String str2) {
    }
}
