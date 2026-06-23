package a;

import android.content.Context;
import java.io.IOException;
import java.io.InputStream;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public class b extends Thread {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Context f1a;
    private a c;
    private String d;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private InputStream f2b = null;
    private AtomicBoolean e = new AtomicBoolean(false);
    private boolean f = false;
    private int g = 0;

    public interface a {
        void a();

        void a(byte[] bArr);
    }

    public b(Context context, String str, a aVar) {
        this.f1a = context;
        this.d = str;
        this.c = aVar;
    }

    public int a() {
        if (this.g == 0 || this.f2b == null) {
            d();
        }
        return this.g;
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public void run() {
        try {
            g();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    private void g() throws IOException {
        d();
        byte[] bArr = new byte[1024];
        byte b2 = 1;
        this.e.set(true);
        this.f = true;
        while (this.f) {
            if (!this.e.get()) {
                try {
                    Thread.sleep(100L);
                } catch (InterruptedException e) {
                    e.printStackTrace();
                }
            } else {
                int i = this.f2b.read(bArr);
                if (i == -1) {
                    if (this.c != null) {
                        f();
                        this.c.a();
                        return;
                    }
                    return;
                }
                byte[] bArrA = h.a(bArr, i, b2);
                a aVar = this.c;
                if (aVar != null) {
                    aVar.a(bArrA);
                }
                b2 = (byte) (b2 + 1);
                this.e.set(false);
            }
        }
    }

    public void b() {
        this.e.set(true);
    }

    public void c() {
        f();
        this.c = null;
    }

    private void f() {
        this.f = false;
        this.e.set(false);
        this.g = 0;
        e();
    }

    private void d() {
        if (this.f2b == null) {
            try {
                InputStream inputStreamA = h.a(this.f1a, this.d);
                this.f2b = inputStreamA;
                this.g = inputStreamA.available();
                d.a("fileByteSize = " + this.g);
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }

    private void e() {
        InputStream inputStream = this.f2b;
        if (inputStream != null) {
            try {
                inputStream.close();
                this.f2b = null;
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }
}
