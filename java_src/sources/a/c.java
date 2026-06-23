package a;

import android.content.Context;
import java.io.BufferedInputStream;
import java.io.FileInputStream;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public class c {
    InputStream a(Context context, String str) {
        return new BufferedInputStream(new FileInputStream(str), 32768);
    }
}
