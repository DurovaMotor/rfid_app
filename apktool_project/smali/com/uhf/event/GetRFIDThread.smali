.class public Lcom/uhf/event/GetRFIDThread;
.super Ljava/lang/Thread;
.source "GetRFIDThread.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/uhf/event/GetRFIDThread$MySingleton;
    }
.end annotation


# instance fields
.field private ba:Lcom/uhf/event/BackResult;

.field private flag:Z

.field private ifPostMsg:Z

.field private lockPostTag:Z

.field private sTime:J

.field private searchTag:Z


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 24
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput-boolean v0, p0, Lcom/uhf/event/GetRFIDThread;->ifPostMsg:Z

    const/4 v1, 0x1

    .line 47
    iput-boolean v1, p0, Lcom/uhf/event/GetRFIDThread;->flag:Z

    .line 69
    iput-boolean v0, p0, Lcom/uhf/event/GetRFIDThread;->lockPostTag:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/uhf/event/GetRFIDThread$1;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/uhf/event/GetRFIDThread;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/uhf/event/GetRFIDThread;
    .locals 1

    .line 28
    sget-object v0, Lcom/uhf/event/GetRFIDThread$MySingleton;->instance:Lcom/uhf/event/GetRFIDThread;

    return-object v0
.end method


# virtual methods
.method public destoryThread()V
    .locals 1

    const/4 v0, 0x0

    .line 50
    iput-boolean v0, p0, Lcom/uhf/event/GetRFIDThread;->flag:Z

    return-void
.end method

.method public getLockPostTag()Z
    .locals 1

    .line 75
    iget-boolean v0, p0, Lcom/uhf/event/GetRFIDThread;->lockPostTag:Z

    return v0
.end method

.method public isIfPostMsg()Z
    .locals 1

    .line 44
    iget-boolean v0, p0, Lcom/uhf/event/GetRFIDThread;->ifPostMsg:Z

    return v0
.end method

