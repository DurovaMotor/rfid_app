package org.apache.log4j.or;

/* JADX INFO: loaded from: classes.dex */
class DefaultRenderer implements ObjectRenderer {
    DefaultRenderer() {
    }

    @Override // org.apache.log4j.or.ObjectRenderer
    public String doRender(Object obj) {
        return obj.toString();
    }
}
