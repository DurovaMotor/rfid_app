package a;

import android.content.Context;
import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final byte[] f7a = {-67, 0, 21, 0, -88};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static a f8b = new a();

    public static byte[] a() {
        return new byte[]{4};
    }

    public static byte[] c() {
        return f7a;
    }

    public static byte[] a(String str, int i, String str2) {
        byte[] bytes = (i + "").getBytes();
        d.a("byteFileSize = " + Arrays.toString(bytes));
        return a(Arrays.copyOf(a(a(str.getBytes(), new byte[]{0}, bytes), new byte[]{0}, str2.getBytes()), 1024), 1024, (byte) 0);
    }

    public static byte[] a(byte[] bArr, int i, byte b2) throws IOException {
        byte[] bArrA = a(b2, bArr.length == 1024 ? (byte) 2 : (byte) 1);
        if (i < bArr.length) {
            while (i < bArr.length) {
                bArr[i] = 26;
                i++;
            }
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        DataOutputStream dataOutputStream = new DataOutputStream(byteArrayOutputStream);
        dataOutputStream.writeShort((short) f8b.a(bArr));
        dataOutputStream.close();
        return a(bArrA, bArr, byteArrayOutputStream.toByteArray());
    }

    public static byte[] b() {
        return a(new byte[1024], 1024, (byte) 0);
    }

    public static InputStream a(Context context, String str) {
        return new c().a(context, str);
    }

    private static byte[] a(byte b2, byte b3) {
        byte b4 = (byte) (b2 % 598);
        return a(new byte[]{b3}, new byte[]{b4}, new byte[]{(byte) (~b4)});
    }

    private static byte[] a(byte[] bArr, byte[] bArr2, byte[] bArr3) {
        int length = bArr.length;
        int length2 = bArr2.length;
        int length3 = bArr3.length;
        int i = length + length2;
        byte[] bArr4 = new byte[i + length3];
        System.arraycopy(bArr, 0, bArr4, 0, length);
        System.arraycopy(bArr2, 0, bArr4, length, length2);
        System.arraycopy(bArr3, 0, bArr4, i, length3);
        return bArr4;
    }
}