.method public run()V
    .locals 17

    move-object/from16 v0, p0

    const-wide/16 v1, 0x0

    move-wide v3, v1

    move-wide v5, v3

    move-wide v7, v5

    .line 88
    :cond_0
    :goto_0
    iget-boolean v9, v0, Lcom/uhf/event/GetRFIDThread;->flag:Z

    if-eqz v9, :cond_9

    .line 89
    iget-boolean v9, v0, Lcom/uhf/event/GetRFIDThread;->ifPostMsg:Z

    const-string v10, "epcFottest = "

    if-eqz v9, :cond_7

    cmp-long v9, v3, v1

    if-nez v9, :cond_1

    .line 90
    iget-wide v11, v0, Lcom/uhf/event/GetRFIDThread;->sTime:J

    cmp-long v9, v11, v1

    if-eqz v9, :cond_1

    move-wide v3, v11

    .line 93
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    sub-long v13, v11, v3

    const-wide/16 v15, 0x3e8

    cmp-long v9, v13, v15

    if-ltz v9, :cond_2

    cmp-long v9, v3, v1

    if-eqz v9, :cond_2

    .line 95
    iget-object v3, v0, Lcom/uhf/event/GetRFIDThread;->ba:Lcom/uhf/event/BackResult;

    invoke-interface {v3, v5, v6}, Lcom/uhf/event/BackResult;->postInventoryRate(J)V

    move-wide v5, v1

    move-wide v3, v11

    .line 99
    :cond_2
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v9

    invoke-virtual {v9}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v9

    invoke-virtual {v9}, Lcom/uhf/base/UHFManager;->readTagFromBuffer()[Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_5

    .line 101
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v9}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    .line 102
    sget v10, Lcom/uhf/uhfdemo/MyApp;->powerSize:I

    if-eqz v10, :cond_0

    .line 103
    sget-boolean v10, Lcom/uhf/uhfdemo/MyApp;->isZhuYanCustom:Z

    const-wide/16 v11, 0x1

    if-eqz v10, :cond_4

    .line 104
    sget-boolean v10, Lcom/uhf/uhfdemo/MyApp;->isZhuYanCustomReading:Z

    if-eqz v10, :cond_3

    const/4 v10, 0x1

    .line 105
    aget-object v10, v9, v10

    const-string v13, "582004"

    invoke-virtual {v10, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_0

    add-long/2addr v5, v11

    .line 108
    iget-object v7, v0, Lcom/uhf/event/GetRFIDThread;->ba:Lcom/uhf/event/BackResult;

    invoke-interface {v7, v9}, Lcom/uhf/event/BackResult;->postResult([Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    add-long/2addr v5, v11

    .line 113
    iget-object v7, v0, Lcom/uhf/event/GetRFIDThread;->ba:Lcom/uhf/event/BackResult;

    invoke-interface {v7, v9}, Lcom/uhf/event/BackResult;->postResult([Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    add-long/2addr v5, v11

    .line 118
    iget-object v7, v0, Lcom/uhf/event/GetRFIDThread;->ba:Lcom/uhf/event/BackResult;

    invoke-interface {v7, v9}, Lcom/uhf/event/BackResult;->postResult([Ljava/lang/String;)V

    :goto_1
    move-wide v7, v1

    goto :goto_0

    .line 121
    :cond_5
    iget-boolean v9, v0, Lcom/uhf/event/GetRFIDThread;->searchTag:Z

    if-eqz v9, :cond_0

    .line 124
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sub-long v11, v9, v7

    const-wide/16 v13, 0x7d0

    cmp-long v11, v11, v13

    if-lez v11, :cond_6

    cmp-long v11, v7, v1

    if-eqz v11, :cond_6

    .line 126
    iget-object v11, v0, Lcom/uhf/event/GetRFIDThread;->ba:Lcom/uhf/event/BackResult;

    const/4 v12, 0x0

    invoke-interface {v11, v12}, Lcom/uhf/event/BackResult;->postResult([Ljava/lang/String;)V

    :cond_6
    cmp-long v11, v7, v1

    if-nez v11, :cond_0

    move-wide v7, v9

    goto/16 :goto_0

    .line 132
    :cond_7
    iget-boolean v9, v0, Lcom/uhf/event/GetRFIDThread;->lockPostTag:Z

    if-eqz v9, :cond_8

    .line 133
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v9

    invoke-virtual {v9}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v9

    invoke-virtual {v9}, Lcom/uhf/base/UHFManager;->readTagFromBuffer()[Ljava/lang/String;

    move-result-object v9

    .line 134
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    if-eqz v9, :cond_0

    .line 136
    iget-object v10, v0, Lcom/uhf/event/GetRFIDThread;->ba:Lcom/uhf/event/BackResult;

    invoke-interface {v10, v9}, Lcom/uhf/event/BackResult;->postResult([Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_8
    cmp-long v9, v5, v1

    if-eqz v9, :cond_0

    .line 142
    iput-wide v1, v0, Lcom/uhf/event/GetRFIDThread;->sTime:J

    move-wide v3, v1

    move-wide v5, v3

    goto/16 :goto_0

    :cond_9
    return-void
.end method

.method public setBackResult(Lcom/uhf/event/BackResult;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/uhf/event/GetRFIDThread;->ba:Lcom/uhf/event/BackResult;

    return-void
.end method

.method public setIfPostMsg(Z)V
    .locals 2

    if-eqz p1, :cond_0

    .line 57
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/uhf/event/GetRFIDThread;->sTime:J

    .line 59
    :cond_0
    iput-boolean p1, p0, Lcom/uhf/event/GetRFIDThread;->ifPostMsg:Z

    return-void
.end method

.method public setLockPostTag(Z)V
    .locals 0

    .line 72
    iput-boolean p1, p0, Lcom/uhf/event/GetRFIDThread;->lockPostTag:Z

    return-void
.end method

.method public setSearchTag(Z)V
    .locals 0

    .line 66
    iput-boolean p1, p0, Lcom/uhf/event/GetRFIDThread;->searchTag:Z

    return-void
.end method
