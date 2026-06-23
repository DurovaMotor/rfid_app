package a;

import a.b;
import android.content.Context;
import android.util.Log;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class f implements b.a {
    private static int j;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Context f3a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private String f4b;
    private String c;
    private g e;
    private a.b f;
    private String d = "";
    private int g = 0;
    private byte[] h = null;
    private int i = 0;

    public f(Context context, String str, String str2, g gVar) {
        this.c = "";
        new a(this);
        this.f4b = str;
        this.c = str2;
        this.f3a = context;
        this.e = gVar;
    }

    public void b() {
        d();
    }

    public void c() {
        this.g = 0;
        this.h = null;
        this.i = 0;
        a.b bVar = this.f;
        if (bVar != null) {
            bVar.c();
        }
    }

    public void b(byte[] bArr) {
        if (bArr != null && bArr.length > 0) {
            d.b("YModem received " + bArr.length + " bytes.");
            int i = j;
            if (i == 0) {
                g(bArr);
                return;
            }
            if (i == 1) {
                f(bArr);
                return;
            }
            if (i == 2) {
                e(bArr);
                return;
            } else if (i == 3) {
                c(bArr);
                return;
            } else {
                if (i != 4) {
                    return;
                }
                d(bArr);
                return;
            }
        }
        d.b("The terminal do responsed something, but received nothing??");
    }

    private void d() {
        this.f = new a.b(this.f3a, this.f4b, this);
        j = 0;
        h(h.c());
    }

    private void g() {
        j = 1;
        d.b("sendFileName");
        try {
            h(h.a(this.c, this.f.a(), this.d));
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    private void h() {
        j = 2;
        d.b("startSendFileData");
        this.f.start();
    }

    @Override // a.b.a
    public void a(byte[] bArr) {
        h(bArr);
    }

    private void f() {
        j = 3;
        d.b("sendEOT");
        g gVar = this.e;
        if (gVar != null) {
            gVar.a(h.a());
        }
    }

    private void e() {
        j = 4;
        d.b("sendEND");
        g gVar = this.e;
        if (gVar != null) {
            try {
                gVar.a(h.b());
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }

    private void h(byte[] bArr) {
        g gVar = this.e;
        if (gVar == null || bArr == null) {
            return;
        }
        this.h = bArr;
        gVar.a(bArr);
    }

    private void g(byte[] bArr) {
        byte b2 = bArr[0];
        if (b2 == 67) {
            d.b("Received 'C'");
            this.i = 0;
            g();
            return;
        }
        a(b2);
    }

    private void f(byte[] bArr) {
        if (bArr.length == 2 && bArr[0] == 6 && bArr[1] == 67) {
            d.b("Received 'ACK C'");
            this.i = 0;
            h();
        } else if (bArr[0] == 67) {
            d.b("Received 'C'");
            a("Received 'C' without 'ACK' after sent file name");
        } else {
            a(bArr[0]);
        }
    }

    private void e(byte[] bArr) {
        if (bArr.length == 1 && bArr[0] == 6) {
            d.b("Received 'ACK'");
            this.i = 0;
            int length = this.g + this.h.length;
            this.g = length;
            try {
                if (this.e != null) {
                    this.e.a(length, this.f.a());
                }
            } catch (IOException e) {
                e.printStackTrace();
            }
            this.f.b();
            return;
        }
        if (bArr.length == 1 && bArr[0] == 67) {
            d.b("Received 'C'");
            a("Received 'C' after sent file data");
        } else {
            a(bArr[0]);
        }
    }

    private void c(byte[] bArr) {
        if (bArr[0] == 6) {
            d.b("Received 'ACK'");
            this.i = 0;
            e();
        } else if (bArr[0] == 67) {
            a("Received 'C' after sent EOT");
        } else {
            a(bArr[0]);
        }
    }

    private void d(byte[] bArr) {
        if (bArr[0] == 6) {
            d.b("Received 'ACK'");
            c();
            if (this.e != null) {
                Log.e("TAG", "handleEnd: sendEnd");
                this.e.a();
            }
            this.i = 0;
            return;
        }
        if (new String(bArr).equals("MD5_OK")) {
            d.b("Received 'MD5_OK'");
            c();
            g gVar = this.e;
            if (gVar != null) {
                gVar.a();
                return;
            }
            return;
        }
        if (new String(bArr).equals("MD5_ERR")) {
            d.b("Received 'MD5_ERR'");
            c();
            g gVar2 = this.e;
            if (gVar2 != null) {
                gVar2.a("MD5 check failed!!!");
                return;
            }
            return;
        }
        a(bArr[0]);
    }

    private void a(int i) {
        if (i == 21) {
            d.b("Received 'NAK'");
            a("Received NAK");
        } else if (i == 24) {
            d.b("Received 'CAN'");
            g gVar = this.e;
            if (gVar != null) {
                gVar.a("Received CAN");
            }
            c();
        }
    }

    private void a(String str) {
        this.i++;
        d.b("Fail:" + str + " for " + this.i + " times");
        if (this.i < 6) {
            h(this.h);
            return;
        }
        c();
        g gVar = this.e;
        if (gVar != null) {
            gVar.a(str);
        }
    }

    @Override // a.b.a
    public void a() {
        f();
    }

    class a implements e {
        a(f fVar) {
        }
    }

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private Context f5a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private String f6b;
        private String c;
        private g d;

        public b a(String str) {
            return this;
        }

        public b a(Context context) {
            this.f5a = context;
            return this;
        }

        public b c(String str) {
            this.f6b = str;
            return this;
        }

        public b b(String str) {
            this.c = str;
            return this;
        }

        public b a(g gVar) {
            this.d = gVar;
            return this;
        }

        public f a() {
            return new f(this.f5a, this.f6b, this.c, this.d);
        }
    }
}
