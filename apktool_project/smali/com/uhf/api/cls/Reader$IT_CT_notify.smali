.class Lcom/uhf/api/cls/Reader$IT_CT_notify;
.super Ljava/lang/Object;
.source "Reader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/uhf/api/cls/Reader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "IT_CT_notify"
.end annotation


# instance fields
.field reader:Lcom/uhf/api/cls/Reader;

.field final synthetic this$0:Lcom/uhf/api/cls/Reader;


# direct methods
.method public constructor <init>(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader;)V
    .locals 0

    .line 4458
    iput-object p1, p0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4459
    iput-object p2, p0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->reader:Lcom/uhf/api/cls/Reader;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 17

    move-object/from16 v0, p0

    .line 4464
    :cond_0
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-boolean v1, v1, Lcom/uhf/api/cls/Reader;->isIT_CT_run:Z

    if-eqz v1, :cond_2a

    const/4 v1, 0x1

    new-array v2, v1, [I

    const/4 v3, 0x0

    aput v3, v2, v3

    .line 4469
    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-virtual {v4, v2}, Lcom/uhf/api/cls/Reader;->AsyncGetTagCount([I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v4

    .line 4471
    sget-object v5, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v4, v5, :cond_29

    .line 4472
    aget v4, v2, v3

    if-lez v4, :cond_4

    .line 4474
    new-instance v4, Ljava/util/Vector;

    invoke-direct {v4}, Ljava/util/Vector;-><init>()V

    move v5, v3

    .line 4475
    :goto_0
    aget v6, v2, v3

    if-ge v5, v6, :cond_3

    .line 4476
    new-instance v6, Lcom/uhf/api/cls/Reader$TAGINFO;

    iget-object v7, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-direct {v6, v7}, Lcom/uhf/api/cls/Reader$TAGINFO;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 4477
    iget-object v7, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-virtual {v7, v6}, Lcom/uhf/api/cls/Reader;->AsyncGetNextTag(Lcom/uhf/api/cls/Reader$TAGINFO;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v7

    .line 4478
    sget-object v8, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v7, v8, :cond_2

    .line 4481
    iget-object v7, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-object v7, v7, Lcom/uhf/api/cls/Reader;->quetagstr:Ljava/util/Vector;

    iget-object v8, v6, Lcom/uhf/api/cls/Reader$TAGINFO;->EpcId:[B

    invoke-static {v8}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/Vector;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    .line 4482
    iget-object v7, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-object v7, v7, Lcom/uhf/api/cls/Reader;->quetagstr:Ljava/util/Vector;

    iget-object v8, v6, Lcom/uhf/api/cls/Reader$TAGINFO;->EpcId:[B

    invoke-static {v8}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 4483
    iget-object v7, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v8, v7, Lcom/uhf/api/cls/Reader;->totalcount:I

    add-int/2addr v8, v1

    iput v8, v7, Lcom/uhf/api/cls/Reader;->totalcount:I

    .line 4487
    :cond_1
    invoke-virtual {v4, v6}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 4489
    :cond_2
    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {v2, v7}, Lcom/uhf/api/cls/Reader;->access$600(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader$READER_ERR;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 4495
    :cond_3
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v2

    new-array v2, v2, [Lcom/uhf/api/cls/Reader$TAGINFO;

    .line 4496
    invoke-virtual {v4, v2}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/uhf/api/cls/Reader$TAGINFO;

    check-cast v2, [Lcom/uhf/api/cls/Reader$TAGINFO;

    .line 4497
    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-object v4, v4, Lcom/uhf/api/cls/Reader;->readListeners:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_4

    array-length v4, v2

    if-lez v4, :cond_4

    .line 4499
    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-object v4, v4, Lcom/uhf/api/cls/Reader;->readListeners:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/uhf/api/cls/ReadListener;

    .line 4500
    iget-object v6, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->reader:Lcom/uhf/api/cls/Reader;

    invoke-interface {v5, v6, v2}, Lcom/uhf/api/cls/ReadListener;->tagRead(Lcom/uhf/api/cls/Reader;[Lcom/uhf/api/cls/Reader$TAGINFO;)V

    goto :goto_1

    .line 4509
    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-wide v6, v2, Lcom/uhf/api/cls/Reader;->IT_CT_start:J

    sub-long/2addr v4, v6

    .line 4511
    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v2, v2, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    const/16 v6, 0x16

    const-string v7, "Reader/Ex10fastmode"

    const/16 v8, 0x3e8

    const/16 v9, 0x14

    if-nez v2, :cond_9

    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-boolean v2, v2, Lcom/uhf/api/cls/Reader;->isIT_CT_run:Z

    if-eqz v2, :cond_9

    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v2, v2, Lcom/uhf/api/cls/Reader;->IT_CT_m1_keep:I

    mul-int/2addr v2, v8

    int-to-long v10, v2

    cmp-long v2, v4, v10

    if-ltz v2, :cond_9

    .line 4516
    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-object v2, v2, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v10, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7CT:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-ne v2, v10, :cond_8

    .line 4518
    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-virtual {v2}, Lcom/uhf/api/cls/Reader;->AsyncStopReading()Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v2

    .line 4519
    sget-object v10, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v2, v10, :cond_5

    .line 4520
    iget-object v10, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {v10, v2}, Lcom/uhf/api/cls/Reader;->access$600(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader$READER_ERR;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 4524
    :cond_5
    new-instance v10, Lcom/uhf/api/cls/Reader$CustomParam_ST;

    iget-object v11, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-direct {v10, v11}, Lcom/uhf/api/cls/Reader$CustomParam_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 4525
    iput-object v7, v10, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamName:Ljava/lang/String;

    new-array v11, v6, [B

    aput-byte v3, v11, v3

    aput-byte v9, v11, v1

    move v12, v3

    :goto_2
    if-ge v12, v9, :cond_6

    add-int/lit8 v13, v12, 0x2

    .line 4531
    aput-byte v3, v11, v13

    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    .line 4532
    :cond_6
    iput-object v11, v10, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    .line 4533
    iget-object v11, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    sget-object v12, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_CUSTOM:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {v11, v12, v10}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 4547
    iget-object v10, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-boolean v10, v10, Lcom/uhf/api/cls/Reader;->isIT_CT_run:Z

    if-eqz v10, :cond_7

    .line 4548
    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-object v10, v2, Lcom/uhf/api/cls/Reader;->pants:[I

    iget-object v11, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-object v11, v11, Lcom/uhf/api/cls/Reader;->pants:[I

    array-length v11, v11

    iget-object v12, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v12, v12, Lcom/uhf/api/cls/Reader;->poption:I

    invoke-virtual {v2, v10, v11, v12}, Lcom/uhf/api/cls/Reader;->AsyncStartReading([III)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v2

    .line 4552
    :cond_7
    sget-object v10, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v2, v10, :cond_8

    .line 4553
    iget-object v10, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {v10, v2}, Lcom/uhf/api/cls/Reader;->access$600(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader$READER_ERR;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 4557
    :cond_8
    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iput v1, v2, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    .line 4558
    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    iput-wide v10, v2, Lcom/uhf/api/cls/Reader;->IT_CT_start:J

    .line 4559
    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    iget-object v12, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-wide v12, v12, Lcom/uhf/api/cls/Reader;->IT_CT_start:J

    sub-long/2addr v10, v12

    iput-wide v10, v2, Lcom/uhf/api/cls/Reader;->vstaticstarttick:J

    .line 4562
    :cond_9
    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v2, v2, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    const/4 v10, 0x5

    const/4 v11, 0x6

    if-ne v2, v10, :cond_a

    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-boolean v2, v2, Lcom/uhf/api/cls/Reader;->isIT_CT_run:Z

    if-eqz v2, :cond_a

    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v2, v2, Lcom/uhf/api/cls/Reader;->IT_CT_m1_keep:I

    mul-int/2addr v2, v8

    int-to-long v12, v2

    cmp-long v2, v4, v12

    if-ltz v2, :cond_a

    .line 4565
    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iput v11, v2, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    .line 4567
    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    iput-wide v12, v2, Lcom/uhf/api/cls/Reader;->IT_CT_start:J

    .line 4568
    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    iget-object v14, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-wide v14, v14, Lcom/uhf/api/cls/Reader;->IT_CT_start:J

    sub-long/2addr v12, v14

    iput-wide v12, v2, Lcom/uhf/api/cls/Reader;->vstaticstarttick:J

    .line 4572
    :cond_a
    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v2, v2, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    const/4 v12, 0x3

    const/4 v13, 0x4

    const/4 v14, 0x2

    if-eqz v2, :cond_f

    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v2, v2, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    if-eq v2, v1, :cond_f

    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v2, v2, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    if-ne v2, v10, :cond_b

    goto :goto_4

    .line 4575
    :cond_b
    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v2, v2, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    if-eq v2, v14, :cond_e

    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v2, v2, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    if-ne v2, v12, :cond_c

    goto :goto_3

    .line 4577
    :cond_c
    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v2, v2, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    if-eq v2, v13, :cond_d

    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v2, v2, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    if-ne v2, v11, :cond_10

    .line 4578
    :cond_d
    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v8, v2, Lcom/uhf/api/cls/Reader;->IT_CT_m3_cycleread:I

    goto :goto_5

    .line 4576
    :cond_e
    :goto_3
    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v8, v2, Lcom/uhf/api/cls/Reader;->IT_CT_m2_cycle:I

    goto :goto_5

    .line 4574
    :cond_f
    :goto_4
    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v8, v2, Lcom/uhf/api/cls/Reader;->IT_CT_m1_cycle:I

    .line 4582
    :cond_10
    :goto_5
    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-wide v9, v2, Lcom/uhf/api/cls/Reader;->vstaticstarttick:J

    sub-long v9, v4, v9

    move-object/from16 v16, v7

    int-to-long v6, v8

    cmp-long v6, v9, v6

    if-ltz v6, :cond_28

    .line 4586
    iget-object v6, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iput-wide v4, v6, Lcom/uhf/api/cls/Reader;->vstaticstarttick:J

    .line 4588
    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v4, v4, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    if-ne v4, v1, :cond_11

    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-boolean v4, v4, Lcom/uhf/api/cls/Reader;->isIT_CT_run:Z

    if-eqz v4, :cond_11

    .line 4590
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v1, v1, Lcom/uhf/api/cls/Reader;->totalcount:I

    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v2, v2, Lcom/uhf/api/cls/Reader;->totalcountlast:I

    sub-int/2addr v1, v2

    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v2, v2, Lcom/uhf/api/cls/Reader;->IT_CT_m1_toma:I

    if-ge v1, v2, :cond_27

    .line 4592
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iput v13, v1, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    .line 4593
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iput v3, v1, Lcom/uhf/api/cls/Reader;->IT_CT_c:I

    .line 4594
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/uhf/api/cls/Reader;->IT_CT_start:J

    .line 4595
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-wide v4, v4, Lcom/uhf/api/cls/Reader;->IT_CT_start:J

    sub-long/2addr v2, v4

    iput-wide v2, v1, Lcom/uhf/api/cls/Reader;->vstaticstarttick:J

    goto/16 :goto_9

    .line 4598
    :cond_11
    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v4, v4, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    if-ne v4, v14, :cond_15

    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-boolean v4, v4, Lcom/uhf/api/cls/Reader;->isIT_CT_run:Z

    if-eqz v4, :cond_15

    .line 4601
    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-virtual {v2}, Lcom/uhf/api/cls/Reader;->AsyncStopReading()Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v2

    .line 4602
    sget-object v3, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v2, v3, :cond_12

    .line 4603
    iget-object v3, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {v3, v2}, Lcom/uhf/api/cls/Reader;->access$600(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader$READER_ERR;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 4607
    :cond_12
    iget-object v3, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-boolean v3, v3, Lcom/uhf/api/cls/Reader;->isIT_CT_run:Z

    if-eqz v3, :cond_13

    .line 4608
    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-object v3, v2, Lcom/uhf/api/cls/Reader;->pants:[I

    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-object v4, v4, Lcom/uhf/api/cls/Reader;->pants:[I

    array-length v4, v4

    iget-object v5, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v5, v5, Lcom/uhf/api/cls/Reader;->poption:I

    invoke-virtual {v2, v3, v4, v5}, Lcom/uhf/api/cls/Reader;->AsyncStartReading([III)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v2

    .line 4612
    :cond_13
    sget-object v3, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v2, v3, :cond_14

    .line 4613
    iget-object v3, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {v3, v2}, Lcom/uhf/api/cls/Reader;->access$600(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader$READER_ERR;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 4616
    :cond_14
    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v3, v2, Lcom/uhf/api/cls/Reader;->IT_CT_c:I

    add-int/2addr v3, v1

    iput v3, v2, Lcom/uhf/api/cls/Reader;->IT_CT_c:I

    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v1, v1, Lcom/uhf/api/cls/Reader;->IT_CT_m2_keepcount:I

    if-lt v3, v1, :cond_27

    .line 4618
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iput v12, v1, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    .line 4619
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/uhf/api/cls/Reader;->IT_CT_start:J

    .line 4620
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-wide v4, v4, Lcom/uhf/api/cls/Reader;->IT_CT_start:J

    sub-long/2addr v2, v4

    iput-wide v2, v1, Lcom/uhf/api/cls/Reader;->vstaticstarttick:J

    goto/16 :goto_9

    .line 4622
    :cond_15
    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v4, v4, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    if-ne v4, v12, :cond_1b

    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-boolean v4, v4, Lcom/uhf/api/cls/Reader;->isIT_CT_run:Z

    if-eqz v4, :cond_1b

    .line 4623
    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v4, v4, Lcom/uhf/api/cls/Reader;->totalcount:I

    iget-object v5, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v5, v5, Lcom/uhf/api/cls/Reader;->totalcountlast:I

    sub-int/2addr v4, v5

    iget-object v5, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v5, v5, Lcom/uhf/api/cls/Reader;->IT_CT_m2_tomc:I

    if-ge v4, v5, :cond_16

    .line 4625
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iput v13, v1, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    .line 4626
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/uhf/api/cls/Reader;->IT_CT_start:J

    .line 4627
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-wide v4, v4, Lcom/uhf/api/cls/Reader;->IT_CT_start:J

    sub-long/2addr v2, v4

    iput-wide v2, v1, Lcom/uhf/api/cls/Reader;->vstaticstarttick:J

    goto/16 :goto_9

    .line 4628
    :cond_16
    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v4, v4, Lcom/uhf/api/cls/Reader;->totalcount:I

    iget-object v5, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v5, v5, Lcom/uhf/api/cls/Reader;->totalcountlast:I

    sub-int/2addr v4, v5

    iget-object v5, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v5, v5, Lcom/uhf/api/cls/Reader;->IT_CT_m2_toma:I

    if-le v4, v5, :cond_27

    .line 4630
    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-object v4, v4, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v5, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7CT:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-ne v4, v5, :cond_1a

    .line 4632
    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-virtual {v4}, Lcom/uhf/api/cls/Reader;->AsyncStopReading()Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v4

    .line 4633
    sget-object v5, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v4, v5, :cond_17

    .line 4634
    iget-object v5, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {v5, v4}, Lcom/uhf/api/cls/Reader;->access$600(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader$READER_ERR;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 4638
    :cond_17
    new-instance v5, Lcom/uhf/api/cls/Reader$CustomParam_ST;

    iget-object v6, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-direct {v5, v6}, Lcom/uhf/api/cls/Reader$CustomParam_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    move-object/from16 v6, v16

    .line 4639
    iput-object v6, v5, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamName:Ljava/lang/String;

    const/16 v2, 0x16

    new-array v2, v2, [B

    aput-byte v1, v2, v3

    const/16 v6, 0x14

    aput-byte v6, v2, v1

    move v1, v3

    :goto_6
    if-ge v1, v6, :cond_18

    add-int/lit8 v6, v1, 0x2

    .line 4645
    aput-byte v3, v2, v6

    add-int/lit8 v1, v1, 0x1

    const/16 v6, 0x14

    goto :goto_6

    .line 4646
    :cond_18
    iput-object v2, v5, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    .line 4647
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_CUSTOM:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {v1, v2, v5}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 4649
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-boolean v1, v1, Lcom/uhf/api/cls/Reader;->isIT_CT_run:Z

    if-eqz v1, :cond_19

    .line 4650
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-object v2, v1, Lcom/uhf/api/cls/Reader;->pants:[I

    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-object v4, v4, Lcom/uhf/api/cls/Reader;->pants:[I

    array-length v4, v4

    iget-object v5, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v5, v5, Lcom/uhf/api/cls/Reader;->poption:I

    invoke-virtual {v1, v2, v4, v5}, Lcom/uhf/api/cls/Reader;->AsyncStartReading([III)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v4

    .line 4654
    :cond_19
    sget-object v1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v4, v1, :cond_1a

    .line 4655
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {v1, v4}, Lcom/uhf/api/cls/Reader;->access$600(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader$READER_ERR;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 4659
    :cond_1a
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iput v3, v1, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    .line 4660
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/uhf/api/cls/Reader;->IT_CT_start:J

    .line 4661
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-wide v4, v4, Lcom/uhf/api/cls/Reader;->IT_CT_start:J

    sub-long/2addr v2, v4

    iput-wide v2, v1, Lcom/uhf/api/cls/Reader;->vstaticstarttick:J

    goto/16 :goto_9

    :cond_1b
    move-object/from16 v6, v16

    .line 4663
    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v4, v4, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    if-eq v4, v13, :cond_1c

    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v4, v4, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    if-ne v4, v11, :cond_27

    :cond_1c
    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-boolean v4, v4, Lcom/uhf/api/cls/Reader;->isIT_CT_run:Z

    if-eqz v4, :cond_27

    .line 4665
    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v4, v4, Lcom/uhf/api/cls/Reader;->totalcount:I

    iget-object v5, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v5, v5, Lcom/uhf/api/cls/Reader;->totalcountlast:I

    sub-int/2addr v4, v5

    iget-object v5, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v5, v5, Lcom/uhf/api/cls/Reader;->IT_CT_m3_toma:I

    if-le v4, v5, :cond_21

    .line 4667
    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-object v4, v4, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v5, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7CT:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-ne v4, v5, :cond_20

    .line 4669
    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-virtual {v4}, Lcom/uhf/api/cls/Reader;->AsyncStopReading()Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v4

    .line 4670
    sget-object v5, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v4, v5, :cond_1d

    .line 4671
    iget-object v5, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {v5, v4}, Lcom/uhf/api/cls/Reader;->access$600(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader$READER_ERR;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 4675
    :cond_1d
    new-instance v5, Lcom/uhf/api/cls/Reader$CustomParam_ST;

    iget-object v7, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-direct {v5, v7}, Lcom/uhf/api/cls/Reader$CustomParam_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 4676
    iput-object v6, v5, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamName:Ljava/lang/String;

    const/16 v2, 0x16

    new-array v2, v2, [B

    aput-byte v1, v2, v3

    const/16 v6, 0x14

    aput-byte v6, v2, v1

    move v1, v3

    :goto_7
    if-ge v1, v6, :cond_1e

    add-int/lit8 v7, v1, 0x2

    .line 4682
    aput-byte v3, v2, v7

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 4683
    :cond_1e
    iput-object v2, v5, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    .line 4684
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_CUSTOM:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {v1, v2, v5}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 4686
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-boolean v1, v1, Lcom/uhf/api/cls/Reader;->isIT_CT_run:Z

    if-eqz v1, :cond_1f

    .line 4687
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-object v2, v1, Lcom/uhf/api/cls/Reader;->pants:[I

    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-object v4, v4, Lcom/uhf/api/cls/Reader;->pants:[I

    array-length v4, v4

    iget-object v5, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v5, v5, Lcom/uhf/api/cls/Reader;->poption:I

    invoke-virtual {v1, v2, v4, v5}, Lcom/uhf/api/cls/Reader;->AsyncStartReading([III)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v4

    .line 4691
    :cond_1f
    sget-object v1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v4, v1, :cond_20

    .line 4692
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {v1, v4}, Lcom/uhf/api/cls/Reader;->access$600(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader$READER_ERR;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 4695
    :cond_20
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iput v3, v1, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    goto :goto_8

    .line 4699
    :cond_21
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-virtual {v1}, Lcom/uhf/api/cls/Reader;->AsyncStopReading()Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v1

    .line 4700
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v1, v2, :cond_22

    .line 4701
    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {v2, v1}, Lcom/uhf/api/cls/Reader;->access$600(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader$READER_ERR;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 4704
    :cond_22
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 4708
    :cond_23
    :try_start_0
    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-boolean v4, v4, Lcom/uhf/api/cls/Reader;->isIT_CT_run:Z

    if-eqz v4, :cond_24

    const-wide/16 v4, 0x32

    .line 4709
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 4714
    :catch_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    iget-object v6, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v6, v6, Lcom/uhf/api/cls/Reader;->IT_CT_m3_cyclestop:I

    int-to-long v6, v6

    cmp-long v4, v4, v6

    if-lez v4, :cond_23

    .line 4718
    :cond_24
    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-boolean v2, v2, Lcom/uhf/api/cls/Reader;->isIT_CT_run:Z

    if-eqz v2, :cond_25

    .line 4719
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-object v2, v1, Lcom/uhf/api/cls/Reader;->pants:[I

    iget-object v3, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v3, v3, Lcom/uhf/api/cls/Reader;->pantcnt:I

    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v4, v4, Lcom/uhf/api/cls/Reader;->poption:I

    invoke-virtual {v1, v2, v3, v4}, Lcom/uhf/api/cls/Reader;->AsyncStartReading([III)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v1

    .line 4723
    :cond_25
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v1, v2, :cond_26

    .line 4724
    iget-object v2, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {v2, v1}, Lcom/uhf/api/cls/Reader;->access$600(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader$READER_ERR;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 4727
    :cond_26
    :goto_8
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/uhf/api/cls/Reader;->IT_CT_start:J

    .line 4728
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v4, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-wide v4, v4, Lcom/uhf/api/cls/Reader;->IT_CT_start:J

    sub-long/2addr v2, v4

    iput-wide v2, v1, Lcom/uhf/api/cls/Reader;->vstaticstarttick:J

    .line 4731
    :cond_27
    :goto_9
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v2, v1, Lcom/uhf/api/cls/Reader;->totalcount:I

    iput v2, v1, Lcom/uhf/api/cls/Reader;->totalcountlast:I

    .line 4733
    :cond_28
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-boolean v1, v1, Lcom/uhf/api/cls/Reader;->isIT_CT_run:Z

    if-nez v1, :cond_0

    goto :goto_a

    .line 4505
    :cond_29
    iget-object v1, v0, Lcom/uhf/api/cls/Reader$IT_CT_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {v1, v4}, Lcom/uhf/api/cls/Reader;->access$600(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader$READER_ERR;)Lcom/uhf/api/cls/Reader$READER_ERR;

    :cond_2a
    :goto_a
    return-void
.end method
