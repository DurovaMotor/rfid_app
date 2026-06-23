package android.rmapi.listener;

/* JADX INFO: loaded from: classes.dex */
public interface RFIDInterface {
    void GET_ANTENNA(CallbackListener callbackListener);

    void GET_PROTO_MASK(CallbackListener callbackListener);

    void HSURM_Down_LoadFw(String str, String str2, CallbackListener callbackListener);

    void HSURM_ERASEGB_TAG(int i, String str, int i2, int i3, int i4, CallbackListener callbackListener);

    void HSURM_GETFREQUENCY_POINT(CallbackListener callbackListener);

    void HSURM_GET_DUTY_CYCLE(CallbackListener callbackListener);

    void HSURM_GET_INFO(CallbackListener callbackListener);

    void HSURM_Get_ANT_PWR(CallbackListener callbackListener);

    void HSURM_Get_RF_Prm(int i, CallbackListener callbackListener);

    void HSURM_INVENTORYISO_CONTINUE(int i, int i2, RFID_Callbacklistener rFID_Callbacklistener);

    void HSURM_INVENTORYISO_CONTINUE_customize(int i, int i2, int i3, int i4, RFID_Callbacklistener rFID_Callbacklistener);

    void HSURM_KILLGB_TAG(String str, CallbackListener callbackListener);

    void HSURM_KILLISO_TAG(String str, CallbackListener callbackListener);

    void HSURM_LOCKGB_TAG(String str, int i, int i2, int i3, CallbackListener callbackListener);

    void HSURM_LOCKISO_TAG(String str, int i, int i2, CallbackListener callbackListener);

    void HSURM_LOSSPOWER_TEST(int i, CallbackListener callbackListener);

    void HSURM_Multi_Get_Fre(CallbackListener callbackListener);

    void HSURM_Multi_Set_Fre(int i, String str, int i2, int i3, CallbackListener callbackListener);

    void HSURM_POWER_SCALE_GET_TEST(CallbackListener callbackListener);

    void HSURM_POWER_SCALE_SET_TEST(int i, int i2, int i3, int i4, int i5, int i6, CallbackListener callbackListener);

    void HSURM_READ_ISO_GJB_TAG(int i, int i2, int i3, String str, int i4, int i5, int i6, int i7, String str2, int i8, int i9, int i10, Read_Callbacklistener read_Callbacklistener);

    void HSURM_READ_LOG(CallbackListener callbackListener);

    void HSURM_READ_TAG(String str, int i, int i2, int i3, Read_Callbacklistener read_Callbacklistener);

    void HSURM_REBOOT(CallbackListener callbackListener);

    void HSURM_RESTORE_SETTING(CallbackListener callbackListener);

    void HSURM_SAVE_SETTING(CallbackListener callbackListener);

    void HSURM_SELECTMASK(String str, int i, CallbackListener callbackListener);

    void HSURM_SELECTMASK_CANCLE(CallbackListener callbackListener);

    void HSURM_SELECTMASK_CANCLE_GJB(CallbackListener callbackListener);

    void HSURM_SELECTMASK_GJB(String str, CallbackListener callbackListener);

    void HSURM_SETFREQUENCY_POINT(int[] iArr, int i, int i2, CallbackListener callbackListener);

    void HSURM_SET_DUTY_CYCLE(int i, int i2, boolean z, CallbackListener callbackListener);

    void HSURM_STOP_GJB();

    void HSURM_STOP_INVENTORY();

    void HSURM_STOP_READ_GJB();

    void HSURM_STOP_READ_TAG();

    void HSURM_Set_ANT_PWR(int i, CallbackListener callbackListener);

    void HSURM_Set_RF_Prm(int i, int i2, CallbackListener callbackListener);

    void HSURM_TEMPERATURE_GET(CallbackListener callbackListener);

    void HSURM_TEMPERATURE_SET(int i, CallbackListener callbackListener);

    void HSURM_WRITEGB_TAG(int i, String str, int i2, int i3, int i4, String str2, CallbackListener callbackListener);

    void HSURM_WRITEISO_TAG(String str, int i, int i2, int i3, String str2, CallbackListener callbackListener);

    void IDATA_INVENTORY_MODEL_GET(CallbackListener callbackListener);

    void IDATA_INVENTORY_MODEL_SET(int i, CallbackListener callbackListener);

    void SET_ANTENNA(int i, CallbackListener callbackListener);

    void SET_PROTO_MASK(int i, int i2, CallbackListener callbackListener);
}
