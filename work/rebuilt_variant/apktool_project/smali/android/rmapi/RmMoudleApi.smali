.class public Landroid/rmapi/RmMoudleApi;
.super Ljava/lang/Object;
.source ""


# instance fields
.field private serialHelper:Lb/d;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    new-instance v0, Lb/d;

    invoke-direct {v0}, Lb/d;-><init>()V

    iput-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    return-void
.end method


# virtual methods
.method public GET_PROTO_MASK(Landroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 47
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1}, Lb/d;->a(Landroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public HSURM_Down_LoadFw(Ljava/lang/String;Ljava/lang/String;Landroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 116
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1, p2, p3}, Lb/d;->a(Ljava/lang/String;Ljava/lang/String;Landroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public HSURM_GETFREQUENCY_POINT(Landroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 112
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1}, Lb/d;->b(Landroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public HSURM_GET_DUTY_CYCLE(Landroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 104
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1}, Lb/d;->c(Landroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public HSURM_GET_INFO(Landroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 87
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1}, Lb/d;->d(Landroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public HSURM_Get_ANT_PWR(Landroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 30
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1}, Lb/d;->e(Landroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public HSURM_INVENTORYISO_CONTINUE(IILandroid/rmapi/listener/RFID_Callbacklistener;)V
    .locals 1

    .line 56
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1, p2, p3}, Lb/d;->a(IILandroid/rmapi/listener/RFID_Callbacklistener;)V

    return-void
.end method

.method public HSURM_KILLISO_TAG(Ljava/lang/String;Landroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 83
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1, p2}, Lb/d;->a(Ljava/lang/String;Landroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public HSURM_LOCKISO_TAG(Ljava/lang/String;IILandroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 69
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1, p2, p3, p4}, Lb/d;->a(Ljava/lang/String;IILandroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public HSURM_LOSSPOWER_TEST(ILandroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 120
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1, p2}, Lb/d;->a(ILandroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public HSURM_Multi_Get_Fre(Landroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 43
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1}, Lb/d;->f(Landroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public HSURM_Multi_Set_Fre(ILjava/lang/String;IILandroid/rmapi/listener/CallbackListener;)V
    .locals 6

    .line 39
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    move v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lb/d;->a(ILjava/lang/String;IILandroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public HSURM_POWER_SCALE_GET_TEST(Landroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 124
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1}, Lb/d;->g(Landroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public HSURM_POWER_SCALE_SET_TEST(IIIIIILandroid/rmapi/listener/CallbackListener;)V
    .locals 8

    .line 129
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move-object v7, p7

    invoke-virtual/range {v0 .. v7}, Lb/d;->a(IIIIIILandroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public HSURM_READ_TAG(Ljava/lang/String;IIILandroid/rmapi/listener/Read_Callbacklistener;)V
    .locals 6

    .line 79
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lb/d;->a(Ljava/lang/String;IIILandroid/rmapi/listener/Read_Callbacklistener;)V

    return-void
.end method

.method public HSURM_SELECTMASK(Ljava/lang/String;ILandroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 64
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1, p2, p3}, Lb/d;->a(Ljava/lang/String;ILandroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public HSURM_SETFREQUENCY_POINT([IIILandroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 108
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1, p2, p3, p4}, Lb/d;->a([IIILandroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public HSURM_SET_DUTY_CYCLE(IIZLandroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 100
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1, p2, p3, p4}, Lb/d;->a(IIZLandroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public HSURM_STOP_INVENTORY()V
    .locals 1

    .line 60
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0}, Lb/d;->a()V

    return-void
.end method

.method public HSURM_Set_ANT_PWR(ILandroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 34
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1, p2}, Lb/d;->b(ILandroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public HSURM_TEMPERATURE_GET(Landroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 133
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1}, Lb/d;->h(Landroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public HSURM_WRITEISO_TAG(Ljava/lang/String;IIILjava/lang/String;Landroid/rmapi/listener/CallbackListener;)V
    .locals 7

    .line 74
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Lb/d;->a(Ljava/lang/String;IIILjava/lang/String;Landroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public IDATA_GET_QUERY(ILandroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 177
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1, p2}, Lb/d;->c(ILandroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public IDATA_GET_READ_MODE(Landroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 185
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1}, Lb/d;->i(Landroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public IDATA_GET_SELECT(ILandroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 169
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1, p2}, Lb/d;->d(ILandroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public IDATA_INVENTORY_GB(IILandroid/rmapi/listener/RFID_Callbacklistener;)V
    .locals 1

    .line 137
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1, p2, p3}, Lb/d;->b(IILandroid/rmapi/listener/RFID_Callbacklistener;)V

    return-void
.end method

.method public IDATA_INVENTORY_MODEL_GET(Landroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 95
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1}, Lb/d;->j(Landroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public IDATA_INVENTORY_MODEL_SET(ILandroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 91
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1, p2}, Lb/d;->e(ILandroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public IDATA_KILL_GB_TAG(Ljava/lang/String;Landroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 161
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1, p2}, Lb/d;->b(Ljava/lang/String;Landroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public IDATA_LOCK_GB_TAG(Ljava/lang/String;IIILandroid/rmapi/listener/CallbackListener;)V
    .locals 6

    .line 157
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lb/d;->a(Ljava/lang/String;IIILandroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public IDATA_Quantity_Notification(I)V
    .locals 1

    .line 189
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1}, Lb/d;->a(I)V

    return-void
.end method

.method public IDATA_READ_GB_TAG(Ljava/lang/String;IIILandroid/rmapi/listener/Read_Callbacklistener;)V
    .locals 6

    .line 149
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lb/d;->b(Ljava/lang/String;IIILandroid/rmapi/listener/Read_Callbacklistener;)V

    return-void
.end method

.method public IDATA_SET_QUERY(IIIILandroid/rmapi/listener/CallbackListener;)V
    .locals 6

    .line 173
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lb/d;->a(IIIILandroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public IDATA_SET_READ_MODE(IIILandroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 181
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1, p2, p3, p4}, Lb/d;->a(IIILandroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public IDATA_SET_SELECT(IIIIIILjava/lang/String;Landroid/rmapi/listener/CallbackListener;)V
    .locals 10

    move-object v0, p0

    .line 165
    iget-object v1, v0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    invoke-virtual/range {v1 .. v9}, Lb/d;->a(IIIIIILjava/lang/String;Landroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public IDATA_SET_SELECTMASK(Ljava/lang/String;ILandroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 145
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1, p2, p3}, Lb/d;->b(Ljava/lang/String;ILandroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public IDATA_STOP_INVENTORY_GB()V
    .locals 1

    .line 141
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0}, Lb/d;->b()V

    return-void
.end method

.method public IDATA_WRITE_GB_TAG(Ljava/lang/String;IIILjava/lang/String;Landroid/rmapi/listener/CallbackListener;)V
    .locals 7

    .line 153
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Lb/d;->b(Ljava/lang/String;IIILjava/lang/String;Landroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public SET_PROTO_MASK(ILandroid/rmapi/listener/CallbackListener;)V
    .locals 1

    .line 51
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1, p2}, Lb/d;->f(ILandroid/rmapi/listener/CallbackListener;)V

    return-void
.end method

.method public close()V
    .locals 1

    .line 26
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0}, Lb/d;->c()V

    return-void
.end method

.method public open()V
    .locals 1

    .line 22
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0}, Lb/d;->d()V

    return-void
.end method

.method public setBaudRate(I)Z
    .locals 1

    .line 14
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1}, Lb/d;->b(I)Z

    move-result p1

    return p1
.end method

.method public setPort(Ljava/lang/String;)Z
    .locals 1

    .line 18
    iget-object v0, p0, Landroid/rmapi/RmMoudleApi;->serialHelper:Lb/d;

    invoke-virtual {v0, p1}, Lb/d;->b(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
