.class Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;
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
    name = "IT_CT_StopP_notify"
.end annotation


# instance fields
.field reader:Lcom/uhf/api/cls/Reader;

.field final synthetic this$0:Lcom/uhf/api/cls/Reader;


# direct methods
.method public constructor <init>(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader;)V
    .locals 0

    .line 4746
    iput-object p1, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4747
    iput-object p2, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->reader:Lcom/uhf/api/cls/Reader;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 4752
    :cond_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-boolean v0, v0, Lcom/uhf/api/cls/Reader;->isIT_CT_run:Z

    if-eqz v0, :cond_d

    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    aput v2, v1, v2

    .line 4757
    iget-object v3, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-virtual {v3, v1}, Lcom/uhf/api/cls/Reader;->AsyncGetTagCount([I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v3

    .line 4758
    iget-object v4, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "gettagcount:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v6, v1, v2

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/uhf/api/cls/Reader;->access$200(Lcom/uhf/api/cls/Reader;Ljava/lang/String;)V

    .line 4759
    sget-object v4, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v3, v4, :cond_c

    .line 4760
    aget v3, v1, v2

    if-lez v3, :cond_4

    .line 4762
    new-instance v3, Ljava/util/Vector;

    invoke-direct {v3}, Ljava/util/Vector;-><init>()V

    move v4, v2

    .line 4763
    :goto_0
    aget v5, v1, v2

    if-ge v4, v5, :cond_3

    .line 4764
    new-instance v5, Lcom/uhf/api/cls/Reader$TAGINFO;

    iget-object v6, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-direct {v5, v6}, Lcom/uhf/api/cls/Reader$TAGINFO;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 4765
    iget-object v6, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-virtual {v6, v5}, Lcom/uhf/api/cls/Reader;->AsyncGetNextTag(Lcom/uhf/api/cls/Reader$TAGINFO;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v6

    .line 4766
    sget-object v7, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v6, v7, :cond_2

    .line 4769
    iget-object v6, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-object v6, v6, Lcom/uhf/api/cls/Reader;->quetagstr:Ljava/util/Vector;

    iget-object v7, v5, Lcom/uhf/api/cls/Reader$TAGINFO;->EpcId:[B

    invoke-static {v7}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/Vector;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 4770
    iget-object v6, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-object v6, v6, Lcom/uhf/api/cls/Reader;->quetagstr:Ljava/util/Vector;

    iget-object v7, v5, Lcom/uhf/api/cls/Reader$TAGINFO;->EpcId:[B

    invoke-static {v7}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 4771
    iget-object v6, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v7, v6, Lcom/uhf/api/cls/Reader;->totalcount:I

    add-int/2addr v7, v0

    iput v7, v6, Lcom/uhf/api/cls/Reader;->totalcount:I

    .line 4775
    :cond_1
    invoke-virtual {v3, v5}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 4777
    :cond_2
    iget-object v0, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {v0, v6}, Lcom/uhf/api/cls/Reader;->access$600(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader$READER_ERR;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 4783
    :cond_3
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    new-array v0, v0, [Lcom/uhf/api/cls/Reader$TAGINFO;

    .line 4784
    invoke-virtual {v3, v0}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/uhf/api/cls/Reader$TAGINFO;

    check-cast v0, [Lcom/uhf/api/cls/Reader$TAGINFO;

    .line 4785
    iget-object v1, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-object v1, v1, Lcom/uhf/api/cls/Reader;->readListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_4

    array-length v1, v0

    if-lez v1, :cond_4

    .line 4787
    iget-object v1, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-object v1, v1, Lcom/uhf/api/cls/Reader;->readListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/uhf/api/cls/ReadListener;

    .line 4788
    iget-object v3, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->reader:Lcom/uhf/api/cls/Reader;

    invoke-interface {v2, v3, v0}, Lcom/uhf/api/cls/ReadListener;->tagRead(Lcom/uhf/api/cls/Reader;[Lcom/uhf/api/cls/Reader$TAGINFO;)V

    goto :goto_1

    .line 4797
    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-wide v2, v2, Lcom/uhf/api/cls/Reader;->IT_CT_start:J

    sub-long/2addr v0, v2

    .line 4799
    iget-object v2, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-wide v2, v2, Lcom/uhf/api/cls/Reader;->vstaticstarttick:J

    sub-long v2, v0, v2

    iget-object v4, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v4, v4, Lcom/uhf/api/cls/Reader;->IT_CT_m3_cycleread:I

    int-to-long v4, v4

    cmp-long v2, v2, v4

    if-ltz v2, :cond_b

    .line 4801
    iget-object v2, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Nowcyc: tick:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-wide v4, v4, Lcom/uhf/api/cls/Reader;->vstaticstarttick:J

    sub-long v4, v0, v4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/uhf/api/cls/Reader;->access$200(Lcom/uhf/api/cls/Reader;Ljava/lang/String;)V

    .line 4803
    iget-object v2, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iput-wide v0, v2, Lcom/uhf/api/cls/Reader;->vstaticstarttick:J

    .line 4804
    iget-object v0, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v0, v0, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_a

    iget-object v0, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-boolean v0, v0, Lcom/uhf/api/cls/Reader;->isIT_CT_run:Z

    if-eqz v0, :cond_a

    .line 4808
    iget-object v0, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-virtual {v0}, Lcom/uhf/api/cls/Reader;->AsyncStopReading()Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    .line 4809
    sget-object v1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v0, v1, :cond_5

    .line 4810
    iget-object v1, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {v1, v0}, Lcom/uhf/api/cls/Reader;->access$600(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader$READER_ERR;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 4813
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 4817
    :cond_6
    :try_start_0
    iget-object v3, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-boolean v3, v3, Lcom/uhf/api/cls/Reader;->isIT_CT_run:Z

    if-eqz v3, :cond_7

    const-wide/16 v3, 0x32

    .line 4818
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 4823
    :catch_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v1

    iget-object v5, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v5, v5, Lcom/uhf/api/cls/Reader;->IT_CT_m3_cyclestop:I

    int-to-long v5, v5

    cmp-long v3, v3, v5

    if-lez v3, :cond_6

    .line 4827
    :cond_7
    iget-object v1, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-boolean v1, v1, Lcom/uhf/api/cls/Reader;->isIT_CT_run:Z

    if-eqz v1, :cond_8

    .line 4828
    iget-object v0, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-object v1, v0, Lcom/uhf/api/cls/Reader;->pants:[I

    iget-object v2, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v2, v2, Lcom/uhf/api/cls/Reader;->pantcnt:I

    iget-object v3, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v3, v3, Lcom/uhf/api/cls/Reader;->poption:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/uhf/api/cls/Reader;->AsyncStartReading([III)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    .line 4832
    :cond_8
    sget-object v1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v0, v1, :cond_9

    .line 4833
    iget-object v1, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {v1, v0}, Lcom/uhf/api/cls/Reader;->access$600(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader$READER_ERR;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 4836
    :cond_9
    iget-object v0, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/uhf/api/cls/Reader;->IT_CT_start:J

    .line 4837
    iget-object v0, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-object v3, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-wide v3, v3, Lcom/uhf/api/cls/Reader;->IT_CT_start:J

    sub-long/2addr v1, v3

    iput-wide v1, v0, Lcom/uhf/api/cls/Reader;->vstaticstarttick:J

    .line 4840
    :cond_a
    iget-object v0, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget v1, v0, Lcom/uhf/api/cls/Reader;->totalcount:I

    iput v1, v0, Lcom/uhf/api/cls/Reader;->totalcountlast:I

    .line 4842
    :cond_b
    iget-object v0, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    iget-boolean v0, v0, Lcom/uhf/api/cls/Reader;->isIT_CT_run:Z

    if-nez v0, :cond_0

    goto :goto_2

    .line 4793
    :cond_c
    iget-object v0, p0, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-static {v0, v3}, Lcom/uhf/api/cls/Reader;->access$600(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader$READER_ERR;)Lcom/uhf/api/cls/Reader$READER_ERR;

    :cond_d
    :goto_2
    return-void
.end method
