package com.uhf.util;

import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes.dex */
public class ThreadUtil {
    private ExecutorService executors;

    private ThreadUtil() {
        this.executors = Executors.newFixedThreadPool(3);
    }

    public static ThreadUtil getInstance() {
        return MySingleton.instance;
    }

    static class MySingleton {
        static final ThreadUtil instance = new ThreadUtil();

        MySingleton() {
        }
    }

    public ExecutorService getExService() {
        return this.executors;
    }
}
