package com.uhf.uhfdemo;

/* JADX INFO: loaded from: classes.dex */
public class RFIDWithUHF {

    public enum BankEnum {
        RESERVED((byte) 0),
        UII((byte) 1),
        TID((byte) 2),
        USER((byte) 3);


        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final byte f18a;

        public final byte getValue() {
            return this.f18a;
        }

        BankEnum(byte b2) {
            this.f18a = b2;
        }
    }
}
